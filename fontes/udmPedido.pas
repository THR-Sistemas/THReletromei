unit udmPedido;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.SqlExpr, Datasnap.Provider,
  Data.DB, Datasnap.DBClient, JvMemoryDataset, frxClass, frxExportPDF, frxDBSet,
  frxExportXLS, Vcl.ImgList, Vcl.Controls,StrUtils,generics.collections,Dialogs,
  Vcl.DdeMan, Data.DBXMSSQL, SimpleDS, System.ImageList,Datasnap.Midas;

type
  TdmPedido = class(TDataModule)
    dtsPedido: TDataSource;
    cdsPedido: TClientDataSet;
    dspPedido: TDataSetProvider;
    sqlPedido: TSQLDataSet;
    cdsPedidoCODCOLIGADA: TIntegerField;
    cdsPedidoIDMOV: TIntegerField;
    cdsPedidoSTATUS: TStringField;
    cdsPedidoIDTIPOPEDIDO: TIntegerField;
    cdsPedidoDATAEMISSAO: TSQLTimeStampField;
    cdsPedidoDATAENTREGA: TSQLTimeStampField;
    cdsPedidoPRAZOENTREGA: TStringField;
    cdsPedidoCODFILIAL: TIntegerField;
    cdsPedidoCODCFO: TStringField;
    cdsPedidoCODCOLCFO: TIntegerField;
    cdsPedidoCODLOC: TStringField;
    cdsPedidoIDNAT: TIntegerField;
    cdsPedidoCODCPG: TStringField;
    cdsPedidoNUMPEDIDO: TStringField;
    cdsPedidoCODRPR: TStringField;
    cdsPedidoIDREVISAOORCAMENTO: TIntegerField;
    cdsPedidoCONTATOORCAMENTO: TStringField;
    cdsPedidoTIPOFRETE: TIntegerField;
    cdsPedidoCODTRA: TStringField;
    cdsPedidoHISTORICO: TMemoField;
    cdsPedidoUSUARIOCRIACAO: TStringField;
    cdsPedidoDATACRIACAO: TSQLTimeStampField;
    cdsPedidoUSUARIOALTERACAO: TStringField;
    cdsPedidoDATAALTERACAO: TSQLTimeStampField;
    cdsPedidoVALORBRUTO: TFMTBCDField;
    cdsPedidoVALORLIQUIDO: TFMTBCDField;
    cdsPedidoVALORIPI: TFMTBCDField;
    cdsPedidoVALORST: TFMTBCDField;
    cdsPedidoCOMISSAO: TFMTBCDField;
    cdsPedidoINTEGRADO: TStringField;
    cdsPedidoIDMOTIVO: TIntegerField;
    cdsPedidoCODTMV: TStringField;
    cdsPedidoSERIE: TStringField;
    cdsPedidoSTATUSORIGINAL: TStringField;
    cdsPedidoMOTIVOBLOQUEIO: TMemoField;
    cdsPedidoMOTIVODESBLOQUEIO: TMemoField;
    cdsPedidoUSUARIODESBLOQUEIO: TStringField;
    cdsPedidoDATADESBLOQUEIO: TSQLTimeStampField;
    cdsPedidoUSUARIOBLOQUEIO: TStringField;
    cdsPedidoDATABLOQUEIO: TSQLTimeStampField;
    cdsPedidoUSUARIOINTEGRACAO: TStringField;
    cdsPedidoDATAINTEGRACAO: TSQLTimeStampField;
    cdsPedidoIDMOVGERADO: TIntegerField;
    cdsPedidoNORDEMGERADO: TStringField;
    cdsPedidoUSUARIOESTORNO: TStringField;
    cdsPedidoDATAESTORNO: TSQLTimeStampField;
    cdsPedidoOBS: TMemoField;
    cdsPedidoDESCONTO: TFMTBCDField;
    cdsPedidocomentario: TMemoField;
    cdsPedidoIDFOLLOWUP: TIntegerField;
    cdsPedidoDATAFOLLOWUP: TSQLTimeStampField;
    cdsPedidoNOMECLIENTE: TStringField;
    cdsPedidoCNPJCLIENTE: TStringField;
    cdsPedidoNOMETRANSP: TStringField;
    cdsPedidoDESCRICAOTIPOPEDIDO: TStringField;
    cdsPedidoNOMEFILIAL: TStringField;
    cdsPedidoNOMELOCALESTOQUE: TStringField;
    cdsPedidoNOMENATUREZA: TStringField;
    cdsPedidoCODNATUREZA: TStringField;
    cdsPedidoDESCRICAOCPG: TStringField;
    cdsPedidoNOMEREPRESENTANTE: TStringField;
    cdsPedidoDESCRICAOREVISAO: TStringField;
    cdsPedidoDESCRICAOMOTIVO: TStringField;
    cdsPedidoFRETE: TStringField;
    sqlRastrear: TSQLDataSet;
    dspRastrear: TDataSetProvider;
    cdsRastrear: TClientDataSet;
    dtsRastrear: TDataSource;
    sqlSerie: TSQLDataSet;
    dspSerie: TDataSetProvider;
    cdsSerie: TClientDataSet;
    dtsSerie: TDataSource;
    cdsPedidoNOMETIPOMOVIMENTO: TStringField;
    sqlItemPedido: TSQLDataSet;
    dspItemPedido: TDataSetProvider;
    cdsItemPedido: TClientDataSet;
    dtsItemPedido: TDataSource;
    sqlItemPedidoCODCOLIGADA: TSmallintField;
    sqlItemPedidoIDMOV: TIntegerField;
    sqlItemPedidoNSEQITEM: TIntegerField;
    sqlItemPedidoIDPRD: TIntegerField;
    sqlItemPedidoCODUND: TStringField;
    sqlItemPedidoDESCRICAO: TStringField;
    sqlItemPedidoQUANTIDADE: TFMTBCDField;
    sqlItemPedidoSELECAOPRECO: TStringField;
    sqlItemPedidoVALORUNITARIO: TFMTBCDField;
    sqlItemPedidoVALORTOTAL: TFMTBCDField;
    sqlItemPedidoDATAENTREGA: TSQLTimeStampField;
    sqlItemPedidoPERCENTUALDESCONTO: TFMTBCDField;
    sqlItemPedidoVALORDESCONTO: TFMTBCDField;
    sqlItemPedidoDESENHO: TStringField;
    sqlItemPedidoHISTORICO: TMemoField;
    sqlItemPedidoBASEICMS: TFMTBCDField;
    sqlItemPedidoALIQUOTAICMS: TFMTBCDField;
    sqlItemPedidoVALORICMS: TFMTBCDField;
    sqlItemPedidoBASEIPI: TFMTBCDField;
    sqlItemPedidoALIQUOTAIPI: TFMTBCDField;
    sqlItemPedidoVALORIPI: TFMTBCDField;
    sqlItemPedidoBASEST: TFMTBCDField;
    sqlItemPedidoALIQUOTAST: TFMTBCDField;
    sqlItemPedidoVALORST: TFMTBCDField;
    sqlItemPedidoCODGRUPO: TStringField;
    sqlItemPedidoCODSUBGRUPO: TStringField;
    sqlItemPedidoVALORQUILO: TFMTBCDField;
    sqlItemPedidoVALORUNITORIGINAL: TFMTBCDField;
    sqlItemPedidoMEDIDAS: TStringField;
    sqlItemPedidovalormanual: TStringField;
    sqlItemPedidoobsOPC: TMemoField;
    sqlItemPedidoobsDigitada: TMemoField;
    sqlItemPedidoPESOLIQUIDO: TFMTBCDField;
    sqlItemPedidoCODIGOPRD: TStringField;
    sqlItemPedidoNOMEFANTASIA: TStringField;
    sqlItemPedidoCODIGOAUXILIAR: TStringField;
    sqlItemPedidoDESCRICAOGRUPO: TStringField;
    sqlItemPedidoDESCRICAOSUBGRUPO: TStringField;
    cdsItemPedidoCODCOLIGADA: TSmallintField;
    cdsItemPedidoIDMOV: TIntegerField;
    cdsItemPedidoNSEQITEM: TIntegerField;
    cdsItemPedidoIDPRD: TIntegerField;
    cdsItemPedidoCODUND: TStringField;
    cdsItemPedidoDESCRICAO: TStringField;
    cdsItemPedidoQUANTIDADE: TFMTBCDField;
    cdsItemPedidoSELECAOPRECO: TStringField;
    cdsItemPedidoVALORUNITARIO: TFMTBCDField;
    cdsItemPedidoVALORTOTAL: TFMTBCDField;
    cdsItemPedidoDATAENTREGA: TSQLTimeStampField;
    cdsItemPedidoPERCENTUALDESCONTO: TFMTBCDField;
    cdsItemPedidoVALORDESCONTO: TFMTBCDField;
    cdsItemPedidoDESENHO: TStringField;
    cdsItemPedidoHISTORICO: TMemoField;
    cdsItemPedidoBASEICMS: TFMTBCDField;
    cdsItemPedidoALIQUOTAICMS: TFMTBCDField;
    cdsItemPedidoVALORICMS: TFMTBCDField;
    cdsItemPedidoBASEIPI: TFMTBCDField;
    cdsItemPedidoALIQUOTAIPI: TFMTBCDField;
    cdsItemPedidoVALORIPI: TFMTBCDField;
    cdsItemPedidoBASEST: TFMTBCDField;
    cdsItemPedidoALIQUOTAST: TFMTBCDField;
    cdsItemPedidoVALORST: TFMTBCDField;
    cdsItemPedidoCODGRUPO: TStringField;
    cdsItemPedidoCODSUBGRUPO: TStringField;
    cdsItemPedidoVALORQUILO: TFMTBCDField;
    cdsItemPedidoVALORUNITORIGINAL: TFMTBCDField;
    cdsItemPedidoMEDIDAS: TStringField;
    cdsItemPedidovalormanual: TStringField;
    cdsItemPedidoobsOPC: TMemoField;
    cdsItemPedidoobsDigitada: TMemoField;
    cdsItemPedidoPESOLIQUIDO: TFMTBCDField;
    cdsItemPedidoCODIGOPRD: TStringField;
    cdsItemPedidoNOMEFANTASIA: TStringField;
    cdsItemPedidoCODIGOAUXILIAR: TStringField;
    cdsItemPedidoDESCRICAOGRUPO: TStringField;
    cdsItemPedidoDESCRICAOSUBGRUPO: TStringField;
    dtsExtra: TDataSource;
    sqlBarramentos: TSQLDataSet;
    dspBarramentos: TDataSetProvider;
    cdsBarramentos: TClientDataSet;
    cdsBarramentosid: TIntegerField;
    cdsBarramentoscodcoligada: TSmallintField;
    cdsBarramentosidmov: TIntegerField;
    cdsBarramentosnseqitem: TIntegerField;
    cdsBarramentosdescricao: TStringField;
    cdsBarramentosSEL: TSmallintField;
    cdsBarramentosTOTALGERAL: TAggregateField;
    dtsBarramentos: TDataSource;
    cdsBarramentosvalor: TFMTBCDField;
    cdsBarramentosqtde: TFMTBCDField;
    cdsBarramentosTOTAL: TFMTBCDField;
    sqlBarramentosid: TIntegerField;
    sqlBarramentoscodcoligada: TSmallintField;
    sqlBarramentosidmov: TIntegerField;
    sqlBarramentosnseqitem: TIntegerField;
    sqlBarramentosdescricao: TStringField;
    sqlBarramentosvalor: TFMTBCDField;
    sqlBarramentosqtde: TFMTBCDField;
    sqlBarramentosSEL: TSmallintField;
    sqlBarramentosTOTAL: TFMTBCDField;
    frxPedidoProducao: TfrxReport;
    qRelMov: TSQLQuery;
    dsRelMov: TDataSource;
    qRelMovDATAEMISSAO: TSQLTimeStampField;
    qRelMovDATAENTREGA: TSQLTimeStampField;
    qRelMovPRAZOENTREGA: TStringField;
    qRelMovCODCFO: TStringField;
    qRelMovCLIENTE: TStringField;
    qRelMovRUA: TStringField;
    qRelMovNUMERO: TStringField;
    qRelMovCIDADE: TStringField;
    qRelMovCODETD: TStringField;
    qRelMovCGCCFO: TStringField;
    qRelMovINSCRESTADUAL: TStringField;
    qRelMovCONTATO: TStringField;
    qRelMovTELEFONE: TStringField;
    qRelMovCODCPG: TStringField;
    qRelMovPAGAMENTO: TStringField;
    qRelMovCODTRA: TStringField;
    qRelMovTRANSPORTADORA: TStringField;
    qRelMovVALORBRUTO: TFMTBCDField;
    qRelMovVALORLIQUIDO: TFMTBCDField;
    qRelMovVALORST: TFMTBCDField;
    qRelMovVALORIPI: TFMTBCDField;
    qRelMovHISTORICO: TMemoField;
    qRelMovFRETE: TStringField;
    qRelMovIDMOV: TIntegerField;
    qRelMovNUMPEDIDO: TStringField;
    qRelMovIDREVISAOORCAMENTO: TIntegerField;
    qRelMovREVISAO: TStringField;
    qRelMovOBS: TMemoField;
    qRelItens: TSQLQuery;
    dsRelItens: TDataSource;
    qRelItensNSEQITEM: TIntegerField;
    qRelItensIDPRD: TIntegerField;
    qRelItensCODUND: TStringField;
    qRelItensCODIGOPRD: TStringField;
    qRelItensNOMEFANTASIA: TStringField;
    qRelItensNUMNOFABRIC: TStringField;
    qRelItensDESCRICAO: TStringField;
    qRelItensQUANTIDADE: TFMTBCDField;
    qRelItensVALORUNITARIO: TFMTBCDField;
    qRelItensVALORTOTAL: TFMTBCDField;
    qRelItensALIQUOTAICMS: TFMTBCDField;
    qRelItensALIQUOTAIPI: TFMTBCDField;
    dbRelItens: TfrxDBDataset;
    sqlColigada: TSQLQuery;
    sqlColigadaCODCOLIGADA: TSmallintField;
    sqlColigadaNOMEFANTASIA: TStringField;
    sqlColigadaCGC: TStringField;
    sqlColigadaNOME: TStringField;
    sqlColigadaINSCRICAOESTADUAL: TStringField;
    sqlColigadaTELEFONE: TStringField;
    sqlColigadaFAX: TStringField;
    sqlColigadaEMAIL: TStringField;
    sqlColigadaRUA: TStringField;
    sqlColigadaNUMERO: TStringField;
    sqlColigadaCOMPLEMENTO: TStringField;
    sqlColigadaBAIRRO: TStringField;
    sqlColigadaCIDADE: TStringField;
    sqlColigadaESTADO: TStringField;
    sqlColigadaPAIS: TStringField;
    sqlColigadaCEP: TStringField;
    sqlColigadaATIVO: TStringField;
    dtsColigada: TDataSource;
    dbColigada: TfrxDBDataset;
    qRelMovEMAIL: TStringField;
    qRelMovUSUARIO: TStringField;
    qRelMovEMAILUSUARIO: TStringField;
    qRelItensNCM: TStringField;
    qRelItensVALORICMS: TFMTBCDField;
    qRelItensVALORIPI: TFMTBCDField;
    qRelItensVALORST: TFMTBCDField;
    frxPedidoCompleto: TfrxReport;
    qRelPadrao: TSQLQuery;
    qRelExtra: TSQLQuery;
    qRelBarramento: TSQLQuery;
    qRelPadraoDESCRICAO: TStringField;
    qRelPadraovalor: TFMTBCDField;
    qRelPadraoqtde: TFMTBCDField;
    dbRelPadrao: TfrxDBDataset;
    dsRelPadrao: TDataSource;
    qRelExtraDESCRICAO: TStringField;
    qRelExtravalor: TFMTBCDField;
    qRelExtraqtde: TFMTBCDField;
    qRelBarramentoDESCRICAO: TStringField;
    qRelBarramentovalor: TFMTBCDField;
    qRelBarramentoqtde: TFMTBCDField;
    dbRelExtra: TfrxDBDataset;
    dbRelBarramento: TfrxDBDataset;
    dsRelExtra: TDataSource;
    dsRelBarramento: TDataSource;
    qRelObsItem: TSQLQuery;
    dsObsItem: TDataSource;
    dbRelObsItem: TfrxDBDataset;
    qRelObsItemOBSDIGITADA: TMemoField;
    sqlBarramentosVALORORIGINAL: TFMTBCDField;
    cdsBarramentosVALORORIGINAL: TFMTBCDField;
    sqlExtra: TSQLDataSet;
    dspExtra: TDataSetProvider;
    cdsExtra: TClientDataSet;
    cdsExtraTOTALGERAL: TAggregateField;
    sqlExtraid: TIntegerField;
    sqlExtracodcoligada: TSmallintField;
    sqlExtraidmov: TIntegerField;
    sqlExtranseqitem: TIntegerField;
    sqlExtradescricao: TStringField;
    sqlExtravalor: TFMTBCDField;
    sqlExtraqtde: TFMTBCDField;
    sqlExtraVALORORIGINAL: TFMTBCDField;
    cdsExtraid: TIntegerField;
    cdsExtracodcoligada: TSmallintField;
    cdsExtraidmov: TIntegerField;
    cdsExtranseqitem: TIntegerField;
    cdsExtradescricao: TStringField;
    cdsExtravalor: TFMTBCDField;
    cdsExtraqtde: TFMTBCDField;
    cdsExtraVALORORIGINAL: TFMTBCDField;
    qRelItensHISTORICO: TMemoField;
    cdsPedidoDESCRICAOSTATUS: TStringField;
    cdsPedidoDESCRICAOINTEGRADO: TStringField;
    cdsPedidoCIDADE: TStringField;
    cdsPedidoCODETD: TStringField;
    cdsPedidoDESCRICAOFOLLOWUP: TMemoField;
    frxXLSExport1: TfrxXLSExport;
    cdsExtraSEL: TIntegerField;
    sqlExtraIDPRD: TIntegerField;
    cdsExtraIDPRD: TIntegerField;
    cdsPedidoNUMEROMOV: TStringField;
    ImageList2: TImageList;
    cdsItemPedidoSEL: TIntegerField;
    cdsExtraParcial: TClientDataSet;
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
    dsPadraoParcial: TDataSource;
    dsExtraParcial: TDataSource;
    dspExtraParcial: TDataSetProvider;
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
    cdsExtraParcialSEL: TIntegerField;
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
    cdsPadraoParcial: TClientDataSet;
    cdsPadraoParcialIDMOV: TIntegerField;
    cdsPadraoParcialID_CRMESTRUVENDA: TIntegerField;
    cdsPadraoParcialID: TIntegerField;
    cdsPadraoParcialQTDE: TFMTBCDField;
    cdsPadraoParcialVALOR: TFMTBCDField;
    cdsPadraoParcialVALORORIGINAL: TFMTBCDField;
    cdsPadraoParcialNSEQITEM: TIntegerField;
    cdsPadraoParcialDESCRICAO: TStringField;
    cdsPadraoParcialIDPRD: TIntegerField;
    cdsPadraoParcialSEL: TIntegerField;
    sqlItemPedidoENVIADO: TIntegerField;
    cdsItemPedidoENVIADO: TIntegerField;
    cdsPadraoParcialENVIADO: TIntegerField;
    sqlExtraParcialENVIADO: TIntegerField;
    cdsExtraParcialENVIADO: TIntegerField;
    cdsPedidoSTATUSENG: TStringField;
    cdsPedidoEMBALAGEM: TStringField;
    cdsPedidoVOLUME: TIntegerField;
    cdsPedidoPESOLIQUIDO: TFMTBCDField;
    cdsPedidoPESOBRUTO: TFMTBCDField;
    sqlExtraParcialIDORIGEM: TIntegerField;
    cdsPadraoParcialIDORIGEM: TIntegerField;
    cdsPedidoDATAFECHAMENTO: TSQLTimeStampField;
    qRelMovNUMEROMOV: TStringField;
    dbRelMov: TfrxDBDataset;
    cdsItmSolCompra: TClientDataSet;
    cdsItmSolCompraCODCOLIGADA: TSmallintField;
    cdsItmSolCompraIDMOV: TIntegerField;
    cdsItmSolCompraNSEQITEM: TIntegerField;
    cdsItmSolCompraIDPRD: TIntegerField;
    cdsItmSolCompraCODUND: TStringField;
    cdsItmSolCompraDESCRICAO: TStringField;
    cdsItmSolCompraQUANTIDADE: TFMTBCDField;
    cdsItmSolCompraSELECAOPRECO: TStringField;
    cdsItmSolCompraVALORUNITARIO: TFMTBCDField;
    cdsItmSolCompraVALORTOTAL: TFMTBCDField;
    cdsItmSolCompraDATAENTREGA: TSQLTimeStampField;
    cdsItmSolCompraPERCENTUALDESCONTO: TFMTBCDField;
    cdsItmSolCompraVALORDESCONTO: TFMTBCDField;
    cdsItmSolCompraDESENHO: TStringField;
    cdsItmSolCompraHISTORICO: TMemoField;
    cdsItmSolCompraBASEICMS: TFMTBCDField;
    cdsItmSolCompraALIQUOTAICMS: TFMTBCDField;
    cdsItmSolCompraVALORICMS: TFMTBCDField;
    cdsItmSolCompraBASEIPI: TFMTBCDField;
    cdsItmSolCompraALIQUOTAIPI: TFMTBCDField;
    cdsItmSolCompraVALORIPI: TFMTBCDField;
    cdsItmSolCompraBASEST: TFMTBCDField;
    cdsItmSolCompraALIQUOTAST: TFMTBCDField;
    cdsItmSolCompraVALORST: TFMTBCDField;
    cdsItmSolCompraCODGRUPO: TStringField;
    cdsItmSolCompraCODSUBGRUPO: TStringField;
    cdsItmSolCompraVALORQUILO: TFMTBCDField;
    cdsItmSolCompraVALORUNITORIGINAL: TFMTBCDField;
    cdsItmSolCompraMEDIDAS: TStringField;
    cdsItmSolCompraPESOLIQUIDO: TFMTBCDField;
    cdsItmSolCompraCODIGOPRD: TStringField;
    cdsItmSolCompraNOMEFANTASIA: TStringField;
    cdsItmSolCompraCODIGOAUXILIAR: TStringField;
    cdsItmSolCompraDESCRICAOGRUPO: TStringField;
    cdsItmSolCompraDESCRICAOSUBGRUPO: TStringField;
    dsItmSolCompra: TDataSource;
    cdsItmSolCompraTOTALGERAL: TAggregateField;
    cdsPedidoIDMOVSOL: TIntegerField;
    DdeClientConv1: TDdeClientConv;
    sqlSolCompra: TSQLDataSet;
    dspSolCompra: TDataSetProvider;
    cdsSolCompra: TClientDataSet;
    dsSolCompra: TDataSource;
    sqlSolCompraIDMOV: TIntegerField;
    sqlSolCompraNSEQITMMOV: TIntegerField;
    sqlSolCompraIDPRD: TIntegerField;
    sqlSolCompraCODIGOPRD: TStringField;
    sqlSolCompraNOMEFANTASIA: TStringField;
    sqlSolCompraQUANTIDADE: TFMTBCDField;
    sqlSolCompraPRECOUNITARIO: TFMTBCDField;
    cdsSolCompraIDMOV: TIntegerField;
    cdsSolCompraNSEQITMMOV: TIntegerField;
    cdsSolCompraIDPRD: TIntegerField;
    cdsSolCompraCODIGOPRD: TStringField;
    cdsSolCompraNOMEFANTASIA: TStringField;
    cdsSolCompraQUANTIDADE: TFMTBCDField;
    cdsSolCompraPRECOUNITARIO: TFMTBCDField;
    sqlSolCompraVALORTOTALITEM: TFMTBCDField;
    cdsSolCompraVALORTOTALITEM: TFMTBCDField;
    sqlSolCompraCODUND: TStringField;
    sqlSolCompraCODIGOAUXILIAR: TStringField;
    sqlSolCompraDATAENTREGA: TSQLTimeStampField;
    cdsSolCompraCODUND: TStringField;
    cdsSolCompraCODIGOAUXILIAR: TStringField;
    cdsSolCompraDATAENTREGA: TSQLTimeStampField;
    sqlSolCompraCODCOLIGADA: TSmallintField;
    sqlSolCompraDESCRICAO: TStringField;
    cdsSolCompraCODCOLIGADA: TSmallintField;
    cdsSolCompraDESCRICAO: TStringField;
    sqlSolCompraCODTB2FAT: TStringField;
    sqlSolCompraCODTB3FAT: TStringField;
    cdsSolCompraCODTB2FAT: TStringField;
    cdsSolCompraCODTB3FAT: TStringField;
    sqlSolCompraCODFILIAL: TSmallintField;
    sqlSolCompraDATAEMISSAO: TSQLTimeStampField;
    cdsSolCompraCODFILIAL: TSmallintField;
    cdsSolCompraDATAEMISSAO: TSQLTimeStampField;
    cdsSolCompraMAXNSEQ: TAggregateField;
    cdsSolCompraTOTALGERAL: TAggregateField;
    sqlSolCompraNUMEROSEQUENCIAL: TSmallintField;
    cdsSolCompraNUMEROSEQUENCIAL: TSmallintField;
    cdsPedidoDTPREVLIBERACAO: TSQLTimeStampField;
    cdsPedidoCODUSUPROJETISTA: TStringField;
    sdsUsuProjetista: TSimpleDataSet;
    dsUsuProjetista: TDataSource;
    sdsUsuProjetistaCODUSUARIO: TStringField;
    cdsPedidoDTSOLICITACAO: TSQLTimeStampField;
    sqlMaquinas: TSQLDataSet;
    dspMaquinas: TDataSetProvider;
    cdsMaquinas: TClientDataSet;
    dsMaquinas: TDataSource;
    sqlChapas: TSQLDataSet;
    dspChapas: TDataSetProvider;
    cdsChapas: TClientDataSet;
    dsChapas: TDataSource;
    sqlMaquinasIDMOVMAQUINA: TIntegerField;
    sqlMaquinasCODCOLIGADA: TIntegerField;
    sqlMaquinasIDMOV: TIntegerField;
    sqlMaquinasMAQUINA: TStringField;
    cdsMaquinasIDMOVMAQUINA: TIntegerField;
    cdsMaquinasCODCOLIGADA: TIntegerField;
    cdsMaquinasIDMOV: TIntegerField;
    cdsMaquinasMAQUINA: TStringField;
    sqlChapasIDMOVCHAPA: TIntegerField;
    sqlChapasCODCOLIGADA: TIntegerField;
    sqlChapasIDMOV: TIntegerField;
    sqlChapasIDPRD: TIntegerField;
    sqlChapasCODIGOPRD: TStringField;
    sqlChapasDESCRICAO: TStringField;
    sqlChapasQTDE: TFMTBCDField;
    cdsChapasIDMOVCHAPA: TIntegerField;
    cdsChapasCODCOLIGADA: TIntegerField;
    cdsChapasIDMOV: TIntegerField;
    cdsChapasIDPRD: TIntegerField;
    cdsChapasCODIGOPRD: TStringField;
    cdsChapasDESCRICAO: TStringField;
    cdsChapasQTDE: TFMTBCDField;
    cdsPedidoINICIOPROJETO: TSQLTimeStampField;
    cdsPedidoFIMPROJETO: TSQLTimeStampField;
    sqlMaquinasHORA2: TTimeField;
    cdsMaquinasHORA: TTimeField;
    cdsPedidoTEMPOPROJETO: TTimeField;
    cdsItmSolCompraOBSERVACAO: TStringField;
    frxPDFExport1: TfrxPDFExport;
    sqlSolCompraHISTORICO: TMemoField;
    cdsSolCompraHISTORICO: TMemoField;
    sqlMovSol: TSQLDataSet;
    dspMovSol: TDataSetProvider;
    cdsMovSol: TClientDataSet;
    dsMovSol: TDataSource;
    sqlMovSolIDMOV: TIntegerField;
    sqlMovSolNUMEROMOV: TStringField;
    sqlMovSolFORNECEDOR: TStringField;
    sqlMovSolDATAEMISSAO: TSQLTimeStampField;
    sqlMovSolVALORLIQUIDO: TFMTBCDField;
    cdsMovSolIDMOV: TIntegerField;
    cdsMovSolNUMEROMOV: TStringField;
    cdsMovSolFORNECEDOR: TStringField;
    cdsMovSolDATAEMISSAO: TSQLTimeStampField;
    cdsMovSolVALORLIQUIDO: TFMTBCDField;
    sqlSolCompraQUANTIDADEORIGINAL: TFMTBCDField;
    cdsSolCompraQUANTIDADEORIGINAL: TFMTBCDField;
    sqlSolCompraSTATUS: TStringField;
    cdsSolCompraSTATUS: TStringField;
    cdsPedidoTEMSOLICITACAO: TIntegerField;
    sqlSolCompraQUANTIDADEARECEBER: TFMTBCDField;
    cdsSolCompraQUANTIDADEARECEBER: TFMTBCDField;
    cdsExtraParcialIDORIGEM: TIntegerField;
    sqlPadraoParcialIDORIGEM: TIntegerField;
    sqlExtraParcialIDPEDIDO: TIntegerField;
    cdsExtraParcialIDPEDIDO: TIntegerField;
    sqlPadraoParcialIDPEDIDO: TIntegerField;
    cdsPadraoParcialIDPEDIDO: TIntegerField;
    sqlItemPedidoVOLUME: TStringField;
    cdsItemPedidoVOLUME: TStringField;
    cdsPedidoMOTIVOPAUSA: TStringField;
    sqlPedidoCODCOLIGADA: TIntegerField;
    sqlPedidoIDMOV: TIntegerField;
    sqlPedidoSTATUS: TStringField;
    sqlPedidoIDTIPOPEDIDO: TIntegerField;
    sqlPedidoDATAEMISSAO: TSQLTimeStampField;
    sqlPedidoDATAENTREGA: TSQLTimeStampField;
    sqlPedidoPRAZOENTREGA: TStringField;
    sqlPedidoCODFILIAL: TIntegerField;
    sqlPedidoCODCFO: TStringField;
    sqlPedidoCODCOLCFO: TIntegerField;
    sqlPedidoCODLOC: TStringField;
    sqlPedidoIDNAT: TIntegerField;
    sqlPedidoCODCPG: TStringField;
    sqlPedidoNUMPEDIDO: TStringField;
    sqlPedidoCODRPR: TStringField;
    sqlPedidoIDREVISAOORCAMENTO: TIntegerField;
    sqlPedidoCONTATOORCAMENTO: TStringField;
    sqlPedidoTIPOFRETE: TIntegerField;
    sqlPedidoCODTRA: TStringField;
    sqlPedidoHISTORICO: TMemoField;
    sqlPedidoUSUARIOCRIACAO: TStringField;
    sqlPedidoDATACRIACAO: TSQLTimeStampField;
    sqlPedidoUSUARIOALTERACAO: TStringField;
    sqlPedidoDATAALTERACAO: TSQLTimeStampField;
    sqlPedidoVALORBRUTO: TFMTBCDField;
    sqlPedidoVALORLIQUIDO: TFMTBCDField;
    sqlPedidoVALORIPI: TFMTBCDField;
    sqlPedidoVALORST: TFMTBCDField;
    sqlPedidoCOMISSAO: TFMTBCDField;
    sqlPedidoINTEGRADO: TStringField;
    sqlPedidoIDMOTIVO: TIntegerField;
    sqlPedidoCODTMV: TStringField;
    sqlPedidoSERIE: TStringField;
    sqlPedidoSTATUSORIGINAL: TStringField;
    sqlPedidoMOTIVOBLOQUEIO: TMemoField;
    sqlPedidoMOTIVODESBLOQUEIO: TMemoField;
    sqlPedidoUSUARIODESBLOQUEIO: TStringField;
    sqlPedidoDATADESBLOQUEIO: TSQLTimeStampField;
    sqlPedidoUSUARIOBLOQUEIO: TStringField;
    sqlPedidoDATABLOQUEIO: TSQLTimeStampField;
    sqlPedidoUSUARIOINTEGRACAO: TStringField;
    sqlPedidoDATAINTEGRACAO: TSQLTimeStampField;
    sqlPedidoIDMOVGERADO: TIntegerField;
    sqlPedidoNORDEMGERADO: TStringField;
    sqlPedidoUSUARIOESTORNO: TStringField;
    sqlPedidoDATAESTORNO: TSQLTimeStampField;
    sqlPedidoOBS: TMemoField;
    sqlPedidoDESCONTO: TFMTBCDField;
    sqlPedidocomentario: TMemoField;
    sqlPedidoIDFOLLOWUP: TIntegerField;
    sqlPedidoDATAFOLLOWUP: TSQLTimeStampField;
    sqlPedidoNUMEROMOV: TStringField;
    sqlPedidoSTATUSENG: TStringField;
    sqlPedidoEMBALAGEM: TStringField;
    sqlPedidoVOLUME: TIntegerField;
    sqlPedidoPESOLIQUIDO: TFMTBCDField;
    sqlPedidoPESOBRUTO: TFMTBCDField;
    sqlPedidoDATAFECHAMENTO: TSQLTimeStampField;
    sqlPedidoIDMOVSOL: TIntegerField;
    sqlPedidoTEMPOPROJETO: TTimeField;
    sqlPedidoINICIOPROJETO: TSQLTimeStampField;
    sqlPedidoFIMPROJETO: TSQLTimeStampField;
    sqlPedidoDTPREVLIBERACAO: TSQLTimeStampField;
    sqlPedidoCODUSUPROJETISTA: TStringField;
    sqlPedidoTEMSOLICITACAO: TIntegerField;
    sqlPedidoMOTIVOPAUSA: TStringField;
    sqlPedidoNOMECLIENTE: TStringField;
    sqlPedidoCNPJCLIENTE: TStringField;
    sqlPedidoNOMETRANSP: TStringField;
    sqlPedidoDESCRICAOTIPOPEDIDO: TStringField;
    sqlPedidoNOMEFILIAL: TStringField;
    sqlPedidoNOMELOCALESTOQUE: TStringField;
    sqlPedidoNOMENATUREZA: TStringField;
    sqlPedidoCODNATUREZA: TStringField;
    sqlPedidoDESCRICAOCPG: TStringField;
    sqlPedidoNOMEREPRESENTANTE: TStringField;
    sqlPedidoDESCRICAOREVISAO: TStringField;
    sqlPedidoDESCRICAOMOTIVO: TStringField;
    sqlPedidoNOMETIPOMOVIMENTO: TStringField;
    sqlPedidoFRETE: TStringField;
    sqlPedidoDESCRICAOSTATUS: TStringField;
    sqlPedidoDESCRICAOINTEGRADO: TStringField;
    sqlPedidoCIDADE: TStringField;
    sqlPedidoCODETD: TStringField;
    sqlPedidoDESCRICAOFOLLOWUP: TMemoField;
    sqlPedidoDTSOLICITACAO: TSQLTimeStampField;
    sqlMaquinasSTATUS: TStringField;
    cdsMaquinasSTATUS: TStringField;
    cdsItemFicha: TClientDataSet;
    dspItemFicha: TDataSetProvider;
    sqlItemFicha: TSQLDataSet;
    dsItemFicha: TDataSource;
    sqlItemFichaIDMOV: TIntegerField;
    sqlItemFichaCODCOLIGADA: TSmallintField;
    sqlItemFichaIDITEM: TIntegerField;
    sqlItemFichaIDFICHATECNICA: TIntegerField;
    SQLDataSet1FICHA: TStringField;
    sqlItemFichaQTDE: TIntegerField;
    sqlItemFichaDESENHO: TStringField;
    sqlItemFichaCHAPA: TFMTBCDField;
    cdsItemFichaCODCOLIGADA: TSmallintField;
    cdsItemFichaIDITEM: TIntegerField;
    cdsItemFichaIDMOV: TIntegerField;
    cdsItemFichaIDFICHATECNICA: TIntegerField;
    cdsItemFichaFICHA2: TStringField;
    cdsItemFichaQTDE: TIntegerField;
    cdsItemFichaDESENHO: TStringField;
    cdsItemFichaCHAPA: TFMTBCDField;
    sqlItemFichaESTOQUEMINIMO: TIntegerField;
    sqlItemFichaESTOQUE: TIntegerField;
    cdsItemFichaESTOQUEMINIMO: TIntegerField;
    cdsItemFichaESTOQUE: TIntegerField;
    sqlItemFichaACABAMENTO: TStringField;
    sqlItemFichaDIMENSAO: TStringField;
    cdsItemFichaACABAMENTO: TStringField;
    cdsItemFichaDIMENSAO: TStringField;
    dsItensRM: TDataSource;
    cdsItensRM: TClientDataSet;
    dspItensRM: TDataSetProvider;
    sqlItensRM: TSQLDataSet;
    sqlItensRMCODCOLIGADA: TSmallintField;
    sqlItensRMIDMOV: TIntegerField;
    sqlItensRMNSEQITEM: TIntegerField;
    sqlItensRMIDPRD: TIntegerField;
    sqlItensRMCODUND: TStringField;
    sqlItensRMDESCRICAO: TStringField;
    sqlItensRMQUANTIDADE: TFMTBCDField;
    sqlItensRMSELECAOPRECO: TStringField;
    sqlItensRMVALORUNITARIO: TFMTBCDField;
    sqlItensRMVALORTOTAL: TFMTBCDField;
    sqlItensRMDATAENTREGA: TSQLTimeStampField;
    sqlItensRMPERCENTUALDESCONTO: TFMTBCDField;
    sqlItensRMVALORDESCONTO: TFMTBCDField;
    sqlItensRMDESENHO: TStringField;
    sqlItensRMHISTORICO: TMemoField;
    sqlItensRMBASEICMS: TFMTBCDField;
    sqlItensRMALIQUOTAICMS: TFMTBCDField;
    sqlItensRMVALORICMS: TFMTBCDField;
    sqlItensRMBASEIPI: TFMTBCDField;
    sqlItensRMALIQUOTAIPI: TFMTBCDField;
    sqlItensRMVALORIPI: TFMTBCDField;
    sqlItensRMBASEST: TFMTBCDField;
    sqlItensRMALIQUOTAST: TFMTBCDField;
    sqlItensRMVALORST: TFMTBCDField;
    sqlItensRMCODGRUPO: TStringField;
    sqlItensRMCODSUBGRUPO: TStringField;
    sqlItensRMVALORQUILO: TFMTBCDField;
    sqlItensRMVALORUNITORIGINAL: TFMTBCDField;
    sqlItensRMMEDIDAS: TStringField;
    sqlItensRMvalormanual: TStringField;
    sqlItensRMobsOPC: TMemoField;
    sqlItensRMobsDigitada: TMemoField;
    sqlItensRMPESOLIQUIDO: TFMTBCDField;
    sqlItensRMENVIADO: TIntegerField;
    sqlItensRMVOLUME: TStringField;
    sqlItensRMIDPRD2: TIntegerField;
    sqlItensRMCODUNDCONTROLE2: TStringField;
    cdsItensRMCODCOLIGADA: TSmallintField;
    cdsItensRMIDMOV: TIntegerField;
    cdsItensRMNSEQITEM: TIntegerField;
    cdsItensRMIDPRD: TIntegerField;
    cdsItensRMCODUND: TStringField;
    cdsItensRMDESCRICAO: TStringField;
    cdsItensRMQUANTIDADE: TFMTBCDField;
    cdsItensRMSELECAOPRECO: TStringField;
    cdsItensRMVALORUNITARIO: TFMTBCDField;
    cdsItensRMVALORTOTAL: TFMTBCDField;
    cdsItensRMDATAENTREGA: TSQLTimeStampField;
    cdsItensRMPERCENTUALDESCONTO: TFMTBCDField;
    cdsItensRMVALORDESCONTO: TFMTBCDField;
    cdsItensRMDESENHO: TStringField;
    cdsItensRMHISTORICO: TMemoField;
    cdsItensRMBASEICMS: TFMTBCDField;
    cdsItensRMALIQUOTAICMS: TFMTBCDField;
    cdsItensRMVALORICMS: TFMTBCDField;
    cdsItensRMBASEIPI: TFMTBCDField;
    cdsItensRMALIQUOTAIPI: TFMTBCDField;
    cdsItensRMVALORIPI: TFMTBCDField;
    cdsItensRMBASEST: TFMTBCDField;
    cdsItensRMALIQUOTAST: TFMTBCDField;
    cdsItensRMVALORST: TFMTBCDField;
    cdsItensRMCODGRUPO: TStringField;
    cdsItensRMCODSUBGRUPO: TStringField;
    cdsItensRMVALORQUILO: TFMTBCDField;
    cdsItensRMVALORUNITORIGINAL: TFMTBCDField;
    cdsItensRMMEDIDAS: TStringField;
    cdsItensRMvalormanual: TStringField;
    cdsItensRMobsOPC: TMemoField;
    cdsItensRMobsDigitada: TMemoField;
    cdsItensRMPESOLIQUIDO: TFMTBCDField;
    cdsItensRMENVIADO: TIntegerField;
    cdsItensRMVOLUME: TStringField;
    cdsItensRMIDPRD2: TIntegerField;
    cdsItensRMCODUNDCONTROLE2: TStringField;
    cdsItensRMQTDEBAIXAR: TFMTBCDField;
    cdsItensRMQTDETOTAL: TFMTBCDField;
    sqlItensRMQTDEBAIXADA: TFMTBCDField;
    cdsItensRMQTDEBAIXADA: TFMTBCDField;
    sqlItemPedidoQTDEBAIXADA: TFMTBCDField;
    cdsItemPedidoQTDEBAIXADA: TFMTBCDField;
    sqlItemPedidoSALDO: TFMTBCDField;
    cdsItemPedidoSALDO: TFMTBCDField;
    sqlItemFichaQTDEBAIXADA: TFMTBCDField;
    cdsItemFichaQTDEBAIXADA: TFMTBCDField;
    sqlPedidoPINTURAEXTINT: TStringField;
    sqlPedidoPLACAMONTAGEM: TStringField;
    sqlPedidoBASESOLEIRA: TStringField;
    sqlPedidoESPECIALPINTURAEXTINT: TStringField;
    sqlPedidoESPECIALPLACAMONTAGEM: TStringField;
    sqlPedidoESPECIALBASESOLEIRA: TStringField;
    sqlPedidoCAMADAMEDIATEMPO: TStringField;
    sqlPedidoCAMADAMEDIAABRIGADO: TStringField;
    cdsPedidoPINTURAEXTINT: TStringField;
    cdsPedidoPLACAMONTAGEM: TStringField;
    cdsPedidoBASESOLEIRA: TStringField;
    cdsPedidoESPECIALPINTURAEXTINT: TStringField;
    cdsPedidoESPECIALPLACAMONTAGEM: TStringField;
    cdsPedidoESPECIALBASESOLEIRA: TStringField;
    cdsPedidoCAMADAMEDIATEMPO: TStringField;
    cdsPedidoCAMADAMEDIAABRIGADO: TStringField;
    sqlPedidoESPECIALPINTURAEXTINT2: TStringField;
    sqlPedidoFUNDOPRIMER: TIntegerField;
    cdsPedidoESPECIALPINTURAEXTINT2: TStringField;
    cdsPedidoFUNDOPRIMER: TIntegerField;
    sqlPedidoLOTERAL7032: TStringField;
    sqlPedidoLOTEMUNSELLN65: TStringField;
    sqlPedidoLOTERAL7035: TStringField;
    sqlPedidoLOTELARANJAMUNSELL25: TStringField;
    sqlPedidoLOTEPRETORAL9011: TStringField;
    cdsPedidoLOTERAL7032: TStringField;
    cdsPedidoLOTEMUNSELLN65: TStringField;
    cdsPedidoLOTERAL7035: TStringField;
    cdsPedidoLOTELARANJAMUNSELL25: TStringField;
    cdsPedidoLOTEPRETORAL9011: TStringField;
    sqlPedidoCAMADAMEDIA: TStringField;
    cdsPedidoCAMADAMEDIA: TStringField;
    sqlPedidoCAMADAENCONTRADA1: TStringField;
    sqlPedidoCAMADAENCONTRADA2: TStringField;
    sqlPedidoESPECIALLOTE: TStringField;
    cdsPedidoCAMADAENCONTRADA1: TStringField;
    cdsPedidoCAMADAENCONTRADA2: TStringField;
    cdsPedidoESPECIALLOTE: TStringField;
    sqlPadraoParcialEXISTEFICHA: TIntegerField;
    cdsPadraoParcialEXISTEFICHA: TIntegerField;
    sqlExtraParcialEXISTEFICHA: TIntegerField;
    cdsExtraParcialEXISTEFICHA: TIntegerField;
    sqlPedidoGERAEXPEDICAO: TSmallintField;
    cdsPedidoGERAEXPEDICAO: TSmallintField;
    sqlItemPedidoEXISTEFICHA: TIntegerField;
    cdsItemPedidoEXISTEFICHA: TIntegerField;
    sqlExtraINCLUSAOPC: TSmallintField;
    cdsExtraINCLUSAOPC: TSmallintField;
    sqlExtraParcialINCLUSAOPC: TSmallintField;
    cdsExtraParcialINCLUSAOPC: TSmallintField;
    sqlPedidoUSUARIOPVAPROVADO: TStringField;
    sqlPedidoDATAPVAPROVADO: TSQLTimeStampField;
    cdsPedidoUSUARIOPVAPROVADO: TStringField;
    cdsPedidoDATAPVAPROVADO: TSQLTimeStampField;
    sqlPedidoIDMOVINTEGRACAOPAI: TIntegerField;
    cdsPedidoIDMOVINTEGRACAOPAI: TIntegerField;
    sqlPedidoGRAUPROTECAO: TStringField;
    sqlPedidoFORMACONSTRUTIVA: TStringField;
    cdsPedidoGRAUPROTECAO: TStringField;
    cdsPedidoFORMACONSTRUTIVA: TStringField;
    sqlCRMESTRUVENDAPRODUTOS: TSQLDataSet;
    dspCRMESTRUVENDAPRODUTOS: TDataSetProvider;
    cdsCRMESTRUVENDAPRODUTOS: TClientDataSet;
    dtsCRMESTRUVENDAPRODUTOS: TDataSource;
    sqlCRMESTRUVENDAPRODUTOSCODCOLIGADA: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSIDMOV: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSNSEQITMMOV: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSID: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSCODCOLPRD: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSIDPRD: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSVALOR: TFMTBCDField;
    sqlCRMESTRUVENDAPRODUTOSQTDE: TFMTBCDField;
    sqlCRMESTRUVENDAPRODUTOSVALORORIGINAL: TFMTBCDField;
    sqlCRMESTRUVENDAPRODUTOSIDORIGEM: TIntegerField;
    sqlCRMESTRUVENDAPRODUTOSIDPEDIDO: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSCODCOLIGADA: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSIDMOV: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSNSEQITMMOV: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSID: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSCODCOLPRD: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSIDPRD: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSVALOR: TFMTBCDField;
    cdsCRMESTRUVENDAPRODUTOSQTDE: TFMTBCDField;
    cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL: TFMTBCDField;
    cdsCRMESTRUVENDAPRODUTOSIDORIGEM: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSIDPEDIDO: TIntegerField;
    cdsCRMESTRUVENDAPRODUTOSTOTALGERAL: TAggregateField;
    sqlCRMESTRUVENDAPRODUTOSNOMEFANTASIA: TStringField;
    cdsCRMESTRUVENDAPRODUTOSNOMEFANTASIA: TStringField;
    cdsCRMESTRUVENDAPRODUTOSTOTALITEM: TFMTBCDField;
    sqlCRMESTRUVENDAPRODUTOSCODIGOAUXILIAR: TStringField;
    cdsCRMESTRUVENDAPRODUTOSCODIGOAUXILIAR: TStringField;
    cdsExtraTOTALITEM: TFMTBCDField;
    sqlItemPedidoDESCONTOACESSORIOS: TFMTBCDField;
    cdsItemPedidoDESCONTOACESSORIOS: TFMTBCDField;
    cdsItemPedidoTOTALBRUTOITEM: TAggregateField;
    cdsItemPedidoTOTALIPIITEM: TAggregateField;
    cdsItemPedidoTOTALSTITEM: TAggregateField;
    cdsItemPedidoTOTALLIQUIDOITEM: TAggregateField;
    cdsItemPedidoTOTALBRUTOPORITEM: TFMTBCDField;
    qryPrdAcessorios: TSQLQuery;
    qryPrdAcessoriosID: TIntegerField;
    qryPrdAcessoriosDESCRICAO: TStringField;
    qryPrdAcessoriosvalor: TFMTBCDField;
    qryPrdAcessoriosqtde: TFMTBCDField;
    qryPrdAcessoriosIDPRD: TIntegerField;
    qryPrdAcessoriosCODCOLPRD: TIntegerField;
    sqlExtraNOMEFANTASIA: TStringField;
    cdsExtraNOMEFANTASIA: TStringField;
    sqlItemPedidoDESCONTOBARRAMENTOS: TFMTBCDField;
    cdsItemPedidoDESCONTOBARRAMENTOS: TFMTBCDField;
    cdsBarramentosTOTALITEM: TFMTBCDField;
    cdsItemPedidoPROXNSEQ: TAggregateField;
    sqlPedidoATIVIDADE: TStringField;
    sqlPedidoVALIDADEATIVIDADE: TStringField;
    cdsPedidoATIVIDADE: TStringField;
    cdsPedidoVALIDADEATIVIDADE: TStringField;
    sqlItemPedidoOBSERVACAO: TMemoField;
    cdsItemPedidoOBSERVACAO: TMemoField;
    sqlPedidoPEDIDOCOPIADO: TSmallintField;
    cdsPedidoPEDIDOCOPIADO: TSmallintField;
    sqlPedidoDATASTATUSAGUARDANDO: TSQLTimeStampField;
    sqlPedidoUSUARIOSTATUSAGUARDANDO: TStringField;
    cdsPedidoUSUARIOSTATUSAGUARDANDO: TStringField;
    sqlPedidoDATAPROCESSAMENTOAGUARDANDO: TSQLTimeStampField;
    cdsPedidoDATAPROCESSAMENTOAGUARDANDO: TSQLTimeStampField;
    cdsPedidoDATASTATUSAGUARDANDO: TSQLTimeStampField;
    sqlRevisao: TSQLDataSet;
    dspRevisao: TDataSetProvider;
    dtsRevisao: TDataSource;
    sqlRevisaoCODCOLIGADA: TSmallintField;
    sqlRevisaoIDMOV: TIntegerField;
    sqlRevisaoREVISAO: TIntegerField;
    sqlRevisaoDESCRICAO: TMemoField;
    sqlRevisaoDATA: TSQLTimeStampField;
    sqlRevisaoUSUARIO: TStringField;
    cdsRevisao: TClientDataSet;
    cdsRevisaoCODCOLIGADA: TSmallintField;
    cdsRevisaoIDMOV: TIntegerField;
    cdsRevisaoREVISAO: TIntegerField;
    cdsRevisaoDESCRICAO: TMemoField;
    cdsRevisaoUSUARIO: TStringField;
    cdsRevisaoDATA: TSQLTimeStampField;
    sqlRevisaoDESCRICAOREVISAO: TStringField;
    cdsRevisaoDESCRICAOREVISAO: TStringField;
    sqlPedidoORCAMENTOELABORADOPOR: TStringField;
    cdsPedidoORCAMENTOELABORADOPOR: TStringField;
    sqlPedidoACESSOMANUTENCAO: TStringField;
    sqlPedidoALIMENTACAOENTRADA: TStringField;
    cdsPedidoACESSOMANUTENCAO: TStringField;
    cdsPedidoALIMENTACAOENTRADA: TStringField;
    sqlPedidoACESSOPINTURA: TStringField;
    cdsPedidoACESSOPINTURA: TStringField;
    sqlPedidoUSUARIOSTATUSEXECUCAO: TStringField;
    cdsPedidoUSUARIOSTATUSEXECUCAO: TStringField;
    sqlPedidoUSUARIOSTATUSPAUSA: TStringField;
    cdsPedidoUSUARIOSTATUSPAUSA: TStringField;
    sqlPedidoDATASTATUSEXECUCAO: TSQLTimeStampField;
    cdsPedidoDATASTATUSEXECUCAO: TSQLTimeStampField;
    cdsPedidoDATASTATUSPAUSA: TSQLTimeStampField;
    sqlPedidoDATASTATUSPAUSA: TSQLTimeStampField;
    sqlMovimentoStatus: TSQLDataSet;
    dspMovimentoStatus: TDataSetProvider;
    cdsMovimentoStatus: TClientDataSet;
    dsMovimentoStatus: TDataSource;
    sqlMovimentoStatusCODCOLIGADA: TSmallintField;
    sqlMovimentoStatusIDMOV: TIntegerField;
    sqlMovimentoStatusIDCRMMOVIMENTOSTATUS: TIntegerField;
    sqlMovimentoStatusSTATUSANTIGO: TStringField;
    sqlMovimentoStatusSTATUSNOVO: TStringField;
    sqlMovimentoStatusMOTIVO: TMemoField;
    sqlMovimentoStatusDATA: TSQLTimeStampField;
    sqlMovimentoStatusUSUARIO: TStringField;
    cdsMovimentoStatusCODCOLIGADA: TIntegerField;
    cdsMovimentoStatusIDMOV: TIntegerField;
    cdsMovimentoStatusIDCRMMOVIMENTOSTATUS: TIntegerField;
    cdsMovimentoStatusSTATUSANTIGO: TStringField;
    cdsMovimentoStatusSTATUSNOVO: TStringField;
    cdsMovimentoStatusMOTIVO: TMemoField;
    cdsMovimentoStatusDATA: TSQLTimeStampField;
    cdsMovimentoStatusUSUARIO: TStringField;
    sqlPedidoFIMESTIMADOPROJETO: TSQLTimeStampField;
    cdsPedidoFIMESTIMADOPROJETO: TSQLTimeStampField;
    sqlAux1: TSQLQuery;
    sqlAux2: TSQLQuery;
    sqlSolCompraRECCREATEDBY: TStringField;
    sqlSolCompraRECCREATEDON: TSQLTimeStampField;
    sqlSolCompraRECMODIFIEDBY: TStringField;
    sqlSolCompraRECMODIFIEDON: TSQLTimeStampField;
    cdsSolCompraRECCREATEDBY: TStringField;
    cdsSolCompraRECCREATEDON: TSQLTimeStampField;
    cdsSolCompraRECMODIFIEDBY: TStringField;
    cdsSolCompraRECMODIFIEDON: TSQLTimeStampField;
    sqlMovSolRECCREATEDBY: TStringField;
    sqlMovSolRECCREATEDON: TSQLTimeStampField;
    sqlMovSolRECMODIFIEDBY: TStringField;
    sqlMovSolRECMODIFIEDON: TSQLTimeStampField;
    cdsMovSolRECCREATEDBY: TStringField;
    cdsMovSolRECCREATEDON: TSQLTimeStampField;
    cdsMovSolRECMODIFIEDBY: TStringField;
    cdsMovSolRECMODIFIEDON: TSQLTimeStampField;
    sqlMovSolDATAALTERACAO: TSQLTimeStampField;
    sqlMovSolUSUARIOALTERACAO: TStringField;
    cdsMovSolUSUARIOALTERACAO: TStringField;
    cdsMovSolDATAALTERACAO: TSQLTimeStampField;
    sqlPedidoBLOQUEIOEDICAO: TStringField;
    cdsPedidoBLOQUEIOEDICAO: TStringField;
    sqlPedidoTIPOACESSOTRASEIRO: TStringField;
    cdsPedidoTIPOACESSOTRASEIRO: TStringField;
    sqlPedidoACESSOMANUTENCAOSAIDA: TStringField;
    cdsPedidoACESSOMANUTENCAOSAIDA: TStringField;
    sqlPedidoENTRADACAMPO: TStringField;
    cdsPedidoENTRADACAMPO: TStringField;
    sqlPedidoSAIDACAMPO: TStringField;
    cdsPedidoSAIDACAMPO: TStringField;
    sqlPedidoACESSOMANUTENCAOENTRADA: TStringField;
    cdsPedidoACESSOMANUTENCAOENTRADA: TStringField;
    sqlPedidoDATAMETAFINALIZACAO: TSQLTimeStampField;
    cdsPedidoDATAMETAFINALIZACAO: TSQLTimeStampField;
    sqlPedidoHORASPROJETO: TIntegerField;
    cdsPedidoHORASPROJETO: TIntegerField;
    sqlRevisaoDATAALTERACAO: TSQLTimeStampField;
    sqlRevisaoUSUARIOALTERACAO: TStringField;
    cdsRevisaoDATAALTERACAO: TSQLTimeStampField;
    cdsRevisaoUSUARIOALTERACAO: TStringField;
    sqlPedidoUSUARIOVALIDADOR: TStringField;
    cdsPedidoUSUARIOVALIDADOR: TStringField;
    sqlPedidoDATAVALIDADOR: TSQLTimeStampField;
    cdsPedidoDATAVALIDADORALT: TSQLTimeStampField;
    sqlPedidoUSUARIOVALIDADORALT: TStringField;
    cdsPedidoUSUARIOVALIDADORALT: TStringField;
    sqlPedidoDATAVALIDADORALT: TSQLTimeStampField;
    cdsPedidoDATAVALIDADOR: TSQLTimeStampField;
    sqlPedidoFLAGOPERACAOTRIANGULAR: TSmallintField;
    sqlPedidoCODCFOTRIANGULAR: TStringField;
    cdsPedidoFLAGOPERACAOTRIANGULAR: TSmallintField;
    cdsPedidoCODCFOTRIANGULAR: TStringField;
    sqlPedidoNOMECLIENTETRIANGULAR: TStringField;
    cdsPedidoNOMECLIENTETRIANGULAR: TStringField;
    sqlPedidoCORRENTENOMINAL: TStringField;
    sqlPedidoCORRENTECC: TStringField;
    sqlPedidoMODELODISJUNTOR: TStringField;
    sqlPedidoTENSAONOMINAL: TStringField;
    cdsPedidoCORRENTENOMINAL: TStringField;
    cdsPedidoCORRENTECC: TStringField;
    cdsPedidoMODELODISJUNTOR: TStringField;
    cdsPedidoTENSAONOMINAL: TStringField;
    sqlItemPedidoTAG: TMemoField;
    cdsItemPedidoTAG: TMemoField;
    sqlPedidoCLIENTEFINAL: TStringField;
    cdsPedidoCLIENTEFINAL: TStringField;
    sqlPedidoDISJUNTORENTRADA: TStringField;
    sqlPedidoLATERALPERSONALIZADA: TStringField;
    cdsPedidoDISJUNTORENTRADA: TStringField;
    cdsPedidoLATERALPERSONALIZADA: TStringField;
    sqlPedidoPOLODISJUNTORENTRADA: TStringField;
    sqlPedidoPOLODISJUNTORALIMENTADOR: TStringField;
    cdsPedidoPOLODISJUNTORENTRADA: TStringField;
    cdsPedidoPOLODISJUNTORALIMENTADOR: TStringField;
    sqlPedidoCNPJCLIENTETRIANGULAR: TStringField;
    cdsPedidoCNPJCLIENTETRIANGULAR: TStringField;
    cdsPedidoCODCOLCFOTRIANGULAR: TIntegerField;
    sqlPedidoCODCOLCFOTRIANGULAR: TIntegerField;
    sqlPedidoSTATUSREPOSICAO: TStringField;
    cdsPedidoSTATUSREPOSICAO: TStringField;
    sqlPedidoTERMINALDISJUNTORENTRADA: TStringField;
    sqlPedidoTERMINALALIMENTADORRENTRADA: TStringField;
    cdsPedidoTERMINALALIMENTADORRENTRADA: TStringField;
    cdsPedidoTERMINALDISJUNTORENTRADA: TStringField;
    sqlPedidoINSPECAOFINAL: TIntegerField;
    cdsPedidoINSPECAOFINAL: TIntegerField;
    sqlItemFichaLote: TSQLDataSet;
    SmallintField2: TSmallintField;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    IntegerField7: TIntegerField;
    StringField2: TStringField;
    IntegerField8: TIntegerField;
    StringField3: TStringField;
    FMTBCDField5: TFMTBCDField;
    IntegerField9: TIntegerField;
    IntegerField10: TIntegerField;
    StringField4: TStringField;
    StringField5: TStringField;
    FMTBCDField6: TFMTBCDField;
    dspItemFichaLote: TDataSetProvider;
    cdsItemFichaLote: TClientDataSet;
    SmallintField3: TSmallintField;
    IntegerField11: TIntegerField;
    IntegerField12: TIntegerField;
    IntegerField13: TIntegerField;
    StringField6: TStringField;
    IntegerField14: TIntegerField;
    StringField7: TStringField;
    FMTBCDField7: TFMTBCDField;
    IntegerField15: TIntegerField;
    IntegerField16: TIntegerField;
    StringField8: TStringField;
    StringField9: TStringField;
    FMTBCDField8: TFMTBCDField;
    dsItemFichaLote: TDataSource;
    sqlItemFichaPONTOPEDIDO: TIntegerField;
    cdsItemFichaPONTOPEDIDO: TIntegerField;
    sqlItemFichaLotePONTOPEDIDO: TIntegerField;
    cdsItemFichaLotePONTOPEDIDO: TIntegerField;
    cdsItemFichaESTOQUEANTERIOR: TIntegerField;
    sqlItemFichaESTOQUEANTERIOR: TIntegerField;
    sqlItemFichaLoteESTOQUEANTERIOR: TIntegerField;
    cdsItemFichaLoteESTOQUEANTERIOR: TIntegerField;
    cdsPedidoDATAREPROGRAMACAO: TSQLTimeStampField;
    sqlPedidoDATAREPROGRAMACAO: TSQLTimeStampField;
    cdsPedidoMOTIVOCANCELAMENTO: TMemoField;
    cdsPedidoUSUARIOCANCELAMENTO: TStringField;
    cdsPedidoDATACANCELAMENTO: TSQLTimeStampField;
    sqlPedidoMOTIVOCANCELAMENTO: TMemoField;
    sqlPedidoUSUARIOCANCELAMENTO: TStringField;
    sqlPedidoDATACANCELAMENTO: TSQLTimeStampField;
    sqlExtraParcialALTERADO: TStringField;
    cdsExtraParcialALTERADO: TStringField;
    sqlExtraParcialIDPEDIDOALTERADO: TIntegerField;
    cdsExtraParcialIDPEDIDOALTERADO: TIntegerField;
    sqlPedidoFINALIDADE: TStringField;
    cdsPedidoFINALIDADE: TStringField;
    procedure cdsPedidoBeforePost(DataSet: TDataSet);
    procedure dtsPedidoStateChange(Sender: TObject);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsPedidoAfterScroll(DataSet: TDataSet);
    procedure dtsItemPedidoStateChange(Sender: TObject);
    procedure dspPedidoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure dspItemPedidoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure qRelMovAfterScroll(DataSet: TDataSet);
    procedure qRelItensAfterScroll(DataSet: TDataSet);
    procedure cdsItemPedidoAfterScroll(DataSet: TDataSet);
    procedure cdsItmSolCompraNewRecord(DataSet: TDataSet);
    procedure cdsSolCompraAfterPost(DataSet: TDataSet);
    procedure cdsSolCompraNewRecord(DataSet: TDataSet);
    procedure dspSolCompraGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsSolCompraReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsMaquinasNewRecord(DataSet: TDataSet);
    procedure cdsChapasNewRecord(DataSet: TDataSet);
    procedure cdsMaquinasBeforePost(DataSet: TDataSet);
    procedure cdsChapasBeforePost(DataSet: TDataSet);
    procedure cdsSolCompraAfterScroll(DataSet: TDataSet);
    procedure cdsMaquinasAfterPost(DataSet: TDataSet);
    procedure cdsItemFichaNewRecord(DataSet: TDataSet);
    procedure cdsItemFichaBeforePost(DataSet: TDataSet);
    procedure cdsItemFichaAfterPost(DataSet: TDataSet);
    procedure cdsItensRMCalcFields(DataSet: TDataSet);
    procedure cdsItensRMQTDEBAIXARChange(Sender: TField);
    procedure cdsPadraoParcialCalcFields(DataSet: TDataSet);
    procedure cdsCRMESTRUVENDAPRODUTOSCalcFields(DataSet: TDataSet);
    procedure cdsCRMESTRUVENDAPRODUTOSNewRecord(DataSet: TDataSet);
    procedure cdsExtraBeforePost(DataSet: TDataSet);
    procedure cdsExtraNewRecord(DataSet: TDataSet);
    procedure cdsExtraCalcFields(DataSet: TDataSet);
    procedure cdsItemPedidoAfterOpen(DataSet: TDataSet);
    procedure cdsItemPedidoCalcFields(DataSet: TDataSet);
    procedure cdsItemPedidoIDPRDChange(Sender: TField);
    procedure cdsItemPedidovalormanualChange(Sender: TField);
    procedure cdsItemPedidoQUANTIDADEChange(Sender: TField);
    procedure cdsBarramentosNewRecord(DataSet: TDataSet);
    procedure cdsBarramentosCalcFields(DataSet: TDataSet);
    procedure cdsExtraAfterPost(DataSet: TDataSet);
    procedure cdsCRMESTRUVENDAPRODUTOSAfterPost(DataSet: TDataSet);
    procedure cdsBarramentosAfterPost(DataSet: TDataSet);
    procedure cdsItemPedidoPERCENTUALDESCONTOChange(Sender: TField);
    procedure cdsPedidoDESCONTOChange(Sender: TField);
    procedure cdsItemPedidoNewRecord(DataSet: TDataSet);
    procedure cdsPedidoNewRecord(DataSet: TDataSet);
    procedure cdsPedidoBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsItemPedidoVALORUNITORIGINALChange(Sender: TField);
    procedure cdsPedidoAfterApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
    procedure cdsCRMESTRUVENDAPRODUTOSVALORORIGINALChange(Sender: TField);
    procedure cdsExtraVALORORIGINALChange(Sender: TField);
    procedure cdsBarramentosVALORORIGINALChange(Sender: TField);
    procedure cdsItemPedidoAfterPost(DataSet: TDataSet);
    procedure cdsItemPedidoDESCONTOACESSORIOSChange(Sender: TField);
    procedure cdsItemPedidoDESCONTOBARRAMENTOSChange(Sender: TField);
    procedure cdsCRMESTRUVENDAPRODUTOSAfterDelete(DataSet: TDataSet);
    procedure cdsExtraAfterDelete(DataSet: TDataSet);
    procedure cdsBarramentosAfterDelete(DataSet: TDataSet);
    procedure cdsItmSolCompraAfterPost(DataSet: TDataSet);
    procedure dspRevisaoGetTableName(Sender: TObject; DataSet: TDataSet;
      var TableName: string);
    procedure cdsItemFichaLoteCalcFields(DataSet: TDataSet);
    procedure cdsItemFichaLoteAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    IsOrcamento : boolean;

    function getDescricaoTipoPedido(Coligada, IdTipoPedido: Integer): string;
    function getNomeFantasiaFilial(Coligada, Filial: Integer): string;
    function getNomeLocal(Coligada,Filial: Integer; Local: String): string;
    function getDescricaoRevisao(Coligada, Revisao: Integer): string;
    function getDescricaoMotivo(Coligada, IdMotivo: Integer): string;
  public
    { Public declarations }
    sqlPadrao, sqlPadraoRelMov, sqlPadraoRelItens, sqlReposicao, sqlReposicaoZerado, sqlReposicaoLote, sqlReposicaoLoteZerado, sqlReposicaoPadrao: string;
    StatusAntigo, StatusNovo: String;
    BloqueioEdicao, SalvaLogAuditoria: Boolean;
    ExtraMudancas : Integer;

    constructor Create(Awner: TComponent; AIsOrcamento: boolean); reintroduce; overload;
    function RetornaPedidoOriginal(NumMov :String) : Integer;

    procedure AtualizaEstoqueFichaItem(idficha,qtde :Integer);
    function ItemDesmembrado (idmov,nseqitem:Integer):Boolean;
    function PadraoDesmembrado (id :Integer):Boolean;
    function ExtraDesmembrado (id :Integer):Boolean;
    function RetornaIdMovDestino(idmovorigem :Integer): Integer;
    function fMovimentoGerado():Boolean;
    function getNomeTipoMovimento(Coligada: integer; CodTipoMov: string): string;
    procedure pCarregaAcessorios();
    function PedidosGerados(CodColigada, IdMov: Integer; NumeroMov: String): Integer;

    procedure CalculaImpostos;

    function CalculaPrecoFixo: double;
    function CalculaTotaisAcessorios: double;
    function CalculaTotaisBarramentos: double;

    procedure CalculaDescontos;
    procedure CalculaTotalItem;
    procedure CalculaTotalGeral;

    function CalculaFimProjeto(Inicio: TDateTime; Tempo: TDateTime): TDateTime;
  end;

