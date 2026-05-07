//////////////////////////////////////////
//
// NOTE: This is *not* a valid shader file
//
///////////////////////////////////////////
Shader "Hidden/Universal Render Pipeline/Terrain/Lit (Basemap Gen)" {
Properties {

_NumLayersCount ("Total Layer Count", Float) = 1.0

_Control ("AlphaMap", 2D) = "" { }

_Splat0 ("Layer 0 (R)", 2D) = "white" { }

_Splat1 ("Layer 1 (G)", 2D) = "white" { }

_Splat2 ("Layer 2 (B)", 2D) = "white" { }

_Splat3 ("Layer 3 (A)", 2D) = "white" { }

_Mask3 ("Mask 3 (A)", 2D) = "grey" { }

_Mask2 ("Mask 2 (B)", 2D) = "grey" { }

_Mask1 ("Mask 1 (G)", 2D) = "grey" { }

_Mask0 ("Mask 0 (R)", 2D) = "grey" { }

_Metallic0 ("Metallic 0", Range(0, 1)) = 0.0

_Metallic1 ("Metallic 1", Range(0, 1)) = 0.0

_Metallic2 ("Metallic 2", Range(0, 1)) = 0.0

_Metallic3 ("Metallic 3", Range(0, 1)) = 0.0

_Smoothness0 ("Smoothness 0", Range(0, 1)) = 1.0

_Smoothness1 ("Smoothness 1", Range(0, 1)) = 1.0

_Smoothness2 ("Smoothness 2", Range(0, 1)) = 1.0

_Smoothness3 ("Smoothness 3", Range(0, 1)) = 1.0

_DstBlend ("DstBlend", Float) = 0.0

}
SubShader {
 Pass {
  Tags { "Format" = "ARGB32" "Name" = "_MainTex" "Size" = "1" }
 ZTest Always
 ZWrite Off
 Cull Off
  GpuProgramID 65221
}
 Pass {
  Tags { "EmptyColor" = "FF000000" "Format" = "R8" "Name" = "_MetallicTex" "Size" = "1/4" }
 ZTest Always
 ZWrite Off
 Cull Off
  GpuProgramID 113195
}
}
}