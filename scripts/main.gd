
extends Node3D

const PLAYER_SCENE = preload("res://scenes/player.tscn")
const ZOMBIE_SCENE = preload("res://scenes/zombie.tscn")

var player
var zombies = []
var world_size = 100

func _ready():
    create_environment()
    create_ground()
    create_world()
    spawn_player()
    spawn_zombies()

func create_environment():
    var env = Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.sky.sky_material = ProceduralSkyMaterial.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
    env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    env.tonemap_exposure = 1.1

    var world_env = get_node_or_null("WorldEnvironment")
    if world_env:
        world_env.environment = env

func create_ground():
    var ground = StaticBody3D.new()
    ground.name = "Ground"
    add_child(ground)

    var mesh = MeshInstance3D.new()
    var plane = PlaneMesh.new()
    plane.size = Vector2(world_size, world_size)
    mesh.mesh = plane

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.16, 0.20, 0.14)
    material.roughness = 1.0
    mesh.material_override = material
    ground.add_child(mesh)

    var collision = CollisionShape3D.new()
    var shape = BoxShape3D.new()
    shape.size = Vector3(world_size, 0.5, world_size)
    collision.shape = shape
    collision.position.y = -0.25
    ground.add_child(collision)

func create_world():
    for i in range(18):
        var building = MeshInstance3D.new()
        var box = BoxMesh.new()
        box.size = Vector3(
            randf_range(5, 10),
            randf_range(4, 9),
            randf_range(5, 10)
        )
        building.mesh = box

        var mat = StandardMaterial3D.new()
        mat.albedo_color = Color(0.19, 0.20, 0.18)
        mat.roughness = 0.95
        building.material_override = mat

        var x = randf_range(-45, 45)
        var z = randf_range(-45, 45)
        building.position = Vector3(x, box.size.y / 2, z)
        add_child(building)

        var body = StaticBody3D.new()
        body.position = building.position
        add_child(body)

        var collision = CollisionShape3D.new()
        var shape = BoxShape3D.new()
        shape.size = box.size
        collision.shape = shape
        body.add_child(collision)

func spawn_player():
    player = PLAYER_SCENE.instantiate()
    player.position = Vector3(0, 1, 0)
    add_child(player)

func spawn_zombies():
    for i in range(8):
        var zombie = ZOMBIE_SCENE.instantiate()
        zombie.position = Vector3(
            randf_range(-35, 35),
            1,
            randf_range(-35, 35)
        )
        add_child(zombie)
        zombies.append(zombie)
