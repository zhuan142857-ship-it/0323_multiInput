package a

import "core:fmt"
import "core:slice"

//将user行为和agent行为综合,提取其中的数据,综合为shape和position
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

	return shapeAndPosition
}

//把shape解开,变成真正的顶点s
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


//完成剩下的到camera空间,到ndc空间,加上颜色,修改变量,输出dx11要的格式
render :: proc() -> []f32 {

	vertex_data: [dynamic]f32

	verticesSlice := ShapeAndPositionToVertices()
	defer delete(verticesSlice)

	vertex_camera := make([]Position, len(verticesSlice), context.temp_allocator)

	for v, i in verticesSlice {
		vertex_camera[i].x = ((v.x - camera.offset.x)) / camera.scale
		vertex_camera[i].y = ((v.y - camera.offset.y)) / camera.scale
	}


	vertex_NDC := make([]Position, len(vertex_camera), context.temp_allocator)
	for v, i in vertex_camera {
		vertex_NDC[i].x = v.x / WIDTH * 2 - 1
		vertex_NDC[i].y = v.y / HEIGHT * 2 - 1
	}

	c := colors.c825
	c4 := [4]f32{c.r, c.g, c.b, c.a}
	vertex_final := make([]f32, len(vertex_NDC) * 6, context.temp_allocator)
	for v, i in vertex_NDC {
		vertex_final[6 * i] = v.x
		vertex_final[6 * i + 1] = v.y
		copy(vertex_final[6 * i + 2:6 * i + 6], c4[:])
	}

	append(&vertex_data, ..vertex_final[:])


	return vertex_data[:]
}
