unit untVisaoEstruturaVenda;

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
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoEstruturaVenda = class(TfrmBaseVisao)
    pnlEstrutura: TPanel;
    Label2: TLabel;
    Panel4: TPanel;
    Label3: TLabel;
    lblTotal: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    Splitter1: TSplitter;
    cxGridDBTableView1descricao: TcxGridDBColumn;
    cxGridDBTableView1valor: TcxGridDBColumn;
    cxGridDBTableView1qtde: TcxGridDBColumn;
    cxGridDBTableView1Total: TcxGridDBColumn;
    cxGridDBTableView1DESCRICAOVINCULADO: TcxGridDBColumn;
    cxGrid1DBTableView1codcoligada: TcxGridDBColumn;
    cxGrid1DBTableView1CODIGOPRD: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMNOFABRIC: TcxGridDBColumn;
    btnPrecos: TJvXPButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnPrimeiroClick(Sender: TObject);
    procedure btnAnteriorClick(Sender: TObject);
    procedure btnProximoClick(Sender: TObject);
    procedure btnUltimoClick(Sender: TObject);
    procedure btnLocalizarClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure cxGridDBTableView1DblClick(Sender: TObject);
    procedure btnPrecosClick(Sender: TObject);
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
  frmVisaoEstruturaVenda: TfrmVisaoEstruturaVenda;

implementation

{$R *.dfm}

uses untCadEstruturaVenda, udmEstruturaVenda, untFuncoes, untPrincipal;

{ TfrmVisaoEstruturaVenda }

procedure TfrmVisaoEstruturaVenda.btnAdicionarClick(Sender: TObject);
begin
  //inherited; não pode usar o evento da classe base, pois é outro dataset que será manipulado
  if  cxGridDBTableView1.DataController.DataSet.State <> dsBrowse then
      cxGridDBTableView1.DataController.DataSet.Cancel;
   cxGridDBTableView1.DataController.DataSet.Append;
   pNovo;
end;

procedure TfrmVisaoEstruturaVenda.btnAnteriorClick(Sender: TObject);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.btnLocalizarClick(Sender: TObject);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.btnPrecosClick(Sender: TObject);
var
  SavCursor: TCursor;
begin
  inherited;
  if Application.MessageBox('Rotina atualizará todos os Preços de Estruturas com Produtos Vinculados'+#13+'Deseja continuar?', 'CRMi', MB_YESNO) = mrYes then
  begin
    SavCursor := Screen.Cursor;
    Screen.Cursor := crHourGlass;
    try
      dmEstruturaVenda.pAtualizaPrecos;
      btnAtualizarClick(Sender);
    finally
      Screen.Cursor := SavCursor;
    end;
    Application.MessageBox('Preços atualizados com sucesso!', 'CRMi', MB_ICONINFORMATION);
  end;
end;

procedure TfrmVisaoEstruturaVenda.btnPrimeiroClick(Sender: TObject);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.btnProximoClick(Sender: TObject);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.btnUltimoClick(Sender: TObject);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.cxGrid1DBTableView1CellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  with dmEstruturaVenda do
    lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                            cdsProdutoIDPRD.AsInteger));
end;

procedure TfrmVisaoEstruturaVenda.cxGridDBTableView1DblClick(Sender: TObject);
begin
  inherited;
  cxGrid1DBTableView1DblClick(sender);
end;

procedure TfrmVisaoEstruturaVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadEstruturaVenda <> nil then
    frmCadEstruturaVenda.Close;

  frmVisaoEstruturaVenda := nil;
  FreeAndNil(dmEstruturaVenda);
end;

procedure TfrmVisaoEstruturaVenda.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmEstruturaVenda, dmEstruturaVenda);
  cdsPad := dmEstruturaVenda.cdsProduto;
  sqlPad := dmEstruturaVenda.sqlProduto;
  Tabela := 'TPRD';
end;

procedure TfrmVisaoEstruturaVenda.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;

procedure TfrmVisaoEstruturaVenda.pAbrirTela;
begin
  if frmCadEstruturaVenda <> nil then
    frmCadEstruturaVenda.Show
  else
  begin
    Application.CreateForm(TfrmCadEstruturaVenda, frmCadEstruturaVenda);
    frmCadEstruturaVenda.Show;
  end;
end;

procedure TfrmVisaoEstruturaVenda.pEditar;
begin
  inherited;
  if (dmEstruturaVenda.cdsEstruturaVenda.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmEstruturaVenda.cdsEstruturaVenda.State <> dsBrowse then
    frmCadEstruturaVenda.btnCancelarClick(self);
end;

procedure TfrmVisaoEstruturaVenda.pExcluir;
var
  txt :string;
begin
  inherited;

  with dmEstruturaVenda do
  begin
    txt := ' DELETE FROM crmEstruVenda ' +
           ' WHERE ID = ' + IntToStr(cdsEstruturaVendaID.AsInteger);

    pExec(txt);

    btnAtualizarClick(Nil);
  end;
end;

procedure TfrmVisaoEstruturaVenda.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoEstruturaVenda.pRefresh;
var
  chv,chv2:integer;
begin
  inherited;

  chv  := -1;
  chv2 := -1;

  with dmEstruturaVenda do
  begin
    if Active then
    begin
      chv  := cdsProduto.FieldByName('IDPRD').AsInteger;
      chv2 := cdsEstruturaVenda.FieldByName('ID').AsInteger;
    end;

    cdsProduto.Close;
    cdsProduto.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsProduto.Open;

    if (chv > -1) then
    begin
      cdsProduto.Locate('IDPRD', chv, []);
      cdsEstruturaVenda.Locate('ID', chv2, []);
    end;
  end;

  pRegistros;
end;

procedure TfrmVisaoEstruturaVenda.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061201.Enabled;
  btnEditar.Enabled := frmPrincipal.A061203.Enabled;
  dmEstruturaVenda.dtsEstruturaVenda.AutoEdit := frmPrincipal.A061203.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061204.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061205.Enabled;
  Panel1.Enabled := frmPrincipal.A061206.Enabled;
end;

end.
