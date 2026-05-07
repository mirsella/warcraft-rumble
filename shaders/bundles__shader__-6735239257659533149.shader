//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Scene View/Occlusion" {
Properties {

_MetallicGlossMap ("Metallic Texture", 2D) = "black" { }

_OcclusionStrength ("Strength", Range(0, 1)) = 1.0

_OcclusionMap ("Occlusion", 2D) = "white" { }

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
  GpuProgramID 45978
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 68500
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 167767
}
}
}