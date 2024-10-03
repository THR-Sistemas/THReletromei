unit untVisaoMensagem;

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
  TfrmVisaoMensagem = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1CODMEN: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn;
    cxGrid1DBTableView1DESCRICAOMEMO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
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
  frmVisaoMensagem: TfrmVisaoMensagem;

implementation

{$R *.dfm}

uses udmMensagem, untCadMensagem, untFuncoes, untPrincipal;

{ TfrmVisaoMensagem }

procedure TfrmVisaoMensagem.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if frmCadMensagem <> nil then
    frmCadMensagem.Close;

  frmVisaoMensagem := nil;
  FreeAndNil(dmMensagem);
end;

procedure TfrmVisaoMensagem.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmMensagem, dmMensagem);
  cdsPad := dmMensagem.cdsMensagem;
  sqlPad := dmMensagem.sqlMensagem;
  Tabela := 'CRMMENSAGEM';
end;

procedure TfrmVisaoMensagem.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  dmMensagem.cdsMensagem.Open;
end;

procedure TfrmVisaoMensagem.pAbrirTela;
begin
  if frmCadMensagem <> nil then
    frmCadMensagem.Show
  else
  begin
    Application.CreateForm(TfrmCadMensagem, frmCadMensagem);
    frmCadMensagem.Show;
  end;
end;

procedure TfrmVisaoMensagem.pEditar;
begin
  inherited;
  if (dmMensagem.cdsMensagem.RecNo <= 0) then
    Exit;

  pAbrirTela;

  if dmMensagem.cdsMensagem.State <> dsBrowse then
    frmCadMensagem.btnCancelarClick(self);
end;

procedure TfrmVisaoMensagem.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmMensagem do
  begin
    Try
      txt := ' DELETE FROM CRMMENSAGEM ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODMEN = ' + QuotedStr(cdsMensagemCODMEN.AsString);
      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

procedure TfrmVisaoMensagem.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoMensagem.pRefresh;
var
  chv:String;
begin
  inherited;

  chv := '';

  with dmMensagem do
  begin
    if Active then
      chv := cdsMensagem.FieldByName('CODMEN').AsString;

    cdsMensagem.Close;
    cdsMensagem.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsMensagem.Open;

    if (chv <> '') then
      cdsMensagem.Locate('CODMEN', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoMensagem.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060101.Enabled;
  btnEditar.Enabled := frmPrincipal.A060103.Enabled;
  dmMensagem.dtsMensagem.AutoEdit := frmPrincipal.A060103.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060104.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060105.Enabled;
  Panel1.Enabled := frmPrincipal.A060106.Enabled;
end;

end.
