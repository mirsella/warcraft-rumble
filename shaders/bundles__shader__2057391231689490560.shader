//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Shapes/Grid" {
Properties {

_CellColor ("Cell Color", Color) = (0,0,0,1)

_CellSize ("Cell Size", Range(0, 100)) = 1.0

_LineColor ("Line Color", Color) = (1,1,1,1)

_LineIntervalPeriod ("Line Interval Period", Range(0, 100)) = 5.0

_LineIntervalScale ("Line Interval Scale", Range(0, 100)) = 5.0

_LineSize ("Line Size", Range(0, 1)) = 0.05000000074505806

}
SubShader {
 LOD 100
 Tags { "IgnoreProjectors" = "true" "QUEUE" = "Geometry" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
 Pass {
 Name "StandardUnlit"
  LOD 100
  Tags { "IgnoreProjectors" = "true" "QUEUE" = "Geometry" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Opaque" }
  GpuProgramID 21429
}
}
}