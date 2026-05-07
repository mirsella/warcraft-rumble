//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Scene View/Albedo" {
Properties {

_BaseColor ("Color", Color) = (0.5,0.5,0.5,1)

_BaseMap ("Texture", 2D) = "white" { }

_Color ("Base Color", Color) = (0.5,0.5,0.5,1)

_MainTex ("BaseMap", 2D) = "white" { }

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
  GpuProgramID 5004
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 124974
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 133427
}
}
}