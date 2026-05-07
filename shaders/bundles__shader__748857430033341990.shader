//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Water" {
Properties {

_BaseColor ("Tint Color", Color) = (0.5,0.5,0.5,0.5)

_BaseMap ("Main Texture", 2D) = "white" { }

_ScrollSpeedx ("Scroll Speed", Float) = 0.0

_ScrollSpeedy ("Scroll Speed", Float) = 0.0

_WaveSize ("Wave Size", Float) = 1.0

_FlowTex ("Flow Map (RG = flow; A = noise)", 2D) = "black" { }

_FlowSpeed ("Flow Speed", Float) = 1.0

_FlowStrength ("Flow Strength", Float) = 1.0

_UJump ("U Jump per phase", Range(-0.25, 0.25)) = 0.25

_VJump ("V Jump per phase", Range(-0.25, 0.25)) = 0.25

_DepthFadeDistance ("Depth Fade Distance", Float) = 1.0

_ColorKey0 ("Gradient Color Key 0", Color) = (1,1,1,1)

_ColorKey1 ("Gradient Color Key 1", Color) = (1,1,1,1)

_ColorKey2 ("Gradient Color Key 2", Color) = (1,1,1,1)

_ColorKey3 ("Gradient Color Key 3", Color) = (1,1,1,1)

_ColorKey4 ("Gradient Color Key 4", Color) = (1,1,1,1)

_ColorKey5 ("Gradient Color Key 5", Color) = (1,1,1,1)

_ColorKey6 ("Gradient Color Key 6", Color) = (1,1,1,1)

_ColorKey7 ("Gradient Color Key 7", Color) = (1,1,1,1)

_TimeKey0 ("Gradient Time Key 0", Float) = 0.0

_TimeKey1 ("Gradient Time Key 1", Float) = 0.0

_TimeKey2 ("Gradient Time Key 2", Float) = 0.0

_TimeKey3 ("Gradient Time Key 3", Float) = 0.0

_TimeKey4 ("Gradient Time Key 4", Float) = 0.0

_TimeKey5 ("Gradient Time Key 5", Float) = 0.0

_TimeKey6 ("Gradient Time Key 6", Float) = 0.0

_TimeKey7 ("Gradient Time Key 7", Float) = 0.0

_NormalTex ("Normal Map", 2D) = "black" { }

_Specularity ("Specularity Spread", Float) = 1.0

_SpecIntensity ("Specularity Multiplier", Float) = 1.0

_SpecColor ("Specularity Color", Color) = (1,1,1,1)

_FoamSize1 ("Foam Size", Float) = 1.0

_FoamTex1 ("Foam Texture", 2D) = "white" { }

_FoamColor1 ("Foam Tint", Color) = (1,1,1,1)

_FoamErosion1 ("Foam Alpha Erosion", Range(0, 1)) = 0.0

_FoamSize2 ("Foam Size", Float) = 1.0

_FoamColor2 ("Foam Color", Color) = (1,1,1,1)

_HighlightAngle ("Highlight Angle", Vector) = (0,1,0,0)

_ShineThreshold ("Shine", Range(0, 1)) = 0.5

_HighlightColor ("Highlight Color", Color) = (0.1,0.25,0.35,0)

_MainTex ("BaseMap", 2D) = "white" { }

_TintColor ("Tint Color", Color) = (0.5,0.5,0.5,0.5)

_WaterStencilValue ("Water V1 Stencil Value", Float) = 1.0

}
SubShader {
 LOD 200
 Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 Pass {
  LOD 200
  Tags { "FORCENOSHADOWCASTING" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" }
 ZWrite Off
  GpuProgramID 21257
}
}
CustomEditor "Gryphon.Editor.WaterGUI"
}