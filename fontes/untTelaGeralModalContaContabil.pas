unit untTelaGeralModalContaContabil;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
  JvExStdCtrls, JvEdit, JvValidateEdit, JvDBLookup, Vcl.Mask, Vcl.DBCtrls,
  Data.DB;

type
  TfrmTelaGeralModalContaContabil = class(TfrmBaseTelaGeralModal)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    dbPerc: TJvValidateEdit;
    edtNatureza: TEdit;
    dbe_DESCRICAO: TDBEdit;
    dbe_CODCONTA: TDBEdit;
    dbe_REDUZIDO: TDBEdit;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbe_REDUZIDOExit(Sender: TObject);
    procedure btOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalContaContabil: TfrmTelaGeralModalContaContabil;

implementation

{$R *.dfm}

uses udmTelaGeralModalContaContabil, untFuncoes;

procedure TfrmTelaGeralModalContaContabil.btOKClick(Sender: TObject);
begin
  inherited;

  with dmTelaGeralModalContaContabil do
  begin
    if cdsConta.State in [dsEdit, dsInsert] then
      begin
        IF dbe_CODCONTA.Text = '' THEN
        BEGIN
          Application.MessageBox('Aviso: A Conta deve ser informada!','CRMi',mb_ok+MB_ICONQUESTION);
          exit;
        END;
        IF dbPerc.value = 0 THEN
        BEGIN
          Application.MessageBox('Aviso: O Percentual deve ser informado!','CRMi',mb_ok+MB_ICONQUESTION);
          exit;
        END;
      end;
      cdsContaPERCENTUAL.AsFloat := dbPerc.AsFloat;

      cdsConta.Post;
      Self.close;
  end;
end;

procedure TfrmTelaGeralModalContaContabil.dbe_REDUZIDOExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmTelaGeralModalContaContabil.cdsConta, 'CCONTA','CODCONTA',['CODCONTA','REDUZIDO','DESCRICAOCONTA','CODCOLCONTA','NATUREZA'],['CODCONTA','REDUZIDO','DESCRICAO','CODCOLIGADA','NATUREZA'],['Conta','Reduzido', 'Descrição', 'Coligada'], '', Sender, false, false);
    if (dbe_CODCONTA.Text <> '') and (dmTelaGeralModalContaContabil.cdsContaNATUREZA.AsInteger = 0) then
      edtNatureza.Text := 'CREDORA'
    else if (dbe_CODCONTA.Text <> '') and (dmTelaGeralModalContaContabil.cdsContaNATUREZA.AsInteger = 1) then
      edtNatureza.Text := 'DEVEDORA'
    else
      edtNatureza.Text := '';
  end;

  dbe_CODCONTA.Modified  := false;
  dbe_REDUZIDO.Modified  := false;
  dbe_DESCRICAO.Modified := false;
end;

procedure TfrmTelaGeralModalContaContabil.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmTelaGeralModalContaContabil := nil;
  FreeAndNil(dmTelaGeralModalContaContabil);
end;

procedure TfrmTelaGeralModalContaContabil.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmTelaGeralModalContaContabil, dmTelaGeralModalContaContabil);
end;

procedure TfrmTelaGeralModalContaContabil.FormShow(Sender: TObject);
begin
  inherited;
  btAtualizar.Visible := false;
  btAplicar.Visible := false;
  btPesquisar.Visible := false;
end;

end.
