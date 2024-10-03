unit udmOrcamento;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.SqlExpr, Datasnap.Provider,
  Data.DB, Datasnap.DBClient, JvMemoryDataset, frxClass, frxExportPDF, frxDBSet,
  frxExportXLS, Vcl.ImgList, Vcl.Controls,StrUtils,generics.collections,Dialogs,
  Vcl.DdeMan, Data.DBXMSSQL, SimpleDS, System.ImageList,Datasnap.Midas;

type
  TdmOrcamento = class(TDataModule)
    dtsOrcamento: TDataSource;
    cdsOrcamento: TClientDataSet;
    cdsOrcamentoCODCOLIGADA: TIntegerField;
    cdsOrcamentoIDMOV: TIntegerField;
    cdsOrcamentoSTATUS: TStringField;
    cdsOrcamentoIDTIPOPEDIDO: TIntegerField;
    cdsOrcamentoDATAEMISSAO: TSQLTimeStampField;
    cdsOrcamentoDATAENTREGA: TSQLTimeStampField;
    cdsOrcamentoPRAZOENTREGA: TStringField;
    cdsOrcamentoCODFILIAL: TIntegerField;
    cdsOrcamentoCODCFO: TStringField;
    cdsOrcamentoCODCOLCFO: TIntegerField;
    cdsOrcamentoCODLOC: TStringField;
    cdsOrcamentoIDNAT: TIntegerField;
    cdsOrcamentoCODCPG: TStringField;
    cdsOrcamentoNUMPEDIDO: TStringField;
    cdsOrcamentoCODRPR: TStringField;
    cdsOrcamentoIDREVISAOORCAMENTO: TIntegerField;
    cdsOrcamentoCONTATOORCAMENTO: TStringField;
    cdsOrcamentoTIPOFRETE: TIntegerField;
    cdsOrcamentoCODTRA: TStringField;
    cdsOrcamentoHISTORICO: TMemoField;
    cdsOrcamentoUSUARIOCRIACAO: TStringField;
    cdsOrcamentoDATACRIACAO: TSQLTimeStampField;
    cdsOrcamentoUSUARIOALTERACAO: TStringField;
    cdsOrcamentoDATAALTERACAO: TSQLTimeStampField;
    cdsOrcamentoVALORBRUTO: TFMTBCDField;
    cdsOrcamentoVALORLIQUIDO: TFMTBCDField;
    cdsOrcamentoVALORIPI: TFMTBCDField;
    cdsOrcamentoVALORST: TFMTBCDField;
    cdsOrcamentoCOMISSAO: TFMTBCDField;
    cdsOrcamentoINTEGRADO: TStringField;
    cdsOrcamentoIDMOTIVO: TIntegerField;
    cdsOrcamentoCODTMV: TStringField;
    cdsOrcamentoSERIE: TStringField;
    cdsOrcamentoSTATUSORIGINAL: TStringField;
    cdsOrcamentoMOTIVOBLOQUEIO: TMemoField;
    cdsOrcamentoMOTIVODESBLOQUEIO: TMemoField;
    cdsOrcamentoUSUARIODESBLOQUEIO: TStringField;
    cdsOrcamentoDATADESBLOQUEIO: TSQLTimeStampField;
    cdsOrcamentoUSUARIOBLOQUEIO: TStringField;
    cdsOrcamentoDATABLOQUEIO: TSQLTimeStampField;
    cdsOrcamentoUSUARIOINTEGRACAO: TStringField;
    cdsOrcamentoDATAINTEGRACAO: TSQLTimeStampField;
    cdsOrcamentoIDMOVGERADO: TIntegerField;
    cdsOrcamentoNORDEMGERADO: TStringField;
    cdsOrcamentoUSUARIOESTORNO: TStringField;
    cdsOrcamentoDATAESTORNO: TSQLTimeStampField;
    cdsOrcamentoOBS: TMemoField;
    cdsOrcamentoDESCONTO: TFMTBCDField;
    cdsOrcamentocomentario: TMemoField;
    cdsOrcamentoIDFOLLOWUP: TIntegerField;
    cdsOrcamentoDATAFOLLOWUP: TSQLTimeStampField;
    cdsOrcamentoNOMECLIENTE: TStringField;
    cdsOrcamentoCNPJCLIENTE: TStringField;
    cdsOrcamentoNOMETRANSP: TStringField;
    cdsOrcamentoDESCRICAOTIPOPEDIDO: TStringField;
    cdsOrcamentoNOMEFILIAL: TStringField;
    cdsOrcamentoNOMELOCALESTOQUE: TStringField;
    cdsOrcamentoNOMENATUREZA: TStringField;
    cdsOrcamentoCODNATUREZA: TStringField;
    cdsOrcamentoDESCRICAOCPG: TStringField;
    cdsOrcamentoNOMEREPRESENTANTE: TStringField;
    cdsOrcamentoDESCRICAOREVISAO: TStringField;
    cdsOrcamentoDESCRICAOMOTIVO: TStringField;
    cdsOrcamentoFRETE: TStringField;
    cdsOrcamentoNOMETIPOMOVIMENTO: TStringField;
    cdsOrcamentoDESCRICAOSTATUS: TStringField;
    cdsOrcamentoDESCRICAOINTEGRADO: TStringField;
    cdsOrcamentoCIDADE: TStringField;
    cdsOrcamentoCODETD: TStringField;
    cdsOrcamentoDESCRICAOFOLLOWUP: TMemoField;
    cdsOrcamentoNUMEROMOV: TStringField;
    cdsOrcamentoSTATUSENG: TStringField;
    cdsOrcamentoEMBALAGEM: TStringField;
    cdsOrcamentoVOLUME: TIntegerField;
    cdsOrcamentoPESOLIQUIDO: TFMTBCDField;
    cdsOrcamentoPESOBRUTO: TFMTBCDField;
    cdsOrcamentoIDMOVSOL: TIntegerField;
    cdsOrcamentoDATAFECHAMENTO: TSQLTimeStampField;
    cdsOrcamentoDTPREVLIBERACAO: TSQLTimeStampField;
    cdsOrcamentoCODUSUPROJETISTA: TStringField;
    cdsOrcamentoDTSOLICITACAO: TSQLTimeStampField;
    cdsOrcamentoINICIOPROJETO: TSQLTimeStampField;
    cdsOrcamentoFIMPROJETO: TSQLTimeStampField;
    cdsOrcamentoTEMPOPROJETO: TTimeField;
    cdsOrcamentoTEMSOLICITACAO: TIntegerField;
    cdsOrcamentoMOTIVOPAUSA: TStringField;
    dspOrcamento: TDataSetProvider;
    sqlOrcamento: TSQLDataSet;
    sqlOrcamentoCODCOLIGADA: TIntegerField;
    sqlOrcamentoIDMOV: TIntegerField;
    sqlOrcamentoSTATUS: TStringField;
    sqlOrcamentoIDTIPOPEDIDO: TIntegerField;
    sqlOrcamentoDATAEMISSAO: TSQLTimeStampField;
    sqlOrcamentoDATAENTREGA: TSQLTimeStampField;
    sqlOrcamentoPRAZOENTREGA: TStringField;
    sqlOrcamentoCODFILIAL: TIntegerField;
    sqlOrcamentoCODCFO: TStringField;
    sqlOrcamentoCODCOLCFO: TIntegerField;
    sqlOrcamentoCODLOC: TStringField;
    sqlOrcamentoIDNAT: TIntegerField;
    sqlOrcamentoCODCPG: TStringField;
    sqlOrcamentoNUMPEDIDO: TStringField;
    sqlOrcamentoCODRPR: TStringField;
    sqlOrcamentoIDREVISAOORCAMENTO: TIntegerField;
    sqlOrcamentoCONTATOORCAMENTO: TStringField;
    sqlOrcamentoTIPOFRETE: TIntegerField;
    sqlOrcamentoCODTRA: TStringField;
    sqlOrcamentoHISTORICO: TMemoField;
    sqlOrcamentoUSUARIOCRIACAO: TStringField;
    sqlOrcamentoDATACRIACAO: TSQLTimeStampField;
    sqlOrcamentoUSUARIOALTERACAO: TStringField;
    sqlOrcamentoDATAALTERACAO: TSQLTimeStampField;
    sqlOrcamentoVALORBRUTO: TFMTBCDField;
    sqlOrcamentoVALORLIQUIDO: TFMTBCDField;
    sqlOrcamentoVALORIPI: TFMTBCDField;
    sqlOrcamentoVALORST: TFMTBCDField;
    sqlOrcamentoCOMISSAO: TFMTBCDField;
    sqlOrcamentoINTEGRADO: TStringField;
    sqlOrcamentoIDMOTIVO: TIntegerField;
    sqlOrcamentoCODTMV: TStringField;
    sqlOrcamentoSERIE: TStringField;
    sqlOrcamentoSTATUSORIGINAL: TStringField;
    sqlOrcamentoMOTIVOBLOQUEIO: TMemoField;
    sqlOrcamentoMOTIVODESBLOQUEIO: TMemoField;
    sqlOrcamentoUSUARIODESBLOQUEIO: TStringField;
    sqlOrcamentoDATADESBLOQUEIO: TSQLTimeStampField;
    sqlOrcamentoUSUARIOBLOQUEIO: TStringField;
    sqlOrcamentoDATABLOQUEIO: TSQLTimeStampField;
    sqlOrcamentoUSUARIOINTEGRACAO: TStringField;
    sqlOrcamentoDATAINTEGRACAO: TSQLTimeStampField;
    sqlOrcamentoIDMOVGERADO: TIntegerField;
    sqlOrcamentoNORDEMGERADO: TStringField;
    sqlOrcamentoUSUARIOESTORNO: TStringField;
    sqlOrcamentoDATAESTORNO: TSQLTimeStampField;
    sqlOrcamentoOBS: TMemoField;
    sqlOrcamentoDESCONTO: TFMTBCDField;
    sqlOrcamentocomentario: TMemoField;
    sqlOrcamentoIDFOLLOWUP: TIntegerField;
    sqlOrcamentoDATAFOLLOWUP: TSQLTimeStampField;
    sqlOrcamentoNUMEROMOV: TStringField;
    sqlOrcamentoSTATUSENG: TStringField;
    sqlOrcamentoEMBALAGEM: TStringField;
    sqlOrcamentoVOLUME: TIntegerField;
    sqlOrcamentoPESOLIQUIDO: TFMTBCDField;
    sqlOrcamentoPESOBRUTO: TFMTBCDField;
    sqlOrcamentoDATAFECHAMENTO: TSQLTimeStampField;
    sqlOrcamentoIDMOVSOL: TIntegerField;
    sqlOrcamentoTEMPOPROJETO: TTimeField;
    sqlOrcamentoINICIOPROJETO: TSQLTimeStampField;
    sqlOrcamentoFIMPROJETO: TSQLTimeStampField;
    sqlOrcamentoDTPREVLIBERACAO: TSQLTimeStampField;
    sqlOrcamentoCODUSUPROJETISTA: TStringField;
    sqlOrcamentoTEMSOLICITACAO: TIntegerField;
    sqlOrcamentoMOTIVOPAUSA: TStringField;
    sqlOrcamentoNOMECLIENTE: TStringField;
    sqlOrcamentoCNPJCLIENTE: TStringField;
    sqlOrcamentoNOMETRANSP: TStringField;
    sqlOrcamentoDESCRICAOTIPOPEDIDO: TStringField;
    sqlOrcamentoNOMEFILIAL: TStringField;
    sqlOrcamentoNOMELOCALESTOQUE: TStringField;
    sqlOrcamentoNOMENATUREZA: TStringField;
    sqlOrcamentoCODNATUREZA: TStringField;
    sqlOrcamentoDESCRICAOCPG: TStringField;
    sqlOrcamentoNOMEREPRESENTANTE: TStringField;
    sqlOrcamentoDESCRICAOREVISAO: TStringField;
    sqlOrcamentoDESCRICAOMOTIVO: TStringField;
    sqlOrcamentoNOMETIPOMOVIMENTO: TStringField;
    sqlOrcamentoFRETE: TStringField;
    sqlOrcamentoDESCRICAOSTATUS: TStringField;
    sqlOrcamentoDESCRICAOINTEGRADO: TStringField;
    sqlOrcamentoCIDADE: TStringField;
    sqlOrcamentoCODETD: TStringField;
    sqlOrcamentoDESCRICAOFOLLOWUP: TMemoField;
    sqlOrcamentoDTSOLICITACAO: TSQLTimeStampField;
    sqlItemOrcamento: TSQLDataSet;
    sqlItemOrcamentoCODCOLIGADA: TSmallintField;
    sqlItemOrcamentoIDMOV: TIntegerField;
    sqlItemOrcamentoNSEQITEM: TIntegerField;
    sqlItemOrcamentoIDPRD: TIntegerField;
    sqlItemOrcamentoCODUND: TStringField;
    sqlItemOrcamentoDESCRICAO: TStringField;
    sqlItemOrcamentoQUANTIDADE: TFMTBCDField;
    sqlItemOrcamentoSELECAOPRECO: TStringField;
    sqlItemOrcamentoVALORUNITARIO: TFMTBCDField;
    sqlItemOrcamentoVALORTOTAL: TFMTBCDField;
    sqlItemOrcamentoDATAENTREGA: TSQLTimeStampField;
    sqlItemOrcamentoPERCENTUALDESCONTO: TFMTBCDField;
    sqlItemOrcamentoVALORDESCONTO: TFMTBCDField;
    sqlItemOrcamentoDESENHO: TStringField;
    sqlItemOrcamentoHISTORICO: TMemoField;
    sqlItemOrcamentoBASEICMS: TFMTBCDField;
    sqlItemOrcamentoALIQUOTAICMS: TFMTBCDField;
    sqlItemOrcamentoVALORICMS: TFMTBCDField;
    sqlItemOrcamentoBASEIPI: TFMTBCDField;
    sqlItemOrcamentoALIQUOTAIPI: TFMTBCDField;
    sqlItemOrcamentoVALORIPI: TFMTBCDField;
    sqlItemOrcamentoBASEST: TFMTBCDField;
    sqlItemOrcamentoALIQUOTAST: TFMTBCDField;
    sqlItemOrcamentoVALORST: TFMTBCDField;
    sqlItemOrcamentoCODGRUPO: TStringField;
    sqlItemOrcamentoCODSUBGRUPO: TStringField;
    sqlItemOrcamentoVALORQUILO: TFMTBCDField;
    sqlItemOrcamentoVALORUNITORIGINAL: TFMTBCDField;
    sqlItemOrcamentoMEDIDAS: TStringField;
    sqlItemOrcamentovalormanual: TStringField;
    sqlItemOrcamentoobsOPC: TMemoField;
    sqlItemOrcamentoobsDigitada: TMemoField;
    sqlItemOrcamentoPESOLIQUIDO: TFMTBCDField;
    sqlItemOrcamentoCODIGOPRD: TStringField;
    sqlItemOrcamentoNOMEFANTASIA: TStringField;
    sqlItemOrcamentoCODIGOAUXILIAR: TStringField;
    sqlItemOrcamentoDESCRICAOGRUPO: TStringField;
    sqlItemOrcamentoDESCRICAOSUBGRUPO: TStringField;
    sqlItemOrcamentoENVIADO: TIntegerField;
    sqlItemOrcamentoVOLUME: TStringField;
    sqlItemOrcamentoQTDEBAIXADA: TFMTBCDField;
    sqlItemOrcamentoSALDO: TFMTBCDField;
    dspItemOrcamento: TDataSetProvider;
    cdsItemOrcamento: TClientDataSet;
    cdsItemOrcamentoSEL: TIntegerField;
    cdsItemOrcamentoCODCOLIGADA: TSmallintField;
    cdsItemOrcamentoIDMOV: TIntegerField;
    cdsItemOrcamentoNSEQITEM: TIntegerField;
    cdsItemOrcamentoIDPRD: TIntegerField;
    cdsItemOrcamentoCODUND: TStringField;
    cdsItemOrcamentoDESCRICAO: TStringField;
    cdsItemOrcamentoQUANTIDADE: TFMTBCDField;
    cdsItemOrcamentoSELECAOPRECO: TStringField;
    cdsItemOrcamentoVALORUNITARIO: TFMTBCDField;
    cdsItemOrcamentoVALORTOTAL: TFMTBCDField;
    cdsItemOrcamentoDATAENTREGA: TSQLTimeStampField;
    cdsItemOrcamentoPERCENTUALDESCONTO: TFMTBCDField;
    cdsItemOrcamentoVALORDESCONTO: TFMTBCDField;
    cdsItemOrcamentoDESENHO: TStringField;
    cdsItemOrcamentoHISTORICO: TMemoField;
    cdsItemOrcamentoBASEICMS: TFMTBCDField;
    cdsItemOrcamentoALIQUOTAICMS: TFMTBCDField;
    cdsItemOrcamentoVALORICMS: TFMTBCDField;
    cdsItemOrcamentoBASEIPI: TFMTBCDField;
    cdsItemOrcamentoALIQUOTAIPI: TFMTBCDField;
    cdsItemOrcamentoVALORIPI: TFMTBCDField;
    cdsItemOrcamentoBASEST: TFMTBCDField;
    cdsItemOrcamentoALIQUOTAST: TFMTBCDField;
    cdsItemOrcamentoVALORST: TFMTBCDField;
    cdsItemOrcamentoCODGRUPO: TStringField;
    cdsItemOrcamentoCODSUBGRUPO: TStringField;
    cdsItemOrcamentoVALORQUILO: TFMTBCDField;
    cdsItemOrcamentoVALORUNITORIGINAL: TFMTBCDField;
    cdsItemOrcamentoMEDIDAS: TStringField;
    cdsItemOrcamentovalormanual: TStringField;
    cdsItemOrcamentoobsOPC: TMemoField;
    cdsItemOrcamentoobsDigitada: TMemoField;
    cdsItemOrcamentoPESOLIQUIDO: TFMTBCDField;
    cdsItemOrcamentoCODIGOPRD: TStringField;
    cdsItemOrcamentoNOMEFANTASIA: TStringField;
    cdsItemOrcamentoCODIGOAUXILIAR: TStringField;
    cdsItemOrcamentoDESCRICAOGRUPO: TStringField;
    cdsItemOrcamentoDESCRICAOSUBGRUPO: TStringField;
    cdsItemOrcamentoENVIADO: TIntegerField;
    cdsItemOrcamentoVOLUME: TStringField;
    cdsItemOrcamentoQTDEBAIXADA: TFMTBCDField;
    cdsItemOrcamentoSALDO: TFMTBCDField;
    dtsItemOrcamento: TDataSource;
    sqlBarramentos: TSQLDataSet;
    sqlBarramentosid: TIntegerField;
    sqlBarramentoscodcoligada: TSmallintField;
    sqlBarramentosidmov: TIntegerField;
    sqlBarramentosnseqitem: TIntegerField;
    sqlBarramentosdescricao: TStringField;
    sqlBarramentosvalor: TFMTBCDField;
    sqlBarramentosqtde: TFMTBCDField;
    sqlBarramentosSEL: TSmallintField;
    sqlBarramentosTOTAL: TFMTBCDField;
    sqlBarramentosVALORORIGINAL: TFMTBCDField;
    dspBarramentos: TDataSetProvider;
    cdsBarramentos: TClientDataSet;
    cdsBarramentosid: TIntegerField;
    cdsBarramentoscodcoligada: TSmallintField;
    cdsBarramentosidmov: TIntegerField;
    cdsBarramentosnseqitem: TIntegerField;
    cdsBarramentosdescricao: TStringField;
    cdsBarramentosSEL: TSmallintField;
    cdsBarramentosvalor: TFMTBCDField;
    cdsBarramentosqtde: TFMTBCDField;
    cdsBarramentosTOTAL: TFMTBCDField;
    cdsBarramentosVALORORIGINAL: TFMTBCDField;
    cdsBarramentosTOTALGERAL: TAggregateField;
    cdsBarramentosTOTALGERALORIGINAL: TAggregateField;
    dtsBarramentos: TDataSource;
    sqlSerie: TSQLDataSet;
    dspSerie: TDataSetProvider;
    cdsSerie: TClientDataSet;
    dtsSerie: TDataSource;
    dtsExtra: TDataSource;
    sqlExtra: TSQLDataSet;
    sqlExtraid: TIntegerField;
    sqlExtracodcoligada: TSmallintField;
    sqlExtraidmov: TIntegerField;
    sqlExtranseqitem: TIntegerField;
    sqlExtradescricao: TStringField;
    sqlExtravalor: TFMTBCDField;
    sqlExtraqtde: TFMTBCDField;
    sqlExtraVALORORIGINAL: TFMTBCDField;
    sqlExtraTOTAL: TFMTBCDField;
    sqlExtraIDPRD: TIntegerField;
    dspExtra: TDataSetProvider;
    cdsExtra: TClientDataSet;
    cdsExtraid: TIntegerField;
    cdsExtracodcoligada: TSmallintField;
    cdsExtraidmov: TIntegerField;
    cdsExtranseqitem: TIntegerField;
    cdsExtradescricao: TStringField;
    cdsExtravalor: TFMTBCDField;
    cdsExtraqtde: TFMTBCDField;
    cdsExtraVALORORIGINAL: TFMTBCDField;
    cdsExtraTOTAL: TFMTBCDField;
    cdsExtraSEL: TIntegerField;
    cdsExtraIDPRD: TIntegerField;
    AggregateField1: TAggregateField;
    dsPadraoParcial: TDataSource;
    dspPadraoParcial: TDataSetProvider;
    sqlPadraoParcial: TSQLDataSet;
    sqlPadraoParcialIDMOV: TIntegerField;
    sqlPadraoParcialID_CRMESTRUVENDA: TIntegerField;
    sqlPadraoParcialID: TIntegerField;
    sqlPadraoParcialQTDE: TFMTBCDField;
    sqlPadraoParcialVALOR: TFMTBCDField;
    sqlPadraoParcialVALORORIGINAL: TFMTBCDField;
    sqlPadraoParcialNSEQITEM: TIntegerField;
    sqlPadraoParcialDESCRICAO: TStringField;
    sqlPadraoParcialIDPRD: TIntegerField;
    sqlPadraoParcialIDORIGEM: TIntegerField;
    sqlPadraoParcialIDPEDIDO: TIntegerField;
    cdsPadraoParcial: TClientDataSet;
    cdsPadraoParcialSEL: TIntegerField;
    cdsPadraoParcialIDMOV: TIntegerField;
    cdsPadraoParcialID_CRMESTRUVENDA: TIntegerField;
    cdsPadraoParcialID: TIntegerField;
    cdsPadraoParcialQTDE: TFMTBCDField;
    cdsPadraoParcialVALOR: TFMTBCDField;
    cdsPadraoParcialVALORORIGINAL: TFMTBCDField;
    cdsPadraoParcialNSEQITEM: TIntegerField;
    cdsPadraoParcialDESCRICAO: TStringField;
    cdsPadraoParcialIDPRD: TIntegerField;
    cdsPadraoParcialENVIADO: TIntegerField;
    cdsPadraoParcialIDORIGEM: TIntegerField;
    cdsPadraoParcialIDPEDIDO: TIntegerField;
    sqlExtraParcial: TSQLDataSet;
    IntegerField1: TIntegerField;
    SmallintField1: TSmallintField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    StringField1: TStringField;
    FMTBCDField1: TFMTBCDField;
    FMTBCDField2: TFMTBCDField;
    FMTBCDField3: TFMTBCDField;
    FMTBCDField4: TFMTBCDField;
    IntegerField4: TIntegerField;
    sqlExtraParcialENVIADO: TIntegerField;
    sqlExtraParcialIDORIGEM: TIntegerField;
    sqlExtraParcialIDPEDIDO: TIntegerField;
    dspExtraParcial: TDataSetProvider;
    dsExtraParcial: TDataSource;
    cdsExtraParcial: TClientDataSet;
    cdsExtraParcialSEL: TIntegerField;
    cdsExtraParcialid: TIntegerField;
    cdsExtraParcialcodcoligada: TSmallintField;
    cdsExtraParcialidmov: TIntegerField;
    cdsExtraParcialnseqitem: TIntegerField;
    cdsExtraParcialdescricao: TStringField;
    cdsExtraParcialvalor: TFMTBCDField;
    cdsExtraParcialqtde: TFMTBCDField;
    cdsExtraParcialVALORORIGINAL: TFMTBCDField;
    cdsExtraParcialTOTAL: TFMTBCDField;
    cdsExtraParcialIDPRD: TIntegerField;
    cdsExtraParcialENVIADO: TIntegerField;
    cdsExtraParcialIDORIGEM: TIntegerField;
    cdsExtraParcialIDPEDIDO: TIntegerField;
    tblPadrao: TJvMemoryData;
    tblPadraoID: TIntegerField;
    tblPadraoDescricao: TStringField;
    tblPadraoValor: TFloatField;
    tblPadraoMarcado: TStringField;
    tblPadraoid_crmEstruVenda: TIntegerField;
    tblPadraoqtde: TFloatField;
    tblPadraotot: TFloatField;
    tblPadraoPRODUTOS: TIntegerField;
    tblPadraoIDPRD: TIntegerField;
    tblPadraoVALORORIGINAL: TFloatField;
    tblPadraoSEL: TIntegerField;
    dtsPadrao: TDataSource;
    qryPrdAcessorios: TSQLQuery;
    qryPrdAcessoriosID: TIntegerField;
    qryPrdAcessoriosDESCRICAO: TStringField;
    qryPrdAcessoriosvalor: TFMTBCDField;
    qryPrdAcessoriosqtde: TFMTBCDField;
    qryPrdAcessoriosIDPRD: TIntegerField;
    qryPrdAcessoriosCODCOLPRD: TIntegerField;
    sqlOrcamentoPINTURAEXTINT: TStringField;
    sqlOrcamentoPLACAMONTAGEM: TStringField;
    sqlOrcamentoBASESOLEIRA: TStringField;
    sqlOrcamentoESPECIALPINTURAEXTINT: TStringField;
    sqlOrcamentoESPECIALPLACAMONTAGEM: TStringField;
    sqlOrcamentoESPECIALBASESOLEIRA: TStringField;
    sqlOrcamentoCAMADAMEDIATEMPO: TStringField;
    sqlOrcamentoCAMADAMEDIAABRIGADO: TStringField;
    sqlOrcamentoESPECIALPINTURAEXTINT2: TStringField;
    sqlOrcamentoFUNDOPRIMER: TIntegerField;
    cdsOrcamentoPINTURAEXTINT: TStringField;
    cdsOrcamentoPLACAMONTAGEM: TStringField;
    cdsOrcamentoBASESOLEIRA: TStringField;
    cdsOrcamentoESPECIALPINTURAEXTINT: TStringField;
    cdsOrcamentoESPECIALPLACAMONTAGEM: TStringField;
    cdsOrcamentoESPECIALBASESOLEIRA: TStringField;
    cdsOrcamentoCAMADAMEDIATEMPO: TStringField;
    cdsOrcamentoCAMADAMEDIAABRIGADO: TStringField;
    cdsOrcamentoESPECIALPINTURAEXTINT2: TStringField;
    cdsOrcamentoFUNDOPRIMER: TIntegerField;
    sqlOrcamentoCAMADAMEDIA: TStringField;
    cdsOrcamentoCAMADAMEDIA: TStringField;
    sqlOrcamentoCAMADAENCONTRADA1: TStringField;
    sqlOrcamentoCAMADAENCONTRADA2: TStringField;
    sqlOrcamentoESPECIALLOTE: TStringField;
    cdsOrcamentoCAMADAENCONTRADA1: TStringField;
    cdsOrcamentoCAMADAENCONTRADA2: TStringField;
    cdsOrcamentoESPECIALLOTE: TStringField;
    sqlExtraINCLUSAOPC: TSmallintField;
    cdsExtraINCLUSAOPC: TSmallintField;
    sqlOrcamentoGRAUPROTECAO: TStringField;
    sqlOrcamentoFORMACONSTRUTIVA: TStringField;
    cdsOrcamentoGRAUPROTECAO: TStringField;
    cdsOrcamentoFORMACONSTRUTIVA: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure dtsItemOrcamentoStateChange(Sender: TObject);
    procedure dtsOrcamentoStateChange(Sender: TObject);
    procedure dtsExtraStateChange(Sender: TObject);
    procedure dspOrcamentoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dspItemOrcamentoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsOrcamentoBeforePost(DataSet: TDataSet);
    procedure cdsBarramentosAfterInsert(DataSet: TDataSet);
    procedure cdsOrcamentoBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsOrcamentoBeforeEdit(DataSet: TDataSet);
    procedure cdsOrcamentoAfterScroll(DataSet: TDataSet);
    procedure cdsOrcamentoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsOrcamentoAfterInsert(DataSet: TDataSet);
    procedure cdsItemOrcamentoIDPRDChange(Sender: TField);
    procedure cdsItemOrcamentoBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsBarramentosBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsBarramentosBeforeEdit(DataSet: TDataSet);
    procedure cdsExtraAfterEdit(DataSet: TDataSet);
    procedure cdsExtraAfterInsert(DataSet: TDataSet);
    procedure cdsExtraAfterPost(DataSet: TDataSet);
    procedure cdsExtraBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsExtraBeforeEdit(DataSet: TDataSet);
    procedure cdsItemOrcamentoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsItemOrcamentoAfterInsert(DataSet: TDataSet);
    procedure cdsItemOrcamentoBeforeEdit(DataSet: TDataSet);
    procedure cdsItemOrcamentoBeforeInsert(DataSet: TDataSet);
    procedure cdsPadraoParcialCalcFields(DataSet: TDataSet);
    procedure tblPadraoAfterEdit(DataSet: TDataSet);
    procedure tblPadraoAfterPost(DataSet: TDataSet);
    procedure tblPadraoCalcFields(DataSet: TDataSet);
  private
   {Private declarations }
    function getDescricaoTipoPedido(Coligada, IdTipoPedido: Integer): string;
    function getNomeFantasiaFilial(Coligada, Filial: Integer): string;
    function getNomeLocal(Coligada,Filial: Integer; Local: String): string;
    function getDescricaoRevisao(Coligada, Revisao: Integer): string;
    function getDescricaoMotivo(Coligada, IdMotivo: Integer): string;
  public
    { Public declarations }
    sqlPadrao, sqlPadraoRelMov, sqlPadraoRelItens, sqlReposicao,sqlReposicaoPadrao: string;
    function getNomeTipoMovimento(Coligada: integer; CodTipoMov: string): string;
    function calculaDesconto(nColigada, nIdMov, nSeqItem: integer; DescontoItem, DescontoGeral: Real):Real;
    procedure pCarregaAcessorios();
    procedure filtraitempedido;
    function PedidosGerados(CodColigada, IdMov: Integer; NumeroMov: String): Integer;
    function RetornaPedidoOriginal(NumMov :String) : Integer;
    function ItemDesmembrado (idmov,nseqitem:Integer):Boolean;
    function PadraoDesmembrado (id :Integer):Boolean;
    function ExtraDesmembrado (id :Integer):Boolean;
    procedure AtualizaPadraoGerado(id:Integer; qtde :Double);
    procedure ExcluiPadraoGerado(id :Integer);
    procedure IncluiNovoPadrao (idestrutura,idmovdestino: Integer);
    procedure AtualizaExtraGerado(id :Integer; qtde: double);
    procedure ExcluiExtraGerado(id :Integer);
    procedure IncluiNovoExtra (id :Integer);
    procedure AtualizaTotalGerado (idmov :Integer);
    function RetornaIdMovDestino(idmovorigem :Integer): Integer;
    function fMovimentoGerado():Boolean;
    procedure AtualizaPedidoGerado(idmov :Integer);
    procedure AtualizaEstoqueFichaItem(idficha,qtde :Integer);
  end;

