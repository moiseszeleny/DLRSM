(* ==================================================================================
   DLRSM PARAMETER DEFINITIONS
   ==================================================================================
   
   This file defines all parameters in the DLRSM model for SARAH and SPheno.
   
   PARAMETER STRUCTURE:
   Each parameter is defined with the following attributes:
   - Description: Human-readable description of the parameter
   - Dependence: Analytical dependence on other parameters (or None)
   - DependenceNum: Numerical value or formula for initialization
   - DependenceSPheno: How SPheno calculates the parameter
   - Real: True for real parameters, False for complex
   - LesHouches: Block and index for Les Houches input/output
   - LaTeX: LaTeX symbol for the parameter
   - OutputName: Name used in output files
   
   PARAMETER CATEGORIES:
   1. STANDARD MODEL INPUTS: aEWinv, AlphaS, Gf, e, g2, g3, gBL
   2. SCALAR POTENTIAL: lam1-lam6, rho1-rho2, alp1-alp3, mu12, mu22
   3. YUKAWA COUPLINGS: Y, Yt, YQ1, YQ2, YL, YR, Mux
   4. VEVs: k1, k2, vL, vR
   5. MIXING MATRICES: ZH, ZZ, ZW, UC, UP, Vd, Ud, Vu, Uu, Ve, Ue, ZM
   6. DERIVED QUANTITIES: ThetaW, PhiW, PMNS
   
   EXTENDING PARAMETERS:
   - To add new coupling: Copy existing parameter definition and modify
   - To add to input: Set appropriate LesHouches block (e.g., LRINPUT)
   - For complex parameters: Set Real -> False
   - For matrices: Set Form -> Symmetric or Form -> Hermitian as appropriate
   ================================================================================== *)

ParameterDefinitions = { 
(*Paramerer definitions in the model DLRSM*)

(* ==================================================================================
   STANDARD MODEL INPUT PARAMETERS
   ================================================================================== *)

{aEWinv,{ 
     Description -> "inverse weak coupling constant at mZ", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     Value -> 137.035999679, 
     LesHouches -> {SMINPUTS, 1}, 
     LaTeX -> "\\alpha^{-1}", 
     OutputName -> aEWinv}}, 

(* ==================================================================================
   PORTAL COUPLINGS (α1, α2, α3):
   - Connect bidoublet Φ with triplets χ_L, χ_R
   - α1: Tr[Φ†Φ] portal to triplets
   - α2: χ†ΦΦ†χ interactions
   - α3: L-R mixing terms
   - Input via LRINPUT block indices 14, 16, 20
   
   EXTENSION: To add singlet portal, define α_S coupling connecting to new scalar S
   ================================================================================== *)

{alp1,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 14}, 
     LaTeX -> "\\alpha_1", 
     OutputName -> ALP1}}, 

{alp2,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 16}, 
     LaTeX -> "\\alpha_2", 
     OutputName -> ALP2}}, 

{alp3,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 20}, 
     LaTeX -> "\\alpha_3", 
     OutputName -> ALP3}}, 

{AlphaS,{ 
     Description -> "Alpha Strong", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     Value -> 0.119, 
     LesHouches -> {SMINPUTS, 3}, 
     LaTeX -> "\\alpha_S", 
     OutputName -> aS}}, 

{e,{ 
     Description -> "electric charge", 
     Dependence -> None, 
     DependenceNum -> 2*Sqrt[aEWinv^(-1)]*Sqrt[Pi], 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LaTeX -> "e", 
     OutputName -> el}}, 

{g2,{ 
     Description -> "Left-Coupling", 
     Dependence -> None, 
     DependenceNum -> e*Csc[ThetaW], 
     DependenceOptional -> e*Csc[ThetaW], 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {gauge, 2}, 
     LaTeX -> "g_2", 
     OutputName -> g2}}, 

{g3,{ 
     Description -> "Strong-Coupling", 
     Dependence -> None, 
     DependenceNum -> 2*Sqrt[AlphaS]*Sqrt[Pi], 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {gauge, 3}, 
     LaTeX -> "g_3", 
     OutputName -> g3}}, 

