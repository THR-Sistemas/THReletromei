unit untVisaoClientesInativos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseVisao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, Vcl.StdCtrls,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.ComCtrls, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, JvLabel, Vcl.ExtCtrls;

type
  TfrmVisaoClientesInativos = class(TfrmBaseVisao)
    cxGrid1DBTableView1CODCOLIGADA: TcxGridDBColumn;
    cxGrid1DBTableView1CODCFO: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1CGCCFO: TcxGridDBColumn;
    cxGrid1DBTableView1INSCRESTADUAL: TcxGridDBColumn;
    cxGrid1DBTableView1PAGREC: TcxGridDBColumn;
    cxGrid1DBTableView1RUA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMERO: TcxGridDBColumn;
    cxGrid1DBTableView1COMPLEMENTO: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRRO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADE: TcxGridDBColumn;
    cxGrid1DBTableView1CODETD: TcxGridDBColumn;
    cxGrid1DBTableView1CEP: TcxGridDBColumn;
    cxGrid1DBTableView1TELEFONE: TcxGridDBColumn;
    cxGrid1DBTableView1RUAPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1COMPLEMENTOPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRROPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADEPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1CODETDPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1CEPPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1TELEFONEPGTO: TcxGridDBColumn;
    cxGrid1DBTableView1RUAENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1NUMEROENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1COMPLEMENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1BAIRROENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1CIDADEENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1CODETDENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1CEPENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1TELEFONEENTREGA: TcxGridDBColumn;
    cxGrid1DBTableView1FAX: TcxGridDBColumn;
    cxGrid1DBTableView1TELEX: TcxGridDBColumn;
    cxGrid1DBTableView1EMAIL: TcxGridDBColumn;
    cxGrid1DBTableView1CONTATO: TcxGridDBColumn;
    cxGrid1DBTableView1CODTCF: TcxGridDBColumn;
    cxGrid1DBTableView1ATIVO: TcxGridDBColumn;
    cxGrid1DBTableView1LIMITECREDITO: TcxGridDBColumn;
    cxGrid1DBTableView1VALORULTIMOLAN: TcxGridDBColumn;
    cxGrid1DBTableView1TIPOINSCRCNAB: TcxGridDBColumn;
    cxGrid1DBTableView1DATAULTALTERACAO: TcxGridDBColumn;
    cxGrid1DBTableView1DATACRIACAO: TcxGridDBColumn;
    cxGrid1DBTableView1ULTIMOMOVIMENTO: TcxGridDBColumn;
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
  frmVisaoClientesInativos: TfrmVisaoClientesInativos;

implementation

{$R *.dfm}

uses untCadFCFO, udmClientesInativos, untFuncoes, untPrincipal, udmPrincipal;

{ TfrmVisaoClientesInativos }

procedure TfrmVisaoClientesInativos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
{  if frmCadFCFO <> nil then
    frmCadFCFO.Close; }

  frmVisaoClientesInativos := nil;
  FreeAndNil(dmClientesInativos);
end;

procedure TfrmVisaoClientesInativos.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmClientesInativos, dmClientesInativos);
  cdsPad := dmClientesInativos.cdsFCFO;
  sqlPad := dmClientesInativos.sqlFCFO;
  Tabela := 'FCFO';
end;

procedure TfrmVisaoClientesInativos.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
end;



procedure TfrmVisaoClientesInativos.pAbrirTela;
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

procedure TfrmVisaoClientesInativos.pEditar;
begin
  inherited;
  if (dmClientesInativos.cdsFCFO.RecNo <= 0) then
    Exit;

  //pAbrirTela;

  if dmClientesInativos.cdsFCFO.State <> dsBrowse then
    frmCadFCFO.btnCancelarClick(self);
end;

procedure TfrmVisaoClientesInativos.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmClientesInativos do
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

procedure TfrmVisaoClientesInativos.pNovo;
begin
  inherited;
  pAbrirTela;
end;

procedure TfrmVisaoClientesInativos.pRefresh;
var
  chv, txt :String;
begin
  inherited;

  chv := '';

  with dmClientesInativos do
  begin
    if Active then
      chv := cdsFCFO.FieldByName('CODCFO').AsString;

    cdsFCFO.Close;

    cdsFCFO.Params.ParamByName('PCOLIGADA').AsInteger := fGetColigada;
    cdsFCFO.Params.ParamByName('IDCRMUSUARIO').AsInteger := fGetIdUsuario;
    cdsFCFO.Open;

    if (chv <> '') then
      cdsFCFO.Locate('CODCFO', chv, []);
  end;

  pRegistros;
end;

procedure TfrmVisaoClientesInativos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060501.Enabled;
  btnEditar.Enabled := frmPrincipal.A060503.Enabled;
  dmClientesInativos.dtsFCFO.AutoEdit := frmPrincipal.A060503.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060504.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060505.Enabled;
  Panel1.Enabled := frmPrincipal.A060506.Enabled;
end;



end.