var
  dmPedido: TdmPedido;
  bedit :Boolean;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses untCadPedido, untFuncoes, untPrincipal, untCadItemPedido, udmPrincipal,
  Vcl.Forms, Winapi.Windows,untCadPedido2,untEditaSolCompra,untCopiaPedido,
  untCadRepoEstoqueFicha, System.Variants, untVisaoPedido, untVisaoOrcamento;

{$R *.dfm}

constructor TdmPedido.Create(Awner: TComponent; AIsOrcamento: boolean);
begin
  Inherited Create(Awner);
  IsOrcamento := AIsOrcamento;
end;

procedure TdmPedido.AtualizaEstoqueFichaItem(idficha, qtde: Integer);
var
  sSQL :String;
  qEstoque: TSQLQuery;
begin
  sSQL := ' UPDATE CRMFICHATECNICA SET ESTOQUE = ESTOQUE + ' + InttoStr(qtde)  +
          ' WHERE IDFICHATECNICA = ' + IntToStr(idficha);
  SQLExecute(sSQL);

  CriaQuery(qEstoque);
  qEstoque.Close;
  qEstoque.SQL.Clear;
  qEstoque.SQL.Text := ' SELECT ESTOQUE FROM CRMFICHATECNICA (NOLOCK) ' +
                    ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha);
  qEstoque.Open;

  if qEstoque.FieldByName('ESTOQUE').AsFloat <= 0 then
    SQLExecute(' UPDATE CRMFICHATECNICA SET ESTOQUEMANUAL = ''N'' '  +
               ' WHERE IDFICHATECNICA = ' + IntToStr(IdFicha));

  FreeAndNil(qEstoque);
