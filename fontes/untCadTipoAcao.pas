unit untCadTipoAcao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls,DB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxNavigator;

type
  TfrmCadTipoAcao = class(TfrmBaseCad)
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    DbEdtId: TDBEdit;
    DBEdtDescricao: TDBEdit;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    lblScript: TLabel;
    Resultados: TGroupBox;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    Panel3: TPanel;
    btnEditResult: TJvXPButton;
    btnAddResult: TJvXPButton;
    btdExcluiResult: TJvXPButton;
    cxGrid1DBTableView1NSEQ: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddResultClick(Sender: TObject);
    procedure btnEditResultClick(Sender: TObject);
    procedure btdExcluiResultClick(Sender: TObject);
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    //
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    //--
    Function fValidaCampos :boolean; override;
    Function pGravar:Boolean; override;
    procedure pCancelar; override;
    procedure pAbreForm;
  end;

var
  frmCadTipoAcao: TfrmCadTipoAcao;

implementation

{$R *.dfm}

uses udmTipoAcao, untPrincipal, untFuncoes,untConfResultAcao;

procedure TfrmCadTipoAcao.btdExcluiResultClick(Sender: TObject);
begin
  inherited;
   with dmTipoAcao.cdsResulTipoAcao do
    if (FieldByName('NSEQ').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

procedure TfrmCadTipoAcao.btnAddResultClick(Sender: TObject);
begin
  inherited;
  if DmTipoAcao.cdsResulTipoAcao.State = dsBrowse then
    DmTipoAcao.cdsResulTipoAcao.Append;
  pAbreForm;
end;

procedure TfrmCadTipoAcao.btnEditResultClick(Sender: TObject);
begin
  inherited;
  pAbreForm;
end;

procedure TfrmCadTipoAcao.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  btnEditResultClick(nil);
end;

procedure TfrmCadTipoAcao.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadTipoAcao := nil;
end;

procedure TfrmCadTipoAcao.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmTipoAcao.cdsTipoAcao;
end;

procedure TfrmCadTipoAcao.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadTipoAcao.fValidaCampos: boolean;
  var
  erro :string;
begin
  result := true;
  erro := '';
  if (DbEdtDescricao.Text = '') then
    erro := erro + 'Informar a Descrição;'+#13;

  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end;
end;

procedure TfrmCadTipoAcao.pAbreForm;
begin
  Application.CreateForm(TfrmConfResultAcao, frmConfResultAcao);
  frmConfResultAcao.ShowModal;
end;

procedure TfrmCadTipoAcao.pCancelar;
begin
  inherited;
  with dmTipoAcao.cdsTipoAcao do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadTipoAcao.pEditar;
begin
  inherited;
  with dmTipoAcao.cdsTipoAcao do
    if (FieldByName('IDTipoAcao').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadTipoAcao.pExcluir;
begin
  inherited;
  with dmTipoAcao.cdsTipoAcao do
    if (FieldByName('IDTipoAcao').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadTipoAcao.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmTipoAcao.cdsTipoAcao do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;

{  with dmTipoAcao.cdsResulTipoAcao do
  begin
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir itens do registro');
    result := true;
  end;           }
end;

procedure TfrmCadTipoAcao.pNovo;
begin
  inherited;
  with dmTipoAcao.cdsTipoAcao do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadTipoAcao.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmTipoAcao.cdsTipoAcao do
  begin
    chv := FieldByName('IDTipoAcao').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDTipoAcao', chv, []);
  end;
end;

procedure TfrmCadTipoAcao.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070202.Enabled;
  btnEditar.Enabled := frmprincipal.A070203.Enabled;
  DmTipoAcao.DsTipoAcao.AutoEdit := frmprincipal.A070203.Enabled;
  btnExcluir.Enabled := frmprincipal.A070204.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070201.Enabled;
end;


end.
