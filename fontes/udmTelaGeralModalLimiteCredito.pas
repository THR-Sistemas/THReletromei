unit udmTelaGeralModalLimiteCredito;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.DBClient,
  Datasnap.Provider, Data.SqlExpr;

type
  TdmTelaGeralModalLimiteCredito = class(TDataModule)
    sqlCliente: TSQLDataSet;
    dspCliente: TDataSetProvider;
    cdsCliente: TClientDataSet;
    dtsCliente: TDataSource;
    sqlDadosCliente: TSQLDataSet;
    dspDadosCliente: TDataSetProvider;
    cdsDadosCliente: TClientDataSet;
    dtsDadosCliente: TDataSource;
    cdsDadosClienteDATACRIACAO: TSQLTimeStampField;
    cdsDadosClienteDATAULTMOVIMENTO: TSQLTimeStampField;
    cdsDadosClienteLIMITECREDITO: TFMTBCDField;
    sqlUltCompra: TSQLDataSet;
    dspUltCompra: TDataSetProvider;
    cdsUltCompra: TClientDataSet;
    dtsUltCompra: TDataSource;
    cdsUltCompraLIQUIDO: TFMTBCDField;
    sqlMCompra: TSQLDataSet;
    dspMCompra: TDataSetProvider;
    cdsMCompra: TClientDataSet;
    dtsMCompra: TDataSource;
    cdsMCompraLIQUIDO: TFMTBCDField;
    sqlMAcumulo: TSQLDataSet;
    dspMAcumulo: TDataSetProvider;
    cdsMAcumulo: TClientDataSet;
    dtsMAcumulo: TDataSource;
    cdsMAcumuloMES: TIntegerField;
    cdsMAcumuloANO: TIntegerField;
    cdsMAcumuloVALORLIQUIDO: TFMTBCDField;
    sqlQtdeTotal: TSQLDataSet;
    dspQtdeTotal: TDataSetProvider;
    cdsQtdeTotal: TClientDataSet;
    dtsQtdeTotal: TDataSource;
    cdsQtdeTotalQTDETOTAL: TFMTBCDField;
    sqlDataUltCompra: TSQLDataSet;
    dspDataUltCompra: TDataSetProvider;
    cdsDataUltCompra: TClientDataSet;
    dtsDataUltCompra: TDataSource;
    cdsDataUltCompraDATAEMISSAO: TSQLTimeStampField;
    sqlDupQuitVal: TSQLDataSet;
    dspDupQuitVal: TDataSetProvider;
    cdsDupQuitVal: TClientDataSet;
    dtsDupQuitVal: TDataSource;
    cdsDupQuitValQUITADAS: TFMTBCDField;
    cdsDupQuitValQTDE: TIntegerField;
    sqlDupVencida: TSQLDataSet;
    dspDupVencida: TDataSetProvider;
    cdsDupVencida: TClientDataSet;
    dtsDupVencida: TDataSource;
    cdsDupVencidaVENCIDAS: TFMTBCDField;
    cdsDupVencidaQTDE: TIntegerField;
    sqlDupVencer: TSQLDataSet;
    dspDupVencer: TDataSetProvider;
    cdsDupVencer: TClientDataSet;
    dtsDupVencer: TDataSource;
    cdsDupVencerAVENCER: TFMTBCDField;
    cdsDupVencerQTDE: TIntegerField;
    sqlMediaAtraso1: TSQLDataSet;
    dspMediaAtraso1: TDataSetProvider;
    cdsMediaAtraso1: TClientDataSet;
    dtsMediaAtraso1: TDataSource;
    cdsMediaAtraso1DIAS: TIntegerField;
    sqlMediaComp: TSQLDataSet;
    dspMediaComp: TDataSetProvider;
    cdsMediaComp: TClientDataSet;
    dtsMediaComp: TDataSource;
    cdsMediaCompVALOR: TFMTBCDField;
    sqlPrimeiraCompra: TSQLDataSet;
    dspPrimeiraCompra: TDataSetProvider;
    cdsPrimeiraCompra: TClientDataSet;
    dtsPrimeiraCompra: TDataSource;
    cdsPrimeiraCompraLIQUIDO: TFMTBCDField;
    sqlMaiorCompra: TSQLDataSet;
    dspMaiorCompra: TDataSetProvider;
    cdsMaiorCompra: TClientDataSet;
    dtsMaiorCompra: TDataSource;
    cdsMaiorCompraLIQUIDO: TFMTBCDField;
    sqlUltimaCompra: TSQLDataSet;
    dspUltimaCompra: TDataSetProvider;
    cdsUltimaCompra: TClientDataSet;
    dtsUltimaCompra: TDataSource;
    cdsUltimaCompraLIQUIDO: TFMTBCDField;
    sqlPedidosPendentes: TSQLDataSet;
    dspPedidosPendentes: TDataSetProvider;
    cdsPedidosPendentes: TClientDataSet;
    dtsPedidosPendentes: TDataSource;
    cdsPedidosPendentesVALOR: TFMTBCDField;
    sqlLimite: TSQLDataSet;
    dspLimite: TDataSetProvider;
    cdsLimite: TClientDataSet;
    dtsLimite: TDataSource;
    cdsLimiteLIMITE: TFMTBCDField;
    sqlLimite1: TSQLDataSet;
    dspLimite1: TDataSetProvider;
    cdsLimite1: TClientDataSet;
    dtsLimite1: TDataSource;
    cdsLimite1LIMITE1: TFMTBCDField;
    sqlCliPorCNPJ: TSQLDataSet;
    dspCliPorCNPJ: TDataSetProvider;
    cdsCliPorCNPJ: TClientDataSet;
    dtsCliPorCNPJ: TDataSource;
    cdsCliPorCNPJCODCFO: TStringField;
    cdsCliPorCNPJNOME: TStringField;
    cdsCliPorCNPJLIMITECREDITO: TFMTBCDField;
    cdsCliPorCNPJA_VENCER: TFMTBCDField;
    cdsCliPorCNPJVENCIDO: TFMTBCDField;
    cdsCliPorCNPJSALDO: TFMTBCDField;
    sqlGrupoCliente: TSQLDataSet;
    dspGrupoCliente: TDataSetProvider;
    cdsGrupoCliente: TClientDataSet;
    dtsGrupoCliente: TDataSource;
    cdsGrupoClienteCODCFO: TStringField;
    cdsGrupoClienteGRUPOCF: TStringField;
    cdsGrupoClienteNOMEFANTASIA: TStringField;
    cdsGrupoClienteLIMITECREDITO: TFMTBCDField;
    cdsGrupoClienteAVENCER: TFMTBCDField;
    cdsGrupoClienteVENCIDO: TFMTBCDField;
    cdsGrupoClienteSALDOGERAL: TFMTBCDField;
    cdsGrupoClienteCONSIGNADO: TFMTBCDField;
    sqlContato: TSQLDataSet;
    dspContato: TDataSetProvider;
    cdsContato: TClientDataSet;
    dtsContato: TDataSource;
    cdsContatoCODCOLIGADA: TSmallintField;
    cdsContatoCODCFO: TStringField;
    cdsContatoIDCONTATO: TIntegerField;
    cdsContatoNOME: TStringField;
    cdsContatoEMAIL: TStringField;
    cdsContatoTELEFONE: TStringField;
    cdsContatoRAMAL: TStringField;
    cdsContatoFAX: TStringField;
    cdsContatoFUNCAO: TStringField;
    cdsContatoOBSERVACAO: TStringField;
    cdsContatoCODUSUARIO: TStringField;
    cdsContatoRUA: TStringField;
    cdsContatoNUMERO: TStringField;
    cdsContatoCOMPLEMENTO: TStringField;
    cdsContatoBAIRRO: TStringField;
    cdsContatoCIDADE: TStringField;
    cdsContatoCODETD: TStringField;
    cdsContatoCEP: TStringField;
    cdsContatoPAIS: TStringField;
    cdsContatoUSUARIOALTERACAO: TStringField;
    cdsContatoDATAALTERACAO: TSQLTimeStampField;
    cdsContatoATIVO: TSmallintField;
    cdsContatoDATANASCIMENTO: TSQLTimeStampField;
    cdsContatoDEFAUTPARAEMAIL: TSmallintField;
    cdsContatoCODAPLIC: TStringField;
    cdsContatoCODMUNICIPIO: TStringField;
    cdsContatoLOCALIDADE: TStringField;
    cdsContatoCODUSUARIOACESSO: TStringField;
    cdsContatoIDINTEGRACAO: TStringField;
    sqlSerasa: TSQLDataSet;
    dspSerasa: TDataSetProvider;
    cdsSerasa: TClientDataSet;
    dtsSerasa: TDataSource;
    cdsSerasaCODCOLIGADA: TSmallintField;
    cdsSerasaCODCFO: TStringField;
    cdsSerasaMSGSERASA: TStringField;
    sqlFinanceiro: TSQLDataSet;
    dspFinanceiro: TDataSetProvider;
    cdsFinanceiro: TClientDataSet;
    dtsFinanceiro: TDataSource;
    cdsFinanceiroCOLIGADA: TSmallintField;
    cdsFinanceiroDUPLICATAS: TStringField;
    cdsFinanceiroREF: TIntegerField;
    cdsFinanceiroEMISSAO: TSQLTimeStampField;
    cdsFinanceiroDATAVENCIMENTO: TSQLTimeStampField;
    cdsFinanceiroDATABAIXA: TSQLTimeStampField;
    cdsFinanceiroDIAS: TIntegerField;
    cdsFinanceiroLIQUIDO: TFMTBCDField;
    cdsFinanceiroPAGO: TFMTBCDField;
    cdsFinanceiroHISTORICO: TStringField;
    dtsChequeDev: TDataSource;
    cdsChequeDev: TClientDataSet;
    dspChequeDev: TDataSetProvider;
    sqlChequeDev: TSQLDataSet;
    dtsChequePre: TDataSource;
    cdsChequePre: TClientDataSet;
    dspChequePre: TDataSetProvider;
    sqlChequePre: TSQLDataSet;
    sqlItemPedido: TSQLDataSet;
    dspItemPedido: TDataSetProvider;
    cdsItemPedido: TClientDataSet;
    dtsItemPedido: TDataSource;
    cdsItemPedidoIDMOV: TIntegerField;
    cdsItemPedidoDESCRICAO: TStringField;
    cdsItemPedidoQUANTIDADE: TFMTBCDField;
    cdsItemPedidoVALORUNITARIO: TFMTBCDField;
    cdsItemPedidoVALORTOTAL: TFMTBCDField;
    cdsItemPedidoDATAINTEGRACAO: TSQLTimeStampField;
    cdsItemPedidoCODIGOAUXILIAR: TStringField;
    sqlFollowUp: TSQLDataSet;
    dspFollowUp: TDataSetProvider;
    cdsFollowUp: TClientDataSet;
    dtsFollowUp: TDataSource;
    cdsFollowUpCODCOLCFO: TSmallintField;
    cdsFollowUpCODCFO: TStringField;
    cdsFollowUpIDFOLLOWUP: TIntegerField;
    cdsFollowUpATIVOPASSIVO: TSmallintField;
    cdsFollowUpCONTATO: TStringField;
    cdsFollowUpDESCRICAO: TMemoField;
    cdsFollowUpDATA: TSQLTimeStampField;
    cdsFollowUpCODCOLIGADA: TSmallintField;
    cdsFollowUpIDMOVPEDIDO: TIntegerField;
    cdsFollowUpCODUSUARIO: TStringField;
    cdsClienteCODCOLIGADA: TSmallintField;
    cdsClienteCODCFO: TStringField;
    cdsClienteNOMEFANTASIA: TStringField;
    cdsClienteNOME: TStringField;
    cdsClienteCGCCFO: TStringField;
    cdsClienteINSCRESTADUAL: TStringField;
    cdsClientePAGREC: TSmallintField;
    cdsClienteRUA: TStringField;
    cdsClienteNUMERO: TStringField;
    cdsClienteCOMPLEMENTO: TStringField;
    cdsClienteBAIRRO: TStringField;
    cdsClienteCIDADE: TStringField;
    cdsClienteCODETD: TStringField;
    cdsClienteCEP: TStringField;
    cdsClienteTELEFONE: TStringField;
    cdsClienteRUAPGTO: TStringField;
    cdsClienteNUMEROPGTO: TStringField;
    cdsClienteCOMPLEMENTOPGTO: TStringField;
    cdsClienteBAIRROPGTO: TStringField;
    cdsClienteCIDADEPGTO: TStringField;
    cdsClienteCODETDPGTO: TStringField;
    cdsClienteCEPPGTO: TStringField;
    cdsClienteTELEFONEPGTO: TStringField;
    cdsClienteRUAENTREGA: TStringField;
    cdsClienteNUMEROENTREGA: TStringField;
    cdsClienteCOMPLEMENTREGA: TStringField;
    cdsClienteBAIRROENTREGA: TStringField;
    cdsClienteCIDADEENTREGA: TStringField;
    cdsClienteCODETDENTREGA: TStringField;
    cdsClienteCEPENTREGA: TStringField;
    cdsClienteTELEFONEENTREGA: TStringField;
    cdsClienteFAX: TStringField;
    cdsClienteTELEX: TStringField;
    cdsClienteEMAIL: TStringField;
    cdsClienteCONTATO: TStringField;
    cdsClienteCODTCF: TStringField;
    cdsClienteATIVO: TSmallintField;
    cdsClienteLIMITECREDITO: TFMTBCDField;
    cdsClienteVALORULTIMOLAN: TFMTBCDField;
    cdsClienteTIPOINSCRCNAB: TSmallintField;
    cdsClienteSIMBMOEDAINDEX: TStringField;
    cdsClienteDATAULTALTERACAO: TSQLTimeStampField;
    cdsClienteDATACRIACAO: TSQLTimeStampField;
    cdsClienteDATAULTMOVIMENTO: TSQLTimeStampField;
    cdsClienteCONTEVENTOCONTAB: TSmallintField;
    cdsClienteCAMPOLIVRE: TStringField;
    cdsClienteCAMPOALFAOP1: TStringField;
    cdsClienteCAMPOALFAOP2: TStringField;
    cdsClienteCAMPOALFAOP3: TStringField;
    cdsClienteVALOROP1: TFMTBCDField;
    cdsClienteVALOROP2: TFMTBCDField;
    cdsClienteVALOROP3: TFMTBCDField;
    cdsClienteDATAOP1: TSQLTimeStampField;
    cdsClienteDATAOP2: TSQLTimeStampField;
    cdsClienteDATAOP3: TSQLTimeStampField;
    cdsClienteCODTRA: TStringField;
    cdsClienteCHAPA: TStringField;
    cdsClienteSTATUSCOTACAO: TStringField;
    cdsClienteDTINICATIVIDADES: TSQLTimeStampField;
    cdsClientePATRIMONIO: TFMTBCDField;
    cdsClienteNUMFUNCIONARIOS: TIntegerField;
    cdsClienteCODCOLCHAVESESTRANG: TSmallintField;
    cdsClienteCODCOLTCF: TSmallintField;
    cdsClienteFAXDEDICADO: TSmallintField;
    cdsClienteCODMUNICIPIO: TStringField;
    cdsClienteCODCOLCONTAGER: TSmallintField;
    cdsClienteCODCONTAGER: TStringField;
    cdsClienteFORMAPAGAMENTO: TSmallintField;
    cdsClienteIDENTPORCNPJ: TSmallintField;
    cdsClienteINSCRMUNICIPAL: TStringField;
    cdsClientePESSOAFISOUJUR: TStringField;
    cdsClienteCONTATOPGTO: TStringField;
    cdsClienteCONTATOENTREGA: TStringField;
    cdsClientePAIS: TStringField;
    cdsClientePAISPAGTO: TStringField;
    cdsClientePAISENTREGA: TStringField;
    cdsClienteULTIMODOCUMENTO: TStringField;
    cdsClienteCONTRIBUINTE: TSmallintField;
    cdsClienteCFOIMOB: TSmallintField;
    cdsClienteTIPODOC: TStringField;
    cdsClienteCODFINALIDADE: TSmallintField;
    cdsClienteAGRUPCOB: TStringField;
    cdsClienteCODCARGO: TStringField;
    cdsClienteCODVINCULO: TStringField;
    cdsClienteENDCOBC: TStringField;
    cdsClienteCIDENTIDADE: TStringField;
    cdsClienteCI_ORGAO: TStringField;
    cdsClienteCI_UF: TStringField;
    cdsClienteCODPROF: TIntegerField;
    cdsClienteCODPAGTOGPS: TStringField;
    cdsClienteFAXENTREGA: TStringField;
    cdsClienteEMAILENTREGA: TStringField;
    cdsClienteFAXPGTO: TStringField;
    cdsClienteEMAILPGTO: TStringField;
    cdsClienteSATISFACAO: TIntegerField;
    cdsClienteVALFRETE: TFMTBCDField;
    cdsClienteTPTOMADOR: TSmallintField;
    cdsClienteCONTRIBUINTEISS: TSmallintField;
    cdsClienteNUMDEPENDENTES: TIntegerField;
    cdsClienteEMPRESA: TStringField;
    cdsClienteESTADOCIVIL: TStringField;
    cdsClienteCODCOLCXA: TSmallintField;
    cdsClienteCODCXA: TStringField;
    cdsClientePRODUTORRURAL: TStringField;
    cdsClienteUSUARIOALTERACAO: TStringField;
    cdsClienteSUFRAMA: TStringField;
    cdsClienteCODMUNICIPIOPGTO: TStringField;
    cdsClienteCODMUNICIPIOENTREGA: TStringField;
    cdsClienteORGAOPUBLICO: TSmallintField;
    cdsClienteTELEFONECOMERCIAL: TStringField;
    cdsClienteCAIXAPOSTAL: TStringField;
    cdsClienteCAIXAPOSTALENTREGA: TStringField;
    cdsClienteCAIXAPOSTALPAGAMENTO: TStringField;
    cdsClienteCATEGORIAAUTONOMO: TSmallintField;
    cdsClienteCBOAUTONOMO: TStringField;
    cdsClienteCIAUTONOMO: TStringField;
    cdsClienteIDCFO: TIntegerField;
    cdsClienteCODIGOINSS: TStringField;
    cdsClienteVROUTRASDEDUCOESIRRF: TFMTBCDField;
    cdsClienteCODRECEITA: TStringField;
    cdsClienteCEI: TStringField;
    cdsClienteOPTANTEPELOSIMPLES: TSmallintField;
    cdsClienteTIPORUA: TSmallintField;
    cdsClienteTIPOBAIRRO: TSmallintField;
    cdsClienteREGIMEISS: TStringField;
    cdsClienteRETENCAOISS: TSmallintField;
    cdsClienteDTNASCIMENTO: TSQLTimeStampField;
    cdsClienteUSUARIOCRIACAO: TStringField;
    cdsClienteTIPOOPCOMBUSTIVEL: TSmallintField;
    cdsClienteINSCRESTADUALST: TStringField;
    cdsClienteLOCALIDADE: TStringField;
    cdsClienteLOCALIDADEPGTO: TStringField;
    cdsClienteLOCALIDADEENTREGA: TStringField;
    cdsClienteTIPORUAPGTO: TSmallintField;
    cdsClienteTIPORUAENTREGA: TSmallintField;
    cdsClienteTIPOBAIRROPGTO: TSmallintField;
    cdsClienteTIPOBAIRROENTREGA: TSmallintField;
    cdsClientePORTE: TSmallintField;
    cdsClienteRAMOATIV: TIntegerField;
    cdsClienteNIT: TStringField;
    cdsClienteCEPCAIXAPOSTAL: TStringField;
    cdsClienteNUMDIASATRASO: TIntegerField;
    cdsClienteIDPAIS: TSmallintField;
    cdsClienteIDPAISPGTO: TSmallintField;
    cdsClienteIDPAISENTREGA: TSmallintField;
    cdsClienteTIPOCONTRIBUINTEINSS: TSmallintField;
    cdsClienteNACIONALIDADE: TSmallintField;
    cdsClienteCODCOLCFOFISCAL: TSmallintField;
    cdsClienteIDCFOFISCAL: TIntegerField;
    cdsClienteEMAILFISCAL: TStringField;
    cdsClienteCALCULAAVP: TSmallintField;
    cdsClienteCODUSUARIOACESSO: TStringField;
    cdsClienteRECCREATEDBY: TStringField;
    cdsClienteRECCREATEDON: TSQLTimeStampField;
    cdsClienteRECMODIFIEDBY: TStringField;
    cdsClienteRECMODIFIEDON: TSQLTimeStampField;
    cdsClienteIDINTEGRACAO: TStringField;
    cdsClienteUSARCUMULATRETENCAOPAGAR: TSmallintField;
    cdsClienteNIF: TStringField;
    cdsClienteSITUACAONIF: TSmallintField;
    cdsClienteTIPORENDIMENTO: TStringField;
    cdsClienteFORMATRIBUTACAO: TStringField;
    cdsItemPedidoDATAEMISSAO: TSQLTimeStampField;
    cdsItemPedidoDATAFECHAMENTO: TSQLTimeStampField;
    cdsItemPedidoNUMEROMOV: TStringField;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsFollowUpAfterPost(DataSet: TDataSet);
    procedure cdsFollowUpAfterDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    sqlPadraoCliente, sqlPadraoCliPorCNPJ, sqlPadraoCliPorCNPJ_final: string;
  end;

