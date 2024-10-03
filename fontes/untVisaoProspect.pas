unit untVisaoProspect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, Data.DB, cxDBData, Vcl.StdCtrls, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, JvExStdCtrls, JvRichEdit,
  JvDBRichEdit,Data.SqlExpr, JvExExtCtrls, JvNetscapeSplitter, cxImageComboBox,
  cxDropDownEdit, cxContainer, JvGIF, cxTextEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, JvExtComponent, JvCaptionPanel, Vcl.Menus, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxNavigator;

type
  TfrmVisaoProspect = class(TfrmBaseVisao)
    JvNetscapeSplitter2: TJvNetscapeSplitter;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    PnlReagendamento: TJvCaptionPanel;
    DBLcbMotivoReagenda: TcxLookupComboBox;
    MemoReagenda: TMemo;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btnReagendar: TJvXPButton;
    JvXPButton3: TJvXPButton;
    btnReagendamento: TJvXPButton;
    DBDataReagenda: TJvDateEdit;
    JvXPButton2: TJvXPButton;
    PnlRepasse: TJvCaptionPanel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    MemoRepasse: TMemo;
    DBLcbAtendente: TcxLookupComboBox;
    DBLcbMotivoRepasse: TcxLookupComboBox;
    JvXPButton4: TJvXPButton;
    JvXPButton5: TJvXPButton;
    cxGrid1DBTableView1DATAULTAGEND: TcxGridDBColumn;
    cxGrid1DBTableView1TIPO: TcxGridDBColumn;
    cxGrid1DBTableView1PESSOA: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CPFCNPJ: TcxGridDBColumn;
    cxGrid1DBTableView1INSCRESTADUAL: TcxGridDBColumn;
    cxGrid1DBTableView1FONE: TcxGridDBColumn;
    cxGrid1DBTableView1FAX: TcxGridDBColumn;
    cxGrid1DBTableView1EMAIL: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1RUA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMERO: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRRO: TcxGridDBColumn;
    cxGrid1DBTableView1COMPLEMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1UF: TcxGridDBColumn;
    cxGrid1DBTableView1CEP: TcxGridDBColumn;
    cxGrid1DBTableView1IDORIGEMCONTATO: TcxGridDBColumn;
    cxGrid1DBTableView1ORIGEMCONTATO: TcxGridDBColumn;
    cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn;
    cxGrid1DBTableView1IDREPRESENTANTE: TcxGridDBColumn;
    cxGrid1DBTableView1REPRESENTANTE: TcxGridDBColumn;
    cxGrid1DBTableView1IDMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1MOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCMOTIVO: TcxGridDBColumn;
    cxGrid1DBTableView1IDTIPOPROD: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOPRODUTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMECONTATO: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1IDPROSPECT: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    Reagendar1: TMenuItem;
    Reabrir1: TMenuItem;
    JvDBRichEdit1: TJvDBRichEdit;
    Panel4: TPanel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBTableView1DATAAGENDAMENTO: TcxGridDBColumn;
    cxGridDBTableView1OPERADOR: TcxGridDBColumn;
    cxGridDBTableView1SITUACAO: TcxGridDBColumn;
    cxGridDBTableView1DATAHORAINI: TcxGridDBColumn;
    cxGridDBTableView1DATAHORAFIN: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    Panel5: TPanel;
    btAltColunaAtend: TJvXPButton;
    btnExcluiAtend: TJvXPButton;
    btnEditAtend: TJvXPButton;
    btnAddAtend: TJvXPButton;
    Finalizar1: TMenuItem;
    JvXPButton6: TJvXPButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cxGridDBTableView1DblClick(Sender: TObject);
    procedure btnReagendamentoClick(Sender: TObject);
    procedure btnReagendarClick(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure JvXPButton5Click(Sender: TObject);
    procedure JvXPButton4Click(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure Reagendar1Click(Sender: TObject);
    procedure Reabrir1Click(Sender: TObject);
    procedure btnAddAtendClick(Sender: TObject);
    procedure btnEditAtendClick(Sender: TObject);
    procedure btnExcluiAtendClick(Sender: TObject);
    procedure btAltColunaAtendClick(Sender: TObject);
    procedure JvXPButton1Click(Sender: TObject);
    procedure Finalizar1Click(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure JvXPButton6Click(Sender: TObject);
    procedure JvXPButton3Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    Chefia,Supervisor :Boolean;
    UsuChefe :String;

    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Procedure pAbrirTela;
    procedure pAbreFormAtendimento;


  end;

var
  frmVisaoProspect: TfrmVisaoProspect;

implementation

{$R *.dfm}
uses udmProspect, untCadProspect, untPrincipal, untFuncoes,udmPrincipal,
  untCadAtendimento, untColunasGrid;



procedure TfrmVisaoProspect.btAltColunaAtendClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmColunasGrid, frmColunasGrid);
  frmColunasGrid.grid := cxGridDBTableView1;
  frmColunasGrid.ShowModal;
end;

procedure TfrmVisaoProspect.btnAddAtendClick(Sender: TObject);
begin
  inherited;
  dmProspect.VerificaData;
  if dmProspect.cdsAtendimento.State = dsBrowse then
     dmProspect.cdsAtendimento.Append;
  pAbreFormAtendimento;
end;

procedure TfrmVisaoProspect.btnEditAtendClick(Sender: TObject);
begin
  inherited;
  if (DmProspect.cdsAtendimento.RecNo <= 0) then
    Exit;
  pAbreFormAtendimento;
end;

procedure TfrmVisaoProspect.btnExcluiAtendClick(Sender: TObject);
begin
  inherited;
  if Application.MessageBox('Deseja Realmente excluir este Atendimento ?','CRM',MB_yesno + MB_ICONQUESTION) = idyes then
  begin
    with dmProspect.cdsAtendimento do
    if (FieldByName('IDATENDIMENTO').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro')
      else
         dmProspect.RetornaDataAgendamento;
    end;
  end;
end;

procedure TfrmVisaoProspect.btnExcluirClick(Sender: TObject);
begin
 // inherited;
  if not(cxGrid1DBTableView1.DataController.DataSet.IsEmpty) then
  if Application.MessageBox('Deseja Realmente Excluir esse(s) Prospect(s) Selecionado(s) e todos seus Atendimentos ?','CRM',MB_YESNO + MB_ICONQUESTION) = IDYES then
  begin
    pExcluir;
    pRegistros;
  end;
end;

procedure TfrmVisaoProspect.btnReagendamentoClick(Sender: TObject);
begin
  inherited;
  AlinharPanel(frmVisaoProspect,PnlReagendamento,true);
  PnlReagendamento.Visible := True;
  DBDataReagenda.Clear;
  MemoReagenda.Clear;
  DBLcbMotivoReagenda.Clear;
  with DMProspect do
  begin
   sdsMotivo.Close;
   SdsMotivo.DataSet.ParamByName('CODCOLIGADA').Value := fGetColigada;
   SdsMotivo.DataSet.ParamByName('TIPOMOTIVO').Value := 'RG';
   SdsMotivo.Open;
  end;
end;

procedure TfrmVisaoProspect.btnReagendarClick(Sender: TObject);
var
  DataDestino :TDateTime;
  Comentario :string;
  Motivo,i,Agendado :Integer;
  CurRow: TBookmark;
  chv :Integer;

begin
  inherited;
 { if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox('Não Existem Prospects Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
    PnlReagendamento.Visible := False;
    Exit;
  end;   }

  if DBDataReagenda.Text = '  /  /    ' then
  begin
    MessageDlg('Escolha uma Data ', mtInformation,[mbOk], 1);
    DBDataReagenda.SetFocus;
    Exit;
  end;

  if DBLcbMotivoReagenda.Text = '' then
  begin
    MessageDlg('Informe um Motivo', mtInformation,[mbOk], 1);
    DBLcbMotivoReagenda.SetFocus;
    Exit;
  end;

  if DBDataReagenda.Date < Date then
  begin
    Application.MessageBox('A data do Reagendamento não pode ser Menor que a Data Atual.', 'CRMi', MB_ICONWARNING or MB_OK);
    DBDataReagenda.SetFocus;
    Exit;
  end;

  Agendado := 0;
  DataDestino :=  DBDataReagenda.Date;
  Comentario  :=  MemoReagenda.Text;
  Motivo      :=  DBLcbMotivoReagenda.Properties.ListColumns.Items[0].Field.Value;

  dmProspect.cdsAtendimento.DisableControls;
 { for I := 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv  :=  cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[0];   }


    {  cdsProspect.Locate('IDPROSPECT',chv,[]);
      try
       { if (((UpperCase(cdsProspectCODUSUARIO.Value) <> UpperCase(fMain.Usuario)) and not(fMain.Chefia)) or
        (fMain.Chefia and not(ListAtendSub.IndexOf(DMProspect.cdsProspectCODUSUARIO.Value) > -1))) and not (fMain.Supervisor) then
        begin
          Application.MessageBox(PAnsiChar('Você não tem Permissão para Alterar este Prospect.' + #13 + cdsProspectNOME.AsString), 'CRMi', MB_ICONINFORMATION or MB_OK);
          Continue;
        end;      }
   With DMProspect do
   begin
     if cdsAtendimentoSITUACAO.AsString = 'G' then
     begin
       try
          // Gravando o Reagendamento no Histórico
         cdsReagenda.Append;
         cdsReagendaIDReagenda.Value := GeraCodigo('IDREAGENDA', 'C');
         cdsReagendaDATADESTINO.AsDateTime := DataDestino;
         cdsReagendaCOMENTARIO.Value  := Comentario;
         cdsReagendaIDMOTIVO.Value := Motivo;
         cdsReagenda.Post;

         cdsAtendimento.Edit;
         cdsAtendimentoDATAAGENDAMENTO.AsDateTime := DataDestino;

         if Comentario <> '' then
         begin
           if  cdsAtendimentoDISCUSSAO.AsString = '' then
             cdsAtendimentoDISCUSSAO.Value := dmProspect.cdsAtendimentoDISCUSSAO.Value + 'COMENTÁRIOS DE REAGENDAMENTO: ' + #13 +  Comentario
           else
             cdsAtendimentoDISCUSSAO.Value := dmProspect.cdsAtendimentoDISCUSSAO.Value + #13 + 'COMENTÁRIOS DE REAGENDAMENTO: ' + #13 +  Comentario;
         end;

         cdsAtendimento.Post;

         if not (cdsProspect.State in [dsInsert,dsEdit]) then
           cdsProspect.Edit;

         cdsProspectDATAULTAGEND.AsDateTime := DataDestino;
         cdsProspect.Post;
         cdsProspect.ApplyUpdates(0);

       except
        Application.MessageBox('Não foi Possível Fazer o Reagendamento !!', 'CRMi', MB_ICONINFORMATION or MB_OK);
        dmProspect.cdsAtendimento.EnableControls;
       end;
       Agendado := 1;
     end
     else
       Application.MessageBox(PWideChar('Não e possível Reagendar um Atendimento com situação diferente de "AGENDADO"'), 'CRMi', MB_ICONINFORMATION or MB_OK);


     if Agendado = 1 then
     begin
       Application.MessageBox('Atendimento(s) Reagendado(s) com Sucesso !!', 'CRMi', MB_ICONINFORMATION or MB_OK);
       btnAtualizarClick(nil);
     end
     else
       Application.MessageBox('Não foi Possível Fazer o Reagendamento !!', 'CRMi', MB_ICONINFORMATION or MB_OK);

     cdsAtendimento.EnableControls;
     PnlReagendamento.Visible := False;
   end;
end;

procedure TfrmVisaoProspect.cxGridDBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if (DmProspect.cdsAtendimento.RecNo <= 0) then
    Exit;
  pAbreFormAtendimento;
end;

procedure TfrmVisaoProspect.Finalizar1Click(Sender: TObject);
var
  chv :Integer;
begin
  inherited;
  if Application.MessageBox('Confirma a Finalização deste Atendimento ?', 'CRMi', MB_ICONQUESTION + MB_YESNO) = idYes then
  begin
    dmProspect.cdsAtendimento.DisableControls;
    chv := dmProspect.cdsAtendimentoIDATENDIMENTO.Value;
    DmProspect.cdsAtendimento.Edit;
    DmProspect.cdsAtendimentoSITUACAO.AsString := 'F';
    DmProspect.cdsAtendimentoABERTO.AsInteger := 0;
    dmProspect.cdsAtendimento.Post;
    dmProspect.cdsProspect.ApplyUpdates(0);
    dmProspect.cdsAtendimento.Locate('IDATENDIMENTO',chv,[]);
    dmProspect.cdsAtendimento.EnableControls;
  end;
end;

procedure TfrmVisaoProspect.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadProspect <> nil then
    frmCadProspect.Close;
  frmVisaoProspect := nil;
  DmProspect.Free;
end;


procedure TfrmVisaoProspect.FormCreate(Sender: TObject);
var
  qHierarquia :TSQLQuery;
begin
  inherited;
  Application.CreateForm(TdmProspect, dmProspect);
  cdsPad := DmProspect.cdsProspect;
  sqlPad :=  DmProspect.sqlProspect;
  Tabela := 'CRMProspect';

  qHierarquia := TSQLQuery.Create(nil);
  qHierarquia.SQLConnection := dmPrincipal.Conn;
  qHierarquia.Close;

  qHierarquia.SQL.Clear;
  qHierarquia.SQL.Add('SELECT TIPOHIERARQUIA,IDUSUARIO FROM CRMHIERARQUIA');
  qHierarquia.SQL.Add(' WHERE (CODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0) ');
  qHierarquia.SQL.Add(' AND IDHIERARQUIA = :IDHIERARQUIA ');
  qHierarquia.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
  qHierarquia.ParamByName('IDHIERARQUIA').AsInteger := dmPrincipal.cdsUsuario.FieldByName('IDHIERARQUIA').Value;
  qHierarquia.Open;

  Chefia   :=  qHierarquia.Fields[0].AsString = 'C';
  Supervisor := qHierarquia.Fields[0].AsString = 'V';
  UsuChefe := qHierarquia.Fields[1].AsString;

  FreeAndNil (qHierarquia);
end;

procedure TfrmVisaoProspect.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;

  if not Supervisor then
  begin
    if dmProspect.cdsProspect.Filter = '' then
      dmProspect.cdsProspect.Filter := dmProspect.cdsProspect.Filter + '(CODUSUARIO = ' + QuotedStr(fGetNomeUsuario) + ')'
    else
      dmProspect.cdsProspect.Filter := dmProspect.cdsProspect.Filter + ' AND (CODUSUARIO = ' + QuotedStr(fGetNomeUsuario) + ')';
    dmProspect.cdsProspect.Filtered := True;
  end;

  dmProspect.cdsAtendimento.DataSetField := dmProspect.cdsProspectsqlAtendimento;
  dmProspect.cdsContato.DataSetField := dmProspect.cdsProspectsqlContato;
  dmProspect.cdsRepasse.DataSetField := dmProspect.cdsProspectsqlRepasse;
  dmProspect.cdsReagenda.DataSetField := dmProspect.cdsProspectsqlReagenda;
  CarregarGrid(cxGridDBTableView1,self.Name);
end;


procedure TfrmVisaoProspect.JvXPButton1Click(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoProspect.JvXPButton2Click(Sender: TObject);
begin
  inherited;
  AlinharPanel(frmVisaoProspect,PnlRepasse,True);
  Pnlrepasse.Visible := True;
  DBLcbAtendente.Clear;
  MemoRepasse.Clear;
  DBLcbMotivoRepasse.Clear;
  with DMProspect do
  begin
   sdsMotivo.Close;
   SdsMotivo.DataSet.ParamByName('CODCOLIGADA').Value := fGetColigada;
   SdsMotivo.DataSet.ParamByName('TIPOMOTIVO').Value := 'RP';
   SdsMotivo.Open;

   sdsAtendente.Close;
   SdsAtendente.Open;
  end;
end;

procedure TfrmVisaoProspect.JvXPButton3Click(Sender: TObject);
begin
  inherited;
   PnlReagendamento.Visible := False;
end;

procedure TfrmVisaoProspect.JvXPButton4Click(Sender: TObject);
var
  Destino,Comentario,Origem :string;
  Motivo,i,Repasse :Integer;
  chv :Integer;

begin
  if cxGrid1DBTableView1.Controller.SelectedRowCount = 0 then
  begin
    Application.MessageBox('Não Existem Prospects Selecionados.', 'CRMi', MB_ICONWARNING or MB_OK);
    PnlRepasse.Visible := False;
    Exit;
  end;

  if DBLcbAtendente.Text = '' then
  begin
    MessageDlg('Escolha um Atendente Destino ', mtInformation,[mbOk], 1);
    DBLcbAtendente.SetFocus;
    Exit;
  end;

  if DBLcbMotivoRepasse.Text = '' then
  begin
    MessageDlg('Informe um Motivo ', mtInformation,[mbOk], 1);
    DBLcbMotivoRepasse.SetFocus;
    Exit;
  end;

  Repasse := 0;
  Destino :=  DBLcbAtendente.Text;
  Comentario  :=  MemoRepasse.Text;
  Motivo      :=  DBLcbMotivoRepasse.Properties.ListColumns.Items[0].Field.Value;

 dmProspect.cdsAtendimento.DisableControls;
 for I := 0 to cxGrid1DBTableView1.DataController.GetSelectedCount - 1 do
  begin
    chv  :=  cxGrid1DBTableView1.Controller.SelectedRecords[i].Values[cxGrid1DBTableView1IDPROSPECT.Index];

    With DMProspect do
    begin
      cdsProspect.Locate('IDPROSPECT',chv,[]);
      try
       { if (((UpperCase(qVisaoProspectCODUSUARIO.Value) <> UpperCase(fMain.Usuario)) and not(fMain.Chefia)) or
        (fMain.Chefia and not(ListAtendSub.IndexOf(DMProspect.qVisaoProspectCODUSUARIO.Value) > -1))) and not (fMain.Supervisor) then
        begin
          Application.MessageBox(PAnsiChar('Você não tem Permissão para Alterar este Prospect.' + #13 + qVisaoProspectNOME.AsString), 'CRMi', MB_ICONINFORMATION or MB_OK);
          Continue;
        end;     }

        if dmProspect.cdsAtendimento.Locate('IDPROSPECT;CODCOLIGADA;ABERTO',VarArrayOf([cdsProspectIDProspect.Value, cdsProspectCODCOLIGADA.Value,1]), []) then
        begin
          DmProspect.cdsAtendimento.Edit;
          DmProspect.cdsAtendimentoOPERADOR.Value := Destino;
          DmProspect.cdsAtendimento.Post;
        end;

        Repasse := 1;

        Origem :=  cdsprospectCODUSUARIO.Value;
        cdsprospect.Edit;
        cdsprospectCODUSUARIO.Value := Destino;
        cdsprospect.Post;

        cdsRepasse.Append;
        cdsRepasseIDREPASSE.Value := GeraCodigo( 'IDREPASSE', 'C');
        cdsRepasseDESTINO.Value := Destino;
        cdsRepasseORIGEM.Value := Origem;
        cdsRepasseCOMENTARIO.Value  := Comentario;
        cdsRepasseIDMOTIVO.Value := Motivo;
        cdsRepasse.Post;

        cdsProspect.ApplyUpdates(0);
      except
      Application.MessageBox('Não foi Possível Fazer o Repasse !!', 'CRMi', MB_ICONINFORMATION or MB_OK);
      dmProspect.cdsAtendimento.EnableControls;
      end;
    end;
  end;

  if Repasse = 1 then
    Application.MessageBox('Atendimento(s) Repassado(s) com Sucesso !!', 'CRMi', MB_ICONINFORMATION or MB_OK)
  else
    Application.MessageBox('Não foi Possível Fazer o Repasse !!', 'CRMi', MB_ICONINFORMATION or MB_OK);


  cxGrid1DBTableView1.DataController.DataModeController.GridMode := False;
  PnlRepasse.Visible := False;

  btnAtualizarClick(nil);
  dmProspect.cdsAtendimento.EnableControls;
end;

procedure TfrmVisaoProspect.JvXPButton5Click(Sender: TObject);
begin
  inherited;
  PnlRepasse.Visible := False;
end;

procedure TfrmVisaoProspect.JvXPButton6Click(Sender: TObject);
begin
  inherited;
  SalvarGrid(cxGridDBTableView1,self.Name);
end;

procedure TfrmVisaoProspect.pAbreFormAtendimento;
begin
  pAbreCadastro(TfrmCadAtendimento,frmCadAtendimento);
end;

procedure TfrmVisaoProspect.pAbrirTela;
begin
  pAbreCadastro(TfrmCadProspect,frmCadProspect);
end;

procedure TfrmVisaoProspect.pEditar;
begin
  inherited;
  if (DmProspect.cdsProspect.RecNo <= 0) then
    Exit;

  pAbrirTela;
end;

procedure TfrmVisaoProspect.pExcluir;
var
  qAux : TSQLQuery;
begin
  inherited;
  qAux := TSQLQuery.create(nil);
  qAux.SQLConnection :=  dmPrincipal.Conn;


  with DmProspect do
  begin
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('DELETE FROM CRMCONTATOPROSPECT WHERE IDPROSPECT = :IDPROSPECT ');
    qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA ');
    qAux.ParamByName('IDPROSPECT').AsInteger := cdsProspectIDPROSPECT.AsInteger;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qAux.ExecSQL;

    // Apaga os Repasses se possuir.
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('DELETE FROM CRMREPASSE WHERE IDPROSPECT = :IDPROSPECT ');
    qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA ');
    qAux.ParamByName('IDPROSPECT').AsInteger := cdsProspectIDPROSPECT.AsInteger;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qAux.ExecSQL;

    // Apaga os Reagendamentos se possuir.
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('DELETE FROM CRMREAGENDA WHERE IDPROSPECT = :IDPROSPECT ');
    qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA ');
    qAux.ParamByName('IDPROSPECT').AsInteger := cdsProspectIDPROSPECT.AsInteger;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qAux.ExecSQL;


    // Apaga os atendimentos do Prospect.
    qAux.Close;
    qAux.SQL.Clear;
    qAux.SQL.Add('DELETE FROM CRMATENDIMENTO WHERE IDPROSPECT = :IDPROSPECT ');
    qAux.SQL.Add(' AND CODCOLIGADA = :CODCOLIGADA ');
    qAux.ParamByName('IDPROSPECT').AsInteger := cdsProspectIDPROSPECT.AsInteger;
    qAux.ParamByName('CODCOLIGADA').AsInteger := fGetColigada;
    qAux.ExecSQL;

    btnAtualizarClick(nil);

    cdsProspect.Delete;
    if cdsProspect.ApplyUpdates(0) > 0 then
      raise Exception.Create('Erro ao Excluir Registro.');
  end;
  FreeAndNil(qAux);
end;


procedure TfrmVisaoProspect.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoProspect.PopupMenu1Popup(Sender: TObject);
begin
  inherited;
  PopupMenu1.Items[0].Enabled := dmProspect.cdsAtendimentoSITUACAO.AsString = 'G';
  PopupMenu1.Items[1].Enabled := dmProspect.cdsAtendimentoSITUACAO.AsString = 'F';
  PopupMenu1.Items[2].Enabled := dmProspect.cdsAtendimentoSITUACAO.AsString = 'A';
end;

procedure TfrmVisaoProspect.pRefresh;
var
  chv :Integer;
  Evento :  TDataSetNotifyEvent;
begin
  inherited;
  chv := -1;
  with DmProspect.cdsProspect do
  begin
    dmProspect.cdsAtendimento.DisableControls;
    if Active then
      chv := FieldByName('IDProspect').AsInteger;

    Close;
    Params[0].Value := fGetColigada;
    Open;
    if (chv > -1) then
     Locate('IDProspect', chv, []);
    dmProspect.cdsAtendimento.EnableControls;
  end;
  pRegistros;
end;

procedure TfrmVisaoProspect.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070102.Enabled;
  btnEditar.Enabled := frmprincipal.A070103.Enabled;
  DmProspect.DsProspect.AutoEdit := frmprincipal.A070103.Enabled;
  btnExcluir.Enabled := frmprincipal.A070104.Enabled;
  panel5.Enabled := frmprincipal.A070103.Enabled;
  panel1.Enabled := frmprincipal.A070105.Enabled;
end;
procedure TfrmVisaoProspect.Reabrir1Click(Sender: TObject);
begin
  inherited;
  if  Application.MessageBox('Você tem certeza que deseja Reabrir este Atendimento ?','CRM',MB_YESNO + MB_ICONQUESTION)= idyes then
  begin
    dmProspect.Reabrir := True;
    if dmProspect.cdsAtendimentoSITUACAO.AsString <> 'F' then
      Application.MessageBox('Não é Possível Reabrir um Atendimento que não esteja Finalizado!','CRM',MB_OK + MB_ICONWARNING)
    else
    begin
      dmProspect.cdsAtendimento.Edit;
      dmProspect.cdsAtendimentoSITUACAO.AsString := 'A';
       DmProspect.cdsAtendimentoABERTO.Value := 1;
      dmProspect.cdsAtendimento.Post;
      dmProspect.cdsProspect.ApplyUpdates(0);
    end;
    dmProspect.Reabrir := False;
  end;
end;

procedure TfrmVisaoProspect.Reagendar1Click(Sender: TObject);
begin
  inherited;
  btnReagendamentoClick(nil);
end;

end.


