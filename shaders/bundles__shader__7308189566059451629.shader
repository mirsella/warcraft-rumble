//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Shapes/Trajectory" {
Properties {

_InsideColor ("Inside Color", Color) = (1,0,0,0.5)

_OutsideColor ("Outside Color", Color) = (0,0,0,0)

_ParabolicScale ("Parabolic Scale", Range(0.01, 1)) = 0.25

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "StandardUnlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 61448
}
}
}