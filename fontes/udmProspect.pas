unit udmProspect;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,Forms,
  Data.SqlExpr, Datasnap.DBClient, SimpleDS,Graphics, Vcl.ImgList, Vcl.Controls,
  Windows, cxGraphics;

type
  TdmProspect = class(TDataModule)
    DsProspect: TDataSource;
    cdsProspect: TClientDataSet;
    sqlProspect: TSQLDataSet;
    sqlAtendimento: TSQLDataSet;
    dsMasterDetail: TDataSource;
    cdsAtendimento: TClientDataSet;
    DSAtendimento: TDataSource;
    SdsRepresentante: TSimpleDataSet;
    SdsMotivoInt: TSimpleDataSet;
    SdsOrigemContato: TSimpleDataSet;
    SdsTipoProduto: TSimpleDataSet;
    DSRepresentante: TDataSource;
    DSMotivoInt: TDataSource;
    DSOrigemContato: TDataSource;
    DSTipoProduto: TDataSource;
    DSCidade: TDataSource;
    SdsCidade: TSimpleDataSet;
    SdsCliente: TSimpleDataSet;
    DSCliente: TDataSource;
    sqlContato: TSQLDataSet;
    cdsContato: TClientDataSet;
    DsContato: TDataSource;
    sqlRepasse: TSQLDataSet;
    cdsRepasse: TClientDataSet;
    DsRepasse: TDataSource;
    sqlReagenda: TSQLDataSet;
    cdsReagenda: TClientDataSet;
    dsReagenda: TDataSource;
    cdsContatoIDPROSPECT: TIntegerField;
    cdsContatoNSEQ: TIntegerField;
    cdsContatoCODCOLIGADA: TIntegerField;
    cdsContatoNOME: TStringField;
    cdsContatoFONE: TStringField;
    cdsContatoFAX: TStringField;
    cdsContatoEMAIL: TStringField;
    cdsContatoRAMAL: TStringField;
    cdsContatoFUNCAO: TStringField;
    cdsContatoRUA: TStringField;
    cdsContatoNUMERO: TStringField;
    cdsContatoBAIRRO: TStringField;
    cdsContatoCOMPLEMENTO: TStringField;
    cdsContatoCIDADE: TStringField;
    cdsContatoUF: TStringField;
    cdsContatoCEP: TStringField;
    cdsContatoOBS: TStringField;
    cdsRepasseIDREPASSE: TIntegerField;
    cdsRepasseCODCOLIGADA: TIntegerField;
    cdsRepasseIDPROSPECT: TIntegerField;
    cdsRepasseIDMOTIVO: TIntegerField;
    cdsRepasseDESCRICAO: TStringField;
    cdsRepasseRESPONSAVEL: TStringField;
    cdsRepasseDATA: TSQLTimeStampField;
    cdsRepasseORIGEM: TStringField;
    cdsRepasseDESTINO: TStringField;
    cdsRepasseCOMENTARIO: TStringField;
    DsCidadeContato: TDataSource;
    SdsCidadeContato: TSimpleDataSet;
    SdsTipoAcao: TSimpleDataSet;
    DsTipoAcao: TDataSource;
    SdsMotivoAtend: TSimpleDataSet;
    DsMotivoAtend: TDataSource;
    SdsRetornoCli: TSimpleDataSet;
    DsRetornoCli: TDataSource;
    SdsMotivo: TSimpleDataSet;
    DsMotivo: TDataSource;
    cdsReagendaIDREAGENDA: TIntegerField;
    cdsReagendaCODCOLIGADA: TIntegerField;
    cdsReagendaIDPROSPECT: TIntegerField;
    cdsReagendaIDMOTIVO: TIntegerField;
    cdsReagendaDESCRICAO: TStringField;
    cdsReagendaRESPONSAVEL: TStringField;
    cdsReagendaDATA: TSQLTimeStampField;
    cdsReagendaDATAORIGEM: TSQLTimeStampField;
    cdsReagendaDATADESTINO: TSQLTimeStampField;
    cdsReagendaCOMENTARIO: TStringField;
    SdsAtendente: TSimpleDataSet;
    DsAtendente: TDataSource;
    DspMaster: TDataSetProvider;
    cdsProspectCODCOLIGADA: TIntegerField;
    cdsProspectIDPROSPECT: TIntegerField;
    cdsProspectDATAULTAGEND: TSQLTimeStampField;
    cdsProspectTIPO: TStringField;
    cdsProspectPESSOA: TStringField;
    cdsProspectNOME: TStringField;
    cdsProspectNOMEFANTASIA: TStringField;
    cdsProspectCPFCNPJ: TStringField;
    cdsProspectINSCRESTADUAL: TStringField;
    cdsProspectFONE: TStringField;
    cdsProspectFAX: TStringField;
    cdsProspectEMAIL: TStringField;
    cdsProspectATIVO: TIntegerField;
    cdsProspectRUA: TStringField;
    cdsProspectNUMERO: TStringField;
    cdsProspectBAIRRO: TStringField;
    cdsProspectCOMPLEMENTO: TStringField;
    cdsProspectCIDADE: TStringField;
    cdsProspectUF: TStringField;
    cdsProspectCEP: TStringField;
    cdsProspectIDORIGEMCONTATO: TIntegerField;
    cdsProspectORIGEMCONTATO: TStringField;
    cdsProspectCODUSUARIO: TStringField;
    cdsProspectIDREPRESENTANTE: TIntegerField;
    cdsProspectREPRESENTANTE: TStringField;
    cdsProspectIDMOTIVO: TIntegerField;
    cdsProspectMOTIVO: TStringField;
    cdsProspectDESCMOTIVO: TStringField;
    cdsProspectIDTIPOPROD: TIntegerField;
    cdsProspectTIPOPRODUTO: TStringField;
    cdsProspectSITUACAO: TStringField;
    cdsProspectCODCFO: TStringField;
    cdsProspectDATACRIACAO: TSQLTimeStampField;
    cdsProspectUSUARIOCRIACAO: TStringField;
    cdsProspectDATAALTERACAO: TSQLTimeStampField;
    cdsProspectUSUARIOALTERACAO: TStringField;
    cdsProspectNOMECONTATO: TStringField;
    cdsProspectSTATUS: TStringField;
    cdsProspectsqlReagenda: TDataSetField;
    cdsProspectsqlRepasse: TDataSetField;
    cdsProspectsqlContato: TDataSetField;
    cdsAtendimentoIDATENDIMENTO: TIntegerField;
    cdsAtendimentoIDPROSPECT: TIntegerField;
    cdsAtendimentoCODCOLIGADA: TIntegerField;
    cdsAtendimentoDATAAGENDAMENTO: TSQLTimeStampField;
    cdsAtendimentoOPERADOR: TStringField;
    cdsAtendimentoIDTIPOACAO: TIntegerField;
    cdsAtendimentoDATAHORAINI: TSQLTimeStampField;
    cdsAtendimentoDATAHORAFIN: TSQLTimeStampField;
    cdsAtendimentoUTICONTATOCLI: TIntegerField;
    cdsAtendimentoRETORNOCLI: TStringField;
    cdsAtendimentoIDMOTIVO: TIntegerField;
    cdsAtendimentoSCRIPTTM: TMemoField;
    cdsAtendimentoDISCUSSAO: TMemoField;
    cdsAtendimentoCOMENTARIOS: TStringField;
    cdsAtendimentoUSUARIOCRIACAO: TStringField;
    cdsAtendimentoDATACRIACAO: TSQLTimeStampField;
    cdsAtendimentoUSUARIOALTERACAO: TStringField;
    cdsAtendimentoDATAALTERACAO: TSQLTimeStampField;
    cdsAtendimentoABERTO: TIntegerField;
    cdsAtendimentoTIPOACAO: TStringField;
    cdsAtendimentoRESULTCLI: TStringField;
    cdsAtendimentoMOTIVO: TStringField;
    cdsAtendimentoSITUACAO: TStringField;
    sqlProspectCODCOLIGADA: TIntegerField;
    sqlProspectIDPROSPECT: TIntegerField;
    sqlProspectDATAULTAGEND: TSQLTimeStampField;
    sqlProspectTIPO: TStringField;
    sqlProspectPESSOA: TStringField;
    sqlProspectNOME: TStringField;
    sqlProspectNOMEFANTASIA: TStringField;
    sqlProspectCPFCNPJ: TStringField;
    sqlProspectINSCRESTADUAL: TStringField;
    sqlProspectFONE: TStringField;
    sqlProspectFAX: TStringField;
    sqlProspectEMAIL: TStringField;
    sqlProspectATIVO: TIntegerField;
    sqlProspectRUA: TStringField;
    sqlProspectNUMERO: TStringField;
    sqlProspectBAIRRO: TStringField;
    sqlProspectCOMPLEMENTO: TStringField;
    sqlProspectCIDADE: TStringField;
    sqlProspectUF: TStringField;
    sqlProspectCEP: TStringField;
    sqlProspectIDORIGEMCONTATO: TIntegerField;
    sqlProspectORIGEMCONTATO: TStringField;
    sqlProspectCODUSUARIO: TStringField;
    sqlProspectIDREPRESENTANTE: TIntegerField;
    sqlProspectREPRESENTANTE: TStringField;
    sqlProspectIDMOTIVO: TIntegerField;
    sqlProspectMOTIVO: TStringField;
    sqlProspectDESCMOTIVO: TStringField;
    sqlProspectIDTIPOPROD: TIntegerField;
    sqlProspectTIPOPRODUTO: TStringField;
    sqlProspectSITUACAO: TStringField;
    sqlProspectCODCFO: TStringField;
    sqlProspectDATACRIACAO: TSQLTimeStampField;
    sqlProspectUSUARIOCRIACAO: TStringField;
    sqlProspectDATAALTERACAO: TSQLTimeStampField;
    sqlProspectUSUARIOALTERACAO: TStringField;
    sqlProspectNOMECONTATO: TStringField;
    sqlProspectSTATUS: TStringField;
    sqlAtendimentoIDATENDIMENTO: TIntegerField;
    sqlAtendimentoIDPROSPECT: TIntegerField;
    sqlAtendimentoCODCOLIGADA: TIntegerField;
    sqlAtendimentoDATAAGENDAMENTO: TSQLTimeStampField;
    sqlAtendimentoOPERADOR: TStringField;
    sqlAtendimentoIDTIPOACAO: TIntegerField;
    sqlAtendimentoDATAHORAINI: TSQLTimeStampField;
    sqlAtendimentoDATAHORAFIN: TSQLTimeStampField;
    sqlAtendimentoUTICONTATOCLI: TIntegerField;
    sqlAtendimentoRETORNOCLI: TStringField;
    sqlAtendimentoIDMOTIVO: TIntegerField;
    sqlAtendimentoSCRIPTTM: TMemoField;
    sqlAtendimentoDISCUSSAO: TMemoField;
    sqlAtendimentoCOMENTARIOS: TStringField;
    sqlAtendimentoUSUARIOCRIACAO: TStringField;
    sqlAtendimentoDATACRIACAO: TSQLTimeStampField;
    sqlAtendimentoUSUARIOALTERACAO: TStringField;
    sqlAtendimentoDATAALTERACAO: TSQLTimeStampField;
    sqlAtendimentoABERTO: TIntegerField;
    sqlAtendimentoTIPOACAO: TStringField;
    sqlAtendimentoRESULTCLI: TStringField;
    sqlAtendimentoMOTIVO: TStringField;
    sqlAtendimentoSITUACAO: TStringField;
    sqlContatoIDPROSPECT: TIntegerField;
    sqlContatoNSEQ: TIntegerField;
    sqlContatoCODCOLIGADA: TIntegerField;
    sqlContatoNOME: TStringField;
    sqlContatoFONE: TStringField;
    sqlContatoFAX: TStringField;
    sqlContatoEMAIL: TStringField;
    sqlContatoRAMAL: TStringField;
    sqlContatoFUNCAO: TStringField;
    sqlContatoRUA: TStringField;
    sqlContatoNUMERO: TStringField;
    sqlContatoBAIRRO: TStringField;
    sqlContatoCOMPLEMENTO: TStringField;
    sqlContatoCIDADE: TStringField;
    sqlContatoUF: TStringField;
    sqlContatoCEP: TStringField;
    sqlContatoOBS: TStringField;
    sqlRepasseIDREPASSE: TIntegerField;
    sqlRepasseCODCOLIGADA: TIntegerField;
    sqlRepasseIDPROSPECT: TIntegerField;
    sqlRepasseIDMOTIVO: TIntegerField;
    sqlRepasseDESCRICAO: TStringField;
    sqlRepasseRESPONSAVEL: TStringField;
    sqlRepasseDATA: TSQLTimeStampField;
    sqlRepasseORIGEM: TStringField;
    sqlRepasseDESTINO: TStringField;
    sqlRepasseCOMENTARIO: TStringField;
    sqlReagendaIDREAGENDA: TIntegerField;
    sqlReagendaCODCOLIGADA: TIntegerField;
    sqlReagendaIDPROSPECT: TIntegerField;
    sqlReagendaIDMOTIVO: TIntegerField;
    sqlReagendaDESCRICAO: TStringField;
    sqlReagendaRESPONSAVEL: TStringField;
    sqlReagendaDATA: TSQLTimeStampField;
    sqlReagendaDATAORIGEM: TSQLTimeStampField;
    sqlReagendaDATADESTINO: TSQLTimeStampField;
    sqlReagendaCOMENTARIO: TStringField;
    cdsProspectsqlAtendimento: TDataSetField;
    imgMenu: TcxImageList;
    imgList: TcxImageList;
    cdsContatoGeral: TClientDataSet;
    cdsContatoGeralNome: TStringField;
    cdsContatoGeralFone: TStringField;
    cdsContatoGeralEmail: TStringField;
    DsContatoGeral: TDataSource;
    procedure cdsProspectNewRecord(DataSet: TDataSet);
    procedure cdsProspectBeforePost(DataSet: TDataSet);
    procedure DsProspectStateChange(Sender: TObject);
    procedure cdsContatoBeforeInsert(DataSet: TDataSet);
    procedure cdsContatoNewRecord(DataSet: TDataSet);
    procedure cdsAtendimentoNewRecord(DataSet: TDataSet);
    procedure cdsAtendimentoBeforePost(DataSet: TDataSet);
    procedure cdsAtendimentoSITUACAOGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure DSAtendimentoStateChange(Sender: TObject);
    procedure cdsAtendimentoAfterScroll(DataSet: TDataSet);
    procedure cdsAtendimentoBeforeEdit(DataSet: TDataSet);
    procedure cdsProspectAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsProspectTipoGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure cdsProspectPESSOAGetText(Sender: TField; var Text: string;
      DisplayText: Boolean);
    procedure cdsReagendaNewRecord(DataSet: TDataSet);
    procedure cdsRepasseReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsReagendaReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsProspectReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure cdsAtendimentoReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure DsContatoStateChange(Sender: TObject);
    procedure cdsRepasseNewRecord(DataSet: TDataSet);
    procedure DspMasterBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
    SeqContato :Integer;
  public
    { Public declarations }
    MudaAba,Reabrir :Boolean;
    Situacao :String;
    function GeraSeqContato :Integer;
    procedure VerificaData;
    procedure RetornaDataAgendamento;
    procedure CarregaContatos;
  end;

