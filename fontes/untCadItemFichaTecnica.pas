unit untCadItemFichaTecnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, Vcl.StdCtrls, Vcl.Mask,
  Vcl.DBCtrls, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore, JvXPButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls;

type
  TfrmCadItemFicha = class(TfrmBaseCad)
    PageControl2: TPageControl;
    tsIdentificacao: TTabSheet;
    GroupBox4: TGroupBox;
    Label3: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label22: TLabel;
    Label12: TLabel;
    Label35: TLabel;
    dbQuantidade: TDBEdit;
    dbValorQuilo: TDBEdit;
    dbValorDesconto: TDBEdit;
    txtVlrTotalDesc: TEdit;
    dbe_DESCRICAO: TDBEdit;
    db_desenho: TDBEdit;
    Label4: TLabel;
    db_chapa: TDBEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbe_DESCRICAOExit(Sender: TObject);
  private
    { Private declarations }
  public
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
  frmCadItemFicha: TfrmCadItemFicha;

implementation

uses udmPedido, Data.DB,untPrincipal,untFuncoes;

{$R *.dfm}

{ TfrmBaseCad1 }

procedure TfrmCadItemFicha.dbe_DESCRICAOExit(Sender: TObject);
begin
  inherited;
  Pesquisa(dmPedido.cdsItemFicha, 'CRMFICHATECNICA', 'IDFICHATECNICA', ['FICHA','DESENHO','CHAPA'],['DESCRICAO','DESENHO','CHAPA'],['Descrição','Desenho', 'Chapa'], '', Sender, false, true);
end;

procedure TfrmCadItemFicha.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadItemFicha <> nil then
    frmCadItemFicha := nil;
end;

procedure TfrmCadItemFicha.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmPedido.cdsItemFicha;
end;

procedure TfrmCadItemFicha.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
end;

function TfrmCadItemFicha.fValidaCampos: boolean;
var
  erro: string;
begin
  result := true;
  erro := '';

  if dbe_descricao.Text = ''  then
    erro := erro + 'Ficha' + #13;
   if dbQuantidade.Text = ''  then
    Erro := Erro + 'Quantidade' + #13;


  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadItemFicha.pCancelar;
begin
  inherited;
  dmPedido.cdsItemFicha.Cancel;
  dmPedido.cdsItemFicha.RevertRecord;
end;

procedure TfrmCadItemFicha.pEditar;
begin
  inherited;
   with dmPedido.cdsItemFicha do
    if (FieldByName('IDITEM').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadItemFicha.pExcluir;
begin
  inherited;

end;

function TfrmCadItemFicha.pGravar: boolean;
begin
  result := false;
  with dmPedido do
  begin
    cdsItemFicha.Post;
    if (cdsItemFicha.ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;
  end;
end;

procedure TfrmCadItemFicha.pNovo;
begin
  inherited;
  with dmPedido.cdsItemFicha do
  if (State in [dsBrowse]) then
     Append
  else if (State in [dsInsert, dsEdit]) then
    raise Exception.Create('Erro salve o registro antes')
  else // if State in [dsInactive] then
    raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadItemFicha.pRefresh;
var
  chv: integer;
begin
  inherited;

  with dmPedido.cdsItemFicha do
  begin
    chv := FieldByName('IDITEM').AsInteger;
    Close;
    Open;
    Locate('IDITEM', chv, []);
  end;
end;

procedure TfrmCadItemFicha.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmPrincipal.A060401.Enabled ;
  btnConfirmar.Enabled := frmPrincipal.A060402.Enabled;
  btnEditar.Enabled := frmPrincipal.A060403.Enabled ;
  dmPedido.dtsPedido.AutoEdit := frmPrincipal.A060403.Enabled;
  btnExcluir.Enabled := frmPrincipal.A060404.Enabled ;
  btnAtualizar.Enabled := frmPrincipal.A060405.Enabled;
end;

end.
