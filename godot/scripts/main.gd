extends Node3D

const ARENA_SIZE := 34.0
const PLAYER_SPEED := 7.2
const ENEMY_SPEED := 3.0

var player: CharacterBody3D
var enemies: Array[CharacterBody3D] = []
var camera: Camera3D
var attack_cooldown := 0.0
var skill_cooldown := 0.0
var player_hp := 100.0
var score := 0
var hud_label: Label
var hp_bar: ProgressBar
var skill_label: Label
var joystick_origin := Vector2.ZERO
var joystick_vector := Vector2.ZERO
var joystick_active := false
var attack_button: Button
var skill_button: Button

func _ready() -> void:
	_build_world()
	_build_player()
	_build_enemies()
	_build_camera()
	_build_ui()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _process(delta: float) -> void:
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	skill_cooldown = maxf(0.0, skill_cooldown - delta)
	_update_camera(delta)
	_update_hud()

func _physics_process(delta: float) -> void:
	_move_player(delta)
	_update_enemies(delta)
	if player_hp <= 0.0:
		_respawn_player()

func _build_world() -> void:
	var world_env := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = Sky.new()
	env.sky.sky_material = ProceduralSkyMaterial.new()
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.55, 0.68, 0.82)
	env.ambient_light_energy = 0.65
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world_env.environment = env
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -32, 0)
	sun.light_energy = 1.35
	sun.shadow_enabled = true
	add_child(sun)

	_make_box("Arena Ground", Vector3(0, -0.6, 0), Vector3(38, 1, 38), Color("#24483f"), true)
	_make_box("Central Lane", Vector3(0, -0.04, 0), Vector3(8.0, 0.12, 36), Color("#9b947d"), false)
	_make_box("North Lane", Vector3(0, -0.02, -12), Vector3(36, 0.14, 5.0), Color("#8b8979"), false)
	_make_box("South Lane", Vector3(0, -0.02, 12), Vector3(36, 0.14, 5.0), Color("#8b8979"), false)
	_make_box("River", Vector3(0, -0.12, 0), Vector3(35, 0.08, 2.4), Color("#277f91"), false)

	for x in [-15.0, 15.0]:
		for z in [-15.0, -8.0, 8.0, 15.0]:
			_make_tree(Vector3(x + randf_range(-1.0, 1.0), 0, z + randf_range(-1.0, 1.0)))
	for i in range(18):
		var x := randf_range(-15.5, 15.5)
		var z := randf_range(-15.5, 15.5)
		if absf(x) < 5.0 or absf(z) < 3.0:
			continue
		_make_rock(Vector3(x, 0, z))

	_make_tower(Vector3(0, 0, -14), Color("#e56d8b"), "Enemy Tower")
	_make_tower(Vector3(0, 0, 14), Color("#62d8e9"), "Ally Tower")
	_make_base(Vector3(0, 0, -17), Color("#e56d8b"))
	_make_base(Vector3(0, 0, 17), Color("#62d8e9"))

func _make_box(label: String, pos: Vector3, size: Vector3, color: Color, collision: bool) -> void:
	var body := StaticBody3D.new() if collision else Node3D.new()
	body.name = label
	body.position = pos
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	mesh.material_override = _mat(color, 0.0)
	body.add_child(mesh)
	if collision:
		var shape := CollisionShape3D.new()
		var box_shape := BoxShape3D.new()
		box_shape.size = size
		shape.shape = box_shape
		body.add_child(shape)
	add_child(body)

func _make_tree(pos: Vector3) -> void:
	var tree := Node3D.new()
	tree.position = pos
	add_child(tree)
	_add_cylinder(tree, Vector3(0, 1.0, 0), Vector3(0.34, 2.0, 0.34), Color("#594532"))
	_add_sphere(tree, Vector3(0, 2.55, 0), Vector3(1.15, 1.35, 1.15), Color("#397b55"))
	_add_sphere(tree, Vector3(-0.48, 2.9, 0.1), Vector3(0.72, 0.82, 0.72), Color("#579568"))

