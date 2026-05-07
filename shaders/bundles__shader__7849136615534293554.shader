//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Gryphon/UIRimlight" {
Properties {

_MainTex ("Texture", 2D) = "white" { }

_EmissTex ("Emissive Texture", 2D) = "black" { }

_EmissColor ("Emissive Color", Color) = (1,1,1,1)

_EmissIntensity ("Emissive Intensity", Range(0, 5)) = 0.0

_LightTex01A ("Light Texture A", 2D) = "white" { }

_LightTex01B ("Light Texture B", 2D) = "black" { }

_LightTex01_Mask ("Light Texture Mask", 2D) = "white" { }

_LightTex01A_Scrollx ("Scroll Speed", Float) = 0.0

_LightTex01A_Scrolly ("Scroll Speed", Float) = 0.0

_LightTex01B_Scrollx ("Scroll Speed", Float) = 0.0

_LightTex01B_Scrolly ("Scroll Speed", Float) = 0.0

_LightTex01_Scroll ("Light Texture Scroll Speed", Vector) = (0,0,0,0)

_LightColor01_A ("LightColor01_A", Color) = (1,1,1,1)

_LightColor01_B ("LightColor01_B", Color) = (1,1,1,1)

_LightColor01_C ("LightColor01_C", Color) = (1,1,1,1)

_LightIntensity01 ("LightIntensity01", Range(0, 3)) = 0.0

_Radius01 ("Radius", Range(-1, 2)) = 0.30000001192092896

_Smooth01 ("Smooth", Range(0, 2)) = 0.0

_LightCenter01 ("LightCenter", Vector) = (0,0,0,0)

_LightChoke01 ("LightChoke", Vector) = (1,1,0,0)

_LightRotation01 ("LightRotation", Float) = 0.0

_LightTex02A ("Light Texture A", 2D) = "white" { }

_LightTex02B ("Light Texture B", 2D) = "black" { }

_LightTex02_Mask ("Light Texture Mask", 2D) = "white" { }

_LightTex02A_Scrollx ("Scroll Speed", Float) = 0.0

_LightTex02A_Scrolly ("Scroll Speed", Float) = 0.0

_LightTex02B_Scrollx ("Scroll Speed", Float) = 0.0

_LightTex02B_Scrolly ("Scroll Speed", Float) = 0.0

_LightTex02_Scroll ("Light Texture Scroll Speed", Vector) = (0,0,0,0)

_LightColor02_A ("LightColor02_A", Color) = (1,1,1,1)

_LightColor02_B ("LightColor02_B", Color) = (1,1,1,1)

_LightColor02_C ("LightColor02_C", Color) = (1,1,1,1)

_LightIntensity02 ("LightIntensity02", Range(0, 3)) = 0.0

_Radius02 ("Radius02", Range(-1, 2)) = 0.30000001192092896

_Smooth02 ("Smooth02", Range(0, 2)) = 0.0

_LightCenter02 ("LightCenter02", Vector) = (0,0,0,0)

_LightChoke02 ("LightChoke02", Vector) = (1,1,0,0)

_LightRotation02 ("LightRotation02", Float) = 0.0

_RimMaskFollow ("RimMaskFollow", Vector) = (0.25,0.25,0,0)

_RimMaskOffset ("RimMaskOffset", Vector) = (0,0,0,0)

_RimMaskChoke ("RimMaskChoke", Vector) = (1,1,0,0)

_LightStartCenter ("LightCenter", Vector) = (0.5,0.5,0,0)

_MaterialDissolve ("Material Dissolve", Range(0, 1)) = 1.0

_DissolveThickness ("Dissolve Thickness", Range(0, 1)) = 0.5

_DissolveTex ("Dissolve", 2D) = "white" { }

_DissolveSpeed ("Dissolve Speed", Vector) = (0,0,0,0)

_DissolveColorMult ("Dissolve Color Mult", Float) = 1.0

_DissolveColorAdd ("Dissolve Color Add", Float) = 0.0

_DissolveAlphaMult ("Dissolve Alpha Mult", Float) = 1.0

_DissolveAlphaAdd ("Dissolve Alpha Add", Float) = 0.0

_DistortTex ("Distort Map", 2D) = "white" { }

_DistortSpeed ("Distort Speed", Vector) = (0,0,0,0)

_DistortValX ("Distort Value", Float) = 0.0

_DistortValY ("Distort Value", Float) = 0.0

_UVRemap ("UV Remap", Vector) = (0,0,1,1)

_testUV ("Test UV", Vector) = (0,0,0,0)

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DissolveWrapU ("Wrap U", Float) = 0.0

[Enum(Use Texture Settings,0, Repeat,1, Clamp,2)] _DissolveWrapV ("Wrap V", Float) = 0.0

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Pass {
  Tags { "QUEUE" = "Transparent" "RenderType" = "Transparent" }
 Cull Off
  GpuProgramID 8282
}
}
CustomEditor "Gryphon.Editor.RimLightShaderGUI"
}