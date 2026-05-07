//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/DepthMask" {
Properties {

}
SubShader {
 Tags { "QUEUE" = "Geometry-10" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "DepthMask"
  Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Geometry-10" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 45158
}
}
}