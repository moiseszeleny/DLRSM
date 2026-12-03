(* ::Package:: *)

(* ================================================================================
   DLRSM - Doublet Left-Right Symmetric Model Implementation for SARAH
   ================================================================================
   
   This is a SARAH model file implementing the Doublet Left-Right Symmetric Model
   with Manifest Left-Right Symmetry (MLRS) where g_L = g_R.
   
   MODEL STRUCTURE:
   ----------------
   - Gauge Group: SU(2)_L × SU(2)_R × U(1)_(B-L) × SU(3)_C
   - Fermion Fields: Left/Right quarks (QLbar, QR), leptons (LLbar, LR), sterile (s1)
   - Scalar Fields: Bidoublet (Phi), Right/Left triplets (chiR, chiL)
   - Symmetry Breaking: Two-step: vR (right scale) → k1 (electroweak scale)
   
   EXTENDING THIS MODEL:
   ---------------------
   1. To add new gauge groups: Add entries to Gauge[[n]] with appropriate parameters
   2. To add new fermions: Add entries to FermionFields[[n]] with quantum numbers
   3. To add new scalars: Add entries to ScalarFields[[n]] with quantum numbers
   4. To modify potential: Edit LagNoHC (scalar potential) and LagHC (Yukawa terms)
   5. To change symmetry breaking: Modify DEFINITION[EWSB][VEVs] section
   6. To adjust mass eigenstates: Edit DEFINITION[EWSB][MatterSector] mixing definitions
   
   For detailed documentation, see README.md and SARAH manual.
   ================================================================================ *)

Off[General::spell]

Model`Name = "DLRSM";
Model`NameLaTeX ="Doublet Left-Right Symmetric Model";
Model`Authors = "M. Zeleny R. Gaitán Lozano, R. Martinez";
Model`Date = "2025-5-20";




(*-------------------------------------------*)
(*   Particle Content*)
(*-------------------------------------------*)

(* ==================================================================================
   GAUGE GROUPS DEFINITION
   ==================================================================================
   
   Format: Gauge[[n]] = {Symbol, Group, Index, Coupling, Abelian?}
   
   Each gauge group is defined by:
   - Symbol: Internal symbol for the gauge field (B, WL, WR, G)
   - Group: Gauge group type (U[1], SU[2], SU[3])
   - Index: LaTeX subscript identifier (bminl, left, right, color)
   - Coupling: Coupling constant name (gBL, g2, g3)
   - Abelian?: True for U(1) groups, False otherwise
   
   EXTENSION NOTES:
   - To add a new gauge group (e.g., U(1)_X), add: Gauge[[5]]={X, U[1], x, gX, True}
   - Remember to update fermion/scalar quantum numbers accordingly
   - For non-Abelian groups, set last parameter to False
   ================================================================================== *)

Gauge[[1]]={B,   U[1], bminl,       gBL,False};  (* U(1)_(B-L): Baryon minus Lepton number *)
Gauge[[2]]={WL, SU[2], left,        g2,True};    (* SU(2)_L: Left-handed weak isospin, coupling g2 *)
Gauge[[3]]={WR, SU[2], right,       g2,True};    (* SU(2)_R: Right-handed weak isospin, g2=gR (MLRS) *)
Gauge[[4]]={G,  SU[3], color,       g3,False};   (* SU(3)_C: Strong color gauge group *)


(* ==================================================================================
   FERMION FIELDS DEFINITION
   ==================================================================================
   
   Format: FermionFields[[n]] = {Name, Generations, Components, Q_BL, SU(2)_L, SU(2)_R, SU(3)_C}
   
   Quantum number convention: Q_EM = T3L + T3R + Q_BL
   
   Current fermion content:
   - QLbar: Left-handed antiquark doublet {ūL, đL} (3 generations)
   - LLbar: Left-handed antilepton doublet {ν̄L, ēL} (3 generations)
   - QR: Right-handed quark doublet {uR, dR} (3 generations)
   - LR: Right-handed lepton doublet {νR, eR} (3 generations)
   - s1: Sterile fermion singlet S1 (3 generations)
   
   EXTENSION NOTES:
   - To add vector-like fermions: Add new FermionFields[[6]] with appropriate quantum numbers
   - For a fourth generation: Change generation number (2nd parameter) from 3 to 4
   - For exotic fermions: Define with appropriate SU(2)_L × SU(2)_R × U(1)_BL × SU(3)_C charges
   - Remember to update Yukawa terms in LagHC section accordingly
   ================================================================================== *)

