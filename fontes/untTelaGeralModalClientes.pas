unit untTelaGeralModalClientes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.StdCtrls, JvSpeedButton, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TfrmTelaGeralModalClientes = class(TfrmBaseTelaGeralModal)
    Panel1: TPanel;
    sbFiltraCliente: TJvSpeedButton;
    cbPesquisa: TComboBox;
    ePesquisa: TEdit;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CGCCFO: TcxGridDBColumn;
    cxGrid1DBTableView1TELEFONE: TcxGridDBColumn;
    cxGrid1DBTableView1CODETD: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1CODRPR: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEREPRESENTANTE: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure sbFiltraClienteClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btOKClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalClientes: TfrmTelaGeralModalClientes;

implementation

{$R *.dfm}

uses udmTelaGeralModalClientes, untFuncoes, untTelaGeralModalLimiteCredito,
  untPrincipal;

procedure TfrmTelaGeralModalClientes.btOKClick(Sender: TObject);
begin
  inherited;

  with dmTelaGeralModalClientes do
  begin
    if frmTelaGeralModalLimiteCredito = nil then
      Application.CreateForm(TfrmTelaGeralModalLimiteCredito, frmTelaGeralModalLimiteCredito);


    frmTelaGeralModalLimiteCredito.codcolcfo := cdsClienteCODCOLIGADA.AsInteger;
    frmTelaGeralModalLimiteCredito.codcfo := cdsClienteCODCFO.AsString;
    frmTelaGeralModalLimiteCredito.cgc := cdsClienteCGCCFO.AsString;
    frmTelaGeralModalLimiteCredito.tipoCliente := cdsClientePESSOAFISOUJUR.AsString;

    frmPrincipal.codcfo := cdsClienteCODCFO.AsString;

    if frmPrincipal.Fora = 1 then
    begin
      frmPrincipal.Fora := 0;
      frmTelaGeralModalLimiteCredito.ShowModal;
    end
    else
      Self.Close;
  end;

end;

procedure TfrmTelaGeralModalClientes.cxGrid1DBTableView1DblClick(
  Sender: TObject);
begin
  inherited;
  btOKClick(Sender);
end;

procedure TfrmTelaGeralModalClientes.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmTelaGeralModalClientes := nil;
  FreeAndNil(dmTelaGeralModalClientes);
end;

procedure TfrmTelaGeralModalClientes.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalClientes, dmTelaGeralModalClientes);
end;

procedure TfrmTelaGeralModalClientes.FormShow(Sender: TObject);
begin
  inherited;
  cbPesquisa.ItemIndex := 0;

  btAtualizar.Visible := false;
  btAplicar.Visible := false;
  btPesquisar.Visible := false;
end;

procedure TfrmTelaGeralModalClientes.sbFiltraClienteClick(Sender: TObject);
begin
  inherited;
  frmPrincipal.Fora := 1;

  with dmTelaGeralModalClientes do
  begin
    cdsCliente.Close;
    cdsCliente.Params[0].AsInteger := fGetColigada;

    if cbPesquisa.ItemIndex = 0 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND ( FCFO.NOME LIKE ''%' + ePesquisa.Text + '%'' OR FCFO.NOMEFANTASIA LIKE ''%' + ePesquisa.Text + '%'' )'
    else if cbPesquisa.ItemIndex = 1 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND FCFO.CIDADE LIKE ''%' + ePesquisa.Text + '%'''
    else if cbPesquisa.ItemIndex = 2 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND FCFO.CGCCFO LIKE ''%' + ePesquisa.Text + '%'''
    else if cbPesquisa.ItemIndex = 3 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND FCFO.CODETD LIKE ''%' + ePesquisa.Text + '%'''
    else if cbPesquisa.ItemIndex = 4 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND FCFO.CODCFO LIKE ''%' + ePesquisa.Text + '%'''
    else if cbPesquisa.ItemIndex = 5 then
      sqlCliente.CommandText := sqlPadraoCliente + ' AND FCFO.TELEFONE LIKE ''%' + ePesquisa.Text + '%''';

    cdsCliente.Open;
  end;

end;

end.
