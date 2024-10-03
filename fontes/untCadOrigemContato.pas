unit untCadOrigemContato;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls,DB;

type
  TfrmCadOrigemContato = class(TfrmBaseCad)
    Label6: TLabel;
    Label7: TLabel;
    DbEdtId: TDBEdit;
    DBEdtDescricao: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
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
  end;

var
  frmCadOrigemContato: TfrmCadOrigemContato;

implementation

{$R *.dfm}

uses udmOrigemContato, untPrincipal,untFuncoes;

{ TfrmCadOrigemContato }

procedure TfrmCadOrigemContato.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadOrigemContato := nil;
end;

procedure TfrmCadOrigemContato.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmOrigemContato.cdsOrigemContato;
end;

procedure TfrmCadOrigemContato.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadOrigemContato.fValidaCampos: boolean;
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

procedure TfrmCadOrigemContato.pCancelar;
begin
  inherited;
  with dmOrigemContato.cdsOrigemContato do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadOrigemContato.pEditar;
begin
  inherited;
  with dmOrigemContato.cdsOrigemContato do
    if (FieldByName('IDOrigemContato').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadOrigemContato.pExcluir;
begin
  inherited;
  with dmOrigemContato.cdsOrigemContato do
    if (FieldByName('IDOrigemContato').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadOrigemContato.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmOrigemContato.cdsOrigemContato do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadOrigemContato.pNovo;
begin
  inherited;
  with dmOrigemContato.cdsOrigemContato do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadOrigemContato.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmOrigemContato.cdsOrigemContato do
  begin
    chv := FieldByName('IDOrigemContato').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDOrigemContato', chv, []);
  end;
end;

procedure TfrmCadOrigemContato.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070502.Enabled;
  btnEditar.Enabled := frmprincipal.A070503.Enabled;
  dmOrigemContato.DsOrigemContato.AutoEdit := frmprincipal.A070503.Enabled;
  btnExcluir.Enabled := frmprincipal.A070504.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070501.Enabled;
end;

end.
