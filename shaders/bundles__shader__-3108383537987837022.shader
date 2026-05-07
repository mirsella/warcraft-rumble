//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/VignetteProcedural" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_InnerColor ("Inner Color", Color) = (0,0,0,0)

_OuterColor ("Outer Color", Color) = (0,0,0,0.7)

_TransitionSize ("Transition Size", Float) = 32.0

_OffsetU ("U Offset", Float) = 0.0

_OffsetV ("V Offset", Float) = 0.0

_ScaleU ("U Scale", Float) = 1.0

_ScaleV ("V Scale", Float) = 1.0

_Radius ("Radius", Range(0, 1000)) = 100.0

_VignetteAspect ("Horizontal Stretch", Range(0, 10)) = 1.0

_VignetteAspectVertical ("Vertical Stretch", Range(0, 10)) = 1.0

_AspectScaleU ("Aspect Scale U", Float) = 1.0

_AspectScaleV ("Aspect Scale V", Float) = 1.0

_AspectOffsetU ("Aspect Offset U", Float) = 0.0

_AspectOffsetV ("Aspect Offset V", Float) = 0.0

[Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0.0

}
SubShader {
 Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
 Name "Default"
  Tags { "CanUseSpriteAtlas" = "true" "IGNOREPROJECTOR" = "true" "PreviewType" = "Plane" "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 ZTest Off
 ZWrite Off
 Cull Off
  GpuProgramID 14559
}
}
}