//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/VR/SpatialMapping/Occlusion" {
Properties {

}
SubShader {
 LOD 100
 Tags { "QUEUE" = "Geometry-1" "RenderPipeline" = "UniversalPipeline" }
 Pass {
 Name "Spatial Mapping Occlusion"
  LOD 100
  Tags { "QUEUE" = "Geometry-1" "RenderPipeline" = "UniversalPipeline" }
 Cull Off
  GpuProgramID 4628
}
}
Fall back "Hidden/Universal Render Pipeline/FallbackError"
}