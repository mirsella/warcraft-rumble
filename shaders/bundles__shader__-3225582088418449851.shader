//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/ShadowReceivingOnly" {
Properties {

_ShadowColor ("Shadow Color", Color) = (0.35,0.4,0.45,1)

_Dist ("Fade Distance", Range(0, 50)) = 10.0

_Fade ("Fade Intensity", Range(0.2, 5)) = 5.0

[MaterialToggle] _ZWrite ("ZWrite (Floor or No Floor)", Float) = 0.0

}
SubShader {
 Tags { "QUEUE" = "Geometry" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "ForwardLit"
  Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Geometry" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 ZWrite Off
  GpuProgramID 9588
}
}
}