FermionFields[[1]] = {QLbar, 3, {conj[uL], conj[dL]},     -1/6, -2, 1,  -3};  (* Left quark doublet *)
FermionFields[[2]] = {LLbar, 3, {conj[nuL], conj[eL]},    1/2, -2, 1,  1};    (* Left lepton doublet *)
FermionFields[[3]] = {QR,  3, {uR,  dR},    1/6, 1, 2, 3};                     (* Right quark doublet *)
FermionFields[[4]] = {LR,  3, {nuR, eR},     -1/2, 1,  2, 1};                  (* Right lepton doublet *)

FermionFields[[5]] = {s1, 3, S1, 0,  1, 1,   1};                                (* Sterile singlet fermions *)


(* ==================================================================================
   SCALAR FIELDS DEFINITION
   ==================================================================================
   
   Format: ScalarFields[[n]] = {Name, Generations, Components, Q_BL, SU(2)_L, SU(2)_R, SU(3)_C}
   
   Current scalar content:
   - Phi: Bidoublet Higgs field (2,2̄) under (SU(2)_L, SU(2)_R)
     Components: {{H0, H+}, {H-, H'0}} - responsible for EWSB
   - chiR: Right triplet (1,2) - develops VEV vR, breaks SU(2)_R × U(1)_BL
   - chiL: Left triplet (2,1) - typically has VEV = 0 for small neutrino masses
   
   EXTENSION NOTES:
   - To add doubly-charged scalars (triplets with ΔL=2): 
     ScalarFields[[4]] = {DeltaL, 1, {DeltaLpp, DeltaLp, DeltaL0}, 1, 3, 1, 1}
   - To add gauge singlet: ScalarFields[[4]] = {S, 1, s0, 0, 1, 1, 1}
   - To add color-charged scalars (leptoquarks): Set SU(3)_C charge to 3 or -3
   - Remember to add corresponding potential terms in LagNoHC section
   ================================================================================== *)

ScalarFields[[1]]  = {Phi, 1, {{H0, Hp},{Hm, HPrime0}},      0,  2,  -2, 1};  (* Bidoublet: EWSB *)
ScalarFields[[2]]  = {chiR,1, {chiRp, chiR0}, 1/2, 1, 2, 1};                   (* Right triplet: vR VEV *)
ScalarFields[[3]]  = {chiL,1, {chiLp, chiL0}, 1/2, 2, 1, 1};                   (* Left triplet: small/zero VEV *)


(*----------------------------------------------*)
(*   DEFINITION                                 *)
(*----------------------------------------------*)

(* ==================================================================================
   LAGRANGIAN DEFINITION - GAUGE EIGENSTATE BASIS (Before EWSB)
   ==================================================================================
   
   The Lagrangian is split into two parts:
   - LagHC: Terms that require Hermitian conjugation (Yukawa interactions)
   - LagNoHC: Terms that are already Hermitian (scalar potential)
   
   EXTENSION NOTES:
   - To add new Yukawa couplings: Edit LagHC section
   - To add new scalar interactions: Edit LagNoHC section
   - To add new gauge interactions: They are automatically generated by SARAH
   ================================================================================== *)

NameOfStates={GaugeES, EWSB};

(* ----- Before EWSB ----- *)

DEFINITION[GaugeES][LagrangianInput] = {
	{LagHC, {AddHC->True}},
	{LagNoHC,{AddHC->False}}};


(* ==================================================================================
   SCALAR POTENTIAL - LagNoHC (No Hermitian Conjugation Needed)
   ==================================================================================
   
   The scalar potential contains three main sectors:
   
   1. BIDOUBLET SELF-INTERACTIONS (Phi terms with parameters λ1-λ6):
      - λ1, λ2: Standard quartic couplings Tr[Φ†Φ]²
      - λ3, λ4: P and CP violating terms with epsilon tensors
      - λ5, λ6: Additional mixed quartic interactions
   
   2. TRIPLET SELF-INTERACTIONS (chiL, chiR terms):
      - ρ1: Diagonal quartic terms (χ_L†χ_L)² + (χ_R†χ_R)²
      - ρ2: Mixed triplet interaction χ_L†χ_L χ_R†χ_R
   
   3. BIDOUBLET-TRIPLET INTERACTIONS:
      - α1: Tr[Φ†Φ](χ_L†χ_L + χ_R†χ_R) portal terms
      - α2: χ†ΦΦ†χ mixed interactions
      - α3: Left-right mixing terms with epsilon tensors
   
   EXTENSION NOTES:
   - To add new scalar S: Add terms like -μ_S² S†S + λ_S (S†S)²
   - To add portal couplings: Add terms like λ_portal Tr[Φ†Φ] S†S
   - To add soft breaking terms: Include dimensionful terms like μ₃² χ_L†χ_R
   - Keep hermiticity: All terms must be real or include conjugate terms
   - Sign convention: Write potential as V, then Lagrangian is -V
   ================================================================================== *)

LagNoHC = -(
  -mu12 Delta[rig1,rig2] Delta[lef2,lef1] Phi.conj[Phi]                       (* Bidoublet mass term *)
  + lam1 Delta[rig1,rig2] Delta[lef2,lef1] Delta[rig3,rig4] Delta[lef4,lef3] 
        Phi.conj[Phi].Phi.conj[Phi]                                             (* λ₁ [Tr(Φ†Φ)]² *)
  + lam2 Delta[lef1,lef2] Delta[rig2,rig3] Delta[lef3,lef4] Delta[rig1,rig4] 
        Phi.conj[Phi].Phi.conj[Phi]                                             (* λ₂ Tr[(Φ†Φ)²] *)
  + (1/2) lam3 (
      epsTensor[lef1,lef2] epsTensor[rig1,rig2] epsTensor[lef3,lef4] epsTensor[rig3,rig4] conj[Phi].conj[Phi].conj[Phi].conj[Phi]
      + epsTensor[rig1,rig2] epsTensor[lef1,lef2] epsTensor[rig3,rig4] epsTensor[lef3,lef4] Phi.Phi.Phi.Phi
      + 2 epsTensor[lef1,lef2] epsTensor[rig1,rig2] epsTensor[rig3,rig4] epsTensor[lef3,lef4] conj[Phi].conj[Phi].Phi.Phi                              
  )                                                                             (* λ₃/2 P-violating terms *)
  + (1/2) lam4 (
      epsTensor[lef1,lef2] epsTensor[rig1,rig2] epsTensor[lef3,lef4] epsTensor[rig3,rig4] conj[Phi].conj[Phi].conj[Phi].conj[Phi] 
      + epsTensor[rig1,rig2] epsTensor[lef1,lef2] epsTensor[rig3,rig4] epsTensor[lef3,lef4] Phi.Phi.Phi.Phi
      - 2 epsTensor[lef1,lef2] epsTensor[rig1,rig2] epsTensor[rig3,rig4] epsTensor[lef3,lef4] conj[Phi].conj[Phi].Phi.Phi                                    
    )                                                                           (* λ₄/2 CP-violating terms *)
  + lam5 epsTensor[rig2,rig3] epsTensor[rig1,rig4] Delta[lef1, lef2] Delta[lef3, lef4] conj[Phi].Phi.Phi.conj[Phi]   (* λ₅ quartic *)
  + (1/2) lam6 (
    epsTensor[lef1,lef2] epsTensor[rig2,rig3] epsTensor[lef3,lef4] epsTensor[rig4,rig1] conj[Phi].conj[Phi].conj[Phi].conj[Phi]
    + epsTensor[rig4,rig1] epsTensor[lef1,lef2] epsTensor[rig2,rig3] epsTensor[lef3,lef4] Phi.Phi.Phi.Phi
    )                                                                           (* λ₆/2 additional quartic *)
  - mu22 (conj[chiL].chiL + conj[chiR].chiR)                                   (* Triplet mass terms *)
  + rho1 conj[chiL].chiL.conj[chiL].chiL + rho1 conj[chiR].chiR.conj[chiR].chiR             (* ρ₁ (χ_L†χ_L)² + (χ_R†χ_R)² *)
  + rho2 conj[chiL].chiL.conj[chiR].chiR                                                   (* ρ₂ χ_L†χ_L χ_R†χ_R *)
  + alp1(
    Delta[rig1,rig2] Delta[lef1,lef2] Delta[lef3, lef4] conj[Phi].Phi.conj[chiL].chiL
    + Delta[rig1,rig2] Delta[lef1,lef2] Delta[rig3, rig4] conj[Phi].Phi.conj[chiR].chiR
  )                                                                             (* α₁ Tr[Φ†Φ](χ†χ) portal *)
  + alp2 (
      Delta[lef1, lef2] Delta[rig2, rig3] Delta[lef3, lef4] conj[chiL].Phi.conj[Phi].chiL 
      + Delta[rig1, rig2] Delta[lef2, lef3] Delta[rig3, rig4] conj[chiR].conj[Phi].Phi.chiR
    )                                                                                      (* α₂ χ_L†ΦΦ†χ_L + χ_R†Φ†Φχ_R *)
  + alp3 (
      epsTensor[lef2,lef1] epsTensor[lef3,lef4] Delta[rig2, rig3] conj[chiL].conj[Phi].Phi.chiL 
      + epsTensor[rig1,rig2] epsTensor[rig4,rig3] Delta[lef2, lef3] conj[chiR].Phi.conj[Phi].chiR
    )                                                                           (* α₃ mixed LR interactions *)
)


(* ==================================================================================
   YUKAWA INTERACTIONS - LagHC (Hermitian Conjugation Required)
   ==================================================================================
   
   The Yukawa sector contains:
   
   1. LEPTON YUKAWA COUPLINGS:
      - Y: Φ L̄_L L_R coupling (generates charged lepton masses)
      - Y_t: Φ† L̄_L L_R coupling (additional lepton coupling)
   
   2. QUARK YUKAWA COUPLINGS:
      - Y_Q1: Q̄_L Φ Q_R coupling (generates up-type quark masses)
      - Y_Q2: Q̄_L Φ† Q_R coupling (generates down-type quark masses)
   
   3. NEUTRINO MASS GENERATION (TYPE-I SEESAW):
      - Y_L: ε^{ij} L̄_L χ_L s_1 coupling (left triplet to sterile)
      - Y_R: ε^{ij} L̄_R χ_R s_1 coupling (right triplet to sterile, generates ν_R masses)
      - M_ux: s_1 s_1 Majorana mass term (sterile fermion masses)
   
   EXTENSION NOTES:
   - To add Dirac neutrino masses: Include Y_ν Φ L̄_L L_R terms
   - To implement Type-II seesaw: Add Y_{II} L̄_L^T χ_L L̄_L term
   - For flavor-changing couplings: Add off-diagonal terms in Yukawa matrices
   - To add vector-like fermion masses: Include ψ̄_L M_V ψ_R + h.c. terms
   - All Yukawa matrices are 3×3 in generation space
   ================================================================================== *)

LagHC = - ( Y Phi.LLbar.LR                                                      (* Lepton Yukawa Y *)
          + Yt conj[Phi].LLbar.LR                                               (* Lepton Yukawa Yt *)
          + YQ1 QLbar.Phi.QR                                                    (* Up-type quark Yukawa *)
          + YQ2 QLbar.conj[Phi].QR                                              (* Down-type quark Yukawa *)
          + YL epsTensor[lef1, lef2] LLbar.conj[chiL].s1                        (* Left triplet-sterile coupling *)
          + YR epsTensor[rig1, rig2] conj[LR].conj[chiR].s1                     (* Right triplet-sterile (ν_R mass) *)
          + Mux/2 s1.s1                                                         (* Sterile Majorana mass *)
          );


(* ==================================================================================
   GAUGE SECTOR AFTER EWSB
   ==================================================================================
   
   Defines mixing of neutral and charged gauge bosons after symmetry breaking:
   
   NEUTRAL GAUGE BOSONS:
   - {VWL[3], VWR[3], VB} mix via ZZ matrix → {VP, VZ, VZR}
     * VP: Photon (massless)
     * VZ: Standard Model Z boson (mass ~ MW/cos θW)
     * VZR: Heavy Z' boson (mass ~ gBL vR)
   
   CHARGED GAUGE BOSONS:
   - {VWL[1], VWL[2], VWR[1], VWR[2]} mix via ZW matrix → {VWLm, VWLm†, VWRm, VWRm†}
     * VWLm: SM-like W± bosons (mass ~ g2 k1/√2)
     * VWRm: Heavy W'± bosons (mass ~ g2 vR/√2)
   
   EXTENSION NOTES:
   - For additional U(1) groups: Add new neutral boson to mixing
   - For extended gauge sectors: Modify mixing matrices ZZ and ZW in parameters.m
   ================================================================================== *)

DEFINITION[EWSB][GaugeSector] =
{ {{VWL[3],VWR[3],VB},{VP,VZ,VZR},ZZ},
  {{VWL[1],VWL[2],VWR[1],VWR[2]},{VWLm,conj[VWLm],VWRm,conj[VWRm]},ZW} };     
        
(* ==================================================================================
   VACUUM EXPECTATION VALUES (VEVs)
   ==================================================================================
   
   Format: {Field, {VEV, Normalization}, {CP-odd, Norm}, {CP-even, Norm}}
   
   Two-step symmetry breaking pattern:
   1. RIGHT-HANDED SCALE: <chiR0> = vR/√2 breaks SU(2)_R × U(1)_BL → U(1)_Y
   2. ELECTROWEAK SCALE: <H0> = k1/√2 breaks SU(2)_L × U(1)_Y → U(1)_EM
   
   VEV hierarchy: vR >> k1 (typically vR ~ TeV, k1 ~ 246 GeV)
   
   Physical scalars after EWSB:
   - CP-even: phiH10, phiH20, phiL0, phiR0 → 4 neutral scalars hh
   - CP-odd: sigmaH10, sigmaH20, sigmaL0, sigmaR0 → 4 pseudoscalars Ah
   - Charged: Hp, Hm, chiLp, chiRp → 4 charged scalars Hpm
   
   EXTENSION NOTES:
   - To add new scalar VEVs: Add entry with format {field, {vev_value, 1/Sqrt[2]}, ...}
   - To implement spontaneous CP violation: Give imaginary VEVs
   - For alignment limit: Set certain VEVs to zero
   - Keep vL = 0 (or very small) to avoid large neutrino masses
   ================================================================================== *)

DEFINITION[EWSB][VEVs]={
{H0,       {k1, 1/Sqrt[2]}, 
                    {sigmaH10, I/Sqrt[2]},{phiH10, 1/Sqrt[2]}},               (* Bidoublet (1,1): EWSB *)
{HPrime0, {0, 0}, 
                    {sigmaH20, I/Sqrt[2]},{phiH20,1/Sqrt[2]}},                (* Bidoublet (2,2): no VEV *)
{chiR0, {vR, 1/Sqrt[2]}, 
                    {sigmaR0, I/Sqrt[2]},{phiR0,1/Sqrt[2]}},                  (* Right triplet: LR breaking *)
{chiL0, {0, 0}, 
                    {sigmaL0, I/Sqrt[2]},{phiL0,1/Sqrt[2]}} };                (* Left triplet: zero VEV *)

(* ==================================================================================
   MASS EIGENSTATES AND MIXING MATRICES
   ==================================================================================
   
   Defines how gauge eigenstates mix to form mass eigenstates after EWSB:
   
   SCALAR SECTOR:
   - Neutral CP-even: {phiH20, phiL0, phiH10, phiR0} → hh (mixing matrix ZH)
   - Neutral CP-odd: {sigmaH20, sigmaL0, sigmaH10, sigmaR0} → Ah (mixing matrix UP)
   - Charged: {Hm, χ̄_L+, H̄+, χ̄_R+} → Hpm (mixing matrix UC)
   
   FERMION SECTOR:
   - Down quarks: {dL} × {đR} → {DL, DR} (mixing matrices Vd, Ud)
   - Up quarks: {uL} × {ūR} → {UL, UR} (mixing matrices Vu, Uu)
   - Charged leptons: {eL} × {ēR} → {EL, ER} (mixing matrices Ve, Ue)
   - Neutrinos: {νL, ν̄R, S1} → Fv0 (mixing matrix ZM) - includes light + heavy states
   
   EXTENSION NOTES:
   - To include more scalars: Add fields to mixing lists
   - For 4×4 or larger mixing: Extend field lists with new states
   - To add vector-like fermions: Include in fermion mixing definitions
   - Mixing matrices are calculated by SARAH from mass matrices
   ================================================================================== *)

DEFINITION[EWSB][MatterSector]=   
    { (*Neutral scalars*)
    {{phiH20,phiL0,phiH10,phiR0},{hh,ZH}},
      (*Pseudoscalars*)
    {{sigmaH20,sigmaL0,sigmaH10,sigmaR0},{Ah,UP}},
      (*Singly charged scalars*)
    {{Hm, conj[chiLp] , conj[Hp], conj[chiRp]},{Hpm,UC}},
      (*Fermions*)
    {{{dL}, {conj[dR]}}, {{DL,Vd}, {DR,Ud}}},
    {{{uL}, {conj[uR]}}, {{UL,Vu}, {UR,Uu}}},
    {{{eL}, {conj[eR]}}, {{EL,Ve}, {ER,Ue}}},
    {{nuL,conj[nuR],S1},{Fv0,ZM}}
    (*,{{S1},{Fs,Mux}}*)
    };  


(*------------------------------------------------------*)
(* Dirac-Spinors *)
(*------------------------------------------------------*)

(* ==================================================================================
   DIRAC SPINOR DEFINITIONS
   ==================================================================================
   
   Defines how Weyl spinors combine to form Dirac spinors.
   
   GAUGE EIGENSTATE BASIS (Before EWSB):
   Format: DiracFermion -> {LeftChiral, RightChiral}
   - Fd1, Fu1, Fe1, Fv1: Left-handed Dirac fermions (right component = 0)
   - Fd2, Fu2, Fe2, Fv2: Right-handed Dirac fermions (left component = 0)
   - Fs: Sterile fermion (Majorana: both chiralities from S1)
   
   MASS EIGENSTATE BASIS (After EWSB):
   - Fd, Fu, Fe, Fv: Physical fermions after mixing
   
   EXTENSION NOTES:
   - For Majorana fermions: Use {field, conj[field]} format
   - For Dirac fermions: Use {leftField, rightField} format
   - To add new fermions: Define both GaugeES and EWSB Dirac spinors
   ================================================================================== *)


DEFINITION[GaugeES][DiracSpinors]={
  Fd1 -> {dL, 0},
  Fd2 -> {0, dR},
  Fu1 -> {uL, 0},
  Fu2 -> {0, uR},
  Fe1 -> {eL, 0},
  Fe2 -> {0, eR},
  Fv1  -> {nuL,0},
  Fv2 -> {0,nuR},
  Fs -> {S1, conj[S1]}
  };



DEFINITION[EWSB][DiracSpinors]={
Fd ->{  DL, conj[DR]},
Fe ->{  EL, conj[ER]},
Fu ->{  UL, conj[UR]},
Fv ->{Fv0, conj[Fv0]}
(*,Fs -> {S1, conj[S1]}*)
};
