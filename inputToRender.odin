package a

import "core:fmt"

ShapeAndPositionToVertices :: proc() -> (vertices: [dynamic]Position) {
	shapeAndPosition := organizeInputdata()
	defer delete(shapeAndPosition)

	for v in shapeAndPosition {
		switch v.shape {
		case .square:
			_v := rectangleShape(v.position)
			append(&vertices, .._v[:])
		case .triangle:
			_v := triangleShape(v.position)
			append(&vertices, .._v[:])
		case .triangleInverted:
			_v := triangleInvertedShape(v.position)
			append(&vertices, .._v[:])
		}
	}
	return
}

organizeInputdata :: proc() -> [dynamic]ShapeAndPosition {
	shapeAndPosition: [dynamic]ShapeAndPosition

	for agent in agents {
		for input in agent.inputs {
			append(&shapeAndPosition, input)
		}
	}

	for input in userInputs {
		append(&shapeAndPosition, input)
	}

	// for u in shapeAndPosition {
	// 	fmt.println("", u.position)
	// 	fmt.println("", u.shape)
	// }

	return shapeAndPosition
}