var
  dmOrcamento: TdmOrcamento;
  bedit :Boolean;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadOrcamento, untFuncoes, untPrincipal, untCadItemOrcamento, udmPrincipal,
  Vcl.Forms, Winapi.Windows,untEditaSolCompra,untCopiaPedido,
  untCadRepoEstoqueFicha;

{$R *.dfm}

procedure TdmOrcamento.AtualizaEstoqueFichaItem(idficha, qtde: Integer);
var
  sSQL :String;
begin
  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE + ' + InttoStr(qtde)  +
          ' WHERE IDFICHATECNICA = ' + IntToStr(idficha);

  SQLExecute(sSQL);
end;

procedure TdmOrcamento.AtualizaExtraGerado(id: Integer; qtde: double);
var
  txt: String;
  qAux :TSQLQuery;
  iditem,idmov :Integer;
begin
   CriaQuery(qAux);

   txt := 'select A.id, '+
                    'A.codcoligada, '+
                    'A.idmov, '+
                    'A.nseqitem, '+
                    'A.descricao, '+
                    'A.valor, '+
                    'A.valorOriginal, '+
                    'A.qtde, ' +
                    'isnull(A.idprd,0)idprd, '+
                    'A.enviado, ' +
                    'I.QUANTIDADE QTDEITEM ' +
               'from crmPedItemAcess2 A '+
               ' INNER JOIN CRMITEMMOVIMENTO I ON A.CODCOLIGADA = I.CODCOLIGADA AND A.IDMOV = I.IDMOV ' +
               ' AND A.NSEQITEM = I.NSEQITEM ' +
               ' WHERE A.CODCOLIGADA = '+IntToStr(fGetColigada)+' '+
               ' AND A.ID = '+IntToStr(id)+' ';

   qAux.sql.text := txt;

   qAux.Open;

   With qAux do
   begin
     txt := ' UPDATE CRMPEDITEMACESS2 SET DESCRICAO = ' + QuotedStr(FieldByName('DESCRICAO').AsString) + ',' +
            ' QTDE = ' + FormataFloatSQL(FieldByName('QTDE').AsFloat * qtde) + ',' +
            ' VALOR = ' +  FormataFloatSQL(FieldByName('VALOR').AsFloat) + ',' +
            ' VALORORIGINAL = ' + FormataFloatSQL(FieldByName('VALORORIGINAL').AsFloat) +
            ' WHERE IDORIGEM = ' + IntToStr(id);
          SQLExecute(txt);
   end;

   FreeAndNil(qAux);