end;

procedure TdmPedido.cdsBarramentosAfterDelete(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsBarramentosAfterPost(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsBarramentosCalcFields(DataSet: TDataSet);
begin
  cdsBarramentosTOTALITEM.AsFloat := cdsBarramentosVALOR.AsFloat * cdsBarramentosQTDE.AsFloat;
end;

procedure TdmPedido.cdsBarramentosNewRecord(DataSet: TDataSet);
var id: Integer;
begin
  id := GeraCodigo('IDPedI_BARRAMENTO', 'C');
  cdsBarramentosid.AsInteger := id;
  cdsBarramentosSEL.AsInteger := 1;
  cdsBarramentoscodcoligada.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsBarramentosidmov.AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsBarramentosnseqitem.AsInteger := cdsItemPedidoNSEQITEM.AsInteger;
end;

procedure TdmPedido.cdsBarramentosVALORORIGINALChange(Sender: TField);
var valorDesconto: double;
begin
  valorDesconto := cdsBarramentosVALORORIGINAL.AsFloat;
  valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOBARRAMENTOS.AsCurrency) / 100), 2);
  cdsBarramentosVALOR.AsFloat := valorDesconto;
end;

procedure TdmPedido.cdsChapasBeforePost(DataSet: TDataSet);
begin
   if cdsChapasIDMOVCHAPA.IsNull then
    cdsChapasIDMOVCHAPA.AsInteger := GeraCodigo('IDMOVCHAPA','C');
