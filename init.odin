package a
import "core:fmt"
import "core:math/rand"

init :: proc() {

	randManyAgent()

}

//主要用来设置agent的数量
randManyAgent :: proc() {
	for i in 0 ..< 1500 {
		append(&agents, randAgent())
	}
}

//设置每一个agent的坐标选取在大地图的位置,初始附带的creation
randAgent :: proc() -> Agent {
	_inputs: [dynamic]Creation
	_a_P: Position
	_a_P = randPosition(0, 0, 8000)
	agent: Agent
	createLen := rand.int_max(5)

	for i in 0 ..< createLen {
		append(&_inputs, createOneShape(_a_P))
	}
	agent = Agent {
		inputs        = _inputs,
		agentPosition = _a_P,
	}
	return agent
}

createOneShape :: proc(agentPosition: Position, influence: f32 = 500) -> Creation {
	_ip: Creation
	_rp := randPosition(agentPosition.x, agentPosition.y, influence) //agent的势力范围
	_rS := rand.choice_enum(Shape)
	_ip = Creation {
		position = _rp,
		shape    = _rS,
	}
	return _ip
}

randPosition :: proc(x, y, radius: f32) -> Position {
	x := rand.float32_range(x - radius, x + radius)
	y := rand.float32_range(y - radius, y + radius)
	return Position{x, y}
}