var
  dmProspect: TdmProspect;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untFuncoes, untCadProspect,StrUtils,
  untCadAtendimento,Dialogs,untCadContatos,untVisaoProspect;

{$R *.dfm}

procedure TdmProspect.CarregaContatos;
begin
  cdscontatoGeral.CancelUpdates;

  if cdsProspectNOMECONTATO.AsString <> '' then
  begin
    cdsContatoGeral.Append;
    cdsContatoGeralNome.Value := cdsProspectNOMECONTATO.Value;
    cdsContatoGeralFone.Value := cdsProspectFONE.Value;
    cdsContatoGeralEmail.Value := cdsProspectEMAIL.Value;
    cdsContatoGeral.Post;
  end;

  while not cdsContato.eof do
  begin
    cdsContatoGeral.Append;
    cdsContatoGeralNome.Value := cdsContatoNOME.Value;
    cdsContatoGeralFone.Value := cdsContatoFONE.Value;
    cdsContatoGeralEmail.Value := cdsContatoEMAIL.Value;
    cdsContatoGeral.Post;
    cdsContato.Next;
  end;

end;

procedure TdmProspect.cdsAtendimentoAfterScroll(DataSet: TDataSet);
begin
  if Assigned(frmCadAtendimento) then
  begin
    frmCadAtendimento.BtFinalizar.Visible := cdsAtendimentoSITUACAO.Value = 'A';
    frmCadAtendimento.TabAtendimento.Enabled := cdsAtendimentoSITUACAO.Value <> 'F';
    frmCadAtendimento.TabComp.Enabled := cdsAtendimentoSITUACAO.Value <> 'F';
  end;
