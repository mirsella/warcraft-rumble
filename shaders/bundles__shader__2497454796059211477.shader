//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Scene View/Smoothness" {
Properties {

_MetallicGlossMap ("Metallic Texture", 2D) = "black" { }

_Glossiness ("Smoothness", Range(0, 1)) = 0.5

_GlossMapScale ("Smoothness Scale", Range(0, 1)) = 1.0

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
  GpuProgramID 45652
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 110490
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 188194
}
}
}