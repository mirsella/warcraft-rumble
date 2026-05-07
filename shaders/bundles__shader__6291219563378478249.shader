//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/DeployZone" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_BaseMap ("Texture", 2D) = "white" { }

_Color ("Color", Color) = (0,0.57,1,1)

_ColorInner ("InnerColor", Color) = (0,0.3,0.7,0.5)

_ColorShadow ("ShadowColor", Color) = (0,0.2,0.2,1)

_RectSize ("Size", Range(0, 0.5)) = 0.44200000166893005

_BorderRoundness ("Border Roundness", Range(0, 1)) = 0.057999998331069946

_BorderRoundnessInner ("Border Roundness Inner", Range(0, 1)) = 0.039000000804662704

_ShadowOffset ("Shadow Offset", Range(0, 5)) = 0.30000001192092896

_WorldScale ("World Space Size of Border", Range(0, 5)) = 1.0

_TopLeftCornerRound ("Top Left Corner Round", Float) = 0.0

_TopRightCornerRound ("Top Right Corner Round", Float) = 0.0

_BottomLeftCornerRound ("Bottom Left Corner Round", Float) = 0.0

_BottomRightCornerRound ("Bottom Right Corner Round", Float) = 0.0

_DeployZoneStencilValue ("Deploy Zone Stencil Value", Float) = 2.0

}
SubShader {
 Tags { "FORCENOSHADOWCASTING" = "true" "QUEUE" = "Transparent+120" "RenderPipeline" = "UniversalPipeline" "RenderType" = "DeployArea" }
 Pass {
 Name "DeployArea"
  Tags { "FORCENOSHADOWCASTING" = "true" "QUEUE" = "Transparent+120" "RenderPipeline" = "UniversalPipeline" "RenderType" = "DeployArea" }
 ZWrite Off
  GpuProgramID 21205
}
}
}