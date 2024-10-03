unit untVisaoFCFO;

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
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  Vcl.StdCtrls, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, Vcl.Menus, dxPSCore, dxPScxCommon, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light;

type
  TfrmVisaoFCFO = class(TfrmBaseVisao)
    rgFiltro: TRadioGroup;
    rgFiltro2: TRadioGroup;
    dxComponentPrinter1: TdxComponentPrinter;
    relHorizontal: TdxGridReportLink;
    relVertical: TdxGridReportLink;
    pImprimeGrid: TPopupMenu;
    Imprimir1: TMenuItem;
    Horizontal1: TMenuItem;
    Vertical1: TMenuItem;
    Salvar1: TMenuItem;
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1CGCCFO: TcxGridDBColumn;
    cxGrid1DBTableView1INSCRESTADUAL: TcxGridDBColumn;
    cxGrid1DBTableView1PAGREC: TcxGridDBColumn;
    cxGrid1DBTableView1RUA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMERO: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRRO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODETD: TcxGridDBColumn;
    cxGrid1DBTableView1TELEFONE: TcxGridDBColumn;
    cxGrid1DBTableView1FAX: TcxGridDBColumn;
    cxGrid1DBTableView1TELEX: TcxGridDBColumn;
    cxGrid1DBTableView1EMAIL: TcxGridDBColumn;
    cxGrid1DBTableView1CODTCF: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1CAMPOALFAOP1: TcxGridDBColumn;
    cxGrid1DBTableView1CAMPOALFAOP2: TcxGridDBColumn;
    cxGrid1DBTableView1CAMPOALFAOP3: TcxGridDBColumn;
    cxGrid1DBTableView1VALOROP1: TcxGridDBColumn;
    cxGrid1DBTableView1VALOROP2: TcxGridDBColumn;
    cxGrid1DBTableView1VALOROP3: TcxGridDBColumn;
    cxGrid1DBTableView1DATAOP1: TcxGridDBColumn;
    cxGrid1DBTableView1DATAOP2: TcxGridDBColumn;
    cxGrid1DBTableView1DATAOP3: TcxGridDBColumn;
    cxGrid1DBTableView1INSCRMUNICIPAL: TcxGridDBColumn;
    cxGrid1DBTableView1IDCFO: TcxGridDBColumn;
    cxGrid1DBTableView1CEI: TcxGridDBColumn;
    cxGrid1DBTableView1LIMITECREDITO: TcxGridDBColumn;
    cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1PESSOAFISOUJUR: TcxGridDBColumn;
    cxGrid1DBTableView1CIDENTIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1USUARIOCRIACAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure rgFiltroClick(Sender: TObject);
    procedure rgFiltro2Click(Sender: TObject);
    procedure Salvar1Click(Sender: TObject);
    procedure Horizontal1Click(Sender: TObject);
    procedure Vertical1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    procedure pAbrirTela;
  end;

var
  frmVisaoFCFO: TfrmVisaoFCFO;

implementation

{$R *.dfm}

uses untCadFCFO, udmFCFO, untFuncoes, untPrincipal, udmPrincipal;

{ TfrmVisaoFCFO }

procedure TfrmVisaoFCFO.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadFCFO <> nil then
    frmCadFCFO.Close;

  frmVisaoFCFO := nil;
  FreeAndNil(dmFCFO);
end;

procedure TfrmVisaoFCFO.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmFCFO, dmFCFO);
  cdsPad := dmFCFO.cdsFCFO;
  sqlPad := dmFCFO.sqlFCFO;
  Tabela := 'FCFO';
end;

procedure TfrmVisaoFCFO.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoFCFO.Horizontal1Click(Sender: TObject);
var
  titulo:string;
begin
  inherited;
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := 'Select NOMEFANTASIA, CGC, INSCRICAOESTADUAL, RUA, NUMERO, COMPLEMENTO, BAIRRO, CEP, CIDADE, ESTADO, TELEFONE, FAX  from GCOLIGADA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada);
    sqlAux1.Open;

    with sqlAux1 do
    titulo := FieldByName('NOMEFANTASIA').AsString + ' - C.N.P.J.:' + FieldByName('CGC').AsString + ' - I.E.:' + FieldByName('INSCRICAOESTADUAL').AsString + #13 +
              FieldByName('RUA').AsString + ', ' + FieldByName('NUMERO').AsString + ' - ' + FieldByName('COMPLEMENTO').AsString + '  ' + FieldByName('BAIRRO').AsString + ' - CEP ' + FieldByName('CEP').AsString + #13 +
              FieldByName('CIDADE').AsString + ' / ' + FieldByName('ESTADO').AsString + ' - ' + 'FONE/FAX ' + FieldByName('TELEFONE').AsString + ' / ' + FieldByName('FAX').AsString;

  end;
  relHorizontal.ReportTitle.Text := titulo;
  relHorizontal.ReportTitle.Mode := tmOnEveryTopPage;
  dxComponentPrinter1.CurrentLink := relHorizontal;
  dxComponentPrinter1.Preview;
