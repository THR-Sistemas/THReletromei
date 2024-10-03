unit untCadFCFOVinculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, Data.DB;

type
  TfrmCadFCFOVinculo = class(TfrmBaseCad)
    Label3: TLabel;
    dbe_CODNAT: TDBEdit;
    dbe_NOME: TDBEdit;
    procedure dbe_CODNATExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function fValidaCampos: boolean; override;
    procedure pCancelar; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    function pGravar: boolean; override;
    procedure pNovo; override;
    procedure pRefresh; override;
    procedure pSetaDireitos; override;
  end;

var
  frmCadFCFOVinculo: TfrmCadFCFOVinculo;

implementation

{$R *.dfm}

uses udmFCFO, untFuncoes, untPrincipal;

procedure TfrmCadFCFOVinculo.dbe_CODNATExit(Sender: TObject);
var
  nColigada: integer;
begin
  inherited;
  if TDBEdit(Sender).Modified then
    with dmFCFO do
    begin
      nColigada := cdsFCFODEFCODCOLIGADA.AsInteger;
      if cdsFCFOCODETD.AsString = 'SP' then
        Pesquisa(cdsFCFOVinculo, 'DNATUREZA','IDNAT',['CODNAT','NOMENAT','IDNAT'],['CODNAT','NOME','IDNAT'],['Código','Descrição','Id'], ' AND (CODCOLIGADA = ' + IntToStr(nColigada) + ' ) AND CODETD = ''SP'' AND CODNAT LIKE ''5%'' ', Sender, false, false)
      else
        Pesquisa(cdsFCFOVinculo, 'DNATUREZA','IDNAT',['CODNAT','NOMENAT','IDNAT'],['CODNAT','NOME','IDNAT'],['Código','Descrição','Id'], ' AND (CODCOLIGADA = ' + IntToStr(nColigada) + ' ) AND CODETD IS NULL AND CODNAT LIKE ''6%'' AND LEN(CODNAT) = 8 ', Sender, false, false)
    end;
  dbe_CODNAT.Modified := false;
  dbe_NOME.Modified := false;
end;

procedure TfrmCadFCFOVinculo.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadFCFOVinculo := nil;
end;

procedure TfrmCadFCFOVinculo.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmFCFO.cdsFCFOVinculo;
end;

procedure TfrmCadFCFOVinculo.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadFCFOVinculo.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if dbe_CODNAT.Text = '' then
    erro := erro + 'Natureza' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadFCFOVinculo.pCancelar;
begin
  inherited;
  with dmFCFO.cdsFCFOVinculo do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadFCFOVinculo.pEditar;
begin
  inherited;
  with dmFCFO.cdsFCFOVinculo do
  begin
    if dmFCFO.RetornaNaturezaMovimento(FieldByName('CODCFO').AsString, FieldByName('IDNAT').asInteger) > 0 then
    begin
      Application.MessageBox('NÃO PODE ALTERAR REGISTRO RELACIONADO !!!', 'CRMi', MB_ICONWARNING);
      exit;
    end;
    if (FieldByName('IDNAT').AsInteger > 0) then
      Edit;
  end;
end;

procedure TfrmCadFCFOVinculo.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmFCFO do
  begin
    Try
      txt := ' DELETE FROM CRMVINCULANATUREZA ' +
             '  WHERE ((CODCOLIGADA = ' + inttostr(fGetColigada)+') OR (CODCOLIGADA = 0)) '+
             '    AND CODCFO = ' + QuotedStr(cdsFCFOVinculoCODCFO.AsString) +
             '    AND IDNAT  = ' + IntToStr(cdsFCFOVinculoIDNAT.AsInteger);

      pExec(txt);

      btnAtualizarClick(Nil);
    Except
    End;
  end;
end;

function TfrmCadFCFOVinculo.pGravar: boolean;
begin
  result := false;
  with dmFCFO do
  begin
    if cdsFCFOVinculo.State = dsInsert then
    begin
      if ExisteNaturezaVinculada(cdsFCFOVinculoCODCOLIGADA.AsInteger,
                                 cdsFCFOVinculoIDNAT.AsInteger,
                                 cdsFCFOCODCFO.AsString) then
      begin
        Application.MessageBox('Natureza já está vinculada! Favor verificar.','CRMi', MB_ICONWARNING);
        exit;
      end;
    end;
    cdsFCFOVinculo.Post;
    if (cdsFCFOVinculo.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');

    result := true;
  end;
end;

procedure TfrmCadFCFOVinculo.pNovo;
begin
  inherited;
  with dmFCFO.cdsFCFOVinculo do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadFCFOVinculo.pRefresh;
var
  chv: integer;
begin
  inherited;
  with dmFCFO.cdsFCFOVinculo do
  begin
    chv := FieldByName('IDNAT').AsInteger;
    Close;
    Open;
    Locate('IDNAT', chv, []);
  end;
end;

procedure TfrmCadFCFOVinculo.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060501.Enabled;
  btnEditar.Enabled := frmPrincipal.A060503.Enabled;
  dmFCFO.dtsFCFO.AutoEdit := frmPrincipal.A060503.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060504.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A060505.Enabled;
end;

end.