end;

procedure TdmOrcamento.AtualizaPadraoGerado(id:Integer; qtde :Double);
var
  qAux :TSQLQuery;
  sSQL: String;
  idestrutura :Integer;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT ID FROM CRMESTRUVENDAPRODUTOS (NOLOCK) WHERE IDORIGEM = ' + IntToStr(id);
  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.IsEmpty then
  begin
    FreeAndNil(qAux);
    Exit;
  end;

  idestrutura := qAux.Fields[0].AsInteger;


  sSQL := ' UPDATE CRMPEDITEMACESS SET QTDE = ' + FloatToStr(qtde) +
          ' WHERE ID_CRMESTRUVENDA = ' + Inttostr(idestrutura);

  SQLExecute(sSQL);

  sSQL := ' UPDATE CRMESTRUVENDAPRODUTOS SET QTDE = ' + FloatToStr(qtde) +
          ' WHERE ID = ' + Inttostr(idestrutura);

  SQLExecute(sSQL);

  FreeAndNil(qAux);
end;

procedure TdmOrcamento.AtualizaPedidoGerado(idmov: Integer);
var
  qAux :TSQLQuery;
  sHistorico,sObs,sSQL,NumMov :String;
  dDataEntrega :TDateTime;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT NUMEROMOV,HISTORICO,OBS,DATAENTREGA FROM CRMMOVIMENTO ' +
                   ' WHERE IDMOV = ' + IntToStr(idmov);
  qAux.Open;

  NumMov := qAux.Fields[0].AsString;
  sHistorico := qAux.Fields[1].AsString;
  sObs := qAux.Fields[2].AsString;
  dDataEntrega := qAux.Fields[3].AsDateTime;


  sSQL := ' UPDATE CRMMOVIMENTO SET HISTORICO = :HISTORICO, ' +
          ' OBS = :OBS,DATAENTREGA = :DATAENTREGA ' +
          ' WHERE NUMEROMOV LIKE (' + QuotedStr(NumMov + '%')+ ')';

  qAux.Close;
  qAux.SQL.Text := sSQL;

  qAux.ParamByName('HISTORICO').AsString := sHistorico;
  qAux.ParamByName('OBS').AsString := sObs;
  qAux.ParamByName('DATAENTREGA').AsDateTime := dDataEntrega;

  qAux.ExecSQL();

  FreeAndNil(qAux);

