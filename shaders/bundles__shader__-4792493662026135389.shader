//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Shapes/Line" {
Properties {

_InsideColor ("Inside Color", Color) = (1,0,0,0.5)

_OutsideColor ("Outside Color", Color) = (0,0,0,0)

_RoundedRadius ("Rounded Radius", Range(0, 0.5)) = 0.007499999832361937

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "StandardUnlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 65517
}
}
}