unit untTelaGeralModalItensCom;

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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.StdCtrls,
  Vcl.DBCtrls, Vcl.Mask, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmTelaGeralModalItensCom = class(TfrmBaseTelaGeralModal)
    cxGrid4: TcxGrid;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridLevel3: TcxGridLevel;
    JvXPButton5: TJvXPButton;
    btnEditarItem: TJvXPButton;
    btnExcluir: TJvXPButton;
    pnlNovoItem: TJvCaptionPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    JvXPButton3: TJvXPButton;
    btnSairItens: TJvXPButton;
    btnSalvar: TJvXPButton;
    btnCancelar: TJvXPButton;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label1: TLabel;
    Label6: TLabel;
    dbQuantidade: TDBEdit;
    db_PRECO1: TDBEdit;
    dbVlTotal: TDBEdit;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    dbe_CODUNDCONTROLE: TDBEdit;
    DBE_CODIGOPRD: TDBEdit;
    DBMemo1: TDBMemo;
    cxGridDBTableView3QTDE: TcxGridDBColumn;
    cxGridDBTableView3OBS: TcxGridDBColumn;
    cxGridDBTableView3CODIGOAUXILIAR: TcxGridDBColumn;
    cxGridDBTableView3NOMEFANTASIA: TcxGridDBColumn;
    cxGridDBTableView3CODIGOPRD: TcxGridDBColumn;
    cxGridDBTableView3CODUND: TcxGridDBColumn;
    cxGridDBTableView3VALORUNITARIO: TcxGridDBColumn;
    cxGridDBTableView3VALORTOTAL: TcxGridDBColumn;
    cxGridDBTableView3Column1: TcxGridDBColumn;
    cxGridDBTableView3Column2: TcxGridDBColumn;
    cxGridDBTableView3Column3: TcxGridDBColumn;
    cxGridDBTableView3Column4: TcxGridDBColumn;
    Label2: TLabel;
    DBEdit1: TDBEdit;
    Label4: TLabel;
    DBEdit2: TDBEdit;
    Label10: TLabel;
    DBEdit3: TDBEdit;
    Label11: TLabel;
    DBEdit4: TDBEdit;
    procedure JvXPButton5Click(Sender: TObject);
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnSairItensClick(Sender: TObject);
    procedure btnEditarItemClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    function fValidaCampos :Boolean;
  public
    { Public declarations }
    BloqueioEdicao: Boolean;
  end;

var
  frmTelaGeralModalItensCom: TfrmTelaGeralModalItensCom;

implementation

{$R *.dfm}

uses udmTelaGeralModalItensCom,untFuncoes,udmPrincipal, udmPedido;

procedure TfrmTelaGeralModalItensCom.btnCancelarClick(Sender: TObject);
begin
  inherited;
  btnSairItensClick(nil);
end;

procedure TfrmTelaGeralModalItensCom.btnEditarItemClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmPedido.ExtraMudancas := 1;

  inherited;
  AlinharPanel(frmTelaGeralModalItensCom,pnlNovoItem,True);
  pnlNovoItem.Visible := True;
end;

procedure TfrmTelaGeralModalItensCom.btnExcluirClick(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  inherited;
  if Application.MessageBox('Tem certeza que deseja excluir este item comercial ?','CRM',MB_YESNO + MB_ICONQUESTION) = idyes  then
  begin
    dmTelaGeralModalItensCom.cdsItem.Delete;
    dmTelaGeralModalItensCom.cdsItem.ApplyUpdates(0);
  end;

  dmPedido.ExtraMudancas := 1;
end;

procedure TfrmTelaGeralModalItensCom.btnSairItensClick(Sender: TObject);
begin
  inherited;
  if dmTelaGeralModalItensCom.cdsItem.State in [dsInsert,dsEdit] then
    dmTelaGeralModalItensCom.cdsItem.Cancel;

  pnlNovoItem.Visible := False;
end;

procedure TfrmTelaGeralModalItensCom.btnSalvarClick(Sender: TObject);
begin
  inherited;
  if fValidaCampos then
  begin
    if dmTelaGeralModalItensCom.cdsItem.State in [dsInsert,dsEdit] then
      dmTelaGeralModalItensCom.cdsItem.Post;

    btnSairItensClick(nil);
  end;

end;

procedure TfrmTelaGeralModalItensCom.btOKClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmTelaGeralModalItensCom.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
   inherited;
  if TDBEdit(Sender).Modified then
    Pesquisa(dmTelaGeralModalItensCom.cdsItem, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','CODIGOPRD','DESCRICAO', 'CODUND', 'CODGRUPO', 'CODSUBGRUPO','IDPRDITEM', 'PESOLIQUIDO','VALORUNITARIO'],
                                      ['CODIGOAUXILIAR', 'NOMEFANTASIA','CODIGOPRD','DESCRICAO','CODUNDCONTROLE','CODTB2FAT','CODTB3FAT', 'IDPRD', 'PESOLIQUIDO','PRECO1'],
                                      ['Código Auxiliar','Nome Fantasia','Código Produto', 'Descrição', 'Unidade', 'Grupo', 'Sub-Grupo', 'ID', 'Peso','Vlr.Unit'],
                                       ' AND INATIVO <> 1  AND (CODIGOPRD LIKE ''02%'' OR CODIGOPRD LIKE ''03%'' OR CODIGOPRD LIKE ''06%'')', Sender, false, true);

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;

end;


procedure TfrmTelaGeralModalItensCom.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  FreeAndNil(dmTelaGeralModalItensCom);
end;


procedure TfrmTelaGeralModalItensCom.FormCreate(Sender: TObject);
begin
  inherited;

  BloqueioEdicao := False;
end;

procedure TfrmTelaGeralModalItensCom.FormShow(Sender: TObject);
begin
  btnEditarItem.Enabled := not BloqueioEdicao;
  JvXPButton5.Enabled := not BloqueioEdicao;
  btnExcluir.Enabled := not BloqueioEdicao;
end;

procedure TfrmTelaGeralModalItensCom.JvXPButton5Click(Sender: TObject);
begin
  if dmPedido.BloqueioEdicao then
  begin
    Application.MessageBox('Movimento em edição por outro usuário!', 'CRMi', MB_ICONWARNING);
    Exit;
  end;

  dmPedido.ExtraMudancas := 1;

  inherited;

  if dmTelaGeralModalItensCom.cdsItem.State in [dsInsert,dsEdit] then
    dmTelaGeralModalItensCom.cdsItem.Cancel;

  dmTelaGeralModalItensCom.cdsItem.Append;

  AlinharPanel(frmTelaGeralModalItensCom,pnlNovoItem,True);
  pnlNovoItem.Visible := True;
end;

function TfrmTelaGeralModalItensCom.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if Trim(dbe_NOMEFANTASIA.Text) = '' then
    erro := erro + 'Produto' + #13;

  if (Trim(dbQuantidade.Text) = '') or (dbQuantidade.Field.Value = '0') then
    erro := erro + 'Quantidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campo obrigatório:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := False;
  end;

end;


end.
