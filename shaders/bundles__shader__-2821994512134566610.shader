//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/Effects UI" {
Properties {

_BaseMap ("Primary Texture", 2D) = "white" { }

_ColorMask ("Color Mask", Float) = 15.0

_Stencil ("Stencil ID", Float) = 0.0

_StencilComp ("Stencil Comparison", Float) = 8.0

_StencilOp ("Stencil Operation", Float) = 0.0

_StencilWriteMask ("Stencil Write Mask", Float) = 255.0

_StencilReadMask ("Stencil Read Mask", Float) = 255.0

_SecTex ("Secondary Texture", 2D) = "white" { }

_ColorBlendMode ("Tint Blend Mode", Float) = 0.0

_SceneBlendMode ("Scene Blend Mode", Float) = 0.0

_SrcBlend ("Src Blend", Float) = 1.0

_DestBlend ("Dest Blend", Float) = 0.0

_AlphaErosion ("Alpha Erosion", Float) = 0.0

_ScrollSpeedAx ("Scroll Speed", Float) = 0.0

_ScrollSpeedAy ("Scroll Speed", Float) = 0.0

_ScrollSpeedBx ("Scroll Speed", Float) = 0.0

_ScrollSpeedBy ("Scroll Speed", Float) = 0.0

_MainTex ("BaseMap", 2D) = "white" { }

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 4518
}
}
CustomEditor "Gryphon.Editor.EffectsUIShaderGUI"
}