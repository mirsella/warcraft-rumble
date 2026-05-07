//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "TextMeshPro/SRP/TMP_SDF-URP Unlit" {
Properties {

_FaceColor ("Face Color", Color) = (1,1,1,1)

_IsoPerimeter ("Outline Width", Vector) = (0,0,0,0)

_OutlineColor1 ("Outline Color 1", Color) = (0,1,1,1)

_OutlineColor2 ("Outline Color 2", Color) = (0.00943398,0.0253452,1,1)

_OutlineColor3 ("Outline Color 3", Color) = (0,0,0,1)

_OutlineOffset1 ("Outline Offset 1", Vector) = (0,0,0,0)

_OutlineOffset2 ("Outline Offset 2", Vector) = (0,0,0,0)

_OutlineOffset3 ("Outline Offset 3", Vector) = (0,0,0,0)

[ToggleUI] _OutlineMode ("OutlineMode", Float) = 0.0

_Softness ("Softness", Vector) = (0,0,0,0)

_FaceTex ("Face Texture", 2D) = "white" { }

_FaceUVSpeed ("_FaceUVSpeed", Vector) = (0,0,0,0)

_FaceTex_ST ("_FaceTex_ST", Vector) = (1,1,0,0)

_OutlineTex ("Outline Texture", 2D) = "white" { }

_OutlineTex_ST ("_OutlineTex_ST", Vector) = (1,1,0,0)

_OutlineUVSpeed ("_OutlineUVSpeed", Vector) = (0,0,0,0)

_UnderlayColor ("_UnderlayColor", Color) = (0,0,0,1)

_UnderlayOffset ("Underlay Offset", Vector) = (0,0,0,0)

_UnderlayDilate ("Underlay Dilate", Float) = 0.0

_UnderlaySoftness ("_UnderlaySoftness", Float) = 0.0

[ToggleUI] _BevelType ("Bevel Type", Float) = 0.0

_BevelAmount ("Bevel Amount", Range(0, 1)) = 0.0

_BevelOffset ("Bevel Offset", Range(-0.5, 0.5)) = 0.0

_BevelWidth ("Bevel Width", Range(0, 0.5)) = 0.0

_BevelRoundness ("Bevel Roundness", Range(0, 1)) = 0.0

_BevelClamp ("Bevel Clamp", Range(0, 1)) = 0.0

_SpecularColor ("Light Color", Color) = (1,1,1,1)

_LightAngle ("Light Angle", Range(0, 6.28)) = 0.0

_SpecularPower ("Specular Power", Range(0, 4)) = 0.0

_Reflectivity ("Reflectivity Power", Range(5, 15)) = 5.0

_Diffuse ("Diffuse Shadow", Range(0, 1)) = 0.30000001192092896

_Ambient ("Ambient Shadow", Range(0, 1)) = 0.30000001192092896

_MainTex ("_MainTex", 2D) = "white" { }

_GradientScale ("_GradientScale", Float) = 10.0

_ScaleRatioA ("_ScaleRatioA", Float) = 0.0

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
 Cull Off
  GpuProgramID 19568
}
 Pass {
 Name "MotionVectors"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "MOTIONVECTORS" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 Cull Off
  GpuProgramID 68716
}
 Pass {
 Name "DepthNormalsOnly"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "DepthNormalsOnly" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 Cull Off
  GpuProgramID 169162
}
 Pass {
 Name "ShadowCaster"
  Tags { "DisableBatching" = "False" "LIGHTMODE" = "SHADOWCASTER" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 Cull Off
  GpuProgramID 218568
}
}
Fall back "Hidden/Shader Graph/FallbackError"
CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}