end;

procedure TdmProspect.cdsAtendimentoBeforeEdit(DataSet: TDataSet);
begin
  if (cdsAtendimentoABERTO.Value = 0) and not(Reabrir) then
  begin
    MessageDlg('Não é possível alterar um Atendimento já Finalizado !!', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TdmProspect.cdsAtendimentoBeforePost(DataSet: TDataSet);
begin
  if (cdsAtendimentoDISCUSSAO.AsString = '') and (cdsAtendimentoSITUACAO.AsString = 'A') then
  begin
    Application.MessageBox('Inicie a Discussão para Salvar o Movimento', 'CRMi', MB_ICONWARNING or MB_OK);
    Abort;
  end;

  if (cdsAtendimento.FieldByName('IDATENDIMENTO').IsNull) then
    cdsAtendimento.FieldByName('IDATENDIMENTO').AsInteger := GeraCodigo('IDATENDIMENTO','C');

  cdsAtendimentoUSUARIOALTERACAO.Value := fGetNomeUsuario;
  cdsAtendimentoDATAALTERACAO.AsDateTime  := Now;
end;

procedure TdmProspect.cdsAtendimentoNewRecord(DataSet: TDataSet);
begin
  cdsAtendimentoCODCOLIGADA.Value := fGetColigada;
  cdsAtendimentoDATAAGENDAMENTO.AsDateTime := Date;
  cdsAtendimentoUTICONTATOCLI.Value := 0;
  cdsAtendimentoABERTO.Value := 1;
  cdsAtendimentoOPERADOR.Value := fGetNomeUsuario;
  cdsAtendimentoUSUARIOCRIACAO.Value := fGetNomeUsuario;
  cdsAtendimentoDATACRIACAO.AsDateTime := Now;
  cdsAtendimentoSITUACAO.Value := Situacao;
end;

procedure TdmProspect.cdsAtendimentoReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  Showmessage(E.Message);
end;

procedure TdmProspect.cdsAtendimentoSITUACAOGetText(Sender: TField;
  var Text: string; DisplayText: Boolean);
begin
  Text := '';
    case AnsiIndexText(Sender.AsString, ['A','G','F']) of
    0 : begin
          Text := 'EM ANDAMENTO';
          if Assigned(frmCadAtendimento) then
            frmCadAtendimento.DBSituacao.Font.Color := clBlue;
        end;
    1 : begin
          Text := 'AGENDADO';
          if Assigned(frmCadAtendimento) then
            frmCadAtendimento.DBSituacao.Font.Color := clGreen;
        end;
    2 : begin
          Text := 'FINALIZADO';
          if Assigned(frmCadAtendimento) then
            frmCadAtendimento.DBSituacao.Font.Color := clRed;
        end;
    end;
end;

procedure TdmProspect.cdsContatoBeforeInsert(DataSet: TDataSet);
begin
  SeqContato := GeraSeqContato;
end;

procedure TdmProspect.cdsContatoNewRecord(DataSet: TDataSet);
begin
  cdsContatoCODCOLIGADA.AsInteger := fgetColigada;
  cdsContatoNSEQ.AsInteger := SeqContato;
end;

procedure TdmProspect.cdsProspectAfterScroll(DataSet: TDataSet);
begin
  if Assigned(frmCadProspect) then
    frmCadProspect.GBInativo.Enabled := not frmCadProspect.DBCbAtivo.Checked;
  if (DataSet.State = dsBrowse) and (cdsProspectIDPROSPECT.Value > 0) and (cdsAtendimento.IsEmpty) and  not (DataSet.ControlsDisabled) then
   (DataSet as TClientDataSet).FetchDetails;

end;

procedure TdmProspect.cdsProspectBeforePost(DataSet: TDataSet);
begin
   if (cdsProspect.FieldByName('IDProspect').IsNull) then
    cdsProspect.FieldByName('IDProspect').AsInteger := GeraCodigo('IDProspect','C');

   cdsProspectUSUARIOALTERACAO.Value := fGetNomeUsuario;
   cdsProspectDATAALTERACAO.AsDateTime  := Now;
end;

procedure TdmProspect.cdsProspectNewRecord(DataSet: TDataSet);
begin
  cdsProspectCODCOLIGADA.Value := fGetColigada;
  cdsProspectTIPO.Value := 'P';
  cdsProspectPESSOA.Value := 'J';
  cdsProspectATIVO.Value := 1;
  cdsProspectUSUARIOCRIACAO.Value := fGetNomeUsuario;
  cdsProspectDATACRIACAO.AsDateTime :=  now;
  cdsProspectCODUSUARIO.Value := fGetNomeUsuario;
end;

procedure TdmProspect.cdsProspectPESSOAGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  Text := '';
    case AnsiIndexText(Sender.AsString, ['F','J']) of
      0 :   Text := 'FÍSICA';
      1 :   Text := 'JURÍDICA';
    end;
end;

procedure TdmProspect.cdsProspectReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  Showmessage(E.Message);
end;

procedure TdmProspect.cdsProspectTipoGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  Text := '';
    case AnsiIndexText(Sender.AsString, ['P','C']) of
      0 :   Text := 'PROSPECT';
      1 :   Text := 'CLIENTE';
    end;
end;

procedure TdmProspect.cdsReagendaNewRecord(DataSet: TDataSet);
begin
  cdsreagendaCODCOLIGADA.Value := fGetColigada;
  cdsreagendaRESPONSAVEL.Value := fGetNomeUsuario;
  cdsreagendaDATAORIGEM.Value  := cdsAtendimentoDATAAGENDAMENTO.Value;
  cdsreagendaIDPROSPECT.Value  := cdsProspectIDPROSPECT.Value;
  cdsreagendaDATA.AsDateTime        := Date;
end;

procedure TdmProspect.cdsReagendaReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
   Showmessage(E.Message);
end;

procedure TdmProspect.cdsRepasseNewRecord(DataSet: TDataSet);
begin
  cdsRepasseCODCOLIGADA.Value := fGetColigada;
  cdsRepasseRESPONSAVEL.Value := fGetNomeUsuario;
  cdsRepasseIDPROSPECT.Value  := cdsProspectIDPROSPECT.Value;
  cdsRepasseDATA.AsDateTime    := Date;
end;

procedure TdmProspect.cdsRepasseReconcileError(DataSet: TCustomClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind; var Action: TReconcileAction);
begin
  Showmessage(E.Message);
end;

procedure TdmProspect.DataModuleCreate(Sender: TObject);
begin
  MudaAba := True;

  SdsRepresentante.Close;
  SdsRepresentante.DataSet.Params[0].Value := fGetColigada;
  SdsRepresentante.Open;

  SdsMotivoint.Close;
  SdsMotivoint.DataSet.Params[0].Value := fGetColigada;
  SdsMotivoint.Open;

  SdsOrigemContato.Close;
  SdsOrigemContato.DataSet.Params[0].Value := fGetColigada;
  SdsOrigemContato.Open;

  SdsTipoProduto.Close;
  SdsTipoProduto.DataSet.Params[0].Value := fGetColigada;
  SdsTipoProduto.Open;

  SdsMotivoAtend.Close;
  SdsMotivoAtend.DataSet.Params[0].Value := fGetColigada;
  SdsMotivoAtend.Open;

  SdsTipoAcao.Close;
  SdsTipoAcao.DataSet.Params[0].Value := fGetColigada;
  SdsTipoAcao.Open;

  cdsContatoGeral.CreateDataSet;
end;

procedure TdmProspect.DSAtendimentoStateChange(Sender: TObject);
begin
  if (frmCadAtendimento <> nil) then
  begin
    if dsAtendimento.State = dsEdit then
      frmCadAtendimento.PageControl1.ActivePageIndex := 1;
    frmCadAtendimento.DataAgenda.Enabled := DmProspect.cdsAtendimento.State = dsInsert;
  end;
end;

procedure TdmProspect.DsContatoStateChange(Sender: TObject);
begin
  if (dsContato.State = dsEdit) then
    if (frmCadContatos <> nil) then
      frmCadContatos.PageControl1.ActivePageIndex := 1;
end;

procedure TdmProspect.DspMasterBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  dmPrincipal.Conn.CloseDataSets;
end;

procedure TdmProspect.DsProspectStateChange(Sender: TObject);
begin
  if (frmCadProspect <> nil) then
  begin
    if (dsProspect.State = dsEdit) and (MudaAba) then
      frmCadProspect.PageControl1.ActivePageIndex := 1;
    frmCadProspect.TabAtendimento.TabVisible := cdsProspect.State <> dsInsert;
  end;
  MudaAba := True;
end;

function TdmProspect.GeraSeqContato: Integer;
begin
  if cdsContato.RecordCount = 0 then
    Result := 1
  else
  begin
    cdsContato.DisableControls;
    cdsContato.Last;
    Result := cdsContatoNSEQ.Value + 1;
    cdsContato.First;
    cdsContato.EnableControls
  end;
end;
procedure TdmProspect.VerificaData;
var
  qAux :TSQLQuery;
begin
  qAux := TSQLQuery.Create(nil);
  qAux.SQLConnection := dmPrincipal.Conn;
  qAux.Close;

  qAux.SQL.Clear;
  qAux.SQL.Add('SELECT IDATENDIMENTO FROM CRMATENDIMENTO ');
  qAux.SQL.Add(' WHERE IDPROSPECT = :IDPROSPECT ');
  qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA ');
  qAux.SQL.Add(' AND SITUACAO = ''G'' ');
  qAux.ParamByName('IDPROSPECT').AsInteger := DmProspect.cdsProspectIDPROSPECT.Value;
  qAux.ParamByName('CODCOLIGADA').AsInteger :=  fGetColigada;
  qAux.Open;

  if not qAux.IsEmpty then
  begin
    if Application.MessageBox('Já Existe um Atendimento Agendado.' + sLineBreak + 'Deseja Inserir um Atendimento "Em Andamento" ?', 'CRMi', MB_ICONQUESTION or MB_YESNO) = idyes then
      Situacao := 'A'
    else
    begin
      FreeAndNil(qAux);
      Abort;
    end;
  end
  else
    Situacao := 'G';
  FreeAndNil(qAux);
end;

procedure TdmProspect.RetornaDataAgendamento;
var
  qAux :TSQLQuery;
begin

  With dmProspect do
  begin
    if not cdsAtendimento.IsEmpty then
    begin
      qAux := TSQLQuery.Create(nil);
      qAux.SQLConnection := dmPrincipal.Conn;
      qAux.Close;


      qAux.SQL.Clear;
      qAux.SQL.Add(' SELECT MAX(DATAAGENDAMENTO) FROM CRMATENDIMENTO ');
      qAux.SQL.Add(' WHERE IDPROSPECT = :IDPROSPECT AND CODCOLIGADA = :CODCOLIGADA');
      qAux.ParamByName('IDPROSPECT').Value := cdsProspectIDPROSPECT.Value;
      qAux.ParamByName('CODCOLIGADA').Value := fGetColigada;
      qAux.Open;

      if not qAux.IsEmpty then
      begin
        if not (cdsProspect.State in [dsInsert,dsEdit]) then
        begin
          MudaAba := False;
          cdsProspect.Edit;
        end;
        cdsProspectDATAULTAGEND.AsDateTime := qAux.Fields[0].AsDateTime;
      end;
    end
    else
    begin
      if not (cdsProspect.State in [dsInsert,dsEdit]) then
      begin
        MudaAba := False;
        cdsProspect.Edit;
      end;
      cdsProspectDATAULTAGEND.Clear;
    end;
    cdsProspect.Post;
  end;

  FreeAndNil(qAux);
end;

end.
