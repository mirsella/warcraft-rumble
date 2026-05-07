//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/FogPlane" {
Properties {

_FogColor ("Fog Color", Color) = (1,1,1,1)

_LinearFogDepth ("Linear Fog Depth", Float) = 1.0

_ExpFogDensity ("Exponential Fog Density", Range(0, 1)) = 1.0

}
SubShader {
 LOD 100
 Tags { "QUEUE" = "Transparent-200" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Default"
  LOD 100
  Tags { "QUEUE" = "Transparent-200" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 62722
}
}
CustomEditor "Gryphon.Editor.FogPlaneShaderGUI"
}