func _make_rock(pos: Vector3) -> void:
	var rock := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = randf_range(0.35, 0.75)
	mesh.height = mesh.radius * 1.4
	rock.mesh = mesh
	rock.position = pos + Vector3(0, 0.2, 0)
	rock.scale = Vector3(1.3, 0.7, 1.0)
	rock.material_override = _mat(Color("#65766e"))
	add_child(rock)

func _make_tower(pos: Vector3, color: Color, label: String) -> void:
	var root := Node3D.new()
	root.name = label
	root.position = pos
	add_child(root)
	_add_cylinder(root, Vector3.ZERO, Vector3(1.35, 2.4, 1.35), Color("#b5b6b1"))
	_add_cylinder(root, Vector3(0, 1.5, 0), Vector3(0.72, 0.9, 0.72), color)
	_add_sphere(root, Vector3(0, 2.15, 0), Vector3(0.55, 0.55, 0.55), color)

func _make_base(pos: Vector3, color: Color) -> void:
	var root := Node3D.new()
	root.position = pos
	add_child(root)
	_add_cylinder(root, Vector3.ZERO, Vector3(2.6, 1.1, 2.6), Color("#34465c"))
	_add_sphere(root, Vector3(0, 1.25, 0), Vector3(1.15, 1.15, 1.15), color)

func _build_player() -> void:
	player = CharacterBody3D.new()
	player.name = "Auren_Player"
	player.position = Vector3(0, 1.0, 10)
	player.collision_layer = 2
	player.collision_mask = 1
	add_child(player)
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.55
	capsule.height = 2.2
	var collision := CollisionShape3D.new()
	collision.shape = capsule
	collision.position.y = 1.1
	player.add_child(collision)
	_make_hero_model(player, Color("#4ed6d0"), Color("#e8c887"), true)

func _make_hero_model(parent: Node3D, main_color: Color, trim: Color, is_player: bool) -> void:
	_add_sphere(parent, Vector3(0, 1.55, 0), Vector3(0.48, 0.62, 0.38), main_color)
	_add_sphere(parent, Vector3(0, 2.25, 0), Vector3(0.34, 0.36, 0.34), Color("#e9c5a8"))
	_add_sphere(parent, Vector3(0, 2.53, -0.02), Vector3(0.39, 0.22, 0.4), Color("#27334c"))
	_add_box_model(parent, Vector3(-0.48, 1.65, 0), Vector3(0.28, 0.8, 0.32), main_color)
	_add_box_model(parent, Vector3(0.48, 1.65, 0), Vector3(0.28, 0.8, 0.32), main_color)
	_add_box_model(parent, Vector3(-0.2, 0.55, 0), Vector3(0.3, 0.85, 0.34), Color("#29364b"))
	_add_box_model(parent, Vector3(0.2, 0.55, 0), Vector3(0.3, 0.85, 0.34), Color("#29364b"))
	_add_box_model(parent, Vector3(0.68, 1.35, -0.05), Vector3(0.12, 1.5, 0.14), trim)
	if is_player:
		_add_box_model(parent, Vector3(0.8, 1.65, -0.05), Vector3(0.08, 1.2, 0.18), Color("#a8fff3"))

