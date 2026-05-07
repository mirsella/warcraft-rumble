//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Scene View/Mipmaps Occlusion" {
Properties {

_OcclusionMap ("Occlusion", 2D) = "white" { }

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "AspectModel" }
  GpuProgramID 35475
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 69211
}
}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
 Name "Unlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
  GpuProgramID 157681
}
}
}