end;

procedure TdmOrcamento.AtualizaTotalGerado(idmov: Integer);
var
  sSQl :String;
  qAux :TSQLQuery;
  ValorBruto,ValorLiquido,ValorIPI :Double;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT ISNULL( SUM(VALORTOTAL) ,0) VALORBRUTO, ISNULL( ISNULL(SUM(VALORST),0),0) VALORLIQUIDO, ISNULL( ROUND(SUM(VALORIPI),2) ,0) VALORIPI FROM CRMITEMMOVIMENTO (NOLOCK) WHERE IDMOV = ' + IntToStr(idmov);

  qAux.Open;

  ValorBruto := qAux.Fields[0].AsFloat;
  ValorLiquido := qAux.Fields[1].AsFloat;
  ValorIPI := qAux.Fields[2].AsFloat;

  // aqui, verificar
  with dmOrcamento do
  begin

    if not (cdsOrcamento.State in [dsEdit, dsInsert]) then
      cdsOrcamento.Edit;

    cdsOrcamentoVALORBRUTO.AsFloat   := ValorBruto; //sqlAux.FieldByName('VTOTAL').AsFloat;
    cdsOrcamentoVALORIPI.AsFloat     := ValorIPI; //sqlAux.FieldByName('VTIPI').AsFloat;
    cdsOrcamentoVALORST.AsFloat      := ValorLiquido; //sqlAux.FieldByName('VTST').AsFloat;
    cdsOrcamentoVALORLIQUIDO.AsFloat := cdsOrcamentoVALORBRUTO.AsFloat + cdsOrcamentoVALORIPI.AsFloat + cdsOrcamentoVALORST.AsFloat;
  end;

 // qAux.Close;
 // qAux.SQL.Text := 'SELECT IDMOVDESTINO FROM CRMMOVRELAC WHERE IDMOVORIGEM = ' + IntToStr(idmov);
 // qAux.Open;

 // if not (qAux.IsEmpty) then
 // begin
    SQLExecute(' UPDATE CRMMOVIMENTO SET ' +
               '  VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(ValorLiquido), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
               ' ,VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(ValorBruto), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
               ' ,VALORIPI = ' + StringReplace(StringReplace(FloatToStr(ValorIPI), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
               ' WHERE IDMOV = ' + IntToStr(idmov) );
 // end;

  FreeAndNil(qAux);
end;

function TdmOrcamento.calculaDesconto(nColigada, nIdMov, nSeqItem: integer;
  DescontoItem, DescontoGeral: Real): Real;
begin
  with dmPrincipal.sqlAux3 do
  begin
    Close;
    CommandText := ' UPDATE crmPedItemAcess SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ) , 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    CommandText := ' UPDATE CRMESTRUVENDAPRODUTOS SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ) , 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITMMOV = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    CommandText := ' UPDATE crmPedItemAcess2 SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ), 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    CommandText := ' UPDATE crmPedItemAcessBARRAMENTOS SET VALOR = ROUND((VALORORIGINAL * ' + FormataFloatSQL(1-DescontoItem/100) + ' * ' + FormataFloatSQL(1-DescontoGeral/100) + ' ), 2) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr(nColigada) +
                   '   AND IDMOV = ' + IntToStr(nIDMOV) +
                   '   AND NSEQITEM = ' + IntToStr(nSeqItem);
    ExecSQL;

    Close;
    CommandText := ' SELECT SUM(ISNULL(TOTAL,0)) PRECOLIQUIDO FROM ( ' +

                   ' SELECT (VALOR * QTDE) TOTAL from CRMESTRUVENDAPRODUTOS ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and NSEQITMMOV = ' + IntToStr(nSeqItem) +

                   ' UNION ALL ' +

                   ' SELECT (VALOR * qtde) TOTAL from crmPedItemAcess2 ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and nseqitem = ' + IntToStr(nSeqItem) +

                   ' UNION ALL ' +

                   ' SELECT (VALOR*QTDE) TOTAL from crmPedItemAcessBARRAMENTOS ' +
                   ' WHERE codcoligada = ' + IntToStr(nColigada) +
                   '   and idmov = ' + IntToStr(nIdMov) +
                   '   and nseqitem = ' + IntToStr(nSeqItem) +

                   ' ) TABELA ';
    Open;
    if frmCadItemOrcamento <> nil then
    begin
      frmCadItemOrcamento.pAtualizaAcessorios(false);
      cdsBarramentos.Close;
      cdsBarramentos.Params[0].AsInteger := nColigada;
      cdsBarramentos.Params[1].AsInteger := nIdMov;
      cdsBarramentos.Params[2].AsInteger := nSeqItem;
      cdsBarramentos.Open;
    end;
    Result := FieldByName('PRECOLIQUIDO').AsFloat;
  end;
end;


procedure TdmOrcamento.cdsBarramentosAfterInsert(DataSet: TDataSet);
var id: Integer;
begin
  id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
  cdsBarramentosid.AsInteger := id;
  cdsBarramentosSEL.AsInteger := 1;
  cdsBarramentoscodcoligada.AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
  cdsBarramentosidmov.AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
  cdsBarramentosnseqitem.AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
end;



procedure TdmOrcamento.cdsBarramentosBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmOrcamento.cdsBarramentosBeforeEdit(DataSet: TDataSet);
begin
  if cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Pedido Integrado! Não pode alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

 { if cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Pedido com Status do Processo Iniciado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }
end;



procedure TdmOrcamento.cdsExtraAfterEdit(DataSet: TDataSet);
begin
  if frmCadItemOrcamento <> nil then
  with frmCadItemOrcamento do
  begin
    if not(EmMontagem) then
      AlteradoExt := true;
  end;
end;



procedure TdmOrcamento.cdsExtraAfterInsert(DataSet: TDataSet);
var id: Integer;
begin
  id := GeraCodigo('IDPedI_EV2', 'C');
  cdsExtraid.AsInteger := id;
  cdsExtracodcoligada.AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
  cdsExtraidmov.AsInteger := cdsItemOrcamentoIDMOV.AsInteger;
  cdsExtranseqitem.AsInteger := cdsItemOrcamentoNSEQITEM.AsInteger;
end;


procedure TdmOrcamento.cdsExtraAfterPost(DataSet: TDataSet);
begin
  if frmCadItemOrcamento <> nil then
  with frmCadItemOrcamento do
  begin
    if not(EmMontagem) then
      AlteradoExt := true;
  end;
end;


procedure TdmOrcamento.cdsExtraBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;




procedure TdmOrcamento.cdsExtraBeforeEdit(DataSet: TDataSet);
begin
 { if ExtraDesmembrado(cdsExtraid.AsInteger) then
  begin
    Application.MessageBox('Item desmembrado! Não pode alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;    }

  if cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Pedido Integrado! Não pode alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  {if cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Pedido com Status do Processo Iniciado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;     }
end;




procedure TdmOrcamento.cdsItemOrcamentoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if frmCadItemOrcamento <> NIl then
    frmCadItemOrcamento.pRefresh;
end;

procedure TdmOrcamento.cdsItemOrcamentoAfterInsert(DataSet: TDataSet);
begin
  cdsItemOrcamentoCODCOLIGADA.AsInteger := cdsOrcamentoCODCOLIGADA.AsInteger;
  cdsItemOrcamentoIDMOV.AsInteger := cdsOrcamentoIDMOV.AsInteger;
  cdsItemOrcamentoDATAENTREGA.AsDateTime := cdsOrcamentoDATAENTREGA.AsDateTime;
  cdsItemOrcamentovalormanual.AsString := 'N';
  cdsItemOrcamentoENVIADO.AsInteger := 0;

  if cdsOrcamento.State = dsInsert then
    cdsItemOrcamentoIDMOV.AsInteger := frmPrincipal.idmov
  else
    cdsItemOrcamentoIDMOV.AsInteger := cdsOrcamentoIDMOV.AsInteger;

  dmPrincipal.sqlAux1.Close;
  dmPrincipal.sqlAux1.CommandText := 'SELECT ISNULL(MAX(NSEQITEM),0) + 1 ULTIMO FROM CRMITEMMOVIMENTO WHERE CODCOLIGADA = '+IntToStr(cdsItemOrcamentoCODCOLIGADA.AsInteger);

  if cdsOrcamento.State = dsInsert then
    dmPrincipal.sqlAux1.CommandText := dmPrincipal.sqlAux1.CommandText + ' AND IDMOV = '+IntToStr(frmPrincipal.idmov )
  else
    dmPrincipal.sqlAux1.CommandText := dmPrincipal.sqlAux1.CommandText + ' AND IDMOV = '+IntToStr(cdsOrcamentoIDMOV.AsInteger);

  dmPrincipal.sqlAux1.Open;
  cdsItemOrcamentoNSEQITEM.AsInteger := dmPrincipal.sqlAux1.FieldByName('ULTIMO').AsInteger;
  dmPrincipal.sqlAux1.Close;
end;

procedure TdmOrcamento.cdsItemOrcamentoBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;



procedure TdmOrcamento.cdsItemOrcamentoBeforeEdit(DataSet: TDataSet);
begin
  {if ItemDesmembrado(cdsItemOrcamentoIDMOV.AsInteger,cdsItemOrcamentoNSEQITEM.AsInteger)  then
  begin
    Application.MessageBox('Item desmembrado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }



  if cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Pedido Integrado! Não pode alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

  {if cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Pedido com Status do Processo Iniciado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;  }
end;


procedure TdmOrcamento.cdsItemOrcamentoBeforeInsert(DataSet: TDataSet);
begin
  if cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Pedido Integrado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

{  if cdsOrcamentoSTATUSENG.AsString = 'Concluído' then
  begin
    Application.MessageBox('Pedido com Status do Processo Iniciado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }
end;


procedure TdmOrcamento.cdsItemOrcamentoIDPRDChange(Sender: TField);
begin
  if frmCadItemOrcamento <> nil then
    frmCadItemOrcamento.pTrocouPrd;
end;


procedure TdmOrcamento.cdsPadraoParcialCalcFields(DataSet: TDataSet);
begin
  if cdsPadraoParcialSEL.IsNull then
    cdsPadraoParcialSEL.AsInteger := 0;

end;

procedure TdmOrcamento.cdsOrcamentoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  if  fMovimentoGerado then
    AtualizaPedidoGerado(cdsOrcamentoIDMOV.AsInteger);

  if frmCadOrcamento <> NIl then
    frmCadOrcamento.pRefresh;
end;

procedure TdmOrcamento.cdsOrcamentoAfterInsert(DataSet: TDataSet);
begin
  frmPrincipal.idmov := GeraCodigo('PVP000000', 'T');
  cdsOrcamentoIDMOV.AsInteger := frmPrincipal.idmov;
  cdsOrcamentoNUMEROMOV.AsString := Format('%6.6d',[cdsOrcamentoIDMOV.AsInteger]);

  cdsOrcamentoCODFILIAL.AsInteger := 1;
  cdsOrcamentoNOMEFILIAL.AsString := getNomeFantasiaFilial(fGetColigada, 1);
  cdsOrcamentoDATAEMISSAO.AsDateTime := TRUNC(Now);

  cdsOrcamentoSTATUS.AsString := 'Orçamento';
  cdsOrcamentoTIPOFRETE.AsInteger := 9;
  cdsOrcamentoCODLOC.AsString := '001';
  cdsOrcamentoNOMELOCALESTOQUE.AsString := getNomeLocal(fGetColigada, 1, '001');

  cdsOrcamentoIDTIPOPEDIDO.Value := 1;
  cdsOrcamentoDESCRICAOTIPOPEDIDO.AsString := getDescricaoTipoPedido(fGetColigada, 1);
  cdsOrcamentoCODTMV.Value := '2.1.32';
  cdsOrcamentoNOMETIPOMOVIMENTO.AsString := getNomeTipoMovimento(fGetColigada, '2.1.32');
  cdsOrcamentoIDREVISAOORCAMENTO.AsInteger := 1;
  cdsOrcamentoDESCRICAOREVISAO.AsString := getDescricaoRevisao(fGetColigada, 1);
  cdsOrcamentoPRAZOENTREGA.AsString := '0';
  cdsOrcamentoDESCONTO.AsFloat := 0;

  cdsOrcamentoIDMOTIVO.AsInteger := 23;
  cdsOrcamentoDESCRICAOMOTIVO.AsString := getDescricaoMotivo(fGetColigada, 23);

  cdsOrcamentoSERIE.AsString := 'PRD';
  cdsOrcamentoCODCOLIGADA.AsInteger := fGetColigada;
  cdsOrcamentoDATACRIACAO.AsDateTime := TRUNC(NOW);
  cdsOrcamentoUSUARIOCRIACAO.AsString := fGetUsuario;
  cdsOrcamentoINTEGRADO.AsString := 'N';

  cdsSerie.Close;
  cdsSerie.Params[0].Value := cdsOrcamentoCODTMV.AsString;
  cdsSerie.Params[1].Value := fGetColigada;
  cdsSerie.Open;
  cdsOrcamentoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;
end;


procedure TdmOrcamento.cdsOrcamentoAfterScroll(DataSet: TDataSet);
var
  nSeq: integer;
begin
  if not DataSet.ControlsDisabled then
  begin
    if frmCadOrcamento <> nil then
    begin
      dtsOrcamento.AutoEdit := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');
      frmCadOrcamento.tsFrete.Enabled    := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');
      frmCadOrcamento.tsObs.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');
      frmCadOrcamento.pSpBotoes.Enabled := (dmOrcamento.cdsOrcamentoINTEGRADO.Value = 'N');

      frmCadOrcamento.dbradioAbrigado.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'A';
      frmCadOrcamento.dbradioTempo.Visible := dmOrcamento.cdsOrcamentoCAMADAMEDIA.Value = 'T';


      frmCadOrcamento.pVerificaMotivo;
      frmCadOrcamento.pVerificaStatus;

      if frmCadItemOrcamento = nil then
      begin
        nSeq := -1;
        if cdsItemOrcamento.Active then
          nSeq := cdsItemOrcamentoNSEQITEM.AsInteger;
        cdsItemOrcamento.Close;
        cdsItemOrcamento.Params.ParamByName('IDMOV').AsInteger := dmOrcamento.cdsOrcamento.FieldByName('IDMOV').AsInteger;
        cdsItemOrcamento.Params.ParamByName('CODCOLIGADA').AsInteger := dmOrcamento.cdsOrcamento.FieldByName('CODCOLIGADA').AsInteger;
        cdsItemOrcamento.Open;
        if nSeq <> -1 then
          cdsItemOrcamento.Locate('NSEQITEM', nSeq, []);
      end;
    end
  end;
end;


procedure TdmOrcamento.cdsOrcamentoBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmOrcamento.cdsOrcamentoBeforeEdit(DataSet: TDataSet);
begin
  if cdsOrcamentoINTEGRADO.AsString = 'S' then
  begin
    Application.MessageBox('Pedido Integrado! Não pode alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;

 { if (cdsOrcamentoSTATUSENG.AsString = 'Concluído') and (cdsOrcamentoSTATUS.AsString = 'Pedido de Venda') then
  begin
    Application.MessageBox('Pedido com Status do Processo Iniciado! Não pode ser alterado!','CRMi', MB_ICONWARNING);
    Abort;
  end;   }
end;




procedure TdmOrcamento.cdsOrcamentoBeforePost(DataSet: TDataSet);
begin
  cdsOrcamentoDATAALTERACAO.AsDateTime := TRUNC(NOW);
  cdsOrcamentoUSUARIOALTERACAO.AsString := fGetUsuario;
end;



procedure TdmOrcamento.DataModuleCreate(Sender: TObject);
var
  strSQL: string;
begin
  sqlPadrao := ' SELECT  ' +
               '         A.CODCOLIGADA,A.IDMOV,A.STATUS,A.IDTIPOPEDIDO,A.DATAEMISSAO,A.DATAENTREGA,A.PRAZOENTREGA                          ' +
               '        ,A.CODFILIAL,A.CODCFO,A.CODCOLCFO,A.CODLOC,A.IDNAT,A.CODCPG,A.NUMPEDIDO,A.CODRPR,A.IDREVISAOORCAMENTO              ' +
               '        ,A.CONTATOORCAMENTO,A.TIPOFRETE,A.CODTRA,A.HISTORICO,A.USUARIOCRIACAO,A.DATACRIACAO,A.USUARIOALTERACAO             ' +
               '        ,A.DATAALTERACAO,A.VALORBRUTO,A.VALORLIQUIDO,A.VALORIPI,A.VALORST,A.COMISSAO,A.INTEGRADO,A.IDMOTIVO                ' +
               '        ,A.CODTMV,A.SERIE,A.STATUSORIGINAL,A.MOTIVOBLOQUEIO,A.MOTIVODESBLOQUEIO,A.USUARIODESBLOQUEIO,A.DATADESBLOQUEIO     ' +
               '        ,A.USUARIOBLOQUEIO,A.DATABLOQUEIO,A.USUARIOINTEGRACAO,A.DATAINTEGRACAO,A.IDMOVGERADO,A.NORDEMGERADO                ' +
               '        ,A.USUARIOESTORNO,A.DATAESTORNO,A.OBS,A.DESCONTO,A.comentario,A.IDFOLLOWUP,A.DATAFOLLOWUP,A.NUMEROMOV              ' +
               '        ,A.STATUSENG,A.EMBALAGEM,A.VOLUME,A.PESOLIQUIDO,A.PESOBRUTO,A.DATAFECHAMENTO,A.IDMOVSOL,A.TEMPOPROJETO             ' +
               '        ,A.INICIOPROJETO,A.FIMPROJETO,A.DTPREVLIBERACAO,A.CODUSUPROJETISTA,A.TEMSOLICITACAO,A.MOTIVOPAUSA                  ' +
               '        ,A.PINTURAEXTINT,A.PLACAMONTAGEM,A.BASESOLEIRA,A.ESPECIALPINTURAEXTINT, A.ESPECIALPLACAMONTAGEM,A.CAMADAMEDIA                    ' +
               '        ,A.ESPECIALBASESOLEIRA,A.CAMADAMEDIATEMPO,A.CAMADAMEDIAABRIGADO,A.ESPECIALPINTURAEXTINT2,A.FUNDOPRIMER,            ' +
               '        A.CAMADAENCONTRADA1, A.CAMADAENCONTRADA2, A.ESPECIALLOTE, A.GRAUPROTECAO, A.FORMACONSTRUTIVA,     ' +
               '        FCFO.NOME NOMECLIENTE, ' +
               '        FCFO.CGCCFO CNPJCLIENTE, ' +
               '        TTRA.NOME NOMETRANSP, ' +
               '        CRMTIPOPEDIDO.DESCRICAO DESCRICAOTIPOPEDIDO, ' +
               '        GFILIAL.NOMEFANTASIA NOMEFILIAL, ' +
               '        TLOC.NOME NOMELOCALESTOQUE, ' +
               '        DNATUREZA.NOME NOMENATUREZA, ' +
               '        DNATUREZA.CODNAT CODNATUREZA, ' +
               '        TCPG.NOME DESCRICAOCPG, ' +
               '        TRPR.NOME  NOMEREPRESENTANTE, ' +
               '        CRMREVISAOORCAMENTO.DESCRICAO DESCRICAOREVISAO, ' +
               '        CRMMOTIVOS.DESCRICAO DESCRICAOMOTIVO, ' +
               '        TTMV.NOME NOMETIPOMOVIMENTO, ' +
               '        CASE WHEN A.TIPOFRETE = 0 THEN ''TERCEIROS'' WHEN A.TIPOFRETE = 1 THEN ''CIF'' WHEN A.TIPOFRETE = 2 THEN ''FOB'' ELSE ''CIF ATÉ SP'' END FRETE, ' +
               '        A.STATUS DESCRICAOSTATUS, ' +
               '        A.INTEGRADO DESCRICAOINTEGRADO, ' +
               '        FCFO.CIDADE, FCFO.CODETD, ' +
               '        CRMFOLLOWUP.DESCRICAO DESCRICAOFOLLOWUP, ' +
               '        SOL.DATAEMISSAO DTSOLICITACAO ' +
               ' FROM CRMMOVIMENTO A (NOLOCK) ' +
               ' INNER JOIN FCFO (NOLOCK) ON A.CODCOLCFO = FCFO.CODCOLIGADA AND A.CODCFO = FCFO.CODCFO ' +
               ' LEFT OUTER JOIN TTRA (NOLOCK) ON A.CODCOLIGADA = TTRA.CODCOLIGADA AND A.CODTRA = TTRA.CODTRA ' +
               ' LEFT OUTER JOIN CRMTIPOPEDIDO (NOLOCK) ON A.CODCOLIGADA = CRMTIPOPEDIDO.CODCOLIGADA AND A.IDTIPOPEDIDO = CRMTIPOPEDIDO.IDTIPOPEDIDO ' +
               ' LEFT OUTER JOIN GFILIAL (NOLOCK) ON A.CODCOLIGADA = GFILIAL.CODCOLIGADA AND A.CODFILIAL = GFILIAL.CODFILIAL ' +
               ' LEFT OUTER JOIN TLOC (NOLOCK) ON A.CODCOLIGADA = TLOC.CODCOLIGADA AND A.CODLOC = TLOC.CODLOC ' +
               ' LEFT OUTER JOIN DNATUREZA (NOLOCK) ON A.CODCOLIGADA = DNATUREZA.CODCOLIGADA AND A.IDNAT = DNATUREZA.IDNAT ' +
               ' LEFT OUTER JOIN TCPG (NOLOCK) ON A.CODCOLIGADA = TCPG.CODCOLIGADA AND A.CODCPG = TCPG.CODCPG ' +
               ' LEFT OUTER JOIN TRPR (NOLOCK) ON A.CODCOLIGADA = TRPR.CODCOLIGADA AND A.CODRPR = TRPR.CODRPR ' +
               ' LEFT OUTER JOIN CRMREVISAOORCAMENTO (NOLOCK) ON A.CODCOLIGADA = CRMREVISAOORCAMENTO.CODCOLIGADA AND A.IDREVISAOORCAMENTO = CRMREVISAOORCAMENTO.IDREVISAOORCAMENTO ' +
               ' LEFT OUTER JOIN CRMMOTIVOS (NOLOCK) ON A.CODCOLIGADA = CRMMOTIVOS.CODCOLIGADA AND A.IDMOTIVO = CRMMOTIVOS.IDMOTIVO ' +
               ' LEFT OUTER JOIN TTMV (NOLOCK) ON A.CODCOLIGADA = TTMV.CODCOLIGADA AND A.CODTMV = TTMV.CODTMV ' +
               ' LEFT OUTER JOIN CRMFOLLOWUP (NOLOCK) ON A.CODCOLCFO = CRMFOLLOWUP.CODCOLCFO AND A.CODCFO = CRMFOLLOWUP.CODCFO AND A.IDFOLLOWUP = CRMFOLLOWUP.IDFOLLOWUP ' +
               ' LEFT OUTER JOIN TMOV SOL (NOLOCK) ON SOL.IDMOV = A.IDMOVSOL AND SOL.CODCOLIGADA = A.CODCOLIGADA  '  +
               '  WHERE FCFO.CODMUNICIPIO IN (    '  +
               '  SELECT G.CODMUNICIPIO FROM CRMREGIAOUSUARIO R (NOLOCK) ' +
               '  INNER JOIN CRMMUNICIPIOREGIAO C ON C.IDREGIAO = R.IDREGIAO ' +
               '  INNER JOIN GMUNICIPIO G ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.CODETDMUNICIPIO = C.CODETDMUNICIPIO '+
               '  WHERE R.ID_CRMUSUARIO = ' + IntToStr(fGetIdUsuario) +   ')' +
               '  AND FCFO.CODETD IN (                                                                                      '+
               '  SELECT G.CODETDMUNICIPIO FROM CRMREGIAOUSUARIO R  (NOLOCK)                                           '+
               '  INNER JOIN CRMMUNICIPIOREGIAO C ON C.IDREGIAO = R.IDREGIAO                                           '+
               '  INNER JOIN GMUNICIPIO G ON G.CODMUNICIPIO = C.CODMUNICIPIO AND G.CODETDMUNICIPIO = C.CODETDMUNICIPIO '+
               '  WHERE R.ID_CRMUSUARIO = ' + IntToStr(fGetIdUsuario) +   ')';


  sqlPadraoRelMov := ' SELECT A.DATAEMISSAO, A.DATAENTREGA, A.PRAZOENTREGA, A.CODCFO, B.NOME CLIENTE, B.RUA, B.NUMERO, B.CIDADE, B.CODETD, B.CGCCFO, B.INSCRESTADUAL, ' +
                     ' A.CONTATOORCAMENTO CONTATO, B.TELEFONE, A.CODCPG, C.NOME PAGAMENTO, A.CODTRA, D.NOME TRANSPORTADORA, A.VALORBRUTO, A.VALORLIQUIDO, A.VALORST, A.VALORIPI, A.HISTORICO, ' +
                     ' CASE WHEN TIPOFRETE = 0 THEN ''TERCEIROS'' WHEN TIPOFRETE = 1 THEN ''CIF'' WHEN TIPOFRETE = 2 THEN ''FOB'' ELSE ''CIF ATÉ SP'' END FRETE, ' +
                     ' A.IDMOV, A.NUMPEDIDO, A.IDREVISAOORCAMENTO, E.DESCRICAO REVISAO, ' +
                     ' A.OBS, B.EMAIL, F.NOME USUARIO, F.EMAIL EMAILUSUARIO,A.NUMEROMOV ' +
                     ' FROM CRMMOVIMENTO A ' +
                     ' LEFT JOIN FCFO B ON ( B.CODCOLIGADA = A.CODCOLCFO AND B.CODCFO = A.CODCFO ) ' +
                     ' LEFT JOIN TCPG C ON ( C.CODCOLIGADA = A.CODCOLIGADA AND C.CODCPG = A.CODCPG ) ' +
                     ' LEFT JOIN TTRA D ON ( D.CODCOLIGADA = A.CODCOLIGADA AND D.CODTRA = A.CODTRA ) ' +
                     ' LEFT JOIN CRMREVISAOORCAMENTO E ON ( E.CODCOLIGADA = A.CODCOLIGADA AND E.IDREVISAOORCAMENTO = A.IDREVISAOORCAMENTO ) ' +
                     ' LEFT JOIN CRMUSUARIO F ON F.CODUSUARIO = A.USUARIOCRIACAO ';

  sqlPadraoRelItens := ' SELECT A.NSEQITEM, A.IDPRD, A.CODUND, B.CODIGOPRD, ' +
                       ' CASE WHEN A.MEDIDAS IS NULL OR A.MEDIDAS = '''' THEN B.NOMEFANTASIA ELSE A.MEDIDAS END NOMEFANTASIA, B.NUMNOFABRIC, B.DESCRICAO, ' +
                       '        A.QUANTIDADE, A.VALORUNITARIO, A.VALORTOTAL, A.ALIQUOTAICMS, A.ALIQUOTAIPI, B.NUMEROCCF NCM,  A.VALORICMS, A.VALORIPI, A.VALORST, ' +
                       '        A.HISTORICO ' +
                       ' FROM CRMITEMMOVIMENTO A ' +
                       ' LEFT JOIN TPRD B ON ( B.CODCOLIGADA = A.CODCOLIGADA AND B.IDPRD = A.IDPRD ) ' +
                       ' INNER JOIN CRMMOVIMENTO C ON (C.CODCOLIGADA = A.CODCOLIGADA AND C.IDMOV = A.IDMOV ) ';

  sqlReposicao := ' SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO FICHA,QTDE,QTDEBAIXADA,               ' +
                  ' F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMENSAO,F.ESTOQUEMINIMO,F.ESTOQUEMINIMO,                             ' +
                  ' CASE WHEN(F.ESTOQUE - QTDE) < 0 THEN 0 ELSE F.ESTOQUE - QTDE END ESTOQUE  FROM CRMITEMFICHAMOVIMENTO I ' +
                  ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA  ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV   ';


  sqlReposicaoPadrao := ' SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO FICHA,QTDE,QTDEBAIXADA,         ' +
                  ' F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMENSAO,F.ESTOQUEMINIMO,F.ESTOQUE FROM CRMITEMFICHAMOVIMENTO I      ' +
                  ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA  ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV   ';

  cdsPadraoParcial.CreateDataSet;
 // cdsItmSolCompra.CreateDataSet;

 // sdsUsuProjetista.Close;
 // sdsUsuProjetista.Open;

end;


procedure TdmOrcamento.dspItemOrcamentoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMITEMMOVIMENTO';
end;

procedure TdmOrcamento.dspOrcamentoGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMMOVIMENTO';
end;





procedure TdmOrcamento.dtsExtraStateChange(Sender: TObject);
begin
  if frmCadItemOrcamento <> nil then
  begin
    with frmCadItemOrcamento do
    begin
      btnAcessNovo.Enabled := false;
      btnAcessEditar.Enabled := false;
      btnAcessExcluir.Enabled := false;
      btnAcessOk.Enabled := false;
      btnAcessCancelar.Enabled := false;
      //
      if cdsExtra.Active then
      begin
        if (cdsExtra.RecordCount > 0) and not(cdsExtra.State in([dsedit, dsinsert])) then
          btnAcessExcluir.Enabled := true;
        if (cdsExtra.State in ([dsinsert, dsedit])) then
        begin
          btnAcessOk.Enabled := true;
          btnAcessCancelar.Enabled := true;
        end;
        if (cdsExtra.State in ([dsbrowse])) then
        begin
          btnAcessNovo.Enabled := true;
          btnAcessEditar.Enabled := true;
        end;
      end;
    end; // with
  end; // if
end;


procedure TdmOrcamento.dtsItemOrcamentoStateChange(Sender: TObject);
begin
  if dtsItemOrcamento.State = dsEdit then
    if (frmCadItemOrcamento <> nil) then
      frmCadItemOrcamento.PageControl1.ActivePageIndex := 1;


end;



procedure TdmOrcamento.dtsOrcamentoStateChange(Sender: TObject);
begin
  if dtsOrcamento.State = dsEdit then
    if (frmCadOrcamento <> nil)  then
      frmCadOrcamento.PageControl1.ActivePageIndex := 1;
end;

procedure TdmOrcamento.filtraitempedido;
begin
   cdsExtraParcial.DisableControls;
   cdsPadraoParcial.DisableControls;

   cdsExtraParcial.Filtered := False;
   cdsExtraParcial.Filter := ' nseqitem = ' + cdsItemOrcamentoNSEQITEM.AsString;
   cdsExtraParcial.Filtered := True;

   cdsPadraoParcial.Filtered := False;
   cdsPadraoParcial.Filter := ' nseqitem = ' + cdsItemOrcamentoNSEQITEM.AsString;
   cdsPadraoParcial.Filtered := True;

   cdsExtraParcial.EnableControls;
   cdsPadraoParcial.EnableControls;
end;

function TdmOrcamento.fMovimentoGerado: Boolean;
begin
   result := false;

   if (cdsOrcamentoSTATUSENG.AsString = 'Concluído') and (cdsOrcamentoSTATUS.AsString = 'Pedido de Venda') and
   (RetornaIdMovDestino(cdsOrcamentoIDMOV.AsInteger) > 0) then
   result := true;

end;


function TdmOrcamento.getDescricaoMotivo(Coligada, IdMotivo: Integer): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT DESCRICAO FROM CRMMOTIVOS ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND IDMOTIVO = ' + IntToStr(IdMotivo);
    Open;
    Result := FieldByName('DESCRICAO').AsString;
  end;
end;

function TdmOrcamento.getDescricaoRevisao(Coligada, Revisao: Integer): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT DESCRICAO FROM CRMREVISAOORCAMENTO ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND IDREVISAOORCAMENTO = ' + IntToStr(Revisao);
    Open;
    Result := FieldByName('DESCRICAO').AsString;
  end;
end;

function TdmOrcamento.getDescricaoTipoPedido(Coligada,
  IdTipoPedido: Integer): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT DESCRICAO FROM CRMTIPOPEDIDO ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND IDTIPOPEDIDO = ' + IntToStr(IdTipoPedido);
    Open;
    Result := FieldByName('DESCRICAO').AsString;
  end;
end;

function TdmOrcamento.getNomeFantasiaFilial(Coligada, Filial: Integer): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT NOMEFANTASIA FROM GFILIAL ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND CODFILIAL = ' + IntToStr(Filial);
    Open;
    Result := FieldByName('NOMEFANTASIA').AsString;
  end;
end;

function TdmOrcamento.getNomeLocal(Coligada, Filial: Integer;
  Local: String): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT NOME FROM TLOC ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND CODFILIAL = ' + IntToStr(Filial) +
                   '   AND CODLOC = ' + QuotedStr(Local);
    Open;
    Result := FieldByName('NOME').AsString;
  end;
end;

function TdmOrcamento.getNomeTipoMovimento(Coligada: integer;
  CodTipoMov: string): string;
begin
  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText := ' SELECT NOME FROM TTMV ' +
                   ' WHERE ((CODCOLIGADA = ' + IntToStr(Coligada) + ' ) OR (CODCOLIGADA = 0)) ' +
                   '   AND CODTMV = ' + QuotedStr(CodTipoMov);
    Open;
    Result := FieldByName('NOME').AsString;
  end;
end;

procedure TdmOrcamento.IncluiNovoExtra(id: Integer);
var
  txt: String;
  qAux :TSQLQuery;
  iditem,idmov :Integer;
begin
   CriaQuery(qAux);

   txt := 'select A.id, '+
                    'A.codcoligada, '+
                    'A.idmov, '+
                    'A.nseqitem, '+
                    'A.descricao, '+
                    'A.valor, '+
                    'A.valorOriginal, '+
                    'A.qtde, ' +
                    'isnull(A.idprd,0)idprd, '+
                    'A.enviado, ' +
                    'I.QUANTIDADE QTDEITEM ' +
               'from crmPedItemAcess2 A '+
               ' INNER JOIN CRMITEMMOVIMENTO I ON A.CODCOLIGADA = I.CODCOLIGADA AND A.IDMOV = I.IDMOV ' +
               ' AND A.NSEQITEM = I.NSEQITEM ' +
               ' WHERE A.CODCOLIGADA = '+IntToStr(fGetColigada)+' '+
               ' AND A.ID = '+IntToStr(id)+' ';

   qAux.sql.text := txt;

   qAux.Open;

   With qAux do
   begin
     iditem := GeraCodigo('IDPedI_EV2', 'C');
     idmov := RetornaIdMovDestino(cdsOrcamentoIDMOV.AsInteger);
     txt := 'INSERT INTO crmPedItemAcess2(id, '+
                                              'codcoligada, '+
                                              'idmov, '+
                                              'nseqitem, '+
                                              'descricao, '+
                                              'valor, '+
                                              'valorOriginal, '+
                                              'qtde, ' +
                                              'idprd,' +
                                              'enviado, '+
                                              'idorigem, '+
                                              'idpedido) '+
                                      'values('+inttostr(iditem)+', '+
                                               fieldbyname('CODCOLIGADA').AsString+', '+
                                               inttostr(idmov)+', '+
                                               fieldbyname('NSEQITEM').AsString+', '''+
                                               fieldbyname('Descricao').AsString+''', '+
                                               StringReplace(fieldbyname('Valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(fieldbyname('ValorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                               StringReplace(FloatToStr(fieldbyname('Qtde').AsFloat),',','.', [rfReplaceAll,rfIgnoreCase]) +', '+
                                               fieldbyname('IDPRD').AsString+',' + '0' + ',' +
                                               fieldbyname('ID').AsString + ',' +
                                               fieldbyname('ID').AsString+')' ;
          SQLExecute(txt);
   end;

   FreeAndNil(qAux);
end;

procedure TdmOrcamento.IncluiNovoPadrao(idestrutura,idmovdestino: Integer);
var
  txt :String;
  qAux,qAux2 :TSQLQuery;
  id,iditem,idorigem :Integer;

begin
  CriaQuery(qAux);
  CriaQuery(qAux2);

  txt := 'SELECT E.CODCOLIGADA,'+
                  'E.ID, ' +
                  'E.NSEQITMMOV,'+
                  'E.CODCOLPRD,'+
                  'E.IDPRD,'+
                  'E.VALOR,'+
                  'E.VALORORIGINAL,'+
                  'E.QTDE, '+
                  'ISNULL(IDORIGEM,0)IDORIGEM, '+
                  'ISNULL(IDPEDIDO,0)IDPEDIDO, '+
                  'I.QUANTIDADE QTDEITEM ' +
            ' FROM CRMESTRUVENDAPRODUTOS E (NOLOCK) '+
            ' INNER JOIN CRMITEMMOVIMENTO I ON E.CODCOLIGADA = I.CODCOLIGADA AND E.IDMOV = I.IDMOV ' +
            ' AND I.NSEQITEM = E.NSEQITMMOV ' +
            ' WHERE E.CODCOLIGADA = '+IntToStr(fGetColigada)+' '+
            ' AND E.ID = ' + IntToStr(idestrutura) +' ';

  qAux.Close;
  qAux.SQL.Text := txt;
  qAux.Open;

  id := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );

  txt := ' INSERT INTO CRMESTRUVENDAPRODUTOS ( '+
                 '             CODCOLIGADA,        '+
                 '             IDMOV,              '+
                 '             NSEQITMMOV,         '+
                 '							ID,                '+
                 '							CODCOLPRD,         '+
                 '							IDPRD,             '+
                 '							VALOR,             '+
                 '              VALORORIGINAL,     '+
                 '							QTDE,              '+
                 '							IDORIGEM,          '+
                  '							IDPEDIDO)          '+
                 '			 VALUES (                  '+
                  IntToStr(qAux.FieldByName('codcoligada').AsInteger) +
                  ',' + IntToStr(idMovdestino) +
                  ',' + IntToStr(qAux.FieldByName('NSEQITMMOV').AsInteger) +
                  ',' + IntToStr(id) +
                  ',' + IntToStr(qAux.FieldByName('CODCOLPRD').AsInteger) +
                  ',' + IntToStr(qAux.FieldByName('IDPRD').AsInteger) +
                  ','+ StringReplace(
                    StringReplace( FloatToStr(qAux.FieldByName('valor').AsFloat),
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                  ','+ StringReplace(
                    StringReplace( FloatToStr(qAux.FieldByName('valorOriginal').AsFloat),
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase]) +
                  ',' + StringReplace(
                    StringReplace( qAux.FieldByName('qtde').AsString,
                    '.', '', [rfReplaceAll, rfIgnoreCase])
                  , ',', '.', [rfReplaceAll, rfIgnoreCase])  +
                    ',' + qAux.FieldByName('ID').AsString +
                    ',' + qAux.FieldByName('ID').AsString +
                  ')';

      //
    SQLExecute(txt);
    //


    qAux2.SQL.Text := ' SELECT ID FROM CRMPEDITEMACESS (NOLOCK) WHERE '   +
                     ' ID_CRMESTRUVENDA = ' + IntToStr(idestrutura);

    qAux2.Open;

    if qAux2.IsEmpty then
      idorigem := 0
    else
      idorigem := qAux2.fieldbyname('ID').AsInteger;

    iditem := GeraCodigo('IDPedI_EV', 'C');
    txt := 'insert into crmPedItemAcess(id, '+
                                       'id_crmEstruVenda, '+
                                       'valor, '+
                                       'valorOriginal, '+
                                       'qtde, '+
                                       'codcoligada, '+
                                       'idmov, '+
                                       'nseqitem,' +
                                       'enviado, '+
                                       'idorigem, '+
                                       'idpedido) '+
                               'values('+inttostr(iditem)+', '+
                                        inttostr(id)+', '+
                                        StringReplace(qAux.fieldbyname('valor').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                        StringReplace(qAux.fieldbyname('valorOriginal').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                        StringReplace( qAux.FieldByName('qtde').AsString,',','.', [rfReplaceAll,rfIgnoreCase])+', '+
                                        qAux.fieldbyname('codcolprd').AsString+', '+
                                        inttostr(idmovdestino)+', '+
                                        qAux.fieldbyname('NSEQITMMOV').AsString+',0,' +
                                        IntToStr(idorigem)  + ',' +
                                        IntToStr(idorigem)  + ')';
    //
    SQLExecute(txt);
    FreeAndNil(qAux);
    FreeAndNil(qAux2);
end;

function TdmOrcamento.ItemDesmembrado(idmov,nseqitem:Integer): Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  CriaQuery(qAux);
  result := false;
  // VERIFICA O ITEM PADRAO DA ESTRUTURA

  sSQL := ' SELECT ENVIADO FROM CRMITEMMOVIMENTO (NOLOCK) ' +
			    ' WHERE IDMOV = ' + IntToStr(idmov)  +
          ' AND NSEQITEM = ' + IntToStr(nseqitem);

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.Fields[0].Value = 1 then
  begin
    result := true;
    FreeAndNil(qAux);
    Exit;
  end;

  FreeAndNil(qAux);
end;



function TdmOrcamento.RetornaIdMovDestino(idmovorigem: Integer): Integer;
var
  qAux :TSQLQuery;
begin
  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT IDMOVDESTINO FROM CRMMOVRELAC (NOLOCK) WHERE IDMOVORIGEM = ' + IntToStr(idmovorigem);
  qAux.Open;

  if qAux.IsEmpty then
    result := 0
  else
    result := qAux.Fields[0].AsInteger;

  FreeAndNil(qAux);
end;

function TdmOrcamento.RetornaPedidoOriginal(NumMov: String): Integer;
var
  sNumMov :String;
  qAux :TSQLQuery;
begin
  if Pos('.',NumMov) > 0 then
    sNumMov := Copy(NumMov,0,Pos('.',NumMov) - 1)
  else
    sNumMov := NumMov;

  CriaQuery(qAux);
  qAux.SQL.Text := ' SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = ' +
                   QuotedStr(sNumMov) + ' AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                   ' AND STATUS = ''Pedido de Venda'' ';

  qAux.Open;

  if qAux.IsEmpty then
    Result := 0
  else
    Result := qAux.Fields[0].AsInteger;

  FreeAndNil(qAux);
end;



procedure TdmOrcamento.tblPadraoAfterEdit(DataSet: TDataSet);
begin
  if frmCadItemOrcamento <> nil then
    with frmCadItemOrcamento do
    begin
      if not(EmMontagem) then
        AlteradoPad := true;
    end;
end;

procedure TdmOrcamento.tblPadraoAfterPost(DataSet: TDataSet);
begin
  if frmCadItemOrcamento <> nil then
    with frmCadItemOrcamento do
    begin
      if not(EmMontagem) then
        AlteradoPad := true;
    end;
end;

procedure TdmOrcamento.tblPadraoCalcFields(DataSet: TDataSet);
begin
  tblPadraotot.AsFloat := tblPadraoValor.AsFloat * tblPadraoqtde.AsFloat;
end;

procedure TdmOrcamento.pCarregaAcessorios();
var
  txt : String;
  lIdPadrao : TList<String>;
begin
  with dmPrincipal.sqlAux1, dmOrcamento do
  begin
    cdsPadraoParcial.Filtered := False;
    cdsPadraoParcial.DisableControls;

    if (cdsItemOrcamentoNSEQITEM.AsString <> '') and
      (cdsItemOrcamentoIDPRD.AsString <> '') then
    begin
       cdsPadraoParcial.EmptyDataSet;

       //tblExtra.Close;
       //tblExtra.Open;
        //Adiciona Totos os OPCs padroes
        txt := ' SELECT A.ID,                                                 '+
               '     B.DESCRICAO,                                             '+
               '     A.VALOR,                                                 '+
               '     A.VALORORIGINAL,                                         '+
               '     A.QTDE, 1 PRODUTOS,                                      '+
               '     A.IDPRD,                                                 '+
               '     A.NSEQITMMOV,                                            '+
               '     A.IDORIGEM,                                               '+
               '     A.IDPEDIDO                                                '+
               '  FROM CRMESTRUVENDAPRODUTOS A (NOLOCK)                       '+
               '  INNER JOIN TPRODUTO B (NOLOCK) ON A.CODCOLPRD = B.CODCOLPRD '+
               '   AND A.IDPRD = B.IDPRD '+
               ' WHERE A.CODCOLIGADA ='+ cdsOrcamentoCODCOLIGADA.AsString +
               ' AND A.IDMOV ='+ cdsOrcamentoIDMOV.AsString +
               ' ORDER BY A.ID ';

        Close;
        CommandText := txt;
        Open;
        if not IsEmpty then
        begin
          first;
          while not(eof) do
          begin
            cdsPadraoParcial.Append;
            cdsPadraoParcialID.AsInteger := -1;
            cdsPadraoParcialid_crmEstruVenda.AsInteger := fieldbyname('id').AsInteger;
            cdsPadraoParcialDescricao.AsString := fieldbyname('descricao').AsString;
            cdsPadraoParcialValor.asfloat := fieldbyname('valor').AsFloat;
            cdsPadraoParcialValorOriginal.asfloat := fieldbyname('valorOriginal').AsFloat;
            cdsPadraoParcialqtde.AsFloat :=  fieldbyname('qtde').AsFloat;
            cdsPadraoParcialIDPRD.AsString := fieldbyname('IDPRD').AsString;
            cdsPadraoParcialnseqitem.AsInteger := fieldbyname('nseqitmmov').AsInteger;
            cdsPadraoParcialidorigem.AsInteger := fieldbyname('idorigem').AsInteger;
            cdsPadraoParcialIdPedido.AsInteger := fieldbyname('idpedido').AsInteger;
            cdsPadraoParcial.Post;

            next;
          end;

          txt := 'select id, '+
                      'id_crmEstruVenda, '+
                      'valor, '+
                      'valorOriginal, '+
                      'qtde,   ' +
                      'enviado, ' +
                      'idorigem ' +
                 'from crmPedItemAcess '+
                 'where codcoligada = '+IntToStr(cdsOrcamentoCODCOLIGADA.AsInteger)+' '+
                   'and idmov = '+IntToStr(cdsItemOrcamentoIDMOV.AsInteger)+' '+
                   'ORDER BY ID';
          Close;
          CommandText := txt;
          Open;
          First;
          while not(eof) do
          begin
            if cdsPadraoParcial.Locate('id_crmEstruVenda',fieldbyname('id_crmEstruVenda').AsInteger,[]) then
            begin
              cdsPadraoParcial.Edit;
              cdsPadraoParcialID.AsInteger := fieldbyname('id').AsInteger;
              cdsPadraoParcialValor.AsFloat := fieldbyname('valor').AsFloat;
              cdsPadraoParcialValorOriginal.AsFloat := fieldbyname('valorOriginal').AsFloat;
              cdsPadraoParcialqtde.AsFloat := fieldbyname('qtde').AsFloat;
              cdsPadraoParcialENVIADO.AsInteger := fieldbyname('enviado').AsInteger;
              cdsPadraoParcialIDORIGEM.AsInteger := fieldbyname('idorigem').AsInteger;
              cdsPadraoParcial.Post;
            end;

            Next;
          end;
          Close;
      end
      else
        cdsPadraoParcial.EmptyDataSet;
    end;
    cdsPadraoParcial.Filtered := True;
    cdsPadraoParcial.EnableControls;
  end;
end;

function TdmOrcamento.PedidosGerados(CodColigada, IdMov: Integer;
  NumeroMov: String): Integer;
var
  qry: TSQLQuery;
begin
  result := 0;
  CriaQuery(qry);
  try
    qry.SQL.Add(' SELECT COUNT(*) QTDE ');
    qry.SQL.Add(' FROM CRMMOVIMENTO ');
    qry.SQL.Add(' WHERE CODCOLIGADA = ' + IntToStr(CodColigada));
    qry.SQL.Add('   AND IDMOV <> ' + IntToStr(IdMov));
    qry.SQL.Add('   AND NUMEROMOV = ' + QuotedStr(NumeroMov));
    qry.Open;
    result := qry.FieldByName('QTDE').AsInteger;
  finally
    qry.Close;
    qry.Free;
  end;
end;

function TdmOrcamento.PadraoDesmembrado (id :Integer):Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  CriaQuery(qAux);
  // VERIFICA O ITEM PADRAO DA ESTRUTURA

  sSQL := ' SELECT I.ENVIADO FROM CRMESTRUVENDAPRODUTOS (NOLOCK) E               ' +
          ' INNER JOIN crmPedItemAcess (NOLOCK) I ON I.id_crmEstruVenda = E.ID   ' +
			    ' WHERE E.IDORIGEM = ' + IntToStr(id) ;

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.Fields[0].Value = 1 then
  begin
    result := true;
    FreeAndNil(qAux);
    Exit;
  end;

  FreeAndNil(qAux);
end;

procedure TdmOrcamento.ExcluiExtraGerado(id: Integer);
var
  sSQL: String;
begin
  sSQL := ' DELETE FROM  CRMPEDITEMACESS2 ' +
          ' WHERE IDORIGEM = ' + Inttostr(id);

  SQLExecute(sSQL);

end;
procedure TdmOrcamento.ExcluiPadraoGerado(id: Integer);
var
  qAux :TSQLQuery;
  sSQL: String;
  idestrutura :Integer;
begin
  CriaQuery(qAux);
  sSQL := ' SELECT ID FROM CRMESTRUVENDAPRODUTOS (NOLOCK) WHERE IDORIGEM = ' + IntToStr(id);
  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.IsEmpty then
  begin
    FreeAndNil(qAux);
    Exit;
  end;

  idestrutura := qAux.Fields[0].AsInteger;


  sSQL := ' DELETE FROM  CRMPEDITEMACESS ' +
          ' WHERE ID_CRMESTRUVENDA = ' + Inttostr(idestrutura);

  SQLExecute(sSQL);

  sSQL := ' DELETE FROM CRMESTRUVENDAPRODUTOS ' +
          ' WHERE ID = ' + Inttostr(idestrutura);

  SQLExecute(sSQL);

  FreeAndNil(qAux);
end;


function TdmOrcamento.ExtraDesmembrado (id :Integer):Boolean;
var
  qAux :TSQLQuery;
  sSQL :String;
begin
  // VERIFICA O ITEM EXTRA
  CriaQuery(qAux);

  result := false;

  sSQL := ' SELECT ENVIADO FROM CRMPEDITEMACESS2 (NOLOCK) ' +
			    ' WHERE IDORIGEM = ' + IntToStr(id) ;

  qAux.SQL.Text := sSQL;
  qAux.Open;

  if qAux.Fields[0].Value = 1 then
  begin
    result := true;
    FreeAndNil(qAux);
    Exit;
  end;
  FreeAndNil(qAux);

end;


end.
