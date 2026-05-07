//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/DeployAreaBorder" {
Properties {

_BaseMap ("Texture", 2D) = "white" { }

_Color ("Color", Color) = (0,0.3,0.7,0.5)

_RectSize ("Size", Range(0, 0.5)) = 0.4000000059604645

_BorderRoundness ("Border Roundness", Range(0, 1)) = 0.0

_TopLeftCornerRound ("Top Left Corner Round", Float) = 0.0

_TopRightCornerRound ("Top Right Corner Round", Float) = 0.0

_BottomLeftCornerRound ("Bottom Left Corner Round", Float) = 0.0

_BottomRightCornerRound ("Bottom Right Corner Round", Float) = 0.0

_DeployZoneStencilValue ("Deploy Zone Stencil Value", Float) = 2.0

}
SubShader {
 Tags { "QUEUE" = "Geometry+120" "RenderPipeline" = "UniversalPipeline" "RenderType" = "DeployArea" }
 Pass {
 Name "DeployAreaBorder"
  Tags { "LIGHTMODE" = "DeployAreaBorder" "QUEUE" = "Geometry+120" "RenderPipeline" = "UniversalPipeline" "RenderType" = "DeployArea" }
 ZWrite Off
  GpuProgramID 65509
}
}
}