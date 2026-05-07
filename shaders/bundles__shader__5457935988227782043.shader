//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Scene View/Metals" {
Properties {

_Metallic ("Metallic", Range(0, 1)) = 0.0

_MetallicGlossMap ("Metallic", 2D) = "white" { }

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
  GpuProgramID 10615
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 77622
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 185604
}
}
}