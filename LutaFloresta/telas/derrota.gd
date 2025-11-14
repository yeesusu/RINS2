extends Control

# --- Variáveis ---

# Um Array (lista) com todas as suas frases de derrota.
# Você pode adicionar quantas quiser aqui.
var frases_de_derrota = [
	"Não desista! A prática leva à perfeição matemática!",
	"Não desista! Até os maiores matemáticos tentam várias vezes.",
	"Esse mago é bom de conta, hein? Mas na próxima, nós o pegamos!",
	"O mago venceu a batalha, mas não a guerra dos números! Vamos lá!"
]


# --- Funções ---

# Esta função é chamada automaticamente pelo Godot
# assim que esta cena (e todos os seus nós filhos) é carregada.
func _ready():
	# 1. Sorteia uma das frases do seu Array
	var frase_sorteada = frases_de_derrota.pick_random()
	
	# 2. Define o texto do seu nó Label
	# O erro acontecia aqui. Agora estamos fazendo
	# a atribuição de forma direta.
	$FraseLabel.text = frase_sorteada
