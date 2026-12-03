(* ::Package:: *)

(* ==================================================================================
   SPHENO CONFIGURATION FOR DLRSM
   ==================================================================================
   
   This file configures the SPheno spectrum generator for the DLRSM model.
   
   KEY SETTINGS:
   - OnlyLowEnergySPheno: Uses only low-energy running (no high-scale matching)
   - MINPAR: Minimal input parameters provided by user
   - RealParameters: Declares which input parameters are real-valued
   - BoundaryLowScaleInput: Maps input parameters to model parameters
   - MatchingConditions: Matches DLRSM to SM at low scale
   - ParametersToSolveTadpoles: Parameters determined from minimization conditions
   
   EXTENSION NOTES:
   - To add new input parameters: Extend MINPAR block with new index
   - To add complex inputs: Remove from RealParameters list
   - To change running: Set OnlyLowEnergySPheno = False for RGE running
   - To modify matching: Edit DEFINITION[MatchingConditions]
   ================================================================================== *)

OnlyLowEnergySPheno = True;  (* Use only low-energy calculation, no RGE running *)

(* ==================================================================================
   MINPAR BLOCK - User Input Parameters
   ==================================================================================
   
   These are the parameters that must be provided in the SPheno input file.
   Format: {Index, ParameterName}
   
   Current inputs:
   - Index 1: vR (Right-handed symmetry breaking scale)
   - Index 2-7: λ1-λ6 (Bidoublet scalar potential couplings)
   - Index 8-9: ρ1-ρ2 (Triplet scalar potential couplings)
   - Index 10-12: α1-α3 (Portal couplings between bidoublet and triplets)
   
   EXTENSION: To add new input (e.g., λ7), add: {13, lam7input}
   ================================================================================== *)

MINPAR={{1, vRinput},
        {2, lam1input},
        {3, lam2input},
        {4, lam3input},
        {5, lam4input},
        {6, lam5input},
        {7, lam6input},
        {8, rho1input},
        {9, rho2input},
        {10, alp1input},
        {11, alp2input},
        {12, alp3input}
        };

(* ==================================================================================
   REAL PARAMETERS DECLARATION
   ==================================================================================
   
   Lists all input parameters that are real-valued (not complex).
   This information is used by SPheno for proper handling of parameter types.
   
   EXTENSION: If adding complex parameters (e.g., complex phase in λ), remove from list
   ================================================================================== *)

RealParameters = {
    vRinput, lam1input, lam2input, lam3input,
    lam4input, lam5input, lam6input,
    rho1input, rho2input, alp1input, 
    alp2input, alp3input
};

(* ==================================================================================
   TADPOLE EQUATIONS
   ==================================================================================
   
   Parameters that are determined from scalar potential minimization conditions.
   SPheno solves: ∂V/∂φ_i = 0 for these parameters.
   
   Here: mu12 and mu22 are solved from tadpole equations given VEVs and couplings.
   
   EXTENSION: For new scalar S, add mu_S2 to the list
   ================================================================================== *)

ParametersToSolveTadpoles = {mu12,mu22};

(* ==================================================================================
   BOUNDARY CONDITIONS AT LOW SCALE
   ==================================================================================
   
   Maps user input parameters (from MINPAR) to model parameters.
   Format: {ModelParameter, InputParameter}
   
   These conditions are applied at the electroweak scale where SPheno runs.
   
   EXTENSION: For new parameter, add mapping like: {newParam, newParaminput}
   ================================================================================== *)

BoundaryLowScaleInput={
    {lam1, lam1input},
    {lam2, lam2input},
    {lam3, lam3input},
    {lam4, lam4input},
    {lam5, lam5input},
    {lam6, lam6input},
    {rho1, rho1input},
    {rho2, rho2input},
    {alp1, alp1input},
    {alp2, alp2input},
    {alp3, alp3input}
};

(* ==================================================================================
   MATCHING CONDITIONS TO STANDARD MODEL
   ==================================================================================
   
   Defines how DLRSM parameters match to SM parameters at the electroweak scale.
   This ensures consistency with measured SM values (g2, g3, fermion Yukawas, VEV).
   
   Format: {DLRSMParameter, SMParameter}
   
   Matching conditions:
   - g2 (SU(2)_L coupling) = g2SM (SM weak coupling)
   - g3 (SU(3)_C coupling) = g3SM (SM strong coupling)
   - gBL (U(1)_BL coupling) = e/√(cos 2θW)
   - k1 (Bidoublet VEV) = vSM (SM VEV ~246 GeV)
   - Yukawa couplings: Yt, YQ1, YQ2 match to SM Yukawa matrices
   
   EXTENSION: For additional fermions, add Yukawa matching conditions
   ================================================================================== *)

DEFINITION[MatchingConditions]={
    {g2, g2SM},
    {g3, g3SM},
    {gBL, e/Sqrt[Cos[2*ThetaW]]},
    {k1, vSM},
    {Yt, YeSM},
    {YQ2, YdSM},
    {YQ1, YuSM}
};

(* ==================================================================================
   PRECISION AND DECAY SETTINGS
   ==================================================================================
   
   QuadruplePrecision: Use quadruple precision for numerically sensitive calculations
   - Fv: Neutrino sector requires high precision due to extreme mass hierarchies
   
   ListDecayParticles: Particles for which SPheno calculates decay widths and BRs
   - Includes all unstable particles: quarks, leptons, Higgs, gauge bosons
   
   ListDecayParticles3B: Fermions with 3-body decay calculations
   - Format: {Particle, "OutputFile.f90"}
   
   EXTENSION: 
   - For new unstable particle, add to ListDecayParticles
   - For 3-body decays, add to ListDecayParticles3B with output filename
   ================================================================================== *)

QuadruplePrecision = {Fv};

ListDecayParticles = {Fu,Fe,Fd,hh,Fv,VZ,VZR,Hpm,Ah,VWLm,VWRm};
ListDecayParticles3B = {{Fu,"Fu.f90"},{Fe,"Fe.f90"},{Fd,"Fd.f90"},{Fv,"Fv.f90"}};