end;

procedure TfrmVisaoFCFO.pAbrirTela;
begin
  if frmCadFCFO <> nil then
    frmCadFCFO.Show
  else
  begin
    Application.CreateForm(TfrmCadFCFO, frmCadFCFO);
    frmCadFCFO.Show;
  end;

  if cdspad.State = dsInsert then
  begin
    frmCadFCFO.cbComercio.Checked := False;
    frmCadFCFO.cbIndustria.Checked := False;
    frmCadFCFO.cbServicos.Checked := False;
    frmCadFCFO.cbProdutor.Checked := False;
    frmCadFCFO.cbAssociacao.Checked := False;
  end;

end;

procedure TfrmVisaoFCFO.pEditar;
begin
  inherited;
  if (dmFCFO.cdsFCFO.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmFCFO.cdsFCFO.State <> dsBrowse then
    frmCadFCFO.btnCancelarClick(self);
end;

procedure TfrmVisaoFCFO.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFCFO do
  begin
    Try
      txt := ' DELETE FCFOCOMPL WHERE CODCOLIGADA = ' + INTTOSTR( cdsFCFOCODCOLIGADA.AsInteger ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FCFODEF WHERE CODCOLIGADA = ' + INTTOSTR( fGetColigada ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FCFOCONT WHERE CODCOLIGADA = ' + INTTOSTR( fGetColigada ) +
             ' AND CODCFO = ' + QuotedStr( cdsFCFOCODCFO.AsString );
      pExec(txt);

      txt := ' DELETE FROM FCFO ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODCFO = ' + QuotedStr(cdsFCFOCODCFO.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;

  end;
end;

procedure TfrmVisaoFCFO.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoFCFO.pRefresh;
var
  chv, txt :String;
begin
  inherited;

  chv := '';

  with dmFCFO do
  begin
    if Active then
      chv := cdsFCFO.FieldByName('CODCFO').AsString;

    cdsFCFO.Close;

    if rgFiltro2.ItemIndex = 0 then
      txt := ' SELECT TOP 100 * FROM ( ' + sqlPadrao + ' ) X '
    else
      txt := ' SELECT * FROM ( ' + sqlPadrao + ' ) X ';

    if rgFiltro.ItemIndex = 0 then
      txt := txt + ' WHERE ATIVO = 1 '
    else if rgFiltro.ItemIndex = 1 then
      txt := txt + ' WHERE ATIVO = 0 ';

    sqlFCFO.CommandText := txt;
    cdsFCFO.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsFCFO.Open;

    if (chv <> '') then
      cdsFCFO.Locate('CODCFO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoFCFO.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060501.Enabled;
  btnEditar.Enabled := frmPrincipal.A060503.Enabled;
  dmFCFO.dtsFCFO.AutoEdit := frmPrincipal.A060503.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060504.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060505.Enabled;
  Panel1.Enabled := frmPrincipal.A060506.Enabled;
end;

procedure TfrmVisaoFCFO.rgFiltro2Click(Sender: TObject);
begin
  inherited;
  btnAtualizarClick(nil);
end;

procedure TfrmVisaoFCFO.rgFiltroClick(Sender: TObject);
begin
  inherited;
  btnAtualizarClick(nil);
end;

procedure TfrmVisaoFCFO.Salvar1Click(Sender: TObject);
begin
  inherited;
  ExportarGrid(cxGrid1);
end;

procedure TfrmVisaoFCFO.Vertical1Click(Sender: TObject);
var
  titulo:string;
begin
  inherited;
  with dmPrincipal do
  begin
    sqlAux1.Close;
    sqlAux1.CommandText := 'Select NOMEFANTASIA, CGC, INSCRICAOESTADUAL, RUA, NUMERO, COMPLEMENTO, BAIRRO, CEP, CIDADE, ESTADO, TELEFONE, FAX  from GCOLIGADA WHERE CODCOLIGADA = ' + IntToStr(fGetColigada);
    sqlAux1.Open;

    with sqlAux1 do
    titulo := FieldByName('NOMEFANTASIA').AsString + ' - C.N.P.J.:' + FieldByName('CGC').AsString + ' - I.E.:' + FieldByName('INSCRICAOESTADUAL').AsString + #13 +
              FieldByName('RUA').AsString + ', ' + FieldByName('NUMERO').AsString + ' - ' + FieldByName('COMPLEMENTO').AsString + '  ' + FieldByName('BAIRRO').AsString + ' - CEP ' + FieldByName('CEP').AsString + #13 +
              FieldByName('CIDADE').AsString + ' / ' + FieldByName('ESTADO').AsString + ' - ' + 'FONE/FAX ' + FieldByName('TELEFONE').AsString + ' / ' + FieldByName('FAX').AsString;

  end;
  relVertical.ReportTitle.Text := titulo;
  relHorizontal.ReportTitle.Mode := tmOnEveryTopPage;
  dxComponentPrinter1.CurrentLink := relVertical;
  dxComponentPrinter1.Preview;
end;

end.
