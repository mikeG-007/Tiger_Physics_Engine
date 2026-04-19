extends Sprite2D

# 1. Variables (Properties) [cite: 116]
@export var mass: float = 1.0
@export var k: float = 100.0  # Stiffness
@export var c: float = 0.0    # Damping (Friction)
@export var velocity: float = 100.0
@export_range(-500,500) var displacement: float = -100.0 # Starting offset from equilibrium

func _process(delta):
	# 2. The Math Logic (The ODE Solver) [cite: 117]
	# f = -kx - cv
	var spring_force = -k * displacement
	var damping_force = -c * velocity
	var total_force = spring_force + damping_force
	
	# a = f / m
	var acceleration = total_force / mass
	
	# 3. Update Physics (Numerical Integration)
	velocity += acceleration * delta
	displacement += velocity * delta
	
	# 4. Update the Sprite's actual position on screen
	# (Adding 300 to center it in the window)
	position.x = 300 + displacement

# Methods to connect to your Sliders 
func _on_slider_k_value_changed(value):
	k = value

func _on_slider_c_value_changed(value):
	c = value
