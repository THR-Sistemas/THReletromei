unit untCadRepresentante;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls,DB;

type
  TfrmCadRepresentante = class(TfrmBaseCad)
    DbEdtId: TDBEdit;
    Label6: TLabel;
    DBEdtDescricao: TDBEdit;
    Label7: TLabel;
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
  frmCadRepresentante: TfrmCadRepresentante;

implementation

{$R *.dfm}

uses udmRepresentante, untPrincipal, untFuncoes;

procedure TfrmCadRepresentante.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadRepresentante := nil;
end;

procedure TfrmCadRepresentante.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := DmRepresentante.cdsRepresentante;
end;

procedure TfrmCadRepresentante.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadRepresentante.fValidaCampos: boolean;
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

procedure TfrmCadRepresentante.pCancelar;
begin
  inherited;
  with dmRepresentante.cdsRepresentante do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadRepresentante.pEditar;
begin
  inherited;
  with dmRepresentante.cdsRepresentante do
    if (FieldByName('IDRepresentante').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadRepresentante.pExcluir;
begin
  inherited;
  with dmRepresentante.cdsRepresentante do
    if (FieldByName('IDRepresentante').AsInteger > 0) then
    begin
      Delete;
      if (ApplyUpdates(0) > 0) then
        raise Exception.Create('Erro ao excluir registro');
    end;
end;

Function TfrmCadRepresentante.pGravar:Boolean;
begin
  inherited;
  result := false;
  with dmRepresentante.cdsRepresentante do
  begin
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadRepresentante.pNovo;
begin
  inherited;
  with dmRepresentante.cdsRepresentante do
    if (State in [dsBrowse]) then
      Append
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadRepresentante.pRefresh;
var
  chv :Integer;
begin
  inherited;
  with dmRepresentante.cdsRepresentante do
  begin
    chv := FieldByName('IDRepresentante').AsInteger;
    Close;
    Params[0].Value := fGetColigada;
    Open;
    Locate('IDRepresentante', chv, []);
  end;
end;

procedure TfrmCadRepresentante.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A070402.Enabled;
  btnEditar.Enabled := frmprincipal.A070403.Enabled;
  DMRepresentante.DsRepresentante.AutoEdit := frmprincipal.A070403.Enabled;
  btnExcluir.Enabled := frmprincipal.A070404.Enabled;
  btnConfirmar.Enabled := frmprincipal.A070401.Enabled;
end;

end.