end;

procedure TdmPedido.cdsChapasNewRecord(DataSet: TDataSet);
begin
  cdsChapasCODCOLIGADA.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsChapasIDMOV.AsInteger := cdsPedidoIDMOV.AsInteger;
end;

procedure TdmPedido.cdsCRMESTRUVENDAPRODUTOSAfterDelete(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsCRMESTRUVENDAPRODUTOSAfterPost(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsCRMESTRUVENDAPRODUTOSCalcFields(DataSet: TDataSet);
begin
  try
    cdsCRMESTRUVENDAPRODUTOSTOTALITEM.AsFloat := cdsCRMESTRUVENDAPRODUTOSVALOR.AsFloat * cdsCRMESTRUVENDAPRODUTOSQTDE.AsFloat;
  except
  end;
end;

procedure TdmPedido.cdsCRMESTRUVENDAPRODUTOSNewRecord(DataSet: TDataSet);
begin
  cdsCRMESTRUVENDAPRODUTOSCODCOLIGADA.AsInteger := cdsItemPedidoCODCOLIGADA.AsInteger;
  cdsCRMESTRUVENDAPRODUTOSIDMOV.AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsCRMESTRUVENDAPRODUTOSNSEQITMMOV.AsInteger := cdsItemPedidoNSEQITEM.AsInteger;
  cdsCRMESTRUVENDAPRODUTOSID.AsInteger := GeraCodigo( 'IDESTRUVENDAPRODUTOS', 'C' );
end;

procedure TdmPedido.cdsCRMESTRUVENDAPRODUTOSVALORORIGINALChange(Sender: TField);
var valorDesconto: double;
begin
  valorDesconto := cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL.AsFloat;
  valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOACESSORIOS.AsCurrency) / 100), 2);
  cdsCRMESTRUVENDAPRODUTOSVALOR.AsFloat := valorDesconto;
end;

