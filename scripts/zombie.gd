
extends CharacterBody3D

@export var health = 100
@export var speed = 2.0

var player: Node3D
var gravity = 9.8

func _ready():
    add_to_group("zombies")
    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.28, 0.38, 0.25)
    $Body.material_override = material

func _physics_process(delta):
    if health <= 0:
        queue_free()
        return

    if not is_on_floor():
        velocity.y -= gravity * delta

    if not is_instance_valid(player):
        player = get_tree().get_first_node_in_group("player")
        return

    var distance = global_position.distance_to(player.global_position)

    if distance > 1.5:
        var direction = global_position.direction_to(player.global_position)
        direction.y = 0
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
    else:
        velocity.x = 0
        velocity.z = 0

    move_and_slide()

func take_damage(amount):
    health -= amount