{gBL,{ 
     Description -> "B-L-Coupling", 
     Dependence -> None, 
     DependenceNum -> e/Sqrt[Cos[2 ThetaW]], 
     DependenceOptional -> e/Sqrt[Cos[2 ThetaW]], 
     DependenceSPheno -> None, 
     GUTnormalization -> Sqrt[3/2], 
     Real -> True, 
     LesHouches -> {gauge, 4}, 
     LaTeX -> "g_{B}", 
     OutputName -> gBL}}, 

{Gf,{ 
     Description -> "Fermi's constant", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     Value -> 0.0000116639, 
     LesHouches -> {SMINPUTS, 2}, 
     LaTeX -> "G_f", 
     OutputName -> Gf}}, 

(*{gR,{ 
     Description -> "LeftR-Coupling", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {GAUGE, 5}, 
     LaTeX -> "g_R", 
     OutputName -> gR}}, *)

(* ==================================================================================
   SCALAR POTENTIAL PARAMETERS (λ, ρ, α couplings)
   ==================================================================================
   
   BIDOUBLET COUPLINGS (λ1-λ6):
   - Control Φ self-interactions and mixing
   - λ1, λ2: Standard quartic terms affecting Higgs mass
   - λ3, λ4: P and CP violating couplings
   - λ5, λ6: Additional quartic interactions
   - Input via LRINPUT block indices 1-7
   
   EXTENSION: To add new bidoublet coupling λ7, copy structure and use LRINPUT index 21+
   ================================================================================== *)

{lam1,{ 
     Description -> "SM Higgs Selfcouplings", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 1}, 
     LaTeX -> "\\lambda_1", 
     OutputName -> LAM1}}, 

{lam2,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 2}, 
     LaTeX -> "\\lambda_2", 
     OutputName -> LAM2}}, 

{lam3,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 4}, 
     LaTeX -> "\\lambda_3", 
     OutputName -> LAM3}}, 

{lam4,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 5}, 
     LaTeX -> "\\lambda_4", 
     OutputName -> LAM4}}, 

{lam5,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 6}, 
     LaTeX -> "\\lambda_5", 
     OutputName -> LAM5}}, 

{lam6,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 7}, 
     LaTeX -> "\\lambda_6", 
     OutputName -> LAM6}}, 

(* ==================================================================================
   MASS PARAMETERS (μ²):
   - mu12: Bidoublet mass parameter (typically μ₁² < 0 for EWSB)
   - mu22: Triplet mass parameter (controls vR scale)
   - Solved from tadpole equations: ParametersToSolveTadpoles = {mu12, mu22}
   - Input via LRINPUT block indices 100, 98
   
   EXTENSION: For new scalar S, add mu_S2 parameter with appropriate LesHouches index
   ================================================================================== *)

{mu12,{ 
     Description -> "SM Mu Parameter", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 100}, 
     LaTeX -> "\\mu_{1}^2", 
     OutputName -> MU12}}, 

{mu22,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 98}, 
     LaTeX -> "\\mu_{2}^2", 
     OutputName -> MU22}},   
     
{PhiW,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> ArcCos[Sqrt[Abs[ZW[1, 1]]^2 + Abs[ZW[1, 2]]^2]], 
     Real -> True, 
     LesHouches -> PhiW, 
     LaTeX -> "\\phi_W", 
     OutputName -> PhiW}}, 

{PMNS,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UVMIX, 
     LaTeX -> "U^V", 
     OutputName -> UV}}, 

(* ==================================================================================
   TRIPLET COUPLINGS (ρ1, ρ2):
   - Control χ_L and χ_R self-interactions
   - ρ1: Diagonal terms (χ†χ)²
   - ρ2: Mixed L-R interaction χ_L†χ_L χ_R†χ_R
   - Input via LRINPUT block indices 8-9
   
   EXTENSION: For doubly-charged scalar coupling, add ρ3 with LRINPUT index 22+
   ================================================================================== *)

{rho1,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 8}, 
     LaTeX -> "\\rho_1", 
     OutputName -> RHO1}}, 

{rho2,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {LRINPUT, 9}, 
     LaTeX -> "\\rho_2", 
     OutputName -> RHO2}},  