procedure TdmPedido.cdsExtraAfterDelete(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsExtraAfterPost(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsExtraBeforePost(DataSet: TDataSet);
begin
  cdsExtraINCLUSAOPC.AsInteger := 2;
end;

procedure TdmPedido.cdsExtraCalcFields(DataSet: TDataSet);
begin
  cdsExtraTOTALITEM.AsFloat := cdsExtraVALOR.AsFloat * cdsExtraQTDE.AsFloat;
end;

procedure TdmPedido.cdsExtraNewRecord(DataSet: TDataSet);
var id: Integer;
begin
  id := GeraCodigo('IDPedI_EV2', 'C');
  cdsExtraid.AsInteger := id;
  cdsExtracodcoligada.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsExtraidmov.AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsExtranseqitem.AsInteger := cdsItemPedidoNSEQITEM.AsInteger;
  cdsExtraINCLUSAOPC.AsInteger := 1;
end;

procedure TdmPedido.cdsExtraVALORORIGINALChange(Sender: TField);
var valorDesconto: double;
begin
  valorDesconto := cdsExtraVALORORIGINAL.AsFloat;
  valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOACESSORIOS.AsCurrency) / 100), 2);
  cdsExtraVALOR.AsFloat := valorDesconto;
end;

procedure TdmPedido.cdsItemFichaAfterPost(DataSet: TDataSet);
var qtde,newqtde :Integer;
begin
  qtde := cdsItemFichaQTDE.Value;
  newqtde := cdsItemFichaQTDE.NewValue - cdsItemFichaQTDE.OldValue;

  if bedit then
    qtde := newqtde;

  cdsItemFicha.ApplyUpdates(0);
//  AtualizaEstoqueFichaItem(cdsItemFichaIDFICHATECNICA.AsInteger,qtde);
end;

procedure TdmPedido.cdsItemFichaBeforePost(DataSet: TDataSet);
begin
  if cdsItemFicha.State = dsInsert then
  begin
    cdsItemFichaIDITEM.AsInteger := GeraCodigo('IDITEM','C');
    bedit := false
  end
  else
    bedit := true;
end;

procedure TdmPedido.cdsItemFichaLoteAfterPost(DataSet: TDataSet);
var qtde,newqtde :Integer;
begin
//  qtde := cdsItemFichaLote.FieldByName('QTDE').AsInteger;
//  newqtde := cdsItemFichaFieldByName('QTDE').NewValue - cdsItemFichaQTDE.OldValue;

//  if bedit then
//    qtde := newqtde;

  cdsItemFichaLote.ApplyUpdates(0);
//  AtualizaEstoqueFichaItem(cdsItemFichaIDFICHATECNICA.AsInteger,qtde);
end;

procedure TdmPedido.cdsItemFichaLoteCalcFields(DataSet: TDataSet);
begin
  if frmCadRepoEstoqueFicha <> Nil then
  begin
    if cdsPedidoSTATUSENG.AsString <> 'Concluido' then
    begin
      cdsItemFicha.Edit;
      cdsItemFichaQTDE.AsFloat := 0;
    end;
  end;
end;

procedure TdmPedido.cdsItemFichaNewRecord(DataSet: TDataSet);
begin
  cdsItemFichaCODCOLIGADA.AsInteger := fGetColigada;
  cdsItemFichaIDMOV.AsInteger := cdsPedidoIDMOV.AsInteger;
end;

procedure TdmPedido.cdsItemPedidoAfterOpen(DataSet: TDataSet);
begin
  cdsCRMESTRUVENDAPRODUTOS.Close;
  cdsCRMESTRUVENDAPRODUTOS.Params[0].AsInteger := cdsItemPedidoCODCOLIGADA.AsInteger;
  cdsCRMESTRUVENDAPRODUTOS.Params[1].AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsCRMESTRUVENDAPRODUTOS.Open;

  cdsExtra.Close;
  cdsExtra.Params[0].AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsExtra.Params[1].AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsExtra.Open;

  cdsBarramentos.Close;
  cdsBarramentos.Params[0].AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsBarramentos.Params[1].AsInteger := cdsItemPedidoIDMOV.AsInteger;
  cdsBarramentos.Open;
end;

procedure TdmPedido.cdsItemPedidoAfterPost(DataSet: TDataSet);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if (frmCadPedido2 = nil) and (cdsItemPedido.State <> dsBrowse) then
  begin
    CalculaTotalItem;
    CalculaTotalGeral;
  end;
end;

procedure TdmPedido.cdsItemPedidoAfterScroll(DataSet: TDataSet);
begin
   cdsCRMESTRUVENDAPRODUTOS.DisableControls;
   cdsExtra.DisableControls;
   cdsBarramentos.DisableControls;
   cdsExtraParcial.DisableControls;
   cdsPadraoParcial.DisableControls;

   cdsCRMESTRUVENDAPRODUTOS.Filtered := False;
   cdsCRMESTRUVENDAPRODUTOS.Filter := ' NSEQITMMOV = ' + quotedStr(IntToStr(cdsItemPedidoNSEQITEM.AsInteger));
   cdsCRMESTRUVENDAPRODUTOS.Filtered := True;

   cdsExtra.Filtered := False;
   cdsExtra.Filter := ' nseqitem = ' + quotedStr(IntToStr(cdsItemPedidoNSEQITEM.AsInteger));
   cdsExtra.Filtered := True;

   cdsBarramentos.Filtered := False;
   cdsBarramentos.Filter := ' nseqitem = ' + quotedStr(IntToStr(cdsItemPedidoNSEQITEM.AsInteger));
   cdsBarramentos.Filtered := True;

   cdsExtraParcial.Filtered := False;
   cdsExtraParcial.Filter := ' nseqitem = ' + quotedStr(IntToStr(cdsItemPedidoNSEQITEM.AsInteger));
   cdsExtraParcial.Filtered := True;

   cdsPadraoParcial.Filtered := False;
   cdsPadraoParcial.Filter := ' nseqitem = ' + quotedStr(IntToStr(cdsItemPedidoNSEQITEM.AsInteger));
   cdsPadraoParcial.Filtered := True;

   cdsCRMESTRUVENDAPRODUTOS.EnableControls;
   cdsExtra.EnableControls;
   cdsBarramentos.EnableControls;
   cdsExtraParcial.EnableControls;
   cdsPadraoParcial.EnableControls;

   if frmCadItemPedido <> Nil then
     frmCadItemPedido.BloqueiaCampos;
end;

procedure TdmPedido.cdsItemPedidoCalcFields(DataSet: TDataSet);
begin
  cdsItemPedidoTOTALBRUTOPORITEM.AsFloat := cdsItemPedidoQUANTIDADE.AsFloat * cdsItemPedidoVALORUNITARIO.AsFloat;
end;

procedure TdmPedido.cdsItemPedidoDESCONTOACESSORIOSChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  CalculaDescontos;
end;

procedure TdmPedido.cdsItemPedidoDESCONTOBARRAMENTOSChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  CalculaDescontos;
end;

procedure TdmPedido.cdsItemPedidoIDPRDChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := ' SELECT ISNULL(ALIQUOTA,0) ALIQIPI FROM TTRBPRD ' +
                           ' WHERE CODTRB = ''IPI'' ' +
                           '   AND CODCOLIGADA = ' + IntToStr(fGetColigada) +
                           '   AND IDPRD = ' + IntToStr(cdsItemPedidoIDPRD.AsInteger);
    sqlAux1.Open;
    cdsItemPedidoALIQUOTAIPI.AsFloat := TBRound(sqlAux1.FieldByName('ALIQIPI').AsFloat, 2);
  end;

  CalculaImpostos;
end;

procedure TdmPedido.cdsItemPedidoNewRecord(DataSet: TDataSet);
begin
  cdsItemPedidoCODCOLIGADA.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsItemPedidoIDMOV.AsInteger := cdsPedidoIDMOV.AsInteger;
  cdsItemPedidoDATAENTREGA.AsDateTime := cdsPedidoDATAENTREGA.AsDateTime;
  cdsItemPedidovalormanual.AsString := 'N';
  cdsItemPedidoENVIADO.AsInteger := 0;

  if cdsPedido.State = dsInsert then
    cdsItemPedidoIDMOV.AsInteger := frmPrincipal.idmov
  else
    cdsItemPedidoIDMOV.AsInteger := cdsPedidoIDMOV.AsInteger;

  if cdsItemPedidoPROXNSEQ.Value = null then
    cdsItemPedidoNSEQITEM.AsInteger := 1
  else
    cdsItemPedidoNSEQITEM.AsInteger := StrToInt(VarToStr(cdsItemPedidoPROXNSEQ.Value));
end;

procedure TdmPedido.cdsItemPedidoPERCENTUALDESCONTOChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  CalculaTotalItem;
end;

procedure TdmPedido.cdsItemPedidoQUANTIDADEChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  CalculaTotalItem;
end;

procedure TdmPedido.cdsItemPedidovalormanualChange(Sender: TField);
begin
  if cdsItemPedidovalormanual.AsString = 'N' then
  begin
    CalculaTotalItem;
    cdsItemPedidoSELECAOPRECO.AsString := '';
  end;
end;

procedure TdmPedido.cdsItemPedidoVALORUNITORIGINALChange(Sender: TField);
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  cdsItemPedidoVALORUNITARIO.AsFloat := cdsItemPedidoVALORUNITORIGINAL.AsFloat;
  CalculaTotalItem;
end;

procedure TdmPedido.cdsItensRMCalcFields(DataSet: TDataSet);
var qtdebaixada :Double;
begin
   if cdsItensRMQTDEBAIXADA.IsNull then
     qtdebaixada := 0
   else
     qtdebaixada := cdsItensRMQTDEBAIXADA.AsFloat;

   cdsItensRMQTDETOTAL.Value := cdsItensRMQUANTIDADE.Value - qtdebaixada;

  if cdsItensRMQTDEBAIXAR.IsNull then
     cdsItensRMQTDEBAIXAR.Value := cdsItensRMQTDETOTAL.Value;
end;

procedure TdmPedido.cdsItensRMQTDEBAIXARChange(Sender: TField);
begin
  if cdsItensRMQTDEBAIXAR.Value > cdsItensRMQTDETOTAL.Value then
    cdsItensRMQTDEBAIXAR.Value := cdsItensRMQTDETOTAL.Value;

end;

procedure TdmPedido.cdsItmSolCompraAfterPost(DataSet: TDataSet);
begin
//  cdsItmSolCompra.ApplyUpdates(0);
end;

procedure TdmPedido.cdsItmSolCompraNewRecord(DataSet: TDataSet);
begin
  cdsItmSolCompraCODCOLIGADA.AsInteger := fGetColigada;
end;

procedure TdmPedido.cdsMaquinasAfterPost(DataSet: TDataSet);
begin
  cdsMaquinas.ApplyUpdates(0);
end;

procedure TdmPedido.cdsMaquinasBeforePost(DataSet: TDataSet);
begin
  if cdsMaquinasIDMOVMAQUINA.IsNull then
    cdsMaquinasIDMOVMAQUINA.AsInteger := GeraCodigo('IDMOVMAQUINA','C');
end;

procedure TdmPedido.cdsMaquinasNewRecord(DataSet: TDataSet);
begin
  cdsMaquinasCODCOLIGADA.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsMaquinasIDMOV.AsInteger := cdsPedidoIDMOV.AsInteger;
  cdsMaquinasSTATUS.AsString := 'Corte';
end;

procedure TdmPedido.cdsPadraoParcialCalcFields(DataSet: TDataSet);
begin
//  if cdsPadraoParcialSEL.IsNull then
  //  cdsPadraoParcialSEL.AsInteger := 0;

end;

procedure TdmPedido.cdsPedidoAfterApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
var sSql: string;
  qAux :TSQLQuery;
  Id: Integer;
