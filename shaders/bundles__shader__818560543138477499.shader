//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Shapes/Arc" {
Properties {

_Arc ("Arc", Range(0, 360)) = 360.0

_InnerRatio ("Inner Ratio", Range(0, 1)) = 0.0

_InsideColor ("Inside Color", Color) = (1,0,0,0.5)

_OutsideColor ("Outside Color", Color) = (0,0,0,0)

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "StandardUnlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 64911
}
}
}