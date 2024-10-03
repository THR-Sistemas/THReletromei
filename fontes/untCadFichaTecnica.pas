unit untCadFichaTecnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls,DB, Vcl.Mask, Vcl.DBCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxCheckBox, cxDBEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, JvExStdCtrls, JvCombobox, JvDBCombobox,
  JvDBLookup;

type
  TfrmCadFichaTecnica = class(TfrmBaseCad)
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    dbDescricao: TDBEdit;
    dbChapa: TDBEdit;
    dbDesenho: TDBEdit;
    dbAcabamento: TDBEdit;
    dbDimensao: TDBEdit;
    DBCheckBox1: TDBCheckBox;
    DBCheckBox2: TDBCheckBox;
    GroupBox1: TGroupBox;
    Label8: TLabel;
    db_estqmin: TDBEdit;
    Label9: TLabel;
    db_estqatual: TDBEdit;
    cbestqRotativo: TcxDBCheckBox;
    cbestqmanual: TcxDBCheckBox;
    Label10: TLabel;
    db_pontopedido: TDBEdit;
    DBCheckBox3: TDBCheckBox;
    DBCheckBox4: TDBCheckBox;
    pgMOV: TPageControl;
    tsProdutos: TTabSheet;
    pSpBotoes: TPanel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    tabFicha: TTabSheet;
    Panel7: TPanel;
    JvXPButton3: TJvXPButton;
    JvXPButton4: TJvXPButton;
    JvXPButton5: TJvXPButton;
    cxGrid5: TcxGrid;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBTableView4FICHA: TcxGridDBColumn;
    cxGridDBTableView4QTDE: TcxGridDBColumn;
    cxGridDBTableView4DESENHO: TcxGridDBColumn;
    cxGridDBTableView4CHAPA: TcxGridDBColumn;
    cxGridDBTableView4IDITEM: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    cxGrid1DBTableView1Column2: TcxGridDBColumn;
    Label11: TLabel;
    dbLote: TJvDBLookupCombo;
    btInserirItem: TJvXPButton;
    btExcluirItem: TJvXPButton;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label12: TLabel;
    Label13: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbEstqRotativoClick(Sender: TObject);
    procedure cbestqmanualClick(Sender: TObject);
    procedure btExcluirItemClick(Sender: TObject);
    procedure btInserirItemClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
   { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadFichaTecnica: TfrmCadFichaTecnica;

implementation

{$R *.dfm}

uses udmFichaTecnica, untFuncoes, untPrincipal, udmFichaTecnicaLote, untCadFichaTecnicaLote;

{ TfrmCadFichaTecnica }

procedure TfrmCadFichaTecnica.btExcluirItemClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if dmFichaTecnica.cdsFichaTecnicaLote.IsEmpty then
    Exit;

  with dmFichaTecnica do
  begin
    Try
      txt := ' DELETE FROM CRMFICHATECNICALOTEVINCULO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDFICHA = ' + IntToStr(cdsFichaIDFICHATECNICA.AsInteger) +
             '    AND IDLOTE = ' + IntToStr(dmFichaTecnica.cdsFichaTecnicaLoteIDCRMFICHATECNICALOTE.AsInteger)
             ;
      pExec(txt);

      with dmFichaTecnica do
      begin
        cdsFichaTecnicaLote.Close;
        sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
        cdsFichaTecnicaLote.Open;
      end;

      with dmFichaTecnicaLote do
      begin
        cdsFichaTecnicaLote.Close;
        sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        cdsFichaTecnicaLote.Open;

        cdsFichaTecnicaLote2.Close;
        sqlFichaTecnicaLote2.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote2.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote2.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
        cdsFichaTecnicaLote2.Open;
      end;
    Except
    End;

  end;
end;

procedure TfrmCadFichaTecnica.btInserirItemClick(Sender: TObject);
var
  txt :string;
begin
  inherited;

  if dbLote.Text = '' then
  begin
    Application.MessageBox('Favor selecionar o Lote!', 'CRMi', MB_ICONINFORMATION);
    Exit;
  end;

  with dmFichaTecnica do
  begin
    Try
      txt := ' INSERT INTO CRMFICHATECNICALOTEVINCULO(CODCOLIGADA, IDLOTE, IDFICHA) VALUES ( ' +
      IntToStr(fGetColigada) + ', ' +
      IntToStr(dbLote.KeyValue) + ', ' +
      IntToStr(cdsFichaIDFICHATECNICA.AsInteger) +

      ' )';
      pExec(txt);

      with dmFichaTecnica do
      begin
        cdsFichaTecnicaLote.Close;
        sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
        cdsFichaTecnicaLote.Open;
      end;

      with dmFichaTecnicaLote do
      begin
        cdsFichaTecnicaLote.Close;
        sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        cdsFichaTecnicaLote.Open;

        cdsFichaTecnicaLote2.Close;
        sqlFichaTecnicaLote2.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote2.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
        sqlFichaTecnicaLote2.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
        cdsFichaTecnicaLote2.Open;
      end;

      dbLote.KeyValue := -1;
    Except
    End;

  end;
end;

procedure TfrmCadFichaTecnica.btnConfirmarClick(Sender: TObject);
begin
    dmFichaTecnica.cdsFicha.AfterScroll := Nil;

  inherited;

    dmFichaTecnica.cdsFicha.AfterScroll := dmFichaTecnica.cdsFichaAfterScroll;

end;

procedure TfrmCadFichaTecnica.cbestqmanualClick(Sender: TObject);
begin
  inherited;
  db_estqmin.Enabled := cbestqmanual.Checked;
  db_estqatual.Enabled := cbEstqmanual.Checked;
  db_pontopedido.Enabled := cbEstqmanual.Checked;
end;

procedure TfrmCadFichaTecnica.cbEstqRotativoClick(Sender: TObject);
begin
  inherited;
  db_estqmin.Enabled := cbEstqRotativo.Checked;
  db_estqatual.Enabled := cbEstqRotativo.Checked;
  db_pontopedido.Enabled := cbEstqmanual.Checked;
end;

procedure TfrmCadFichaTecnica.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadFichaTecnica := nil;
end;

procedure TfrmCadFichaTecnica.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmFichaTecnica.cdsFicha;
end;

procedure TfrmCadFichaTecnica.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dbDescricao.SetFocus;
  db_estqmin.Enabled := cbEstqRotativo.Checked or cbestqmanual.Checked;
  db_estqatual.Enabled := cbEstqRotativo.Checked or cbestqmanual.Checked;
  db_pontopedido.Enabled := cbEstqRotativo.Checked or cbestqmanual.Checked;

  with dmFichaTecnica do
  begin
    cdsFichaTecnicaLote.Close;
    sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    cdsFichaTecnicaLote.Open;
  end;

  with dmFichaTecnicaLote do
  begin
    cdsFichaTecnicaLote.Close;
    sqlFichaTecnicaLote.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    cdsFichaTecnicaLote.Open;

    cdsFichaTecnicaLote2.Close;
    sqlFichaTecnicaLote2.Params[0].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[1].AsInteger := dmFichaTecnica.cdsFichaCODCOLIGADA.AsInteger;
    sqlFichaTecnicaLote2.Params[2].AsInteger := dmFichaTecnica.cdsFichaIDFICHATECNICA.AsInteger;
    cdsFichaTecnicaLote2.Open;
  end;
end;



function TfrmCadFichaTecnica.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if Trim(dbDescricao.Text) = '' then
    erro := erro + 'Descrição' + #13;

  if Trim(dbDesenho.Text) = '' then
    erro := erro + 'Desenho' + #13;

  if Trim(dbChapa.Text) = '' then
    erro := erro + 'Chapa' + #13;

  if Trim(dbAcabamento.Text) = '' then
    erro := erro + 'Acabamento' + #13;

  if Trim(dbDimensao.Text) = '' then
    erro := erro + 'Dimensão' + #13;

  if Trim(db_pontopedido.Text) = '' then
    erro := erro + 'Ponto Pedido' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;

procedure TfrmCadFichaTecnica.pCancelar;
begin
  inherited;
  with dmFichaTecnica.cdsFicha do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFichaTecnica.pEditar;
begin
  inherited;
  with dmFichaTecnica.cdsFicha do
    if (FieldByName('IDFICHATECNICA').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadFichaTecnica.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFichaTecnica do
  begin
    Try
      txt := ' DELETE FROM CRMFICHATECNICA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND IDFICHATECNICA = ' + IntToStr(cdsFichaIDFICHATECNICA.AsInteger);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

function TfrmCadFichaTecnica.pGravar: boolean;
begin
  result := false;
  with dmFichaTecnica do
  begin
    cdsFicha.Post;
    if (cdsFicha.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadFichaTecnica.pNovo;
begin
  inherited;
  with dmFichaTecnica.cdsFicha do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFichaTecnica.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmFichaTecnica.cdsFicha do
  begin
    dmFichaTecnica.cdsFicha.AfterScroll := Nil;

    chv := FieldByName('IDFICHATECNICA').AsInteger;
    Close;
    Open;

    dmFichaTecnica.cdsFicha.AfterScroll := dmFichaTecnica.cdsFichaAfterScroll;

    Locate('IDFICHATECNICA', chv, []);
  end;
end;

procedure TfrmCadFichaTecnica.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061301.Enabled;
  btnEditar.Enabled := frmPrincipal.A061303.Enabled;
  dmFichaTecnica.dsFicha.AutoEdit := frmPrincipal.A061303.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061304.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061305.Enabled;
end;
end.
