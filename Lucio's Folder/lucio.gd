extends CharacterBody2D
var velocAdd = Global.velocidade 
var forca = Global.espada 
var regen = Global.regen 
var vida = Global.coracao 
var vidaTotal = Global.vidaPerdida
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var direcX = 1
var direcY = 1
var direction := Vector2.ZERO
var spd = 120
var hitAnim = false


func _ready():
	add_to_group("Player")

@export var lutaMagoFogo = 0
func _physics_process(delta: float) -> void:
	
	if forca == 1:
		$ItensIventario/espada.visible=true
	if regen == 1:
		$ItensIventario/regen.visible=true
	if velocAdd ==1:
		$ItensIventario/velocidade.visible = true
	if vida ==1:
		$ItensIventario/vida.visible = true
	
	if hitAnim:
		
		return
	# MOVIMENTO
	if Input.is_action_pressed("ui_up"): direcY = -1
	elif Input.is_action_pressed("ui_down"): direcY = 1
	else: direcY = 0
	if Input.is_action_pressed("ui_left"): direcX = -1
	elif Input.is_action_pressed("ui_right"): direcX = 1
	else: direcX = 0
	
	velocity.x = 200 * direcX+velocAdd*direcX*60
	velocity.y = 200 * direcY+velocAdd*direcY*60
	
	if direcX == 1 :
		$AnimatedSprite2D.play("andandoDireita")
		$AnimatedSprite2D.flip_h = false
	elif direcX == -1:
		$AnimatedSprite2D.play("andandoDireita")
		$AnimatedSprite2D.flip_h = true
	elif direcX == 0 and direcY == 1:
		$AnimatedSprite2D.play("andandoFrente")
	elif direcX == 0 and direcY == -1:
		$AnimatedSprite2D.play("andandoTras")
	elif direcX == 0 and direcY == 0:
		$AnimatedSprite2D.play("idlefrente")
	# ATAQUE
	if Input.is_action_just_pressed("bater"):
		hitando_animation()
	carregaVida()
	move_and_slide()






func hit(area: Area2D) -> void:
	##trocador de cena
	print("batendo")
	if area == self:
		pass  
	if area.get_collision_layer_value(6):
		print("magofogo")
		lutaMagoFogo = 1
	if area.get_collision_layer_value(5):
		pass
	if area.get_collision_layer_value(4):
		pass
	if area.get_collision_layer_value(3):
		pass
	if area.get_collision_layer_value(2):
		get_tree().change_scene_to_file("res://Cena Luta/LutaFloresta.tscn")




func hitando_animation():
	hitAnim = true
	if direcX == 1:
		$AnimatedSprite2D.flip_h = false
		$AnimatedSprite2D.play("ataqueLado")
	elif direcX ==-1 :
		$AnimatedSprite2D.play("ataqueLado")
		$AnimatedSprite2D.flip_h = true
	elif direcY==1:
		$AnimatedSprite2D.play("ataqueFrente")
	elif direcX == 0 and direcY==0:
		$AnimatedSprite2D.play("ataqueFrente")
	elif direcY==-1:
		$AnimatedSprite2D.play("ataqueTras")
	if $Areahit.get_overlapping_areas().size()>0:
		hit($Areahit.get_overlapping_areas()[0])
	await $AnimatedSprite2D.animation_finished
	hitAnim = false


func carregaVida():
	var coracoes = [
		$CanvasLayer/AnimatedSprite2D5,
		$CanvasLayer/AnimatedSprite2D4,
		$CanvasLayer/AnimatedSprite2D3,
		$CanvasLayer/AnimatedSprite2D2,
		$CanvasLayer/AnimatedSprite2D
	]
	if vida:
		$CanvasLayer/AnimatedSprite2D6.visible=true
		$CanvasLayer/AnimatedSprite2D7.visible = true
		$CanvasLayer/AnimatedSprite2D8.visible = true
		coracoes.push_back($CanvasLayer/AnimatedSprite2D6)
		coracoes.push_back($CanvasLayer/AnimatedSprite2D7)
		coracoes.push_back($CanvasLayer/AnimatedSprite2D8)
		
		
		
	else:
		pass
	var i =0
	for a in coracoes:
		if i<vidaTotal and a.animation!="HIT":
			a.play("HIT")
		if i>=vidaTotal:
			break
		i+=1
