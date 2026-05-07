//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Gradient" {
Properties {

_MainTex ("Albedo Texture", 2D) = "white" { }

_ColorKey0 ("Gradient Color Key 0", Color) = (0,0,0,1)

_ColorKey1 ("Gradient Color Key 1", Color) = (1,0,0,1)

_ColorKey2 ("Gradient Color Key 2", Color) = (1,0,0,1)

_ColorKey3 ("Gradient Color Key 3", Color) = (1,0,0,1)

_ColorKey4 ("Gradient Color Key 4", Color) = (1,0,0,1)

_ColorKey5 ("Gradient Color Key 5", Color) = (1,0,0,1)

_ColorKey6 ("Gradient Color Key 6", Color) = (1,0,0,1)

_ColorKey7 ("Gradient Color Key 7", Color) = (1,0,0,1)

_TimeKey0 ("Gradient Time Key 0", Float) = 0.0

_TimeKey1 ("Gradient Time Key 1", Float) = 1.0

_TimeKey2 ("Gradient Time Key 2", Float) = 1.0

_TimeKey3 ("Gradient Time Key 3", Float) = 1.0

_TimeKey4 ("Gradient Time Key 4", Float) = 1.0

_TimeKey5 ("Gradient Time Key 5", Float) = 1.0

_TimeKey6 ("Gradient Time Key 6", Float) = 1.0

_TimeKey7 ("Gradient Time Key 7", Float) = 1.0

}
SubShader {
 Tags { "PreviewType" = "Plane" }
 Pass {
  Tags { "PreviewType" = "Plane" }
  GpuProgramID 25138
}
}
}