extends TileMapLayer

@onready var dirt_layer: TileMapLayer = self
@onready var terrain_seed: int

func _ready():
	var rng = RandomNumberGenerator.new()
	var noise = FastNoiseLite.new()
	if terrain_seed == 0:
		terrain_seed = rng.randi()
	noise.seed = terrain_seed
	noise.noise_type = FastNoiseLite.TYPE_CELLULAR
	for x in range(325):
		for y in range(325):
			if noise.get_noise_2d(x, y) > -0.3:
				GenerateWater(x, y)
			elif noise.get_noise_2d(x, y) > -0.4:
				GenerateSand(x, y)
			elif noise.get_noise_2d(x, y) > -0.5:
				GenerateStone(x, y)
			elif noise.get_noise_2d(x, y) > -0.6:
				GenerateDirt(x, y)
			else:
				GenerateGrass(x, y)

func GenerateDirt(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(0,randi_range(0, 2)))

func GenerateGrass(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(1,randi_range(0, 2)))

func GenerateSand(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(4,randi_range(0, 2)))

func GenerateStone(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(2,randi_range(0, 2)))

func GenerateWater(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(3,randi_range(0, 2)))
