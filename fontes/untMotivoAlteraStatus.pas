unit untMotivoAlteraStatus;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.DBCtrls;

type
  TfrmMotivoAlteraStatus = class(TfrmBaseConfirmacao)
    dbMotivo: TDBMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmMotivoAlteraStatus: TfrmMotivoAlteraStatus;

implementation

{$R *.dfm}

uses udmPedido, untFuncoes;

procedure TfrmMotivoAlteraStatus.btnConfirmarClick(Sender: TObject);
var SQL: String;
begin
  inherited;

  SQL := 'INSERT INTO CRMMOVIMENTOSTATUS(CODCOLIGADA, ' +
         '                               IDMOV, ' +
         '                               IDCRMMOVIMENTOSTATUS, ' +
         '                               STATUSANTIGO, ' +
         '                               STATUSNOVO, ' +
         '                               MOTIVO, ' +
         '                               DATA, ' +
         '                               USUARIO ' +
         ') VALUES(' +
                                         IntToStr(dmPedido.cdsPedidoCODCOLIGADA.AsInteger) + ', ' +
                                         IntToStr(dmPedido.cdsPedidoIDMOV.AsInteger) + ', ' +
                                         IntToStr(GeraCodigo('IDCRMMOVIMENTOSTATUS', 'C')) + ', ' +
                                         QuotedStr(dmPedido.StatusAntigo) + ', ' +
                                         QuotedStr(dmPedido.StatusNovo) + ', ' +
                                         QuotedStr(dbMotivo.Text) + ', ' +
                                         QuotedStr(FormatDateTime('YYYY-MM-DD HH:NN:SS', Now)) + ', ' +
                                         QuotedStr(fGetNomeUsuario) +

         ')';

  pExec(SQL);
end;

function TfrmMotivoAlteraStatus.fAcaoCancelar: boolean;
begin
  result := true;
end;

function TfrmMotivoAlteraStatus.fAcaoOk: boolean;
begin
   result := true;
end;

procedure TfrmMotivoAlteraStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmMotivoAlteraStatus := nil;
end;

procedure TfrmMotivoAlteraStatus.FormShow(Sender: TObject);
begin
  inherited;
  dbMotivo.SetFocus;
end;

end.
