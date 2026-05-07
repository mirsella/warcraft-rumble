//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Shader Graphs/Decal" {
Properties {

Base_Map ("Base Map", 2D) = "white" { }

Normal_Map ("Normal Map", 2D) = "bump" { }

Normal_Blend ("Normal Blend", Float) = 0.5

_DrawOrder ("Draw Order", Range(-50, 50)) = 0.0

[Enum(Depth Bias, 0, View Bias, 1)] _DecalMeshBiasType ("DecalMesh BiasType", Float) = 0.0

_DecalMeshDepthBias ("DecalMesh DepthBias", Float) = 0.0

_DecalMeshViewBias ("DecalMesh ViewBias", Float) = 0.0

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 Tags { "DisableBatching" = "False" "PreviewType" = "Plane" "RenderPipeline" = "UniversalPipeline" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalDecalSubTarget" }
}
Fall back "Hidden/Shader Graph/FallbackError"
CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}