{ThetaW,{ 
     Description -> "Weinberg-Angle", 
     Dependence -> None, 
     DependenceNum -> None, (*ArcCos[(Sqrt[g2^2 + gBL^2])/Sqrt[g2^2 + 2*gBL^2]],*)
     DependenceOptional -> None, 
     DependenceSPheno -> ArcSin[Abs[ZZ[1, 1]]],
     Real -> True, 
     LesHouches -> ThetaW, 
     LaTeX -> "\\Theta_W", 
     OutputName -> TW}}, 

{UC,{ Description -> "Charged-Mixing-Matrix",
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> CHMIX, 
     LaTeX -> "Z^+", 
     OutputName -> UC}}, 

(*{UCC,{ 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> CHCHMIX, 
     LaTeX -> "Z^{++}", 
     OutputName -> UCC}},*) 

{Ud,{ 
     Description -> "Right-Down-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UDRMIX, 
     LaTeX -> "U^d_R", 
     OutputName -> ZDR}}, 

{Ue,{ 
     Description -> "Right-Lepton-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UERMIX, 
     LaTeX -> "U^e_R", 
     OutputName -> ZER}}, 

{UP,{ Description -> "Pseudo-Scalar-Mixing-Matrix",
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> AMIX, 
     LaTeX -> "Z^{Ah}", 
     OutputName -> UP}}, 

{Uu,{ 
     Description -> "Right-Up-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UURMIX, 
     LaTeX -> "U^u_R", 
     OutputName -> ZUR}}, 

{v,{ 
     Description -> "EW-VEV", 
     Dependence -> None, 
     DependenceNum -> 2*Sqrt[Mass[VWLm]^2/g2^2], 
     DependenceOptional -> None, 
     DependenceSPheno -> Sqrt[k1^2 + k2^2 + 2 vL^2], 
     Real -> True, 
     LesHouches -> {HMIX, 3}, 
     LaTeX -> "v", 
     OutputName -> v}}, 

(* ==================================================================================
   VACUUM EXPECTATION VALUES (VEVs)
   ==================================================================================
   
   - k1: Bidoublet VEV <H0> (electroweak scale, ~246 GeV when k2=vL=0)
   - k2: Bidoublet VEV <H'0> (typically zero or small)
   - vL: Left triplet VEV <χ_L0> (zero or ~eV scale for Type-II seesaw)
   - vR: Right triplet VEV <χ_R0> (LR symmetry breaking scale, TeV or higher)
   
   Hierarchy: vR >> k1 >> vL (or vL = 0)
   
   The total SM VEV v is related to k1, k2, vL by:
   v² ≈ k1² + k2² + 2vL² ≈ (246 GeV)²
   
   EXTENSION NOTES:
   - For multiple bidoublets: Add k3, k4, etc.
   - For gauge singlet: Add v_S with appropriate LesHouches block
   - VEVs can be input directly or derived from other parameters
   ================================================================================== *)

{k1,{ 
     Description -> "Down-VEV", 
     Dependence -> None, 
     DependenceNum -> None, (*v*Cos[\[Beta]], *)
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {HMIX, 102}, 
     LaTeX -> "k_1", 
     OutputName -> k1}}, 

{k2,{ 
     Description -> "Up-VEV", 
     Dependence -> None, 
     DependenceNum -> None, (*v*Sin[\[Beta]], *)
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {HMIX, 103}, 
     LaTeX -> "k_2", 
     OutputName -> k2}}, 

{Vd,{ 
     Description -> "Left-Down-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UDLMIX, 
     LaTeX -> "U^d_L", 
     OutputName -> ZDL}}, 

{Ve,{ 
     Description -> "Left-Lepton-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UELMIX, 
     LaTeX -> "U^e_L", 
     OutputName -> ZEL}}, 

{vL,{ 
     Dependence -> None, 
     DependenceNum -> 2001, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {VEV, 3}, 
     LaTeX -> "v_L", 
     OutputName -> vL}}, 

{vR,{ 
     Dependence -> None, 
     DependenceNum -> 2000, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> {VEV, 4}, 
     LaTeX -> "v_R", 
     OutputName -> vR}}, 

