//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/PropVFX" {
Properties {

_BaseColor ("Albedo Color", Color) = (1,1,1,1)

_EmissiveMultiplier ("Emissive Multiplier", Range(0, 10)) = 1.0

_BaseMap ("Albedo Texture", 2D) = "white" { }

_MetallicGlossMap ("Metallic Texture", 2D) = "black" { }

_Smoothness ("Smoothness", Range(0, 1)) = 0.5

_BumpMap ("Normal map", 2D) = "bump" { }

_BumpScale ("Normal Scale", Float) = 1.0

_FresnelColor ("Fresnel Color", Color) = (1,1,1,1)

_FresnelPower ("Fresnel Power", Float) = 0.0

_FresnelScale ("Fresnel Scale", Float) = 0.0

_ScrollTexA ("Scrolling Texture A", 2D) = "white" { }

_ScrollTexB ("Scrolling Texture B", 2D) = "white" { }

_TexAUV ("Texture A UV Set", Range(0, 1)) = 0.0

_TexBUV ("Texture B UV Set", Range(0, 1)) = 0.0

_MaskUV ("Mask UV Set", Range(0, 1)) = 0.0

_ScrollSpeedAx ("Scroll Speed", Float) = 0.0

_ScrollSpeedAy ("Scroll Speed", Float) = 0.0

_ScrollSpeedBx ("Scroll Speed", Float) = 0.0

_ScrollSpeedBy ("Scroll Speed", Float) = 0.0

_ScrollMask ("Scrolling Texture Mask", 2D) = "black" { }

_ScrollTexColor ("Scrolling Texture Color", Color) = (1,1,1,1)

_ScrollTexMultiplier ("Scrolling Texture Multiplier", Float) = 2.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" }
 Pass {
 Name "StandardLit"
  Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" }
  GpuProgramID 36114
}
 Pass {
 Name "ShadowCaster"
  Tags { "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" }
 Cull Off
  GpuProgramID 71796
}
 Pass {
 Name "DepthOnly"
  Tags { "LIGHTMODE" = "DepthOnly" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" }
 Cull Off
  GpuProgramID 154556
}
}
Fall back "Diffuse"
CustomEditor "Gryphon.Editor.PropVFXShaderGUI"
}