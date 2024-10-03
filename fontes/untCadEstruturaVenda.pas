unit untCadEstruturaVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls;

type
  TfrmCadEstruturaVenda = class(TfrmBaseCad)
    Label3: TLabel;
    edtColigada: TDBEdit;
    edtCodigo: TDBEdit;
    Label4: TLabel;
    Label5: TLabel;
    edtFantasia: TDBEdit;
    edtDescricaoPrd: TDBEdit;
    Label6: TLabel;
    Label7: TLabel;
    edtDescricao: TDBEdit;
    Label8: TLabel;
    edtValor: TDBEdit;
    edtQtde: TDBEdit;
    Label9: TLabel;
    Label10: TLabel;
    edtTotal: TDBEdit;
    labVinculado: TLabel;
    dbeVinculado: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure pSetaDireitos; override;
    procedure pNovo; override;
    procedure pEditar; override;
    procedure pExcluir; override;
    procedure pRefresh; override;
    function fValidaCampos: boolean; override;
    function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadEstruturaVenda: TfrmCadEstruturaVenda;

implementation

{$R *.dfm}

uses udmEstruturaVenda, Data.DB, untFuncoes, untPrincipal,
  untVisaoEstruturaVenda;

{ TfrmCadEstruturaVenda }

procedure TfrmCadEstruturaVenda.FormActivate(Sender: TObject);
begin
  inherited;
  edtDescricao.ReadOnly :=  (dmEstruturaVenda.cdsEstruturaVendaDESCRICAOVINCULADO.AsString <> '');
  labVinculado.Visible := (dmEstruturaVenda.cdsEstruturaVendaDESCRICAOVINCULADO.AsString <> '');
  dbeVinculado.Visible := (dmEstruturaVenda.cdsEstruturaVendaDESCRICAOVINCULADO.AsString <> '');
end;

procedure TfrmCadEstruturaVenda.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  frmCadEstruturaVenda := nil;
end;

procedure TfrmCadEstruturaVenda.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmEstruturaVenda.cdsEstruturaVenda;
end;

procedure TfrmCadEstruturaVenda.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  edtDescricao.SetFocus;
end;

function TfrmCadEstruturaVenda.fValidaCampos: boolean;
var erro: String;
begin
  result := true;
  erro := '';

  if edtCodigo.Text    = '' then
    erro := erro + 'Código' + #13;

  if not edtDescricao.ReadOnly then
    if edtDescricao.Text = '' then  erro := erro + 'Descrição' + #13;

  if dmEstruturaVenda.cdsEstruturaVendavalor.AsFloat <= 0 then
    erro := erro + 'Valor' + #13;

  if dmEstruturaVenda.cdsEstruturaVendaqtde.AsFloat <= 0 then
    erro := erro + 'Quantidade' + #13;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadEstruturaVenda.pCancelar;
begin
  inherited;
  with dmEstruturaVenda.cdsEstruturaVenda do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadEstruturaVenda.pEditar;
begin
  inherited;
  with dmEstruturaVenda.cdsEstruturaVenda do
    if (FieldByName('IDPRD').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadEstruturaVenda.pExcluir;
var
  txt :string;
begin
  inherited;

  with dmEstruturaVenda do
  begin
    txt := ' DELETE FROM crmEstruVenda ' +
           ' WHERE ID = ' + IntToStr(cdsEstruturaVendaID.AsInteger);

    pExec(txt);

    btnAtualizarClick(Nil);
  end;
end;

function TfrmCadEstruturaVenda.pGravar: boolean;
begin
  result := false;
  with dmEstruturaVenda do
  begin
    cdsEstruturaVenda.Post;
    if (cdsEstruturaVenda.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadEstruturaVenda.pNovo;
begin
  inherited;
  with dmEstruturaVenda.cdsEstruturaVenda do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadEstruturaVenda.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmEstruturaVenda do
  begin
    chv := cdsEstruturaVenda.FieldByName('ID').AsInteger;
    frmVisaoEstruturaVenda.lblTotal.Caption := FormatFloat('###,###,##0.00', CalculaTotalEstrutura(cdsProdutocodcoligada.AsInteger,
                                                                                                   cdsProdutoIDPRD.AsInteger));
    cdsEstruturaVenda.Locate('ID', chv, []);
  end;
end;

procedure TfrmCadEstruturaVenda.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A061201.Enabled;
  btnEditar.Enabled := frmPrincipal.A061203.Enabled;
  dmEstruturaVenda.dtsEstruturaVenda.AutoEdit := frmPrincipal.A061203.Enabled;
  btnExcluir.Enabled := frmPrincipal.A061204.Enabled;
  btnAtualizar.Enabled := frmPrincipal.A061205.Enabled;
end;

end.