begin
  if (cdsPedidoSTATUS.AsString = 'Pedido de Venda') and (cdsItemPedido.Active) then
  begin
    with dmPrincipal do
    begin
      sqlAux2.Close;
      sSql := 'SELECT CODCOLIGADA, IDMOV FROM CRMMOVIMENTO (NOLOCK) ' +
        'WHERE CODCOLIGADA = ' + cdsPedidoCODCOLIGADA.AsString + ' AND NUMEROMOV LIKE ' + quotedStr(cdsPedidoNUMEROMOV.AsString + '%') +
        '  AND STATUS <> ''Pedido de Venda''';
      sqlAux2.CommandText := sSql;
      sqlAux2.Open;
      sqlAux2.First;
      while not sqlAux2.Eof do
      begin
        sSql :=
          'UPDATE CRMMOVIMENTO SET ' +
          '    PINTURAEXTINT = ' + quotedStr(cdsPedidoPINTURAEXTINT.AsString) +
          '   ,ESPECIALPINTURAEXTINT = ' + quotedStr(cdsPedidoESPECIALPINTURAEXTINT.AsString) +
          '   ,ESPECIALPINTURAEXTINT2 = ' + quotedStr(cdsPedidoESPECIALPINTURAEXTINT2.AsString) +
          '   ,PLACAMONTAGEM = ' + quotedStr(cdsPedidoPLACAMONTAGEM.AsString) +
          '   ,ESPECIALPLACAMONTAGEM = ' + quotedStr(cdsPedidoESPECIALPLACAMONTAGEM.AsString) +
          '   ,BASESOLEIRA = ' + quotedStr(cdsPedidoBASESOLEIRA.AsString) +
          '   ,ESPECIALBASESOLEIRA = ' + quotedStr(cdsPedidoESPECIALBASESOLEIRA.AsString) +
          '   ,CAMADAENCONTRADA1 = ' + quotedStr(cdsPedidoCAMADAENCONTRADA1.AsString) +
          '   ,CAMADAENCONTRADA2 = ' + quotedStr(cdsPedidoCAMADAENCONTRADA2.AsString) +
          '   ,CAMADAMEDIA = ' + quotedStr(cdsPedidoCAMADAMEDIA.AsString) +
          '   ,CAMADAMEDIATEMPO = ' + quotedStr(cdsPedidoCAMADAMEDIATEMPO.AsString) +
          '   ,CAMADAMEDIAABRIGADO = ' + quotedStr(cdsPedidoCAMADAMEDIAABRIGADO.AsString) +
          '   ,GRAUPROTECAO = ' + quotedStr(cdsPedidoGRAUPROTECAO.AsString) +
          '   ,FORMACONSTRUTIVA = ' + quotedStr(cdsPedidoFORMACONSTRUTIVA.AsString) +
          '   ,NUMPEDIDO = ' + quotedStr(cdsPedidoNUMPEDIDO.AsString) +
          '   ,DATAENTREGA = ' +  quotedStr(FormatDateTime('YYYY-MM-DD',cdsPedidoDATAENTREGA.AsDateTime)) +
          '   ,TIPOFRETE = ' + IntToStr(cdsPedidoTIPOFRETE.AsInteger) +
          '   ,CODTRA = ' + quotedStr(cdsPedidoCODTRA.AsString) +
          '   ,VALORBRUTO = ' + StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'VALORBRUTO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
          '   ,VALORLIQUIDO = ' + StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'VALORLIQUIDO' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
          '   ,VALORIPI = ' + StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'VALORIPI' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
          '   ,VALORST = ' + StringReplace(StringReplace(FloatToStr(dmPedido.cdsPedido.FieldByName( 'VALORST' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +

          ' WHERE CODCOLIGADA = ' + sqlAux2.FieldByName('CODCOLIGADA').AsString +
          '   AND IDMOV = ' + sqlAux2.FieldByName('IDMOV').AsString;
        pExec(sSql);
        sqlAux2.Next;
      end;

      // replicar os itens
      sqlAux2.Close;
      sSql := 'SELECT Z.CODCOLIGADA, Z.IDMOV, Z.NSEQITEM, Z.QUANTIDADE ' +
        ' FROM CRMMOVIMENTO (NOLOCK) ' +
        '	INNER JOIN CRMITEMMOVIMENTO Z (NOLOCK) ON Z.CODCOLIGADA = CRMMOVIMENTO.CODCOLIGADA AND Z.IDMOV = CRMMOVIMENTO.IDMOV ' +
        'WHERE CRMMOVIMENTO.CODCOLIGADA = ' + cdsPedidoCODCOLIGADA.AsString + ' AND NUMEROMOV LIKE ' + quotedStr(cdsPedidoNUMEROMOV.AsString + '%') +
        '  AND STATUS <> ''Pedido de Venda''';
      sqlAux2.CommandText := sSql;
      sqlAux2.Open;
      sqlAux2.First;
      while not sqlAux2.Eof do
      begin
        cdsItemPedido.Filtered := true;
        cdsItemPedido.Filter := 'NSEQITEM = ' + sqlAux2.FieldByName('NSEQITEM').AsString;
        cdsItemPedido.First;
        while not cdsItemPedido.Eof do
        begin
          sSql := 'UPDATE CRMITEMMOVIMENTO SET VALORUNITARIO = ' + StringReplace(StringReplace(FloatToStr(cdsItemPedidoVALORUNITARIO.AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
            ' WHERE CODCOLIGADA = ' + sqlAux2.FieldByName('CODCOLIGADA').AsString + ' AND IDMOV = ' + sqlAux2.FieldByName('IDMOV').AsString + ' AND NSEQITEM = ' + sqlAux2.FieldByName('NSEQITEM').AsString;
          pExec(sSql);
          cdsItemPedido.Next;
        end;
        cdsItemPedido.Filtered := false;
        sqlAux2.Next;
      end;

      // replicar os extras
      sqlAux2.Close;
      sSql := 'SELECT Z.CODCOLIGADA, Z.IDMOV, Z.NSEQITEM, Z.QUANTIDADE ' +
        ' FROM CRMMOVIMENTO (NOLOCK) ' +
        '	INNER JOIN CRMITEMMOVIMENTO Z (NOLOCK) ON Z.CODCOLIGADA = CRMMOVIMENTO.CODCOLIGADA AND Z.IDMOV = CRMMOVIMENTO.IDMOV AND Z.ENVIADO = 0 ' +
        'WHERE CRMMOVIMENTO.CODCOLIGADA = ' + cdsPedidoCODCOLIGADA.AsString + ' AND NUMEROMOV LIKE ' + quotedStr(cdsPedidoNUMEROMOV.AsString + '%') +
        '  AND STATUS = ''Engenharia''';
      sqlAux2.CommandText := sSql;
      sqlAux2.Open;
      sqlAux2.First;
      while not sqlAux2.Eof do
      begin
        sSql := 'DELETE FROM crmPedItemAcess2 WHERE CODCOLIGADA = ' + sqlAux2.FieldByName('CODCOLIGADA').AsString + ' AND IDMOV = ' + sqlAux2.FieldByName('IDMOV').AsString + ' AND nseqitem = ' + sqlAux2.FieldByName('NSEQITEM').AsString +
                '  AND COALESCE(ENVIADO, 0) = 0 ';
        pExec(sSql);

        sqlAux3.Close;
        sSql := 'SELECT Id, qtde, IDMOV FROM crmPedItemAcess2 WHERE CODCOLIGADA = ' + cdsPedidoCODCOLIGADA.AsString + ' AND IDMOV = ' + cdsPedidoIDMOV.AsString + ' AND nseqitem = ' + sqlAux2.FieldByName('NSEQITEM').AsString +
                ' AND DESCRICAO NOT IN (SELECT DESCRICAO FROM crmPedItemAcess2 WHERE IDMOV = ' + sqlAux2.FieldByName('IDMOV').AsString + ' AND COALESCE(ENVIADO, 0) = 1) ';
        sqlAux3.CommandText := sSql;
        sqlAux3.Open;
        sqlAux3.First;
        while not sqlAux3.Eof do
        begin
          id := GeraCodigo('IDPedI_EV2', 'C');

          sSql := 'insert into crmPedItemAcess2 (id, codcoligada, idmov, nseqitem, descricao, valor, qtde, VALORORIGINAL, IDPRD, ENVIADO, IDORIGEM, IDPEDIDO, QTDEBAIXADA, INCLUSAOPC, COPIADO) ' +
            'select ' + IntToStr(id) + ', codcoligada, ' + sqlAux2.FieldByName('IDMOV').AsString + ', nseqitem, descricao, ' +
            '  valor * ' + StringReplace(StringReplace(FloatToStr(sqlAux2.FieldByName( 'QUANTIDADE' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
            ', ' + StringReplace(StringReplace(FloatToStr(sqlAux3.FieldByName('qtde').AsFloat * sqlAux2.FieldByName( 'QUANTIDADE' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
            ', VALORORIGINAL * ' + StringReplace(StringReplace(FloatToStr(sqlAux2.FieldByName( 'QUANTIDADE' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
            ', IDPRD, ENVIADO, ' +
            sqlAux3.FieldByName('Id').AsString + ', ' + sqlAux3.FieldByName('Id').AsString + ', ' +
            StringReplace(StringReplace(FloatToStr(sqlAux3.FieldByName('qtde').AsFloat * sqlAux2.FieldByName( 'QUANTIDADE' ).AsFloat), '.', '', [rfReplaceAll, rfIgnoreCase]), ',', '.', [rfReplaceAll, rfIgnoreCase]) +
            ', INCLUSAOPC, COPIADO ' +
            'from crmPedItemAcess2 where Id = ' + sqlAux3.FieldByName('Id').AsString;
          pExec(sSql);
          sqlAux3.Next;
        end;

        sqlAux2.Next;
      end;
    end;
  end;
end;

procedure TdmPedido.cdsPedidoAfterScroll(DataSet: TDataSet);
var
  nSeq: integer;
begin
  cdsRevisao.Close;
  sqlRevisao.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
  sqlRevisao.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  cdsRevisao.Open;

  if not DataSet.ControlsDisabled then
  begin
    if frmCadPedido <> nil then
    begin
      dtsPedido.AutoEdit := (cdsPedidoINTEGRADO.Value = 'N');
      frmCadPedido.tsFrete.Enabled    := (cdsPedidoINTEGRADO.Value = 'N');
      frmCadPedido.tsObs.Enabled := (cdsPedidoINTEGRADO.Value = 'N');
      frmCadPedido.pSpBotoes.Enabled := (cdsPedidoINTEGRADO.Value = 'N');
      frmCadPedido.dbradioAbrigado.Visible := cdsPedidoCAMADAMEDIA.Value = 'A';
      frmCadPedido.dbradioTempo.Visible := cdsPedidoCAMADAMEDIA.Value = 'T';

      frmCadPedido.HabilitaPrazoAtividade;

      if frmCadItemPedido = nil then
      begin
        nSeq := -1;
        if cdsItemPedido.Active then
          nSeq := cdsItemPedidoNSEQITEM.AsInteger;
        cdsItemPedido.Close;
        cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
        cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        cdsItemPedido.Open;
        if nSeq <> -1 then
          cdsItemPedido.Locate('NSEQITEM', nSeq, []);
      end;
    end
    else
    if (frmCadPedido2 <> nil) then
    begin
      frmCadPedido2.PageControl2.ActivePageIndex := 0;
     {  nSeq := -1;
       if cdsItemPedido.Active then
         nSeq := cdsItemPedidoNSEQITEM.AsInteger;
       cdsItemPedido.Close;
       cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
       cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := dmPedido.cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
       cdsItemPedido.Open;
       if nSeq <> -1 then
         cdsItemPedido.Locate('NSEQITEM', nSeq, []);    }
    end
    else
    if (frmCadRepoEstoqueFicha <> nil) then
    begin
        if cdsPedidoSTATUSENG.AsString = 'Concluído' then
        begin
          sqlItemFicha.CommandText := dmPedido.sqlReposicao;
          sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLote;
        end
        else
        begin
          sqlItemFicha.CommandText := dmPedido.sqlReposicaoZerado;
          sqlItemFichaLote.CommandText := dmPedido.sqlReposicaoLoteZerado;
        end;

        cdsItemFicha.Close;
        sqlItemFicha.Params[0].AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        sqlItemFicha.Params[1].AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
        cdsItemFicha.Open;

        cdsItemFichaLote.Close;
        sqlItemFichaLote.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
        sqlItemFichaLote.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
        cdsItemFichaLote.Open;
    end
    else
    if (frmVisaoPedido <> nil) and (frmVisaoPedido.CheckBox1.Checked) then
    begin
      cdsItemPedido.Close;
      cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
      cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
      cdsItemPedido.Open;

      frmVisaoPedido.ConfiguraColunasGrid;
      frmVisaoPedido.ConfiguraBloqueio;
    end
    else
    if (frmVisaoPedido <> nil) then
    begin
      frmVisaoPedido.ConfiguraBloqueio;
    end
    else
    if (frmVisaoOrcamento <> nil) and (frmVisaoOrcamento.CheckBox1.Checked) then
    begin
      cdsItemPedido.Close;
      cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
      cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
      cdsItemPedido.Open;

      frmVisaoOrcamento.ConfiguraBloqueio;
    end;
  end;

  cdsMovimentoStatus.Close;
  sqlMovimentoStatus.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
  sqlMovimentoStatus.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  cdsMovimentoStatus.Open;

  ExtraMudancas := 0;
end;

procedure TdmPedido.cdsPedidoBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmPedido.cdsPedidoBeforePost(DataSet: TDataSet);
begin
  if cdsPedidoSTATUS.AsString = 'Pedido de Venda' then
  begin
    if SalvaLogAuditoria then
    begin
      cdsPedidoDATAVALIDADORALT.AsDateTime := NOW;
      cdsPedidoUSUARIOVALIDADORALT.AsString := fGetUsuario;
    end;
  end
  else
  begin
    cdsPedidoDATAALTERACAO.AsDateTime := NOW;
    cdsPedidoUSUARIOALTERACAO.AsString := fGetUsuario;
  end;

  if cdsPedidoSTATUSENG.AsString = 'Ag.Aprovação Cliente' then
  begin
    cdsPedidoDATASTATUSAGUARDANDO.AsDateTime := Now;
    cdsPedidoUSUARIOSTATUSAGUARDANDO.AsString := fGetUsuario;
    cdsPedidoDATAPROCESSAMENTOAGUARDANDO.Clear;
  end

  else if (cdsPedidoSTATUSENG.AsString = 'Executando') and (cdsPedidoUSUARIOSTATUSEXECUCAO.AsString = '') then
  begin
    cdsPedidoDATASTATUSEXECUCAO.AsDateTime := Now;
    cdsPedidoUSUARIOSTATUSEXECUCAO.AsString := fGetUsuario;
  end
  else if (cdsPedidoSTATUSENG.AsString = 'Pausa') and (cdsPedidoUSUARIOSTATUSPAUSA.AsString = '') then
  begin
    cdsPedidoDATASTATUSPAUSA.AsDateTime := Now;
    cdsPedidoUSUARIOSTATUSPAUSA.AsString := fGetUsuario;
  end

  else
  begin
    cdsPedidoDATASTATUSAGUARDANDO.Clear;
    cdsPedidoUSUARIOSTATUSAGUARDANDO.Clear;
    cdsPedidoDATAPROCESSAMENTOAGUARDANDO.Clear;
  end;
end;

procedure TdmPedido.cdsPedidoDESCONTOChange(Sender: TField);
var i: Integer;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.Active then
  begin
    try
      cdsItemPedido.Tag := 1;

      cdsItemPedido.First;
      while not cdsItemPedido.Eof do
      begin
        CalculaDescontos;
        if cdsItemPedido.State = dsBrowse then
          cdsItemPedido.Edit;
        CalculaTotalItem;
        cdsItemPedido.Next;
      end;
    finally
      cdsItemPedido.Tag := 0;
    end;

    CalculaTotalGeral;
  end;
end;

procedure TdmPedido.cdsPedidoNewRecord(DataSet: TDataSet);
begin
  frmPrincipal.idmov := GeraCodigo('PVP000000', 'T');
  cdsPedidoIDMOV.AsInteger := frmPrincipal.idmov;
  cdsPedidoNUMEROMOV.AsString := Format('%6.6d',[cdsPedidoIDMOV.AsInteger]);

  cdsPedidoCODFILIAL.AsInteger := 1;
  cdsPedidoNOMEFILIAL.AsString := getNomeFantasiaFilial(fGetColigada, 1);
  cdsPedidoDATAEMISSAO.AsDateTime := TRUNC(Now);
  cdsPedidoPEDIDOCOPIADO.AsInteger := 0;

  if IsOrcamento then
    cdsPedidoSTATUS.AsString := 'Orçamento'
  else
    cdsPedidoSTATUS.AsString := 'Pedido de Venda';
  //cdsPedidoTIPOFRETE.AsInteger := 9;
  cdsPedidoCODLOC.AsString := '001';
  cdsPedidoNOMELOCALESTOQUE.AsString := getNomeLocal(fGetColigada, 1, '001');

  cdsPedidoIDTIPOPEDIDO.Value := 1;
  cdsPedidoDESCRICAOTIPOPEDIDO.AsString := getDescricaoTipoPedido(fGetColigada, 1);
  cdsPedidoCODTMV.Value := '2.1.32';
  cdsPedidoNOMETIPOMOVIMENTO.AsString := getNomeTipoMovimento(fGetColigada, '2.1.32');
  cdsPedidoIDREVISAOORCAMENTO.AsInteger := 1;
  cdsPedidoDESCRICAOREVISAO.AsString := getDescricaoRevisao(fGetColigada, 1);
  cdsPedidoPRAZOENTREGA.AsString := '0';
  cdsPedidoDESCONTO.AsFloat := 0;

  cdsPedidoIDMOTIVO.AsInteger := 23;
  cdsPedidoDESCRICAOMOTIVO.AsString := getDescricaoMotivo(fGetColigada, 23);

  cdsPedidoSERIE.AsString := 'PRD';
  cdsPedidoCODCOLIGADA.AsInteger := fGetColigada;
  cdsPedidoDATACRIACAO.AsDateTime := TRUNC(NOW);

  if (IsOrcamento) and (frmVisaoOrcamento.Vendedor <> '') then
  begin
    cdsPedidoUSUARIOCRIACAO.AsString := frmVisaoOrcamento.Vendedor;
    cdsPedidoORCAMENTOELABORADOPOR.AsString := fGetUsuario;
  end
  else
    cdsPedidoUSUARIOCRIACAO.AsString := fGetUsuario;

  cdsPedidoUSUARIOPVAPROVADO.AsString := fGetUsuario;
  cdsPedidoDATAPVAPROVADO.AsDateTime := TRUNC(NOW);

  cdsPedidoINTEGRADO.AsString := 'N';

  cdsSerie.Close;
  cdsSerie.Params[0].Value := cdsPedidoCODTMV.AsString;
  cdsSerie.Params[1].Value := fGetColigada;
  cdsSerie.Open;
  cdsPedidoSERIE.AsString := cdsSerie.FieldByName('SERIE').AsString;

  cdsItemPedido.Close;
  cdsItemPedido.Params.ParamByName('IDMOV').AsInteger := cdsPedido.FieldByName('IDMOV').AsInteger;
  cdsItemPedido.Params.ParamByName('CODCOLIGADA').AsInteger := cdsPedido.FieldByName('CODCOLIGADA').AsInteger;
  cdsItemPedido.Open;
end;

procedure TdmPedido.cdsSolCompraAfterPost(DataSet: TDataSet);
begin
  cdsSolCompra.ApplyUpdates(0);
end;

procedure TdmPedido.cdsSolCompraAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.ControlsDisabled and (frmEditaSolCompra <> nil) then
  begin
    frmEditaSolCompra.pnlEdicao.Visible := False;
  end;

end;

procedure TdmPedido.cdsSolCompraNewRecord(DataSet: TDataSet);
begin
  cdsSolCompraIDMOV.AsInteger := cdsMovSolIDMOV.AsInteger;
  cdsSolCompraCODCOLIGADA.AsInteger := cdsPedidoCODCOLIGADA.AsInteger;
  cdsSolCompraCODFILIAL.AsInteger := cdsPedidoCODFILIAL.AsInteger;
  cdsSolCompraDATAEMISSAO.AsDateTime := date;
  cdsSolCompraNSEQITMMOV.AsInteger := cdsSolCompraMAXNSEQ.Value + 1;
  cdsSolCompraNUMEROSEQUENCIAL.AsInteger := cdsSolCompraMAXNSEQ.Value + 1;
  cdsSolCompraRECCREATEDBY.AsString := fGetUsuario;
  cdsSolCompraRECMODIFIEDBY.AsDateTime := Now;
end;

procedure TdmPedido.cdsSolCompraReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  ShowMessage(E.Message);
end;

procedure TdmPedido.DataModuleCreate(Sender: TObject);
var
  strSQL: string;
begin
//  sqlAux1.Close;
//  sqlAux1.CommandText := 'SELECT * FROM CRMMOVIMENTO WHERE INICIOPROJETO IS NOT NULL';
//  sqlAux1.Open;

//  while not sqlAux1.Eof do
//  begin
//    sqlAux2.Close;
//    sqlAux2.CommandText := ' UPDATE CRMMOVIMENTO SET FIMESTIMADOPROJETO = ' +
//                           QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', CalculaFimProjeto(sqlAux1.FieldByName('INICIOPROJETO').AsDateTime, sqlAux1.FieldByName('TEMPOPROJETO').AsDateTime))) +
//                           ' WHERE CODCOLIGADA = ' + IntToStr(sqlAux1.FieldByName('CODCOLIGADA').AsInteger) + ' AND IDMOV = ' + IntToStr(sqlAux1.FieldByName('IDMOV').AsInteger);
//    sqlAux2.ExecSQL;

//    sqlAux1.Next;
//  end;

  SalvaLogAuditoria := True;

  sdsUsuProjetista.Connection := dmPrincipal.Conn;

  if IsOrcamento then
  begin
    sqlPadrao := ' SELECT  ' +
                 '         A.CODCOLIGADA,A.IDMOV,A.STATUS,A.IDTIPOPEDIDO,A.DATAEMISSAO,A.DATAENTREGA,A.PRAZOENTREGA, A.PEDIDOCOPIADO                          ' +
                 '        ,A.CODFILIAL,A.CODCFO,A.CODCOLCFO,A.CODLOC,A.IDNAT,A.CODCPG,A.NUMPEDIDO,A.CODRPR,A.IDREVISAOORCAMENTO              ' +
                 '        ,A.CONTATOORCAMENTO,A.TIPOFRETE,A.CODTRA,A.HISTORICO,A.USUARIOCRIACAO,A.DATACRIACAO,A.USUARIOALTERACAO             ' +
                 '        ,A.DATAALTERACAO,A.VALORBRUTO,A.VALORLIQUIDO,A.VALORIPI,A.VALORST,A.COMISSAO,A.INTEGRADO,A.IDMOTIVO                ' +
                 '        ,A.CODTMV,A.SERIE,A.STATUSORIGINAL,A.MOTIVOBLOQUEIO,A.MOTIVODESBLOQUEIO,A.USUARIODESBLOQUEIO,A.DATADESBLOQUEIO     ' +
                 '        ,A.USUARIOBLOQUEIO,A.DATABLOQUEIO,A.USUARIOINTEGRACAO,A.DATAINTEGRACAO,A.IDMOVGERADO,A.NORDEMGERADO                ' +
                 '        ,A.USUARIOESTORNO,A.DATAESTORNO,A.OBS,A.DESCONTO,A.comentario,A.IDFOLLOWUP,A.DATAFOLLOWUP,A.NUMEROMOV, A.ORCAMENTOELABORADOPOR              ' +
                 '        ,A.STATUSENG,A.STATUSREPOSICAO,A.EMBALAGEM,A.VOLUME,A.PESOLIQUIDO,A.PESOBRUTO,A.DATAFECHAMENTO,A.IDMOVSOL,A.TEMPOPROJETO, A.HORASPROJETO             ' +
                 '        ,A.INICIOPROJETO, A.FIMESTIMADOPROJETO, A.FIMPROJETO,A.DTPREVLIBERACAO,A.CODUSUPROJETISTA,A.TEMSOLICITACAO,A.MOTIVOPAUSA                  ' +
                 '        ,A.PINTURAEXTINT,A.PLACAMONTAGEM,A.BASESOLEIRA,A.ESPECIALPINTURAEXTINT, A.ESPECIALPLACAMONTAGEM, A.ACESSOPINTURA                    ' +
                 '        ,A.USUARIOVALIDADOR, A.DATAVALIDADOR, A.USUARIOVALIDADORALT, A.DATAVALIDADORALT ' +
                 '        , A.CORRENTENOMINAL, A.CORRENTECC, A.MODELODISJUNTOR , A.TENSAONOMINAL, A.CLIENTEFINAL, A.DISJUNTORENTRADA, A.LATERALPERSONALIZADA ' +
                 '        , A.POLODISJUNTORENTRADA, A.POLODISJUNTORALIMENTADOR ' +
                           ', A.TERMINALDISJUNTORENTRADA ' +
                           ', A.TERMINALALIMENTADORRENTRADA ' +
                           ', A.DATAREPROGRAMACAO ' +
                           ', A.MOTIVOCANCELAMENTO, A.USUARIOCANCELAMENTO, A.DATACANCELAMENTO, A.FINALIDADE ' +

                 '        ,A.TIPOACESSOTRASEIRO, A.INSPECAOFINAL, A.ACESSOMANUTENCAOSAIDA, A.ACESSOMANUTENCAOENTRADA, A.ENTRADACAMPO, A.SAIDACAMPO ' +
                 '        ,A.ESPECIALBASESOLEIRA,A.CAMADAMEDIATEMPO,A.CAMADAMEDIAABRIGADO,A.ESPECIALPINTURAEXTINT2,A.FUNDOPRIMER, A.GERAEXPEDICAO, A.USUARIOPVAPROVADO ' +
                 '        ,A.DATAPVAPROVADO, A.IDMOVINTEGRACAOPAI,  A.GRAUPROTECAO, A.FORMACONSTRUTIVA, A.ATIVIDADE, A.VALIDADEATIVIDADE, A.ACESSOMANUTENCAO, A.ALIMENTACAOENTRADA             ' +
                 '        ,LOTERAL7032,LOTEMUNSELLN65,LOTERAL7035,LOTELARANJAMUNSELL25,LOTEPRETORAL9011,CAMADAMEDIA, A.DATASTATUSEXECUCAO, A.USUARIOSTATUSEXECUCAO, A.DATASTATUSPAUSA, A.USUARIOSTATUSPAUSA,      ' +
                 '        CAMADAENCONTRADA1,CAMADAENCONTRADA2,ESPECIALLOTE,   ' +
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
                 '        A.CODCOLCFOTRIANGULAR, ' +
                 '        FCFO2.NOME NOMECLIENTETRIANGULAR, ' +
                 '        FCFO2.CGCCFO CNPJCLIENTETRIANGULAR, ' +
                 '        CRMFOLLOWUP.DESCRICAO DESCRICAOFOLLOWUP, ' +
                 '        SOL.DATAEMISSAO DTSOLICITACAO, ' +
                 '        A.DATASTATUSAGUARDANDO, ' +
                 '        A.USUARIOSTATUSAGUARDANDO, ' +
                 '        A.DATAPROCESSAMENTOAGUARDANDO, A.BLOQUEIOEDICAO, A.DATAMETAFINALIZACAO, A.FLAGOPERACAOTRIANGULAR, A.CODCFOTRIANGULAR ' +
                 ' FROM CRMMOVIMENTO A (NOLOCK) ' +
                 ' INNER JOIN FCFO (NOLOCK) ON A.CODCOLCFO = FCFO.CODCOLIGADA AND A.CODCFO = FCFO.CODCFO ' +
                 ' LEFT OUTER JOIN FCFO FCFO2 (NOLOCK) ON A.CODCOLCFOTRIANGULAR = FCFO2.CODCOLIGADA AND A.CODCFOTRIANGULAR = FCFO2.CODCFO ' +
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
  end
  else
  begin
    sqlPadrao := ' SELECT  ' +
                 '         A.CODCOLIGADA,A.IDMOV,A.STATUS,A.IDTIPOPEDIDO,A.DATAEMISSAO,A.DATAENTREGA,A.PRAZOENTREGA, A.PEDIDOCOPIADO                          ' +
                 '        ,A.CODFILIAL,A.CODCFO,A.CODCOLCFO,A.CODLOC,A.IDNAT,A.CODCPG,A.NUMPEDIDO,A.CODRPR,A.IDREVISAOORCAMENTO              ' +
                 '        ,A.CONTATOORCAMENTO,A.TIPOFRETE,A.CODTRA,A.HISTORICO,A.USUARIOCRIACAO,A.DATACRIACAO,A.USUARIOALTERACAO             ' +
                 '        ,A.DATAALTERACAO,A.VALORBRUTO,A.VALORLIQUIDO,A.VALORIPI,A.VALORST,A.COMISSAO,A.INTEGRADO,A.IDMOTIVO                ' +
                 '        ,A.CODTMV,A.SERIE,A.STATUSORIGINAL,A.MOTIVOBLOQUEIO,A.MOTIVODESBLOQUEIO,A.USUARIODESBLOQUEIO,A.DATADESBLOQUEIO     ' +
                 '        ,A.USUARIOBLOQUEIO,A.DATABLOQUEIO,A.USUARIOINTEGRACAO,A.DATAINTEGRACAO,A.IDMOVGERADO,A.NORDEMGERADO                ' +
                 '        ,A.USUARIOESTORNO,A.DATAESTORNO,A.OBS,A.DESCONTO,A.comentario,A.IDFOLLOWUP,A.DATAFOLLOWUP,A.NUMEROMOV              ' +
                 '        ,A.STATUSENG,A.STATUSREPOSICAO,A.EMBALAGEM,A.VOLUME,A.PESOLIQUIDO,A.PESOBRUTO,A.DATAFECHAMENTO,A.IDMOVSOL,A.TEMPOPROJETO, A.HORASPROJETO             ' +
                 '        ,A.INICIOPROJETO,A.FIMESTIMADOPROJETO, A.FIMPROJETO,A.DTPREVLIBERACAO,A.CODUSUPROJETISTA,A.TEMSOLICITACAO,A.MOTIVOPAUSA                  ' +
                 '        ,A.PINTURAEXTINT,A.PLACAMONTAGEM,A.BASESOLEIRA,A.ESPECIALPINTURAEXTINT, A.ESPECIALPLACAMONTAGEM                    ' +
                 '        ,A.USUARIOVALIDADOR, A.DATAVALIDADOR, A.USUARIOVALIDADORALT, A.DATAVALIDADORALT ' +
                 '        , A.CORRENTENOMINAL, A.CORRENTECC, A.MODELODISJUNTOR , A.TENSAONOMINAL, A.CLIENTEFINAL, A.DISJUNTORENTRADA, A.LATERALPERSONALIZADA ' +
                 '        , A.POLODISJUNTORENTRADA, A.POLODISJUNTORALIMENTADOR ' +
                           ', A.TERMINALDISJUNTORENTRADA ' +
                           ', A.TERMINALALIMENTADORRENTRADA ' +
                           ', A. DATAREPROGRAMACAO ' +
                           ', A.MOTIVOCANCELAMENTO, A.USUARIOCANCELAMENTO, A.DATACANCELAMENTO, A.FINALIDADE ' +

                 '        ,A.TIPOACESSOTRASEIRO, A.INSPECAOFINAL, A.ACESSOMANUTENCAOSAIDA, A.ACESSOMANUTENCAOENTRADA,A.ENTRADACAMPO, A.SAIDACAMPO ' +
                 '        ,A.ESPECIALBASESOLEIRA,A.CAMADAMEDIATEMPO,A.CAMADAMEDIAABRIGADO,A.ESPECIALPINTURAEXTINT2,A.FUNDOPRIMER, A.GERAEXPEDICAO, A.USUARIOPVAPROVADO, A.DATASTATUSEXECUCAO, A.USUARIOSTATUSEXECUCAO, A.DATASTATUSPAUSA, A.USUARIOSTATUSPAUSA ' +
                 '        ,A.DATAPVAPROVADO, A.IDMOVINTEGRACAOPAI,  A.GRAUPROTECAO, A.FORMACONSTRUTIVA, A.ATIVIDADE, A.VALIDADEATIVIDADE, A.ORCAMENTOELABORADOPOR              ' +
                 '        ,LOTERAL7032,LOTEMUNSELLN65,LOTERAL7035,LOTELARANJAMUNSELL25,LOTEPRETORAL9011,CAMADAMEDIA, A.ACESSOMANUTENCAO, A.ALIMENTACAOENTRADA, A.ACESSOPINTURA,                                   ' +
                 '        CAMADAENCONTRADA1,CAMADAENCONTRADA2,ESPECIALLOTE,   ' +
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
                 '        A.CODCOLCFOTRIANGULAR, ' +
                 '        FCFO2.NOME NOMECLIENTETRIANGULAR, ' +
                 '        FCFO2.CGCCFO CNPJCLIENTETRIANGULAR, ' +
                 '        CRMFOLLOWUP.DESCRICAO DESCRICAOFOLLOWUP, ' +
                 '        SOL.DATAEMISSAO DTSOLICITACAO, ' +
                 '        A.DATASTATUSAGUARDANDO, ' +
                 '        A.USUARIOSTATUSAGUARDANDO, ' +
                 '        A.DATAPROCESSAMENTOAGUARDANDO, A.BLOQUEIOEDICAO, A.DATAMETAFINALIZACAO, A.FLAGOPERACAOTRIANGULAR, A.CODCFOTRIANGULAR ' +
                 ' FROM CRMMOVIMENTO A (NOLOCK) ' +
                 ' LEFT OUTER JOIN FCFO (NOLOCK) ON A.CODCOLCFO = FCFO.CODCOLIGADA AND A.CODCFO = FCFO.CODCFO ' +
                 ' LEFT OUTER JOIN FCFO FCFO2 (NOLOCK) ON A.CODCOLCFOTRIANGULAR = FCFO2.CODCOLIGADA AND A.CODCFOTRIANGULAR = FCFO2.CODCFO ' +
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
                 ' LEFT OUTER JOIN TMOV SOL (NOLOCK) ON SOL.IDMOV = A.IDMOVSOL AND SOL.CODCOLIGADA = A.CODCOLIGADA  ' ;
  end;

  sqlPadraoRelMov := ' SELECT A.DATAEMISSAO, A.DATAENTREGA, A.PRAZOENTREGA, A.CODCFO, B.NOME CLIENTE, B.RUA, B.NUMERO, B.CIDADE, B.CODETD, B.CGCCFO, B.INSCRESTADUAL, ' +
                     ' A.CONTATOORCAMENTO CONTATO, B.TELEFONE, A.CODCPG, C.NOME PAGAMENTO, A.CODTRA, D.NOME TRANSPORTADORA, A.VALORBRUTO, A.VALORLIQUIDO, A.VALORST, A.VALORIPI, A.HISTORICO, ' +
                     ' CASE WHEN TIPOFRETE = 0 THEN ''TERCEIROS'' WHEN TIPOFRETE = 1 THEN ''CIF'' WHEN TIPOFRETE = 2 THEN ''FOB'' ELSE ''CIF ATÉ SP'' END FRETE, ' +
                     ' A.IDMOV, A.NUMPEDIDO, A.IDREVISAOORCAMENTO, E.DESCRICAO REVISAO, A.FLAGOPERACAOTRIANGULAR, A.CODCFOTRIANGULAR, ' +
                     ' A.OBS, B.EMAIL, F.NOME USUARIO, F.EMAIL EMAILUSUARIO,A.NUMEROMOV, A.PEDIDOCOPIADO, A.DATASTATUSEXECUCAO, A.USUARIOSTATUSEXECUCAO, A.DATASTATUSPAUSA, A.USUARIOSTATUSPAUSA ' +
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

  sqlReposicao := ' SELECT I.IDMOV, ' +
                  '       I.CODCOLIGADA, ' +
                  '	   IDITEM, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.DESCRICAO ' +
                  '		ELSE J.DESCRICAO ' +
                  '      END AS FICHA, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN I.IDFICHATECNICA ' +
                  '		ELSE J.IDFICHATECNICA ' +
                  '      END AS IDFICHATECNICA, ' +
                  '     CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN QTDE ' +
                  '		ELSE J.ESTOQUEMINIMO ' +
                  '     END AS QTDE, ' +
                  '     CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN QTDE ' +
                  '		ELSE 0.0 ' +
                  '     END AS QTDEBAIXADA, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.DESENHO ' +
                  '		ELSE J.DESENHO ' +
                  '      END AS DESENHO, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.CHAPA ' +
                  '		ELSE J.CHAPA ' +
                  '      END AS CHAPA, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.ACABAMENTO ' +
                  '		ELSE J.ACABAMENTO ' +
                  '      END AS ACABAMENTO, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.DIMENSAO ' +
                  '		ELSE J.DIMENSAO ' +
                  '      END AS DIMENSAO, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN F.ESTOQUEMINIMO ' +
                  '		ELSE J.ESTOQUEMINIMO ' +
                  '      END AS ESTOQUEMINIMO, ' +
                  '      CASE ' +
                  '	    WHEN I.IDFICHATECNICA = V.IDFICHA THEN CASE WHEN (((F.ESTOQUE - QTDE) < 0) AND (F.PONTOPEDIDO <> 0)) THEN 0 ELSE F.ESTOQUE - QTDE END ' +
                  '		ELSE CASE WHEN (((J.ESTOQUE - QTDE) < 0) AND (J.PONTOPEDIDO <> 0)) THEN 0 ELSE J.ESTOQUE - QTDE END ' +
                  '      END AS ESTOQUE ' +
                  '	   ,V.IDFICHA ' +
                  '	   FROM CRMITEMFICHAMOVIMENTO I ' +
                  '	   INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA ' +
                  '				   	 LEFT JOIN CRMFICHATECNICALOTEVINCULO V ON V.CODCOLIGADA = I.CODCOLIGADA AND V.IDLOTE = (SELECT MAX(IDLOTE) FROM CRMFICHATECNICALOTEVINCULO WHERE CODCOLIGADA = I.CODCOLIGADA AND IDFICHA = I.IDFICHATECNICA) ' +
                  '		 	         INNER JOIN CRMFICHATECNICA J ON J.CODCOLIGADA = V.CODCOLIGADA AND J.IDFICHATECNICA = V.IDFICHA ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV   ';



  sqlReposicao := ' SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO FICHA,QTDE,QTDEBAIXADA, I.ESTOQUEANTERIOR,              ' +
                  ' F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMENSAO,F.ESTOQUEMINIMO,F.ESTOQUEMINIMO, F.PONTOPEDIDO,                ' +
//                  ' CASE WHEN (((F.ESTOQUE - QTDE) < 0) AND (F.PONTOPEDIDO <> 0)) THEN 0 ELSE F.ESTOQUE - QTDE END ESTOQUE  FROM CRMITEMFICHAMOVIMENTO I ' +
                  ' F.ESTOQUE  FROM CRMITEMFICHAMOVIMENTO I ' +
                  ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA  ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV ' +
                  ' AND COALESCE(FLAG, '''') <> ''L'' ';

  sqlReposicaoZerado := ' SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO FICHA, QTDE,QTDEBAIXADA,               ' +
                  ' F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMENSAO,F.ESTOQUEMINIMO,F.ESTOQUEMINIMO,                             ' +
                  ' CASE WHEN (((F.ESTOQUE - QTDE) < 0) AND (F.PONTOPEDIDO <> 0)) THEN 0 ELSE F.ESTOQUE - QTDE END ESTOQUE ' +
                  ' FROM CRMITEMFICHAMOVIMENTO I ' +
                  ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA  ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV   ';
  sqlReposicaoZerado := sqlReposicao;

  sqlReposicaoLote := ' SELECT :IDMOV IDMOV, V.CODCOLIGADA CODCOLIGADA, 0 IDITEM, V.IDFICHA IDFICHATECNICA, F.DESCRICAO FICHA, F.ESTOQUEMINIMO, ' + 'COALESCE( (SELECT MAX(QTDE) QTDE FROM CRMITEMFICHAMOVIMENTO WHERE CODCOLIGADA = 1 AND IDMOV = :IDMOV AND IDFICHATECNICA = V.IDFICHA), F.ESTOQUEMINIMO) QTDE, 0.0 QTDEBAIXADA, ' +
  ' 0 ESTOQUEANTERIOR, ' +
                      '                   F.DESENHO DESENHO, F.CHAPA CHAPA, F.ACABAMENTO ACABAMENTO, F.DIMENSAO DIMENSAO, F.ESTOQUEMINIMO, F.PONTOPEDIDO,' +
                      '                    F.ESTOQUE ' +
                      ' 				   FROM CRMFICHATECNICALOTEVINCULO V ' +
                      '				        INNER JOIN CRMFICHATECNICA F ON V.CODCOLIGADA = F.CODCOLIGADA AND V.IDFICHA = F.IDFICHATECNICA ' +
                      '                  WHERE V.CODCOLIGADA = :CODCOLIGADA AND V.IDLOTE IN (SELECT IDLOTE FROM CRMFICHATECNICALOTEVINCULO ' +
                      '            WHERE CODCOLIGADA = :CODCOLIGADA AND IDFICHA IN (SELECT IDFICHATECNICA FROM CRMITEMFICHAMOVIMENTO WHERE CODCOLIGADA = 1 AND IDMOV = :IDMOV)) ';

  sqlReposicaoLote := sqlReposicaoLote + ' UNION SELECT :IDMOV IDMOV, F.CODCOLIGADA CODCOLIGADA, 0 IDITEM, F.IDFICHATECNICA, F.DESCRICAO FICHA, F.ESTOQUEMINIMO, ' +
   ' COALESCE( (SELECT MAX(QTDE) QTDE FROM CRMITEMFICHAMOVIMENTO WHERE CODCOLIGADA = 1 AND IDMOV = :IDMOV AND IDFICHATECNICA = F.IDFICHATECNICA), F.ESTOQUEMINIMO) QTDE, 0.0 QTDEBAIXADA, ' +
'    0 ESTOQUEANTERIOR, ' +
                           '              F.DESENHO DESENHO, F.CHAPA CHAPA, F.ACABAMENTO ACABAMENTO, F.DIMENSAO DIMENSAO, F.ESTOQUEMINIMO, F.PONTOPEDIDO,' +
                            '               F.ESTOQUE' +
                       			'	   FROM CRMITEMFICHAMOVIMENTO I' +
                            '                 INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA' +
                            '            WHERE F.CODCOLIGADA = :CODCOLIGADA AND I.FLAG = ''L'' ' +
										 ' AND I.IDMOV = :IDMOV ';


  sqlReposicaoLoteZerado := ' SELECT :IDMOV IDMOV, V.CODCOLIGADA CODCOLIGADA, 0 IDITEM, V.IDFICHA IDFICHATECNICA, F.DESCRICAO FICHA,F.ESTOQUEMINIMO QTDE, 0.0 QTDEBAIXADA, ' +
                      '                   F.DESENHO DESENHO, F.CHAPA CHAPA, F.ACABAMENTO ACABAMENTO, F.DIMENSAO DIMENSAO, F.ESTOQUEMINIMO, ' +
                      '            CASE WHEN (((F.ESTOQUE - F.ESTOQUEMINIMO) < 0) AND (F.PONTOPEDIDO <> 0)) THEN 0 ELSE F.ESTOQUE - F.ESTOQUEMINIMO END ESTOQUE ' +
                      ' 				   FROM CRMFICHATECNICALOTEVINCULO V ' +
                      '				        INNER JOIN CRMFICHATECNICA F ON V.CODCOLIGADA = F.CODCOLIGADA AND V.IDFICHA = F.IDFICHATECNICA ' +
                      '                  WHERE V.CODCOLIGADA = :CODCOLIGADA AND V.IDLOTE IN (SELECT IDLOTE FROM CRMFICHATECNICALOTEVINCULO ' +
                      '            WHERE CODCOLIGADA = :CODCOLIGADA AND IDFICHA IN (SELECT IDFICHATECNICA FROM CRMITEMFICHAMOVIMENTO WHERE CODCOLIGADA = 1 AND IDMOV = :IDMOV)) ';
  sqlReposicaoLoteZerado := sqlReposicaoLote;

  sqlReposicaoPadrao := ' SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO FICHA,QTDE,QTDEBAIXADA,         ' +
                  ' F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMENSAO,F.ESTOQUEMINIMO,F.ESTOQUE FROM CRMITEMFICHAMOVIMENTO I      ' +
                  ' INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA  ' +
                  ' WHERE I.CODCOLIGADA = :CODCOLIGADA                                                                     ' +
                  ' AND IDMOV = :IDMOV   ';

  cdsPadraoParcial.CreateDataSet;
  cdsItmSolCompra.CreateDataSet;

  sdsUsuProjetista.Close;
  sdsUsuProjetista.Open;

end;

procedure TdmPedido.dspItemPedidoGetTableName(Sender: TObject;
  DataSet: TDataSet; var TableName: string);
begin
  TableName := 'CRMITEMMOVIMENTO';
end;

procedure TdmPedido.dspPedidoGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMMOVIMENTO';
end;

procedure TdmPedido.dspRevisaoGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'CRMMOVIMENTOREVISAO';
end;

procedure TdmPedido.dspSolCompraGetTableName(Sender: TObject; DataSet: TDataSet;
  var TableName: string);
begin
  TableName := 'TITMMOV';
end;

procedure TdmPedido.dtsItemPedidoStateChange(Sender: TObject);
begin
  if dtsItemPedido.State = dsEdit then
    if (frmCadItemPedido <> nil) then
      frmCadItemPedido.PageControl1.ActivePageIndex := 1;


    if (frmCadPedido2 <> nil) then
      frmCadPedido2.btnEditarClick(nil);

end;

procedure TdmPedido.dtsPedidoStateChange(Sender: TObject);
begin
  if dtsPedido.State = dsEdit then
    if (frmCadPedido <> nil)  then
      frmCadPedido.PageControl1.ActivePageIndex := 1;

     if (frmCadPedido2 <> nil) and (cdsPedidoSTATUS.AsString = 'Expedição')  then
      frmCadPedido2.PageControl1.ActivePageIndex := 1;
end;

function TdmPedido.fMovimentoGerado: Boolean;
begin
   result := false;

   if (cdsPedidoSTATUSENG.AsString = 'Concluído') and (cdsPedidoSTATUS.AsString = 'Pedido de Venda') and
   (RetornaIdMovDestino(cdsPedidoIDMOV.AsInteger) > 0) then
   result := true;

end;


function TdmPedido.getDescricaoMotivo(Coligada, IdMotivo: Integer): string;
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

function TdmPedido.getDescricaoRevisao(Coligada, Revisao: Integer): string;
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

function TdmPedido.getDescricaoTipoPedido(Coligada,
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

function TdmPedido.getNomeFantasiaFilial(Coligada, Filial: Integer): string;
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

function TdmPedido.getNomeLocal(Coligada, Filial: Integer;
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

function TdmPedido.getNomeTipoMovimento(Coligada: integer;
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

function TdmPedido.ItemDesmembrado(idmov,nseqitem:Integer): Boolean;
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

procedure TdmPedido.qRelItensAfterScroll(DataSet: TDataSet);
begin
  qRelPadrao.Close;
  qRelPadrao.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  qRelPadrao.ParamByName('PIDMOV').AsInteger := qRelMovIDMOV.AsInteger;
  qRelPadrao.ParamByName('PNSEQITEM').AsInteger := qRelItensNSEQITEM.AsInteger;
  qRelPadrao.Open;

  qRelExtra.Close;
  qRelExtra.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  qRelExtra.ParamByName('PIDMOV').AsInteger := qRelMovIDMOV.AsInteger;
  qRelExtra.ParamByName('PNSEQITEM').AsInteger := qRelItensNSEQITEM.AsInteger;
  qRelExtra.Open;

  qRelBarramento.Close;
  qRelBarramento.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  qRelBarramento.ParamByName('PIDMOV').AsInteger := qRelMovIDMOV.AsInteger;
  qRelBarramento.ParamByName('PNSEQITEM').AsInteger := qRelItensNSEQITEM.AsInteger;
  qRelBarramento.Open;

  qRelObsItem.Close;
  qRelObsItem.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
  qRelObsItem.ParamByName('PIDMOV').AsInteger := qRelMovIDMOV.AsInteger;
  qRelObsItem.ParamByName('PNSEQITEM').AsInteger := qRelItensNSEQITEM.AsInteger;
  qRelObsItem.Open;
end;

procedure TdmPedido.qRelMovAfterScroll(DataSet: TDataSet);
begin
  qRelItens.Close;
  qRelItens.SQL.Clear;

  qRelItens.SQL.Add(sqlPadraoRelItens);
  qRelItens.SQL.Add(' WHERE ( A.IDMOV IN ( ' + IntToStr( qRelMovIDMOV.Value ) + ' ) )  ');
  qRelItens.Open;
end;

function TdmPedido.RetornaIdMovDestino(idmovorigem: Integer): Integer;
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

function TdmPedido.RetornaPedidoOriginal(NumMov: String): Integer;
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

procedure TdmPedido.pCarregaAcessorios();
var
  txt : String;
  lIdPadrao : TList<String>;
begin
  with dmPrincipal.sqlAux1 do
  begin
    cdsPadraoParcial.Filtered := False;
    cdsPadraoParcial.DisableControls;

    if (cdsItemPedidoNSEQITEM.AsString <> '') and
      (cdsItemPedidoIDPRD.AsString <> '') then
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
               '   , CASE WHEN EXISTS(SELECT 1 FROM CRMITMFICHATECNICA I       '+
				       '                       INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA '+
	             '			                 WHERE I.CODCOLIGADA = A.CODCOLIGADA     '+
             	 '                			  AND IDPRD = A.IDPRD) THEN 1 ELSE 0     '+
             	 '     END AS EXISTEFICHA                                        '+
               '  FROM CRMESTRUVENDAPRODUTOS A (NOLOCK)                       '+
               '  INNER JOIN TPRODUTO B (NOLOCK) ON A.CODCOLPRD = B.CODCOLPRD '+
               '   AND A.IDPRD = B.IDPRD '+
               ' WHERE A.CODCOLIGADA ='+ cdsPedidoCODCOLIGADA.AsString +
               ' AND A.IDMOV ='+ cdsPedidoIDMOV.AsString +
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
            cdsPadraoParcialEXISTEFICHA.AsInteger := fieldbyname('EXISTEFICHA').AsInteger;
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
                 'where codcoligada = '+IntToStr(cdsPedidoCODCOLIGADA.AsInteger)+' '+
                   'and idmov = '+IntToStr(cdsItemPedidoIDMOV.AsInteger)+' '+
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

function TdmPedido.PedidosGerados(CodColigada, IdMov: Integer;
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

function TdmPedido.PadraoDesmembrado (id :Integer):Boolean;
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

function TdmPedido.ExtraDesmembrado (id :Integer):Boolean;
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

procedure TdmPedido.CalculaImpostos;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedido.State = dsBrowse then
    cdsItemPedido.Edit;

  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText :=
      'SELECT ISNULL(A.ALIQICMS,0) ALIQICMS, ISNULL(A.ALIQSUBST,0) ALIQSUBST, Z.FATORSUBST ' +
      ' FROM DNATUREZA A (NOLOCK) ' +
      ' LEFT JOIN DREGRAICMS Z (NOLOCK) ON Z.CODCOLIGADA = A.CODCOLIGADA AND Z.IDREGRAICMS = A.IDREGRAICMS ' +
      ' WHERE A.CODCOLIGADA = ' + IntToStr(fGetColigada) +
      '   AND A.IDNAT = ' + IntToStr(cdsPedidoIDNAT.AsInteger);
    sqlAux1.Open;

    cdsItemPedidoALIQUOTAICMS.AsFloat := TBRound(sqlAux1.FieldByName('ALIQICMS').AsFloat, 2);
    cdsItemPedidoALIQUOTAST.AsFloat := TBRound(sqlAux1.FieldByName('ALIQSUBST').AsFloat, 2);
  end;
end;

function TdmPedido.CalculaPrecoFixo: double;
var valor: double;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  with dmPrincipal.sqlAux2 do
  begin
    Close;
    CommandText := ' SELECT ISNULL(PRECO1,0) PRECO1, ISNULL(PRECO2,0) PRECO2, ISNULL(PRECO3,0) PRECO3, ISNULL(PRECO4,0) PRECO4, ISNULL(PRECO5,0) PRECO5 FROM TPRD (NOLOCK) ' +
                   ' WHERE CODCOLIGADA = ' + IntToStr( fGetColigada ) +
                   '   AND IDPRD = ' + IntToStr( dmPedido.cdsItemPedidoIDPRD.AsInteger );
    Open;

    if cdsItemPedidoSELECAOPRECO.AsString = 'PREÇO 1' then
      valor := FieldByName('PRECO1').AsFloat
    else if cdsItemPedidoSELECAOPRECO.AsString = 'PREÇO 2' then
      valor := FieldByName('PRECO2').AsFloat
    else if cdsItemPedidoSELECAOPRECO.AsString = 'PREÇO 3' then
      valor := FieldByName('PRECO3').AsFloat
    else if cdsItemPedidoSELECAOPRECO.AsString = 'PREÇO 4' then
      valor := FieldByName('PRECO4').AsFloat
    else if cdsItemPedidoSELECAOPRECO.AsString = 'PREÇO 5' then
      valor := FieldByName('PRECO5').AsFloat;
  end;

  valor := valor - TBRound(((valor * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  result := valor;
end;

function TdmPedido.CalculaTotaisAcessorios: double;
var valor: double;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  valor := (StrToFloat(VarToStrDef(dmPedido.cdsCRMESTRUVENDAPRODUTOSTOTALGERAL.Value, '0')) + StrToFloat(VarToStrDef(dmPedido.cdsExtraTOTALGERAL.Value, '0')));
 // if valor > 0 then
 //   valor := valor - TBRound(((dmPedido.cdsItemPedidoDESCONTOACESSORIOS.AsCurrency * valor) / 100), 2);

  result := valor;
end;

function TdmPedido.CalculaTotaisBarramentos: double;
var valor: double;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  valor := (StrToFloat(VarToStrDef(dmPedido.cdsBarramentosTOTALGERAL.Value, '0')));
//  if valor > 0 then
//    valor := valor - TBRound(((dmPedido.cdsItemPedidoDESCONTOBARRAMENTOS.AsCurrency * valor) / 100), 2);

  result := valor;
end;

procedure TdmPedido.CalculaDescontos;
var valorAcessorios, valorBarramentos, valorTotal, valorDesconto: double;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsCRMESTRUVENDAPRODUTOS.State = dsBrowse then
  begin
    cdsCRMESTRUVENDAPRODUTOS.First;
    while not cdsCRMESTRUVENDAPRODUTOS.Eof do
    begin
      cdsCRMESTRUVENDAPRODUTOS.Edit;
      valorDesconto := cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL.AsFloat;
      valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
      valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOACESSORIOS.AsCurrency) / 100), 2);
      cdsCRMESTRUVENDAPRODUTOSVALOR.AsFloat := valorDesconto;

      cdsCRMESTRUVENDAPRODUTOS.Next;
    end;
  end;

  if cdsExtra.State = dsBrowse then
  begin
    cdsExtra.First;
    while not cdsExtra.Eof do
    begin
      cdsExtra.Edit;
      valorDesconto := cdsExtraVALORORIGINAL.AsFloat;
      valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
      valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOACESSORIOS.AsCurrency) / 100), 2);
      cdsExtraVALOR.AsFloat := valorDesconto;

      cdsExtra.Next;
    end;
  end;

  if cdsBarramentos.State = dsBrowse then
  begin
    cdsBarramentos.First;
    while not cdsBarramentos.Eof do
    begin
      cdsBarramentos.Edit;
      valorDesconto := cdsBarramentosVALORORIGINAL.AsFloat;
      valorDesconto := valorDesconto - TBRound(((valorDesconto * cdsPedidoDESCONTO.AsFloat) / 100), 2);
      valorDesconto := valorDesconto - TBRound(((valorDesconto * dmPedido.cdsItemPedidoDESCONTOBARRAMENTOS.AsCurrency) / 100), 2);
      cdsBarramentosVALOR.AsFloat := valorDesconto;

      cdsBarramentos.Next;
    end;
  end;
end;

function TdmPedido.CalculaFimProjeto(Inicio, Tempo: TDateTime): TDateTime;
var DataInicio, DataFim, DataFimAux: TDateTime;
    TempoAux: Integer;
label Marcador;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  DataInicio := Inicio;
  DataFim := Inicio;
  TempoAux := (StrToInt (Copy(FormatDateTime('HH:NN:SS', Tempo), 1, 2)) * 3600) + (StrToInt (Copy(FormatDateTime('HH:NN:SS', Tempo), 4, 2)) * 60) + (StrToInt (Copy(FormatDateTime('HH:NN:SS', Tempo), 7, 2)));

  while TempoAux <> 0 do
  begin
    if FormatDateTime('HH:NN', DataFim) = '17:00' then
    begin
      DataFim := DataFim + 1;

      Marcador:

      DataFim := StrToDateTime(FormatDateTime('DD/MM/YYYY', DataFim) + ' 07:00:00');

      if (DayOfWeek(DataFim) = 1) or (DayOfWeek(DataFim) = 7) then
      begin
        DataFim := DataFim + 1;

        GoTo Marcador;
      end;
    end;

    DataFim := DataFim + EncodeTime(0, 0, 1, 0);


    TempoAux := TempoAux - 1;
  end;
//

  Result := DataFim;
end;

procedure TdmPedido.CalculaTotalItem;
var valorAcessorios, valorBarramentos, valorTotal, valorTotalST: double;
begin
 //***************************** ALTERACAO 28/09/2023 ***************************************
//  if dmPedido.BloqueioEdicao then
 //***************************** ALTERACAO 28/09/2023 ***************************************
  if ((dmPedido.cdsPedidoSTATUS.AsString <> 'Pedido de Venda') and (not IsOrcamento)) or (dmPedido.BloqueioEdicao) then
 //***************************** ALTERACAO 28/09/2023 ***************************************
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsItemPedidovalormanual.AsString = 'N' then
  begin
    valorAcessorios := CalculaTotaisAcessorios;
    valorBarramentos := CalculaTotaisBarramentos;
    valorTotal := valorAcessorios + valorBarramentos;
  end
  else
    valorTotal := CalculaPrecoFixo;


 //***************************** ALTERACAO 28/09/2023 ***************************************
  cdsItemPedidoVALORUNITARIO.AsFloat := valorTotal - TBRound(((valorTotal * cdsItemPedidoPERCENTUALDESCONTO.AsFloat) / 100), 2);
 //***************************** ALTERACAO 28/09/2023 ***************************************
//  if frmCadItemPedido <> Nil then
//    cdsItemPedidoVALORUNITARIO.AsFloat := valorTotal - TBRound(((valorTotal * cdsItemPedidoPERCENTUALDESCONTO.AsFloat) / 100), 2);
 //***************************** ALTERACAO 28/09/2023 ***************************************

  cdsItemPedidoVALORTOTAL.AsFloat := cdsItemPedidoQUANTIDADE.AsFloat * cdsItemPedidoVALORUNITARIO.AsFloat;

  cdsItemPedidoBASEICMS.AsFloat := cdsItemPedidoVALORTOTAL.AsFloat;
  cdsItemPedidoBASEIPI.AsFloat := cdsItemPedidoVALORTOTAL.AsFloat;
  cdsItemPedidoBASEST.AsFloat := cdsItemPedidoVALORTOTAL.AsFloat;

  cdsItemPedidoVALORICMS.AsFloat := TBRound((cdsItemPedidoVALORTOTAL.AsFloat * cdsItemPedidoALIQUOTAICMS.AsFloat) / 100, 2);
  cdsItemPedidoVALORIPI.AsFloat := TBRound((cdsItemPedidoVALORTOTAL.AsFloat * cdsItemPedidoALIQUOTAIPI.AsFloat) / 100, 2);

  with dmPrincipal.sqlAux1 do
  begin
    Close;
    CommandText :=
      'SELECT ISNULL(Z.FATORSUBST, 0) AS FATORSUBST ' +
      ' FROM DNATUREZA A (NOLOCK) ' +
      ' LEFT JOIN DREGRAICMS Z (NOLOCK) ON Z.CODCOLIGADA = A.CODCOLIGADA AND Z.IDREGRAICMS = A.IDREGRAICMS ' +
      ' WHERE A.CODCOLIGADA = ' + IntToStr(fGetColigada) +
      '   AND A.IDNAT = ' + IntToStr(cdsPedidoIDNAT.AsInteger);
    Open;

    valorTotalST := cdsItemPedidoVALORTOTAL.AsFloat + cdsItemPedidoVALORIPI.AsFloat;
    valorTotalST := valorTotalST + (valorTotalST * (FieldByName('FATORSUBST').AsFloat / 100));
    Close;
  end;

  if (valorTotalST > 0) and (cdsItemPedidoALIQUOTAST.AsFloat > 0) then
    cdsItemPedidoVALORST.AsFloat := TBRound(((valorTotalST * cdsItemPedidoALIQUOTAST.AsFloat) / 100) - cdsItemPedidoVALORICMS.AsFloat, 2)
  else
    cdsItemPedidoVALORST.AsFloat := 0;
end;

procedure TdmPedido.CalculaTotalGeral;
begin
  if dmPedido.BloqueioEdicao then
  begin
//    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  if cdsPedido.State = dsBrowse then
    cdsPedido.Edit;

  cdsPedidoVALORBRUTO.Value := StrToFloat(VarToStrDef(cdsItemPedidoTOTALBRUTOITEM.Value, '0')); // - TBRound(StrToFloat(VarToStrDef(cdsItemPedidoTOTALBRUTOITEM.Value, '0')), 2); // * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  cdsPedidoVALORIPI.Value := StrToFloat(VarToStrDef(cdsItemPedidoTOTALIPIITEM.Value, '0')); // - TBRound(StrToFloat(VarToStrDef(cdsItemPedidoTOTALIPIITEM.Value, '0')), 2); // * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  cdsPedidoVALORST.Value := StrToFloat(VarToStrDef(cdsItemPedidoTOTALSTITEM.Value, '0')); // - TBRound(StrToFloat(VarToStrDef(cdsItemPedidoTOTALSTITEM.Value, '0')), 2); // * cdsPedidoDESCONTO.AsFloat) / 100), 2);
  cdsPedidoVALORLIQUIDO.Value := cdsPedidoVALORBRUTO.Value + cdsPedidoVALORIPI.Value + cdsPedidoVALORST.Value;
end;

end.


