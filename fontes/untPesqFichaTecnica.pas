unit untPesqFichaTecnica;

interface

uses untBase, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  Classes, ActnList, PlatformDefaultStyleActnCtrls, ActnMan, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView, SysUtils,
  cxGridDBTableView, cxGrid, Controls, StdCtrls, dxGDIPlusClasses, JvExControls,
  JvXPCore, JvXPButtons, ExtCtrls, ComCtrls, Dialogs, SqlExpr, Forms,
  dxSkinsCore,dxSkinTheAsphaltWorld,dxSkinscxPCPainter, System.Actions,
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
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxNavigator,DBClient;

Type
  TPesq = record
    Display :string;
    Campo :String;
    Tipo :TFieldType;
end;

type
  TfrmPesqFichaTecnica = class(TfrmBase)
    pnlBotoes: TPanel;
    btnConfirmar: TJvXPButton;
    btnCancelar: TJvXPButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    acmBotoes: TActionManager;
    actConfirmar: TAction;
    actCancelar: TAction;
    edtPesquisar: TEdit;
    Label1: TLabel;
    btnLocalizar: TJvXPButton;
    actLocalizar: TAction;
    Label2: TLabel;
    cmbCampos: TComboBox;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1ACABAMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1CHAPA: TcxGridDBColumn;
    cxGrid1DBTableView1DESENHO: TcxGridDBColumn;
    cxGrid1DBTableView1DIMENSAO: TcxGridDBColumn;
    procedure actLocalizarExecute(Sender: TObject);
    procedure actConfirmarExecute(Sender: TObject);
    procedure actCancelarExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    Sql :TSQLDataSet;
    CampoDefault, CampoRetorno :String;
    Retorno :Variant;
    CamposPesquisa :Array Of TPesq;
  end;

var
  frmPesqFichaTecnica: TfrmPesqFichaTecnica;

implementation

uses udmPrincipal,udmTelaGeralModalFichaTecnica,untFuncoes,untTelaGeralModalFichaTecnica;

{$R *.dfm}

procedure TfrmPesqFichaTecnica.actCancelarExecute(Sender: TObject);
begin
  inherited;
 // Retorno := '<CANCELADO>';
  dmTelaGeralModalFichaTecnica.cdsFicha.Close;
  self.Close;
end;

procedure TfrmPesqFichaTecnica.actConfirmarExecute(Sender: TObject);
begin
  inherited;
  if (sql = nil) then
    exit;

  //Retorno := dmPrincipal.cdsLocalizar.FieldByName(CampoRetorno).AsVariant;

  self.Close;
end;

procedure TfrmPesqFichaTecnica.actLocalizarExecute(Sender: TObject);
var
  posi :integer;
  txt, cmp :String;
  i: Integer;
begin
  inherited;
  //SQL
  if (sql = nil) then
    exit;
  
  posi := pos('--1=1', dmTelaGeralModalFichaTecnica.sSQLFicha);
  if (posi > 0) then
  begin
    i := cmbCampos.ItemIndex;
    if (CamposPesquisa[i].Tipo = ftString) or
       (CamposPesquisa[i].Tipo = ftDateTime) or
       (CamposPesquisa[i].Tipo = ftMemo) then
      cmp := 'and '+CamposPesquisa[i].Campo+' like ('+ QuotedStr (edtPesquisaR.Text + '%') + ')'
    else if (CamposPesquisa[i].Tipo = ftFloat) or
            (CamposPesquisa[i].Tipo = ftFMTBcd) or
            (CamposPesquisa[i].Tipo = ftInteger) or
            (CamposPesquisa[i].Tipo = ftSmallint) then
      cmp := 'and '+CamposPesquisa[i].Campo+' = '+StringReplace(edtPesquisar.Text,',','.',[rfReplaceAll])+' ';

    txt :=  StringReplace(dmTelaGeralModalFichaTecnica.sSQLFicha, '--1=1', cmp, [rfReplaceAll]);
  end
  else
    exit;
  //
  with dmTelaGeralModalFichaTecnica do
  begin
    cdsFicha.Close;
    sqlFicha.CommandText := txt;
    sqlFicha.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
    cdsFicha.Open;
  end;
end;


procedure TfrmPesqFichaTecnica.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  actConfirmarExecute(nil);
end;

procedure TfrmPesqFichaTecnica.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  //inherited;
  //Fechar e nao liberar memória
  //Liberar memória depois de ler valor retorno
end;

procedure TfrmPesqFichaTecnica.FormShow(Sender: TObject);
var
  i, x: Integer;
begin
  inherited;
  if (sql = nil) then
    exit;

  SetLength(CamposPesquisa, sql.FieldCount);
  cmbCampos.Items.Clear;
  x := -1;
  //Campos Pesquisa
  for i := 0 to sql.FieldCount - 1 do
  begin
    cmbCampos.Items.Add(sql.Fields.Fields[i].DisplayLabel);
    //
    CamposPesquisa[i].Display := sql.Fields.Fields[i].DisplayLabel;
    CamposPesquisa[i].Campo   := sql.Fields.Fields[i].FieldName;
    CamposPesquisa[i].Tipo    := sql.Fields.Fields[i].DataType;

    if (CampoDefault <> '') and
       (CampoDefault = sql.Fields.Fields[i].FieldName) then
      x := i;
  end;

  //Padrao localizacao
  if (x > -1) then
    cmbCampos.ItemIndex := x;

  if pos('--1=1', sql.CommandText) < 0 then
  begin
    btnLocalizar.Enabled := false;
    raise Exception.Create('Parametro de Pesquisa não encontrado no SQL (--1=1)');
  end;  
end;

end.
