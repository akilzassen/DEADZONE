extends CharacterBody3D

@export var health = 100
@export var speed = 2.0
@export var damage = 10

var player: Node3D
var attack_timer = 0.0
var gravity = 9.8

func _ready():
    player = get_tree().get_first_node_in_group("player")

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.28, 0.38, 0.25)
    material.roughness = 1.0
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
        look_at(
            Vector3(player.global_position.x, global_position.y, player.global_position.z)
        )
    else:
        velocity.x = 0
        velocity.z = 0
        attack_timer -= delta

        if attack_timer <= 0:
            if player.has_method("take_damage"):
                player.take_damage(damage)
            attack_timer = 1.5

    move_and_slide()

func take_damage(amount):
    health -= amount
