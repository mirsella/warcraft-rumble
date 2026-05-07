//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Shader Graphs/VFXSpriteUnlit" {
Properties {

_Texture2D ("Texture2D", 2D) = "white" { }

unity_Lightmaps ("unity_Lightmaps", 2DArray) = "" { }

unity_LightmapsInd ("unity_LightmapsInd", 2DArray) = "" { }

unity_ShadowMasks ("unity_ShadowMasks", 2DArray) = "" { }

}
SubShader {
 Tags { "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 Pass {
 Name "Sprite Unlit"
  Tags { "LIGHTMODE" = "Universal2D" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 ZWrite Off
 Cull Off
  GpuProgramID 23297
}
 Pass {
 Name "Sprite Unlit"
  Tags { "LIGHTMODE" = "UniversalForward" "QUEUE" = "Transparent" "RenderPipeline" = "UniversalPipeline" "RenderType" = "Transparent" "ShaderGraphShader" = "true" "ShaderGraphTargetId" = "UniversalSpriteUnlitSubTarget" "UniversalMaterialType" = "Unlit" }
 ZWrite Off
 Cull Off
  GpuProgramID 238459
}
}
Fall back "Hidden/Shader Graph/FallbackError"
CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}