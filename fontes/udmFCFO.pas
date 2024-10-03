unit udmFCFO;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmFCFO = class(TDataModule)
    sqlFCFO: TSQLDataSet;
    dspFCFO: TDataSetProvider;
    cdsFCFO: TClientDataSet;
    dtsFCFO: TDataSource;
    cdsFCFOCODCOLIGADA: TSmallintField;
    cdsFCFOCODCFO: TStringField;
    cdsFCFONOMEFANTASIA: TStringField;
    cdsFCFONOME: TStringField;
    cdsFCFOCGCCFO: TStringField;
    cdsFCFOINSCRESTADUAL: TStringField;
    cdsFCFOPAGREC: TSmallintField;
    cdsFCFORUA: TStringField;
    cdsFCFONUMERO: TStringField;
    cdsFCFOCOMPLEMENTO: TStringField;
    cdsFCFOBAIRRO: TStringField;
    cdsFCFOCIDADE: TStringField;
    cdsFCFOCODETD: TStringField;
    cdsFCFOCEP: TStringField;
    cdsFCFOTELEFONE: TStringField;
    cdsFCFORUAPGTO: TStringField;
    cdsFCFONUMEROPGTO: TStringField;
    cdsFCFOCOMPLEMENTOPGTO: TStringField;
    cdsFCFOBAIRROPGTO: TStringField;
    cdsFCFOCIDADEPGTO: TStringField;
    cdsFCFOCODETDPGTO: TStringField;
    cdsFCFOCEPPGTO: TStringField;
    cdsFCFOTELEFONEPGTO: TStringField;
    cdsFCFORUAENTREGA: TStringField;
    cdsFCFONUMEROENTREGA: TStringField;
    cdsFCFOCOMPLEMENTREGA: TStringField;
    cdsFCFOBAIRROENTREGA: TStringField;
    cdsFCFOCIDADEENTREGA: TStringField;
    cdsFCFOCODETDENTREGA: TStringField;
    cdsFCFOCEPENTREGA: TStringField;
    cdsFCFOTELEFONEENTREGA: TStringField;
    cdsFCFOFAX: TStringField;
    cdsFCFOTELEX: TStringField;
    cdsFCFOEMAIL: TStringField;
    cdsFCFOCONTATO: TStringField;
    cdsFCFOCODTCF: TStringField;
    cdsFCFOATIVO: TSmallintField;
    cdsFCFOLIMITECREDITO: TFMTBCDField;
    cdsFCFOVALORULTIMOLAN: TFMTBCDField;
    cdsFCFOTIPOINSCRCNAB: TSmallintField;
    cdsFCFOSIMBMOEDAINDEX: TStringField;
    cdsFCFODATAULTALTERACAO: TSQLTimeStampField;
    cdsFCFODATACRIACAO: TSQLTimeStampField;
    cdsFCFODATAULTMOVIMENTO: TSQLTimeStampField;
    cdsFCFOCONTEVENTOCONTAB: TSmallintField;
    cdsFCFOCAMPOLIVRE: TStringField;
    cdsFCFOCAMPOALFAOP1: TStringField;
    cdsFCFOCAMPOALFAOP2: TStringField;
    cdsFCFOCAMPOALFAOP3: TStringField;
    cdsFCFOVALOROP1: TFMTBCDField;
    cdsFCFOVALOROP2: TFMTBCDField;
    cdsFCFOVALOROP3: TFMTBCDField;
    cdsFCFODATAOP1: TSQLTimeStampField;
    cdsFCFODATAOP2: TSQLTimeStampField;
    cdsFCFODATAOP3: TSQLTimeStampField;
    cdsFCFOCODTRA: TStringField;
    cdsFCFOCHAPA: TStringField;
    cdsFCFOSTATUSCOTACAO: TStringField;
    cdsFCFODTINICATIVIDADES: TSQLTimeStampField;
    cdsFCFOPATRIMONIO: TFMTBCDField;
    cdsFCFONUMFUNCIONARIOS: TIntegerField;
    cdsFCFOCODCOLCHAVESESTRANG: TSmallintField;
    cdsFCFOCODCOLTCF: TSmallintField;
    cdsFCFOFAXDEDICADO: TSmallintField;
    cdsFCFOCODMUNICIPIO: TStringField;
    cdsFCFOCODCOLCONTAGER: TSmallintField;
    cdsFCFOCODCONTAGER: TStringField;
    cdsFCFOFORMAPAGAMENTO: TSmallintField;
    cdsFCFOIDENTPORCNPJ: TSmallintField;
    cdsFCFOINSCRMUNICIPAL: TStringField;
    cdsFCFOPESSOAFISOUJUR: TStringField;
    cdsFCFOCONTATOPGTO: TStringField;
    cdsFCFOCONTATOENTREGA: TStringField;
    cdsFCFOPAIS: TStringField;
    cdsFCFOPAISPAGTO: TStringField;
    cdsFCFOPAISENTREGA: TStringField;
    cdsFCFOULTIMODOCUMENTO: TStringField;
    cdsFCFOCONTRIBUINTE: TSmallintField;
    cdsFCFOCFOIMOB: TSmallintField;
    cdsFCFOTIPODOC: TStringField;
    cdsFCFOCODFINALIDADE: TSmallintField;
    cdsFCFOAGRUPCOB: TStringField;
    cdsFCFOCODCARGO: TStringField;
    iii: TStringField;
    cdsFCFOENDCOBC: TStringField;
    cdsFCFOCIDENTIDADE: TStringField;
    cdsFCFOCI_ORGAO: TStringField;
    cdsFCFOCI_UF: TStringField;
    cdsFCFOCODPROF: TIntegerField;
    cdsFCFOCODPAGTOGPS: TStringField;
    cdsFCFOFAXENTREGA: TStringField;
    cdsFCFOEMAILENTREGA: TStringField;
    cdsFCFOFAXPGTO: TStringField;
    cdsFCFOEMAILPGTO: TStringField;
    cdsFCFOSATISFACAO: TIntegerField;
    cdsFCFOVALFRETE: TFMTBCDField;
    cdsFCFOTPTOMADOR: TSmallintField;
    cdsFCFOCONTRIBUINTEISS: TSmallintField;
    cdsFCFONUMDEPENDENTES: TIntegerField;
    cdsFCFOEMPRESA: TStringField;
    cdsFCFOESTADOCIVIL: TStringField;
    cdsFCFOCODCOLCXA: TSmallintField;
    cdsFCFOCODCXA: TStringField;
    cdsFCFOPRODUTORRURAL: TStringField;
    cdsFCFOUSUARIOALTERACAO: TStringField;
    cdsFCFOSUFRAMA: TStringField;
    cdsFCFOCODMUNICIPIOPGTO: TStringField;
    cdsFCFOCODMUNICIPIOENTREGA: TStringField;
    cdsFCFOORGAOPUBLICO: TSmallintField;
    cdsFCFOTELEFONECOMERCIAL: TStringField;
    cdsFCFOCAIXAPOSTAL: TStringField;
    cdsFCFOCAIXAPOSTALENTREGA: TStringField;
    cdsFCFOCAIXAPOSTALPAGAMENTO: TStringField;
    cdsFCFOCATEGORIAAUTONOMO: TSmallintField;
    cdsFCFOCBOAUTONOMO: TStringField;
    cdsFCFOCIAUTONOMO: TStringField;
    cdsFCFOIDCFO: TIntegerField;
    cdsFCFOCODIGOINSS: TStringField;
    cdsFCFOVROUTRASDEDUCOESIRRF: TFMTBCDField;
    cdsFCFOCODRECEITA: TStringField;
    cdsFCFOCEI: TStringField;
    cdsFCFOOPTANTEPELOSIMPLES: TSmallintField;
    cdsFCFOTIPORUA: TSmallintField;
    cdsFCFOTIPOBAIRRO: TSmallintField;
    cdsFCFOREGIMEISS: TStringField;
    cdsFCFORETENCAOISS: TSmallintField;
    cdsFCFODTNASCIMENTO: TSQLTimeStampField;
    cdsFCFOUSUARIOCRIACAO: TStringField;
    cdsFCFOTIPOOPCOMBUSTIVEL: TSmallintField;
    cdsFCFOINSCRESTADUALST: TStringField;
    cdsFCFOLOCALIDADE: TStringField;
    cdsFCFOLOCALIDADEPGTO: TStringField;
    cdsFCFOLOCALIDADEENTREGA: TStringField;
    cdsFCFOTIPORUAPGTO: TSmallintField;
    cdsFCFOTIPORUAENTREGA: TSmallintField;
    cdsFCFOTIPOBAIRROPGTO: TSmallintField;
    cdsFCFOTIPOBAIRROENTREGA: TSmallintField;
    cdsFCFOPORTE: TSmallintField;
    cdsFCFORAMOATIV: TIntegerField;
    cdsFCFONIT: TStringField;
    cdsFCFOCEPCAIXAPOSTAL: TStringField;
    cdsFCFONUMDIASATRASO: TIntegerField;
    cdsFCFOIDPAIS: TSmallintField;
    cdsFCFOIDPAISPGTO: TSmallintField;
    cdsFCFOIDPAISENTREGA: TSmallintField;
    cdsFCFOTIPOCONTRIBUINTEINSS: TSmallintField;
    cdsFCFOCODCOLCFOFISCAL: TSmallintField;
    cdsFCFOIDCFOFISCAL: TIntegerField;
    cdsFCFOEMAILFISCAL: TStringField;
    cdsFCFOCODUSUARIOACESSO: TStringField;
    cdsFCFOIDINTEGRACAO: TStringField;
    cdsFCFOUSARCUMULATRETENCAOPAGAR: TSmallintField;
    cdsFCFONIF: TStringField;
    cdsFCFOSITUACAONIF: TSmallintField;
    cdsFCFOTIPORENDIMENTO: TStringField;
    cdsFCFOFORMATRIBUTACAO: TStringField;
    sqlFCFOCODCOLIGADA: TSmallintField;
    sqlFCFOCODCFO: TStringField;
    sqlFCFONOMEFANTASIA: TStringField;
    sqlFCFONOME: TStringField;
    sqlFCFOCGCCFO: TStringField;
    sqlFCFOINSCRESTADUAL: TStringField;
    sqlFCFOPAGREC: TSmallintField;
    sqlFCFORUA: TStringField;
    sqlFCFONUMERO: TStringField;
    sqlFCFOCOMPLEMENTO: TStringField;
    sqlFCFOBAIRRO: TStringField;
    sqlFCFOCIDADE: TStringField;
    sqlFCFOCODETD: TStringField;
    sqlFCFOCEP: TStringField;
    sqlFCFOTELEFONE: TStringField;
    sqlFCFORUAPGTO: TStringField;
    sqlFCFONUMEROPGTO: TStringField;
    sqlFCFOCOMPLEMENTOPGTO: TStringField;
    sqlFCFOBAIRROPGTO: TStringField;
    sqlFCFOCIDADEPGTO: TStringField;
    sqlFCFOCODETDPGTO: TStringField;
    sqlFCFOCEPPGTO: TStringField;
    sqlFCFOTELEFONEPGTO: TStringField;
    sqlFCFORUAENTREGA: TStringField;
    sqlFCFONUMEROENTREGA: TStringField;
    sqlFCFOCOMPLEMENTREGA: TStringField;
    sqlFCFOBAIRROENTREGA: TStringField;
    sqlFCFOCIDADEENTREGA: TStringField;
    sqlFCFOCODETDENTREGA: TStringField;
    sqlFCFOCEPENTREGA: TStringField;
    sqlFCFOTELEFONEENTREGA: TStringField;
    sqlFCFOFAX: TStringField;
    sqlFCFOTELEX: TStringField;
    sqlFCFOEMAIL: TStringField;
    sqlFCFOCONTATO: TStringField;
    sqlFCFOCODTCF: TStringField;
    sqlFCFOATIVO: TSmallintField;
    sqlFCFOLIMITECREDITO: TFMTBCDField;
    sqlFCFOVALORULTIMOLAN: TFMTBCDField;
    sqlFCFOTIPOINSCRCNAB: TSmallintField;
    sqlFCFOSIMBMOEDAINDEX: TStringField;
    sqlFCFODATAULTALTERACAO: TSQLTimeStampField;
    sqlFCFODATACRIACAO: TSQLTimeStampField;
    sqlFCFODATAULTMOVIMENTO: TSQLTimeStampField;
    sqlFCFOCONTEVENTOCONTAB: TSmallintField;
    sqlFCFOCAMPOLIVRE: TStringField;
    sqlFCFOCAMPOALFAOP1: TStringField;
    sqlFCFOCAMPOALFAOP2: TStringField;
    sqlFCFOCAMPOALFAOP3: TStringField;
    sqlFCFOVALOROP1: TFMTBCDField;
    sqlFCFOVALOROP2: TFMTBCDField;
    sqlFCFOVALOROP3: TFMTBCDField;
    sqlFCFODATAOP1: TSQLTimeStampField;
    sqlFCFODATAOP2: TSQLTimeStampField;
    sqlFCFODATAOP3: TSQLTimeStampField;
    sqlFCFOCODTRA: TStringField;
    sqlFCFOCHAPA: TStringField;
    sqlFCFOSTATUSCOTACAO: TStringField;
    sqlFCFODTINICATIVIDADES: TSQLTimeStampField;
    sqlFCFOPATRIMONIO: TFMTBCDField;
    sqlFCFONUMFUNCIONARIOS: TIntegerField;
    sqlFCFOCODCOLCHAVESESTRANG: TSmallintField;
    sqlFCFOCODCOLTCF: TSmallintField;
    sqlFCFOFAXDEDICADO: TSmallintField;
    sqlFCFOCODMUNICIPIO: TStringField;
    sqlFCFOCODCOLCONTAGER: TSmallintField;
    sqlFCFOCODCONTAGER: TStringField;
    sqlFCFOFORMAPAGAMENTO: TSmallintField;
    sqlFCFOIDENTPORCNPJ: TSmallintField;
    sqlFCFOINSCRMUNICIPAL: TStringField;
    sqlFCFOPESSOAFISOUJUR: TStringField;
    sqlFCFOCONTATOPGTO: TStringField;
    sqlFCFOCONTATOENTREGA: TStringField;
    sqlFCFOPAIS: TStringField;
    sqlFCFOPAISPAGTO: TStringField;
    sqlFCFOPAISENTREGA: TStringField;
    sqlFCFOULTIMODOCUMENTO: TStringField;
    sqlFCFOCONTRIBUINTE: TSmallintField;
    sqlFCFOCFOIMOB: TSmallintField;
    sqlFCFOTIPODOC: TStringField;
    sqlFCFOCODFINALIDADE: TSmallintField;
    sqlFCFOAGRUPCOB: TStringField;
    sqlFCFOCODCARGO: TStringField;
    sqlFCFOCODVINCULO: TStringField;
    sqlFCFOENDCOBC: TStringField;
    sqlFCFOCIDENTIDADE: TStringField;
    sqlFCFOCI_ORGAO: TStringField;
    sqlFCFOCI_UF: TStringField;
    sqlFCFOCODPROF: TIntegerField;
    sqlFCFOCODPAGTOGPS: TStringField;
    sqlFCFOFAXENTREGA: TStringField;
    sqlFCFOEMAILENTREGA: TStringField;
    sqlFCFOFAXPGTO: TStringField;
    sqlFCFOEMAILPGTO: TStringField;
    sqlFCFOSATISFACAO: TIntegerField;
    sqlFCFOVALFRETE: TFMTBCDField;
    sqlFCFOTPTOMADOR: TSmallintField;
    sqlFCFOCONTRIBUINTEISS: TSmallintField;
    sqlFCFONUMDEPENDENTES: TIntegerField;
    sqlFCFOEMPRESA: TStringField;
    sqlFCFOESTADOCIVIL: TStringField;
    sqlFCFOCODCOLCXA: TSmallintField;
    sqlFCFOCODCXA: TStringField;
    sqlFCFOPRODUTORRURAL: TStringField;
    sqlFCFOUSUARIOALTERACAO: TStringField;
    sqlFCFOSUFRAMA: TStringField;
    sqlFCFOCODMUNICIPIOPGTO: TStringField;
    sqlFCFOCODMUNICIPIOENTREGA: TStringField;
    sqlFCFOORGAOPUBLICO: TSmallintField;
    sqlFCFOTELEFONECOMERCIAL: TStringField;
    sqlFCFOCAIXAPOSTAL: TStringField;
    sqlFCFOCAIXAPOSTALENTREGA: TStringField;
    sqlFCFOCAIXAPOSTALPAGAMENTO: TStringField;
    sqlFCFOCATEGORIAAUTONOMO: TSmallintField;
    sqlFCFOCBOAUTONOMO: TStringField;
    sqlFCFOCIAUTONOMO: TStringField;
    sqlFCFOIDCFO: TIntegerField;
    sqlFCFOCODIGOINSS: TStringField;
    sqlFCFOVROUTRASDEDUCOESIRRF: TFMTBCDField;
    sqlFCFOCODRECEITA: TStringField;
    sqlFCFOCEI: TStringField;
    sqlFCFOOPTANTEPELOSIMPLES: TSmallintField;
    sqlFCFOTIPORUA: TSmallintField;
    sqlFCFOTIPOBAIRRO: TSmallintField;
    sqlFCFOREGIMEISS: TStringField;
    sqlFCFORETENCAOISS: TSmallintField;
    sqlFCFODTNASCIMENTO: TSQLTimeStampField;
    sqlFCFOUSUARIOCRIACAO: TStringField;
    sqlFCFOTIPOOPCOMBUSTIVEL: TSmallintField;
    sqlFCFOINSCRESTADUALST: TStringField;
    sqlFCFOLOCALIDADE: TStringField;
    sqlFCFOLOCALIDADEPGTO: TStringField;
    sqlFCFOLOCALIDADEENTREGA: TStringField;
    sqlFCFOTIPORUAPGTO: TSmallintField;
    sqlFCFOTIPORUAENTREGA: TSmallintField;
    sqlFCFOTIPOBAIRROPGTO: TSmallintField;
    sqlFCFOTIPOBAIRROENTREGA: TSmallintField;
    sqlFCFOPORTE: TSmallintField;
    sqlFCFORAMOATIV: TIntegerField;
    sqlFCFONIT: TStringField;
    sqlFCFOCEPCAIXAPOSTAL: TStringField;
    sqlFCFONUMDIASATRASO: TIntegerField;
    sqlFCFOIDPAIS: TSmallintField;
    sqlFCFOIDPAISPGTO: TSmallintField;
    sqlFCFOIDPAISENTREGA: TSmallintField;
    sqlFCFOTIPOCONTRIBUINTEINSS: TSmallintField;
    sqlFCFOCODCOLCFOFISCAL: TSmallintField;
    sqlFCFOIDCFOFISCAL: TIntegerField;
    sqlFCFOEMAILFISCAL: TStringField;
    sqlFCFOCODUSUARIOACESSO: TStringField;
    sqlFCFOIDINTEGRACAO: TStringField;
    sqlFCFOUSARCUMULATRETENCAOPAGAR: TSmallintField;
    sqlFCFONIF: TStringField;
    sqlFCFOSITUACAONIF: TSmallintField;
    sqlFCFOTIPORENDIMENTO: TStringField;
    sqlFCFOFORMATRIBUTACAO: TStringField;
    sqlFCFOTIPOCLIENTE_FORNECEDOR: TStringField;
    cdsFCFOTIPOCLIENTE_FORNECEDOR: TStringField;
    sqlFCFONOMEESTADO: TStringField;
    cdsFCFONOMEESTADO: TStringField;
    sqlFCFODEF: TSQLDataSet;
    dspFCFODEF: TDataSetProvider;
    cdsFCFODEF: TClientDataSet;
    dtsFCFODEF: TDataSource;
    sqlFCFODEFCODCOLIGADA: TSmallintField;
    sqlFCFODEFCODCFO: TStringField;
    sqlFCFODEFCODRPR: TStringField;
    sqlFCFODEFNOMEREPRESENTANTE: TStringField;
    cdsFCFODEFCODCOLIGADA: TSmallintField;
    cdsFCFODEFCODCFO: TStringField;
    cdsFCFODEFCODRPR: TStringField;
    cdsFCFODEFNOMEREPRESENTANTE: TStringField;
    sqlFCFOVinculo: TSQLDataSet;
    dspFCFOVinculo: TDataSetProvider;
    cdsFCFOVinculo: TClientDataSet;
    dtsFCFOVinculo: TDataSource;
    sqlFCFOVinculoCODCOLIGADA: TIntegerField;
    sqlFCFOVinculoCODCFO: TStringField;
    sqlFCFOVinculoIDNAT: TIntegerField;
    sqlFCFOVinculoNSEQ: TIntegerField;
    sqlFCFOVinculoCODNAT: TStringField;
    sqlFCFOVinculoNOMENAT: TStringField;
    cdsFCFOVinculoCODCOLIGADA: TIntegerField;
    cdsFCFOVinculoCODCFO: TStringField;
    cdsFCFOVinculoIDNAT: TIntegerField;
    cdsFCFOVinculoNSEQ: TIntegerField;
    cdsFCFOVinculoCODNAT: TStringField;
    cdsFCFOVinculoNOMENAT: TStringField;
    sqlFCFONOMEESTADOENTREGA: TStringField;
    cdsFCFONOMEESTADOENTREGA: TStringField;
    sqlFCFONOMEESTADOPGTO: TStringField;
    cdsFCFONOMEESTADOPGTO: TStringField;
    sqlTipoRua: TSQLDataSet;
    dspTipoRua: TDataSetProvider;
    cdsTipoRua: TClientDataSet;
    dtsTipoRua: TDataSource;
    dtsTipoBairro: TDataSource;
    cdsTipoBairro: TClientDataSet;
    dspTipoBairro: TDataSetProvider;
    sqlTipoBairro: TSQLDataSet;
    cdsTipoRuaCODIGO: TSmallintField;
    cdsTipoRuaDESCRICAO: TStringField;
    cdsTipoBairroCODIGO: TSmallintField;
    cdsTipoBairroDESCRICAO: TStringField;
    sqlFCFOCompl: TSQLDataSet;
    dspFCFOCompl: TDataSetProvider;
    cdsFCFOCompl: TClientDataSet;
    dtsFCFOCompl: TDataSource;
    cdsFCFOComplCODCOLIGADA: TSmallintField;
    cdsFCFOComplCODCFO: TStringField;
    cdsFCFOComplCOMPLEMENTOS: TStringField;
    cdsFCFOComplRECCREATEDBY: TStringField;
    cdsFCFOComplRECCREATEDON: TSQLTimeStampField;
    cdsFCFOComplRECMODIFIEDBY: TStringField;
    cdsFCFOComplRECMODIFIEDON: TSQLTimeStampField;
    sqlFCFODEFCODCOLCFO: TSmallintField;
    cdsFCFODEFCODCOLCFO: TSmallintField;
    sqlFCFODESCRICAOCODRECEITA: TStringField;
    cdsFCFODESCRICAOCODRECEITA: TStringField;
    sqlCEP: TSQLDataSet;
    dspCEP: TDataSetProvider;
    cdsCEP: TClientDataSet;
    dtsCEP: TDataSource;
    cdsCEPCEP: TStringField;
    cdsCEPTIPO: TStringField;
    cdsCEPLOGRADOURO: TStringField;
    cdsCEPLOGRADOURO_SEM_ACENTO: TStringField;
    cdsCEPBAIRRO: TStringField;
    cdsCEPLOCALIDADE: TStringField;
    cdsCEPUF: TStringField;
    cdsCEPCODPAIS: TStringField;
    sqlFCFOComplCODCOLIGADA: TSmallintField;
    sqlFCFOComplCODCFO: TStringField;
    sqlFCFOComplCOMPLEMENTOS: TStringField;
    sqlFCFOComplRECCREATEDBY: TStringField;
    sqlFCFOComplRECCREATEDON: TSQLTimeStampField;
    sqlFCFOComplRECMODIFIEDBY: TStringField;
    sqlFCFOComplRECMODIFIEDON: TSQLTimeStampField;
    procedure cdsFCFOAfterInsert(DataSet: TDataSet);
    procedure cdsFCFOBeforePost(DataSet: TDataSet);
    procedure dtsFCFOStateChange(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
    procedure dspFCFOVinculoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsFCFOAfterScroll(DataSet: TDataSet);
    procedure cdsFCFODEFAfterInsert(DataSet: TDataSet);
    procedure cdsFCFODEFAfterEdit(DataSet: TDataSet);
    procedure dtsFCFOVinculoStateChange(Sender: TObject);
    procedure cdsFCFOVinculoAfterInsert(DataSet: TDataSet);
    procedure cdsFCFOVinculoBeforePost(DataSet: TDataSet);
    procedure dspFCFOGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dtsFCFODEFStateChange(Sender: TObject);
    procedure dtsFCFOComplStateChange(Sender: TObject);
  private
    { Private declarations }
    function getSequencialNatureza(Coligada:integer; CodCFO:string):integer;
    function getDescricaoPais(IdPais: integer): string;
  public
    { Public declarations }
    sqlPadrao: string;
    function RetornaValorAberto: Real;
    function RetornaRamoAtividade(Coligada: Integer; CodCFO: String): Integer;
    function RetornaUltimoFCFO: string;
    procedure CopiaEndereco;
    function RetornaNaturezaMovimento(CODCFO: String; IDNAT: Integer): Integer;
    function ExisteNaturezaVinculada(CodColigada, IdNat: integer; CodCFO: string): Boolean;
    function getNomeEstado(CodETD: string): string;
    procedure AbreTabelas;
  end;

var
  dmFCFO: TdmFCFO;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadFCFO, untFuncoes, udmPrincipal, untCadFCFOVinculo, System.StrUtils;

{$R *.dfm}

procedure TdmFCFO.cdsFCFOAfterInsert(DataSet: TDataSet);
begin
  cdsFCFOCODCOLIGADA.AsInteger := 0;
  cdsFCFOPAGREC.AsInteger := 1;
  cdsFCFOPESSOAFISOUJUR.AsString := 'F';
  cdsFCFOCGCCFO.EditMask := '999\.999\.999\-99;1;_';
  cdsFCFOATIVO.AsInteger := 1;

  cdsFCFOIDPAIS.AsInteger := 1;
  cdsFCFOPAIS.AsString := getDescricaoPais(1);

  cdsFCFOCONTRIBUINTE.AsInteger := 1;
  cdsFCFOLIMITECREDITO.AsInteger := 0;

  cdsFCFOIDCFO.AsInteger := GeraCodigo('IDCFO', 'F');
  cdsFCFOCODCFO.AsString := ZerosEsq(IntToStr(GeraCodigo('CODCFO','F')),6);
  cdsFCFODATACRIACAO.AsDatetime := Now;
  cdsFCFOUSUARIOCRIACAO.Value := fGetUsuario;
  cdsFCFOTIPOCONTRIBUINTEINSS.AsInteger := 0;

  cdsFCFOCOMPL.Close;
  cdsFCFOCOMPL.open;
  cdsFCFOCOMPL.Append;

  cdsFCFODEF.Close;
  cdsFCFODEF.open;
  cdsFCFODEF.Append;
  cdsFCFODEFCODRPR.Value := '00011';

end;

procedure TdmFCFO.cdsFCFOAfterScroll(DataSet: TDataSet);
begin
  if frmCadFCFO <> nil then
  begin
    frmCadFCFO.cbGlobal.OnClick := nil;
    if(cdsFCFOCODCOLIGADA.AsInteger = 0) then
      frmCadFCFO.cbGlobal.Checked := true
    else
      frmCadFCFO.cbGlobal.Checked := false;
    frmCadFCFO.cbGlobal.OnClick := frmCadFCFO.cbGlobalClick;
  end;
end;

procedure TdmFCFO.cdsFCFOBeforePost(DataSet: TDataSet);
begin
  if frmCadFCFO <> nil then
  begin
    with frmCadFCFO do
    begin
      if not ( cbGlobal.Checked ) then
        cdsFCFOCODCOLIGADA.AsInteger := fGetColigada
      else
        cdsFCFOCODCOLIGADA.AsInteger := 0;

      if ( cbComercio.Checked = True ) and ( cbIndustria.Checked = True ) and ( cbServicos.Checked = True ) then
        cdsFCFORAMOATIV.Value := 7
      else if ( cbComercio.Checked = True ) and ( cbServicos.Checked = True ) then
        cdsFCFORAMOATIV.Value := 5
      else if ( cbComercio.Checked = True ) and ( cbIndustria.Checked = True ) then
        cdsFCFORAMOATIV.Value := 3
      else if ( cbServicos.Checked = True ) and ( cbIndustria.Checked = True ) then
        cdsFCFORAMOATIV.Value := 6
      else if cbComercio.Checked = True then
        cdsFCFORAMOATIV.Value := 1
      else if cbIndustria.Checked = True then
        cdsFCFORAMOATIV.Value := 2
      else if cbServicos.Checked = True then
        cdsFCFORAMOATIV.Value := 4
      else if cbAssociacao.Checked = True then
        cdsFCFORAMOATIV.Value := 8
      else if cbProdutor.Checked = True then
        cdsFCFORAMOATIV.Value := 16;

      cdsFCFOPAIS.Value := dbePais_DESCRICAO.Text;
      cdsFCFOPAISPAGTO.Value := dbePaisPgto_DESCRICAO.Text;
      cdsFCFOPAISENTREGA.Value := dbePaisEntrega_DESCRICAO.Text;
    end;
  end;

  cdsFCFODATAULTALTERACAO.AsDateTime := Now;
  cdsFCFOUSUARIOALTERACAO.AsString := fGetUsuario;

end;

procedure TdmFCFO.cdsFCFODEFAfterEdit(DataSet: TDataSet);
begin
  cdsFCFODEFCODCOLCFO.Value := cdsFCFOCODCOLIGADA.Value ;
end;

procedure TdmFCFO.cdsFCFODEFAfterInsert(DataSet: TDataSet);
begin
  cdsFCFODEFCODCOLIGADA.Value := fGetColigada;
  cdsFCFODEFCODCFO.Value := cdsFCFOCODCFO.Value;
  cdsFCFODEFCODCOLCFO.Value := cdsFCFOCODCOLIGADA.Value;
end;

procedure TdmFCFO.cdsFCFOVinculoAfterInsert(DataSet: TDataSet);
begin
  cdsFCFOVinculoCODCOLIGADA.AsInteger := cdsFCFOCODCOLIGADA.AsInteger;
  cdsFCFOVinculoCODCFO.AsString := cdsFCFOCODCFO.AsString;
end;

procedure TdmFCFO.cdsFCFOVinculoBeforePost(DataSet: TDataSet);
begin
  if cdsFCFOVinculoNSEQ.IsNull then
    cdsFCFOVinculoNSEQ.AsInteger := getSequencialNatureza(cdsFCFOCODCOLIGADA.AsInteger, cdsFCFOCODCFO.AsString);
end;

procedure TdmFCFO.CopiaEndereco;
begin
  IF not (cdsFCFO.State in [dsEdit,dsInsert]) then cdsFCFO.Edit;

  cdsFCFORUAPGTO.Value := cdsFCFORUA.Value ;
  cdsFCFORUAENTREGA.Value := cdsFCFORUA.Value ;

  cdsFCFONUMEROPGTO.Value := cdsFCFONUMERO.Value ;
  cdsFCFONUMEROENTREGA.Value := cdsFCFONUMERO.Value ;

  cdsFCFOBAIRROPGTO.Value := cdsFCFOBAIRRO.Value;
  cdsFCFOBAIRROENTREGA.Value := cdsFCFOBAIRRO.Value;

  cdsFCFOCOMPLEMENTOPGTO.Value := cdsFCFOCOMPLEMENTO.Value;
  cdsFCFOCOMPLEMENTREGA.Value := cdsFCFOCOMPLEMENTO.Value;

  cdsFCFOCIDADEPGTO.Value := cdsFCFOCIDADE.Value;
  cdsFCFOCIDADEENTREGA.Value := cdsFCFOCIDADE.Value;

  cdsFCFOCODETDPGTO.Value := cdsFCFOCODETD.Value;
  cdsFCFOCODETDENTREGA.Value := cdsFCFOCODETD.Value;

  cdsFCFOCEPPGTO.Value := cdsFCFOCEP.Value;
  cdsFCFOCEPENTREGA.Value := cdsFCFOCEP.Value;

  cdsFCFOPAISPAGTO.Value := cdsFCFOPAIS.Value;
  cdsFCFOPAISENTREGA.Value := cdsFCFOPAIS.Value;

  cdsFCFONOMEESTADOPGTO.AsString    := cdsFCFONOMEESTADO.AsString;
  cdsFCFONOMEESTADOENTREGA.AsString := cdsFCFONOMEESTADO.AsString;

  cdsFCFOCODMUNICIPIOPGTO.Value := cdsFCFOCODMUNICIPIO.Value;
  cdsFCFOCODMUNICIPIOENTREGA.Value := cdsFCFOCODMUNICIPIO.Value;

  cdsFCFOTIPORUAPGTO.Value := cdsFCFOTIPORUA.Value;
  cdsFCFOTIPORUAENTREGA.Value := cdsFCFOTIPORUA.Value;

  cdsFCFOTIPOBAIRROPGTO.Value := cdsFCFOTIPOBAIRRO.Value;
  cdsFCFOTIPOBAIRROENTREGA.Value := cdsFCFOTIPOBAIRRO.Value;

  cdsFCFOTELEFONEPGTO.Value := cdsFCFOTELEFONE.Value;
  cdsFCFOTELEFONEENTREGA.Value := cdsFCFOTELEFONE.Value;

  cdsFCFOIDPAISPGTO.Value := cdsFCFOIDPAIS.Value;
  cdsFCFOIDPAISENTREGA.Value := cdsFCFOIDPAIS.Value;

  cdsFCFOEMAILPGTO.Value := cdsFCFOEMAIL.Value;
  cdsFCFOEMAILENTREGA.Value := cdsFCFOEMAIL.Value;
end;

procedure TdmFCFO.DataModuleCreate(Sender: TObject);
begin
  sqlPadrao := ' SELECT A.*, ' +
               '        B.DESCRICAO TIPOCLIENTE_FORNECEDOR, ' +
               '        D.NOME NOMEESTADO, ' +
               '        H.NOME NOMEESTADOPGTO, ' +
               '        I.NOME NOMEESTADOENTREGA, ' +
               '        L.DESCRICAO DESCRICAOCODRECEITA ' +
               ' FROM FCFO A (NOLOCK) ' +
               ' LEFT OUTER JOIN FTCF B ON B.CODTCF = A.CODTCF AND ( (B.CODCOLIGADA = A.CODCOLIGADA) OR (B.CODCOLIGADA = 0) ) ' +
               ' LEFT OUTER JOIN GETD D ON D.CODETD = A.CODETD ' +
               ' LEFT OUTER JOIN GETD H ON H.CODETD = A.CODETDPGTO ' +
               ' LEFT OUTER JOIN GETD I ON I.CODETD = A.CODETDENTREGA ' +
               ' LEFT OUTER JOIN FIRRF L ON L.CODRECEITA = A.CODRECEITA ' +
               ' WHERE ( (A.CODCOLIGADA = :PCOLIGADA) OR (A.CODCOLIGADA = 0) ) ';

  cdsTipoRua.Close;
  cdsTipoRua.Open;

  cdsTipoBairro.Close;
  cdsTipoBairro.Open;

end;

procedure TdmFCFO.dspFCFOGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'FCFO';
end;

procedure TdmFCFO.dspFCFOVinculoGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMVINCULANATUREZA';
end;

procedure TdmFCFO.dtsFCFOComplStateChange(Sender: TObject);
begin
  if dtsFCFOCompl.State in [dsInsert, dsEdit] then
    if (frmCadFCFO <> nil) then
      frmCadFCFO.PageControl1.ActivePageIndex := 1;
end;

procedure TdmFCFO.dtsFCFODEFStateChange(Sender: TObject);
begin
  if dtsFCFODEF.State in [dsInsert, dsEdit] then
    if (frmCadFCFO <> nil) then
      frmCadFCFO.PageControl1.ActivePageIndex := 1;
end;

procedure TdmFCFO.dtsFCFOStateChange(Sender: TObject);
begin
  if dtsFCFO.State = dsEdit then
    if (frmCadFCFO <> nil) then
      frmCadFCFO.PageControl1.ActivePageIndex := 1;
end;

procedure TdmFCFO.dtsFCFOVinculoStateChange(Sender: TObject);
begin
  if dtsFCFOVinculo.State = dsEdit then
    if (frmCadFCFOVinculo <> nil) then
      frmCadFCFOVinculo.PageControl1.ActivePageIndex := 1;
end;

function TdmFCFO.ExisteNaturezaVinculada(CodColigada, IdNat: integer;
  CodCFO: string): Boolean;
begin
  result := false;
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT TOP 1 IDNAT FROM CRMVINCULANATUREZA ' +
                   ' WHERE ((CODCOLIGADA = 0) OR (CODCOLIGADA = '+ IntToStr(CodColigada) + ' )) ' +
                   '   AND CODCFO = '+ QuotedStr(CodCFO)  +
                   '   AND IDNAT = '+ IntToStr(IdNat);
    Open;
    result := (not IsEmpty);
  end;
end;

function TdmFCFO.getDescricaoPais(IdPais: integer): string;
begin
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT DESCRICAO FROM GPAIS WHERE IDPAIS = ' + IntToStr(IdPais);
    sqlAux1.Open;
    result := sqlAux1.FieldByName('DESCRICAO').AsString;
  end;
end;

function TdmFCFO.getNomeEstado(CodETD: string): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT NOME FROM GETD WHERE CODETD = ' + QuotedStr(CodETD);
    Open;
    result := FieldByName('NOME').AsString;
  end;
end;

procedure TdmFCFO.AbreTabelas;
begin
  cdsFCFOCOMPL.Close;
  cdsFCFOCOMPL.Params[0].Value := cdsFCFOCODCFO.Value;
  cdsFCFOCOMPL.Params[1].Value := cdsFCFOCODCOLIGADA.Value;
  cdsFCFOCOMPL.open;
  cdsFCFODEF.Close;
  cdsFCFODEF.Params[0].Value := fGetColigada;
  cdsFCFODEF.Params[1].Value := cdsFCFOCODCFO.Value;
  cdsFCFODEF.open;
  cdsFCFOVinculo.Close;
  cdsFCFOVinculo.Params.ParamByName('PCODCFO').AsString := cdsFCFOCODCFO.AsString;
  cdsFCFOVinculo.Params.ParamByName('PCOLIGADA').AsInteger := cdsFCFOCODCOLIGADA.AsInteger;
  cdsFCFOVinculo.Open;
end;

function TdmFCFO.getSequencialNatureza(Coligada: integer;
  CodCFO: string): integer;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT ISNULL(MAX(NSEQ),0) + 1 PROXIMO FROM CRMVINCULANATUREZA WHERE CODCFO = ' + QuotedStr( CodCFO ) +
                   ' AND CODCOLIGADA = ' + IntToStr( Coligada );
    Open;

    result := FieldByName('PROXIMO').AsInteger;
  end;
end;

function TdmFCFO.RetornaNaturezaMovimento(CODCFO: String; IDNAT: Integer): Integer;
begin
  result := 0;
  with dmPrincipal.sqlAux1 do
    begin
      Close;
      CommandText := ' select count(IDNAT) regs ' +
                     ' from CRMMOVIMENTO '+
                     '  where ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
                     '   and CODCFO = '''+dmFCFO.cdsFCFOVinculoCODCFO.AsString+''' '+
                     '   and IDNAT = '+ IntToStr(dmFCFO.cdsFCFOVinculoIDNAT.AsInteger);
      Open;
      result := FieldByName('regs').AsInteger;
    end;
end;

function TdmFCFO.RetornaRamoAtividade(Coligada: Integer;
  CodCFO: String): Integer;
begin
  Result := -1;

  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT RAMOATIV FROM FCFO WHERE CODCFO = ' + QuotedStr(cdsFCFOCODCFO.Value) +
                                     ' AND ( CODCOLIGADA = 0 OR CODCOLIGADA = ' + IntToStr( fGetColigada ) + ' ) ';
  dmPrincipal.sqlAux1.Open;

  if not dmPrincipal.sqlAux1.IsEmpty then
    Result := dmPrincipal.sqlAux1.FieldByName('RAMOATIV').AsInteger;
end;

function TdmFCFO.RetornaUltimoFCFO: string;
begin
  result := '';

  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT MAX(CODCFO) CLIENTE_FORNECEDOR FROM FCFO ';
  dmPrincipal.sqlAux1.Open;

  result := dmPrincipal.sqlAux1.FIELDBYNAME( 'CLIENTE_FORNECEDOR' ).AsString;

end;

function TdmFCFO.RetornaValorAberto: Real;
begin
  Result := 0;
  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := ' SELECT ISNULL(SUM(ISNULL(A.VALORORIGINAL,0) + ISNULL(A.VALORMULTA,0) - ISNULL(A.VALORDESCONTO,0) + ISNULL(A.VALORJUROS,0)),0) VALORORIGINAL ' +
                                     ' FROM FLAN A ' +
                                     ' WHERE A.PAGREC = 1 ' +
                                     ' AND A.NFOUDUP <> 1 ' +
                                     ' AND STATUSLAN = 0 ' +
                                     ' AND CODCFO =  ' + QuotedStr(cdsFCFOCODCFO.Value) +
                                     ' AND CODCOLCFO =  ' + INTTOSTR(cdsFCFOCODCOLIGADA.Value) +
                                     ' AND A.CODCOLIGADA = 1 AND A.CODTDO NOT IN (''PRVF'',''PRVV'') ';

  dmPrincipal.sqlAux1.OPEN;

  if not dmPrincipal.sqlAux1.IsEmpty THEN
    Result := dmPrincipal.sqlAux1.fieldbyname('VALORORIGINAL').AsFloat;
end;

end.
