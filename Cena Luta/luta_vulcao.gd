extends Node2D
var questoes = ["Qual é o resultado de 300 + 120 – 50?","Maria quer dividir igualmente 24 lápis em 4 caixas.\nQuantos lápis vão em cada caixa?","Qual é o número que vem 2 dezenas e 5 unidades?","João tinha 45 figurinhas. Ele deu 18 para seu amigo.\n Com quantas figurinhas João ficou?","Uma loja tinha 405 lápis. Vendeu 178 no primeiro dia\n.Quantos lápis sobraram?","Carla tinha 250 tampinhas. Ela deu 75 para a irmã e depois ganhou 40 da prima\n.Com quantas tampinhas Carla ficou?","Uma caixa tem 6 pacotes. Cada pacote tem 4 bolinhas\n.Quantas bolinhas há em duas caixas?","Pedro quer dividir 36 adesivos igualmente entre 4 amigos\n.Quantos adesivos cada um vai receber?","A aula de música começou às 14h30 e terminou às 15h45\n.Quanto tempo durou a aula? (em minutos)","Um barbante mede 1 metro. Júlia cortou 25 cm para fazer um laço\n.Quantos centímetros ainda restam?","Em uma escola, foram contados os lápis usados em três salas:

Sala A: 128 lápis

Sala B: 97 lápis

Sala C: 86 lápis

Quantos lápis a menos a Sala A tem do que a Sala B e Sala C juntas?"]
var alternativas = [["370","360","380","390","360"],["4","6","8","12","16"],["52","25","205","255","250"],["22","27","28","32","30"],["227","225","240","245","237"],["200","215","220","212","210"], ["46","24","48","58","44"], ["9","8","7","10","11"], ["55","65","45","60","75"],["65","35","45","75","85"],["45","50","55","60","65"]]
var respostas = [1,2,2,2,1,2,3,1,5,4,3]
var n = randi_range(0, 10)
var passadas =[n]
var clique = -1
var libera = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var quest:String = questoes[n]
	$Control/Label.text = quest
	$Control/Button.text = alternativas[n][0]
	$Control/Button2.text = alternativas[n][1]
	$Control/Button3.text = alternativas[n][2]
	$Control/Button4.text = alternativas[n][3]
	$Control/Button5.text = alternativas[n][4]
	
	if clique==respostas[n] and libera:
		diminui_vida_inimigo()
		if $CanvasLayer/AnimatedSprite2D.animation == "HIT":
			$Camera2D/Control.visible = true
			$Control.visible = false
			
		salv_quest()
		libera = false
	else:
		if clique!=respostas[n] and libera:
			diminui_vida_propria()
			if passadas.size() == 10:
				get_tree().change_scene_to_file("res://Cenas/bioma_floresta.tscn")
			else:
				salv_quest()
			
			libera = false


func _on_button_pressed() -> void:
	print("ola")
	clique = 1
	libera = true
func _on_button_2_pressed() -> void:
	clique = 2
	libera = true
func _on_button_3_pressed() -> void:
	clique = 3
	libera = true
func _on_button_4_pressed() -> void:
	clique = 4
	libera = true
func _on_button_5_pressed() -> void:
	clique = 5
	libera = true

func diminui_vida_inimigo():
	var coracoes = [
		$CanvasLayer/AnimatedSprite2D8,
		$CanvasLayer/AnimatedSprite2D7,
		$CanvasLayer/AnimatedSprite2D6,
		$CanvasLayer/AnimatedSprite2D5,
		$CanvasLayer/AnimatedSprite2D4,
		$CanvasLayer/AnimatedSprite2D3,
		$CanvasLayer/AnimatedSprite2D2,
		$CanvasLayer/AnimatedSprite2D
	]
	if Global.espada:
		var i =0
		for c in coracoes:
			if c.animation =="coracaoFull":
				c.play("HIT")
				i+=1
			if i>=2:
				break
			
	
	else:
		for c in coracoes:
			if c.animation =="coracaoFull":
				c.play("HIT")
				break


func diminui_vida_propria():
	Global.vidaPerdida+=2-Global.regen
func salv_quest():
	var correto = true
	while  true:
		n = randi_range(0, 4)
		for  a in range(passadas.size()):
			
			if passadas[a]==n:
				correto = false
				break
			else: correto=true
		if  correto:break
	passadas.push_back(n)


func _on_voltar_pressed() -> void:
	Global.mago_vulcao_vivo=0
	get_tree().change_scene_to_file("res://Cenas/bioma_vulcao.tscn")