func _add_box_model(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> void:
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	mesh.position = pos
	mesh.material_override = _mat(color, 0.15)
	parent.add_child(mesh)

func _add_sphere(parent: Node3D, pos: Vector3, scale_value: Vector3, color: Color) -> void:
	var mesh := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.5
	sphere.height = 1.0
	mesh.mesh = sphere
	mesh.position = pos
	mesh.scale = scale_value
	mesh.material_override = _mat(color, 0.2)
	parent.add_child(mesh)

func _add_cylinder(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> void:
	var mesh := MeshInstance3D.new()
	var cylinder := CylinderMesh.new()
	cylinder.top_radius = size.x * 0.5
	cylinder.bottom_radius = size.z * 0.5
	cylinder.height = size.y
	mesh.mesh = cylinder
	mesh.position = pos + Vector3(0, size.y * 0.5, 0)
	mesh.material_override = _mat(color, 0.25)
	parent.add_child(mesh)

func _mat(color: Color, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = metallic
	material.roughness = 0.42
	return material

func _build_enemies() -> void:
	for i in range(4):
		var enemy := CharacterBody3D.new()
		enemy.name = "Enemy_%d" % i
		enemy.position = Vector3(randf_range(-5, 5), 1.0, randf_range(-10, -5))
		enemy.collision_layer = 4
		enemy.collision_mask = 0
		add_child(enemy)
		var shape := CollisionShape3D.new()
		var capsule := CapsuleShape3D.new()
		capsule.radius = 0.5
		capsule.height = 2.0
		shape.shape = capsule
		shape.position.y = 1.0
		enemy.add_child(shape)
		_make_hero_model(enemy, Color("#d85e83"), Color("#ffd08c"), false)
		enemy.set_meta("hp", 60.0)
		enemy.set_meta("attack_timer", randf_range(0.5, 1.5))
		enemies.append(enemy)

func _build_camera() -> void:
	camera = Camera3D.new()
	camera.name = "BattleCamera"
	camera.position = Vector3(0, 19, 16)
	camera.rotation_degrees = Vector3(-48, 0, 0)
	camera.current = true
	camera.fov = 48
	add_child(camera)

func _update_camera(delta: float) -> void:
	if not is_instance_valid(player):
		return
	var target := player.global_position + Vector3(0, 0, 7)
	var desired := target + Vector3(0, 18, 15)
	camera.global_position = camera.global_position.lerp(desired, 1.0 - exp(-5.0 * delta))
	camera.look_at(target, Vector3.UP)

func _move_player(_delta: float) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if joystick_vector.length() > 0.1:
		input = joystick_vector
	var direction := Vector3(input.x, 0, input.y)
	if direction.length() > 0.05:
		direction = direction.normalized()
		player.velocity.x = direction.x * PLAYER_SPEED
		player.velocity.z = direction.z * PLAYER_SPEED
		player.rotation.y = atan2(-direction.x, -direction.z)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, PLAYER_SPEED * 8.0 * get_physics_process_delta_time())
		player.velocity.z = move_toward(player.velocity.z, 0, PLAYER_SPEED * 8.0 * get_physics_process_delta_time())
	player.velocity.y = -9.8
	player.move_and_slide()
	player.position.x = clampf(player.position.x, -16.0, 16.0)
	player.position.z = clampf(player.position.z, -16.0, 16.0)

func _update_enemies(delta: float) -> void:
	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		var hp: float = enemy.get_meta("hp", 60.0)
		if hp <= 0.0:
			enemy.queue_free()
			continue
		var distance := enemy.global_position.distance_to(player.global_position)
		if distance > 2.0:
			var direction := (player.global_position - enemy.global_position).normalized()
			enemy.velocity.x = direction.x * ENEMY_SPEED
			enemy.velocity.z = direction.z * ENEMY_SPEED
			enemy.velocity.y = -9.8
			enemy.move_and_slide()
			enemy.rotation.y = atan2(-direction.x, -direction.z)
		else:
			var timer: float = enemy.get_meta("attack_timer", 1.0) - delta
			if timer <= 0.0:
				player_hp -= 8.0
				timer = 1.2
			enemy.set_meta("attack_timer", timer)

func _attack() -> void:
	if attack_cooldown > 0.0:
		return
	attack_cooldown = 0.55
	var target: CharacterBody3D
	var nearest := 3.0
	for enemy in enemies:
		if not is_instance_valid(enemy):
			continue
		var distance := player.global_position.distance_to(enemy.global_position)
		if distance < nearest:
			nearest = distance
			target = enemy
	if target:
		var hp: float = target.get_meta("hp", 60.0) - 25.0
		target.set_meta("hp", hp)
		if hp <= 0.0:
			score += 1
			_spawn_hit_effect(target.global_position + Vector3.UP)
			enemies.erase(target)
			target.queue_free()
		else:
			_spawn_hit_effect(target.global_position + Vector3.UP * 1.5)

func _skill_one() -> void:
	if skill_cooldown > 0.0:
		return
	skill_cooldown = 5.0
	for enemy in enemies:
		if is_instance_valid(enemy) and player.global_position.distance_to(enemy.global_position) < 5.5:
			enemy.set_meta("hp", float(enemy.get_meta("hp", 60.0)) - 35.0)
			_spawn_hit_effect(enemy.global_position + Vector3.UP)
	_spawn_ring(player.global_position, 5.5)

func _spawn_hit_effect(pos: Vector3) -> void:
	var fx := MeshInstance3D.new()
	var sphere := SphereMesh.new()
	sphere.radius = 0.42
	sphere.height = 0.84
	fx.mesh = sphere
	fx.position = pos
	fx.material_override = _mat(Color("#9fffee"), 0.7)
	add_child(fx)
	var tween := create_tween()
	tween.tween_property(fx, "scale", Vector3(2.5, 2.5, 2.5), 0.22)
	tween.tween_property(fx, "transparency", 1.0, 0.18)
	tween.tween_callback(fx.queue_free)

func _spawn_ring(pos: Vector3, radius: float) -> void:
	var ring := MeshInstance3D.new()
	var torus := TorusMesh.new()
	torus.inner_radius = radius - 0.12
	torus.outer_radius = radius
	ring.mesh = torus
	ring.position = pos + Vector3(0, 0.12, 0)
	ring.material_override = _mat(Color("#75f4e6"), 0.6)
	add_child(ring)
	var tween := create_tween()
	tween.tween_property(ring, "scale", Vector3(1.25, 1.0, 1.25), 0.28)
	tween.tween_property(ring, "transparency", 1.0, 0.18)
	tween.tween_callback(ring.queue_free)

func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.position = Vector2(22, 18)
	panel.custom_minimum_size = Vector2(310, 86)
	layer.add_child(panel)
	var vbox := VBoxContainer.new()
	panel.add_child(vbox)
	hud_label = Label.new()
	hud_label.text = "ARENA BOT  |  AUREN"
	hud_label.add_theme_font_size_override("font_size", 20)
	vbox.add_child(hud_label)
	hp_bar = ProgressBar.new()
	hp_bar.max_value = 100
	hp_bar.value = 100
	hp_bar.show_percentage = false
	vbox.add_child(hp_bar)
	skill_label = Label.new()
	skill_label.text = "WASD: Di chuyển   SPACE: Đánh   1: Kỹ năng"
	vbox.add_child(skill_label)

	var attack := Button.new()
	attack.text = "ĐÁNH"
	attack.position = Vector2(1090, 555)
	attack.custom_minimum_size = Vector2(150, 100)
	layer.add_child(attack)
	attack.pressed.connect(_attack)

	var skill := Button.new()
	skill.text = "KỸ NĂNG 1"
	skill.position = Vector2(930, 575)
	skill.custom_minimum_size = Vector2(130, 80)
	layer.add_child(skill)
	skill.pressed.connect(_skill_one)

func _update_hud() -> void:
	if is_instance_valid(hud_label):
		hud_label.text = "ARENA BOT  |  AUREN     HẠ GỤC: %d" % score
		hp_bar.value = player_hp
		skill_label.text = "SPACE: Đánh   1: Chấn động   |   Hồi chiêu: %.1fs" % skill_cooldown

func _respawn_player() -> void:
	player_hp = 100.0
	player.position = Vector3(0, 1.0, 10)