{Vu,{ 
     Description -> "Left-Up-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> UULMIX, 
     LaTeX -> "U^u_L", 
     OutputName -> ZUL}}, 

(* ==================================================================================
   YUKAWA COUPLING MATRICES
   ==================================================================================
   
   LEPTON SECTOR:
   - Y: Φ L̄_L L_R coupling (charged lepton masses)
   - Yt: Φ† L̄_L L_R coupling (additional lepton term)
   - YL: χ_L-lepton-sterile coupling (Type-I seesaw, left)
   - YR: χ_R-lepton-sterile coupling (Type-I seesaw, right, dominant for ν_R mass)
   
   QUARK SECTOR:
   - YQ1: Q̄_L Φ Q_R coupling (up-type quark masses)
   - YQ2: Q̄_L Φ† Q_R coupling (down-type quark masses)
   
   STERILE SECTOR:
   - Mux: Majorana mass matrix for sterile fermions s_1 (3×3 symmetric matrix)
   
   All Yukawa matrices are 3×3 (generation space) and can be complex.
   Form -> Symmetric means the matrix is symmetric in generation space.
   
   EXTENSION NOTES:
   - To add Dirac neutrino Yukawas: Define Y_nu with LesHouches -> YNU
   - To add fourth generation: Extend matrices to 4×4
   - To add vector-like fermion couplings: Define new Yukawa matrices
   - For flavor physics: Specify detailed off-diagonal structures
   ================================================================================== *)

{Mux,{ 
     Description -> "Si-Sj mixing matrix", 
     Form -> Symmetric,
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> MuxMIX, 
     LaTeX -> "\\mu_{X}", 
     OutputName -> Mux}}, 

{YL,{ 
     Description -> "chiL-lLs", 
     Form -> Symmetric,
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YL, 
     LaTeX -> "Y_{L}", 
     OutputName -> YL}}, 

{YR,{ 
     Description -> "chiR-lRs", 
     Dependence -> None, 
     Form -> Symmetric,
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YR, 
     LaTeX -> "Y_{R}", 
     OutputName -> YR}},

{Y,{ 
     Description -> "Phi-lLs", 
     Form -> Symmetric,
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> Y, 
     LaTeX -> "Y", 
     OutputName -> Y}}, 

{Yt,{ 
     Description -> "Phit-lRs", 
     Dependence -> None, 
     Form -> Symmetric,
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> Yt, 
     LaTeX -> "\\tilde{Y}", 
     OutputName -> Yt}},

{YL1,{ 
     Description -> "Lepton-Doublet Yukawa One", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YL1, 
     LaTeX -> "Y_{L1}", 
     OutputName -> YL1}}, 

{YL2,{ 
     Description -> "Lepton-Doublet Yukawa Two", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YL2, 
     LaTeX -> "Y_{L2}", 
     OutputName -> YL2}}, 

{YQ1,{ 
     Description -> "Quark-Doublet Yukawa One", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YQ1, 
     LaTeX -> "Y_{Q1}", 
     OutputName -> YQ1}}, 

{YQ2,{ 
     Description -> "Quark-Doublet Yukawa Two", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False, 
     LesHouches -> YQ2, 
     LaTeX -> "Y_{Q2}", 
     OutputName -> YQ2}}, 

