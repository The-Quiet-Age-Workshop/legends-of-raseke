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
			if noise.get_noise_2d(x, y) > -0.2:
				GenerateWaterDeep(x, y)
			if noise.get_noise_2d(x, y) > -0.3:
				GenerateWaterMedium(x, y)
			if noise.get_noise_2d(x, y) > -0.4:
				GenerateWaterShallow(x, y)
			elif noise.get_noise_2d(x, y) > -0.5:
				GenerateSand(x, y)
			elif noise.get_noise_2d(x, y) > -0.6:
				GenerateStone(x, y)
			elif noise.get_noise_2d(x, y) > -0.7:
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

func GenerateWaterDeep(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(6,randi_range(0, 2)))

func GenerateWaterMedium(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(5,randi_range(0, 2)))

func GenerateWaterShallow(x, y):
	set_cell(Vector2i(x, y), 0, Vector2i(3,randi_range(0, 2)))
