//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Universal Render Pipeline/VR/SpatialMapping/Wireframe" {
Properties {

_WireThickness ("Wire Thickness", Range(0, 800)) = 100.0

}
SubShader {
 LOD 100
 Tags { "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "Spatial Mapping Wireframe"
  LOD 100
  Tags { "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 1658
}
}
Fall back "Hidden/Universal Render Pipeline/FallbackError"
}