(* ==================================================================================
   MIXING MATRICES
   ==================================================================================
   
   SCALAR MIXING:
   - ZH: Neutral CP-even scalar mixing matrix (4×4: phiH20, phiL0, phiH10, phiR0 → hh)
   - UP: Pseudoscalar mixing matrix (4×4: sigmaH20, sigmaL0, sigmaH10, sigmaR0 → Ah)
   - UC: Charged scalar mixing matrix (4×4: Hm, χ̄_L+, H̄+, χ̄_R+ → Hpm)
   
   GAUGE MIXING:
   - ZZ: Neutral gauge boson mixing (3×3: VWL³, VWR³, VB → VP, VZ, VZR)
   - ZW: Charged gauge boson mixing (4×4: VWL¹'², VWR¹'² → VWLm, VWRm)
   - ThetaW: Weinberg angle (mixing angle in neutral sector)
   - PhiW: W boson mixing angle (L-R mixing)
   
   FERMION MIXING:
   - Vd, Ud: Left/Right down quark mixing matrices (related to CKM)
   - Vu, Uu: Left/Right up quark mixing matrices (related to CKM)
   - Ve, Ue: Left/Right charged lepton mixing matrices
   - ZM: Neutrino mixing matrix (9×9: νL, ν̄R, S1 → Fv, includes PMNS and heavy states)
   - PMNS: Pontecorvo-Maki-Nakagawa-Sakata matrix (leptonic mixing, from ZM)
   
   Mixing matrices are calculated by SARAH from mass matrices.
   Real -> True means orthogonal matrix, Real -> False means unitary matrix.
   
   EXTENSION NOTES:
   - For extra scalars: Extend ZH, UP, UC to larger dimensions
   - For extra gauge bosons: Extend ZZ, ZW accordingly
   - For extra fermion generations/states: Extend fermion mixing matrices
   ================================================================================== *)

{ZH,{ 
     Description -> "Scalar-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> SCALARMIX, 
     LaTeX -> "Z^H", 
     OutputName -> ZH}}, 

{ZM, {
     Description -> "Neutrinio-Mixing-Matrix", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> False,
     LesHouches -> ZMMIX,
     LaTeX -> "Z^{\\nu}",
     OutputName -> ZM}},

{ZW,{
     Description -> "W Mixing Matrix",
     Dependence -> {
          {Cos[PhiW]/Sqrt[2], Cos[PhiW]/Sqrt[2], -(Sin[PhiW]/Sqrt[2]), -(Sin[PhiW]/Sqrt[2])},
          {((-I)*Cos[PhiW])/Sqrt[2], (I*Cos[PhiW])/Sqrt[2], (I*Sin[PhiW])/Sqrt[2], ((-I)*Sin[PhiW])/Sqrt[2]}, 
          {Sin[PhiW]/Sqrt[2], Sin[PhiW]/Sqrt[2], Cos[PhiW]/Sqrt[2], Cos[PhiW]/Sqrt[2]}, 
          {((-I)*Sin[PhiW])/Sqrt[2], (I*Sin[PhiW])/Sqrt[2], ((-I)*Cos[PhiW])/Sqrt[2], (I*Cos[PhiW])/Sqrt[2]}
          },
     DependenceNum -> None,
     DependenceOptional -> None,
     DependenceSPheno -> None,
     Real -> False,
     LesHouches -> ZWMIX,
     LaTeX -> "Z^{W}",
     OutputName -> ZW}},

{ZZ,{ 
     Description -> "Photon-Z-Z' Mixing Matrix", 
     Dependence -> {
          {Sin[ThetaW], -Cos[ThetaW], 0},
          {Sin[ThetaW], Sin[ThetaW]*Tan[ThetaW], -Sqrt[Cos[2*ThetaW]]/Cos[ThetaW]},
          {Sqrt[Cos[2*ThetaW]], Sqrt[Cos[2*ThetaW]]*Tan[ThetaW], Tan[ThetaW]}
     },
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> None, 
     Real -> True, 
     LesHouches -> ZZMIX, 
     LaTeX -> "Z^Z", 
     OutputName -> ZZ}}, 

     (*
(*{\[Beta],{ 
     Description -> "Pseudo Scalar mixing angle", 
     Dependence -> None, 
     DependenceNum -> None, 
     DependenceOptional -> None, 
     DependenceSPheno -> ArcSin[Abs[UC[2, 1]]], 
     Real -> True, 
     LesHouches -> {HMIX, 10}, 
     LaTeX -> "\\beta", 
     OutputName -> betaH}}, *)
*)


(*  ----------- Additional parameters in the model ---------- *) 

{Mass[VWLm],{
     Dependence -> None,
     DependenceNum -> None,
     DependenceOptional -> None,
     DependenceSPheno -> None,
     Real -> False,
     LesHouches -> {LRSM, 2},
     LaTeX -> "M_{VWLm}",
     OutputName -> Mvwlm}}
} 