var
  dmTelaGeralModalLimiteCredito: TdmTelaGeralModalLimiteCredito;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TdmTelaGeralModalLimiteCredito.cdsFollowUpAfterDelete(
  DataSet: TDataSet);
begin
  cdsFollowUp.ApplyUpdates(0);
end;

procedure TdmTelaGeralModalLimiteCredito.cdsFollowUpAfterPost(
  DataSet: TDataSet);
begin
  cdsFollowUp.ApplyUpdates(0);
end;

procedure TdmTelaGeralModalLimiteCredito.DataModuleCreate(Sender: TObject);
begin
  sqlPadraoCliente := ' SELECT * FROM FCFO ' +
                      ' WHERE (CODCOLIGADA = 0 OR CODCOLIGADA =:P_CODCOLIGADA) ' +
                      ' AND PAGREC IN (1,3) ';

  sqlPadraoCliPorCNPJ := ' SELECT Y.CODCFO, Y.NOME, Y.LIMITECREDITO, SUM(ISNULL(Y.A_VENCER,0)) A_VENCER, ' +
                         ' SUM(ISNULL(Y.VENCIDO,0))VENCIDO , SUM(ISNULL(Y.VENCIDO,0)+ISNULL(Y.A_VENCER,0)) SALDO ' +
                         ' FROM ( SELECT CODCFO, NOME, LIMITECREDITO, ' +
                         ' CASE WHEN DATAVENCIMENTO >= GETDATE() THEN ISNULL(SUM(X.LIQUIDO),0)  END A_VENCER, ' +
                         ' CASE WHEN DATAVENCIMENTO < GETDATE() THEN ISNULL(SUM(X.LIQUIDO),0)  END VENCIDO FROM ( ' +
                         ' SELECT FC.CODCFO, FC.NOME, FC.LIMITECREDITO, ' +
                         ' (ISNULL(FL.VALORORIGINAL,0) + ISNULL(FL.VALORMULTA,0) - ISNULL(FL.VALORDESCONTO,0) + ISNULL(FL.VALORJUROS,0)) LIQUIDO ' +
                         ' , DATAVENCIMENTO ' +
                         ' FROM FLAN FL, FCFO FC ' +
                         ' WHERE FL.NFOUDUP <> 1 ' +
                         '   AND FL.STATUSLAN = 0 ' +
                         '   AND FL.CODCOLCFO = FC.CODCOLIGADA ' +
                         '   AND FL.CODCFO = FC.CODCFO ' +
                         '   AND FL.PAGREC = 1 ' +
                         '   AND FL.CODTDO NOT IN (''PRVC'',''PRVV'') ';

  sqlPadraoCliPorCNPJ_final := ' ) X ' +
                               ' GROUP BY X.CODCFO, X.NOME, X.LIMITECREDITO, X.DATAVENCIMENTO ' +
                               ' ) Y ' +
                               ' GROUP BY Y.CODCFO, Y.NOME, Y.LIMITECREDITO ';
end;

end.
