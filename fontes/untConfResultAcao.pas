unit untConfResultAcao;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseConfirmacao, Vcl.StdCtrls,
  Vcl.Mask, Vcl.DBCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls,DB;

type
  TfrmConfResultAcao = class(TfrmBaseConfirmacao)
    Label6: TLabel;
    Label7: TLabel;
    DbEdtId: TDBEdit;
    DBEdtDescricao: TDBEdit;
  private
    { Private declarations }
  public
    { Public declarations }
    Function fAcaoOk:boolean; override;
    Function fAcaoCancelar:boolean; override;
  end;

var
  frmConfResultAcao: TfrmConfResultAcao;

implementation

{$R *.dfm}

uses udmTipoAcao;

{ TfrmConfResultAcao }

function TfrmConfResultAcao.fAcaoCancelar: boolean;
begin
  result := True;
  if DmTipoAcao.cdsResulTipoAcao.State in [dsInsert,dsEdit] then
    DmTipoAcao.cdsResulTipoAcao.Cancel;
end;

function TfrmConfResultAcao.fAcaoOk: boolean;
var Erro :String;

begin
  erro := '';
  //
  if (DBEdtDescricao.Text = '') then
    erro := erro + 'Informar a Descrição do Resultado;'+#13;

  //
  if (erro <> '') then
  begin
    MessageDlg(Erro+'Corrija os erros acima e tente novamente.', mtInformation, [mbOK], 0);
    result := false;
  end
  else
  begin
  if DmTipoAcao.cdsResulTipoAcao.State in [dsInsert,dsEdit] then
    dmTipoAcao.cdsResulTipoAcao.Post;
    result := true;
  end;
end;

end.
