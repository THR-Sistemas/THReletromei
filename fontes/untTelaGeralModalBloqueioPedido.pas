unit untTelaGeralModalBloqueioPedido;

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
  Vcl.DBCtrls, Vcl.StdCtrls;

type
  TfrmTelaGeralModalBloqueioPedido = class(TfrmBaseTelaGeralModal)
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbUsuario: TDBText;
    dbData: TDBText;
    dbMotivoBloqueio: TDBMemo;
    procedure FormShow(Sender: TObject);
    procedure btOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    idMovBloq, vBloq: integer;
    bloquear: boolean;
  end;

var
  frmTelaGeralModalBloqueioPedido: TfrmTelaGeralModalBloqueioPedido;

implementation

{$R *.dfm}

uses udmTelaGeralModalBloqueioPedido, untFuncoes;

procedure TfrmTelaGeralModalBloqueioPedido.btOKClick(Sender: TObject);
var
  txt: string;
begin
  inherited;
  if bloquear then
  begin
    if dbMotivoBloqueio.Text = '' then
    begin
      Application.MessageBox(' Aviso: Informe o Motivo do Bloqueio!','CRMi',mb_ok+MB_ICONQUESTION);
      exit;
    end;

    txt := ' UPDATE CRMMOVIMENTO SET STATUSORIGINAL = STATUS ' +
           ' ,MOTIVOBLOQUEIO = ''' + dbMotivoBloqueio.Text + '''' +
           ' ,USUARIOBLOQUEIO = ' + UpperCase( QuotedStr( fGetUsuario ) ) +
           ' ,DATABLOQUEIO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW))) +
           ' ,STATUS = ''Bloqueado'' WHERE IDMOV = ' + IntToStr(idMovBloq);
    pExec(txt);

    Application.MessageBox('Pedido Bloqueado com Sucesso!', 'CRMi', MB_ICONEXCLAMATION);
  end
  else
  begin
    if dbMotivoBloqueio.Text = '' then
    begin
      Application.MessageBox(' Aviso: Informe o Motivo do Desbloqueio!','CRMi',mb_ok+MB_ICONQUESTION);
      exit;
    end;

    txt := ' UPDATE CRMMOVIMENTO SET ' +
           ' MOTIVODESBLOQUEIO = ''' + dbMotivoBloqueio.Text + '''' +
           ' ,USUARIODESBLOQUEIO = ' + UpperCase( QuotedStr( fGetUsuario ) ) +
           ' ,DATADESBLOQUEIO = ' + QuotedStr(FormatDateTime('MM/DD/YYYY', trunc(NOW))) +
           ' ,STATUS = STATUSORIGINAL ' +
           ' ,STATUSORIGINAL = '''' ' +
           ' WHERE IDMOV = ' + IntToStr(idMovBloq);
    pExec(txt);
    Application.MessageBox('Pedido Desbloqueado com Sucesso!', 'CRMi', MB_ICONEXCLAMATION);
  end;

  Close;
end;

procedure TfrmTelaGeralModalBloqueioPedido.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmTelaGeralModalBloqueioPedido := nil;
  FreeAndNil(dmTelaGeralModalBloqueioPedido);
end;

procedure TfrmTelaGeralModalBloqueioPedido.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalBloqueioPedido, dmTelaGeralModalBloqueioPedido);
end;

procedure TfrmTelaGeralModalBloqueioPedido.FormShow(Sender: TObject);
begin
  inherited;
  btAtualizar.Visible := false;
  btAplicar.Visible  := false;
  btPesquisar.Visible := false;

  if bloquear then
  begin
    Caption := ' Motivo do Bloqueio do Pedido ';
    lbl1.Caption := 'Usuário Bloqueio';
    lbl2.Caption := 'Data Bloqueio';
    dbMotivoBloqueio.DataField := 'MOTIVOBLOQUEIO';
    dbUsuario.DataField := 'USUARIOBLOQUEIO';
    dbData.DataField := 'DATABLOQUEIO';
  end
  else
  begin
    Caption := ' Motivo do Desbloqueio do Pedido ';
    lbl1.Caption := 'Usuário Desbloqueio';
    lbl2.Caption := 'Data Desbloqueio';
    dbMotivoBloqueio.DataField := 'MOTIVODESBLOQUEIO';
    dbUsuario.DataField := 'USUARIODESBLOQUEIO';
    dbData.DataField := 'DATADESBLOQUEIO';
  end;

  with dmTelaGeralModalBloqueioPedido do
  begin
    cdsMotivoBloqueio.Close;
    cdsMotivoBloqueio.Params[0].Value := idMovBloq;
    cdsMotivoBloqueio.Open;
  end;

  dbMotivoBloqueio.ReadOnly := (vBloq = 0);

end;

end.
