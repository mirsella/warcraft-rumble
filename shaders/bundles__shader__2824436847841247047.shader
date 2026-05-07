//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Shader Graphs/Test_UI_Sheen" {
Properties {

Texture2D_81BF8AEF ("Diffuse", 2D) = "white" { }

Texture2D_6620BFFD ("Mask", 2D) = "white" { }

Vector1_9490184C ("Scroll Speed", Range(-5, 5)) = 0.25

Vector1_3439A707 ("Delay", Range(3, 24)) = 3.0

Color_EDD60185 ("Color Shift", Color) = (1,1,1,0)

Vector1_AD641A3 ("Color Mult", Range(0, 2)) = 1.0

Vector1_BC948EB4 ("Rotation", Range(-45, 90)) = 0.0

[ToggleUI] Boolean_A7840BDE ("Horizontal", Float) = 0.0

[ToggleUI] Boolean_B174B125 ("Vertical", Float) = 0.0

Vector1_1F447F7D ("Shine Hardness", Range(-5, 1)) = 0.0

Vector1_141BBD10 ("Shine Size", Range(0.01, 3)) = 1.0

_QueueOffset ("_QueueOffset", Float) = 0.0

_QueueControl ("_QueueControl", Float) = -1.0

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 Tags { "DisableBatching" = "False" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 Pass {
 Name "Universal Forward"
  Tags { "DisableBatching" = "False" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 ZWrite Off
  GpuProgramID 24929
}
 Pass {
 Name "MotionVectors"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "MOTIONVECTORS" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
  GpuProgramID 79375
}
 Pass {
 Name "DepthNormalsOnly"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "DepthNormalsOnly" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
  GpuProgramID 168167
}
 Pass {
 Name "ShadowCaster"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
  GpuProgramID 210627
}
}
Fall back "Hidden/Shader Graph/FallbackError"
CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}