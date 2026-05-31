extends Node

const multiplyer := 65536
const StartingPos_x := 17235968

enum BoxType {HITBOX, HURTBOX}

var StageCamera: Camera3D
#var Main: MainScene
var MatchCamera: Camera2D
var GameplayLayer: Node2D
