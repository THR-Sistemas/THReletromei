unit untCadItemSubPedido;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseCad, JvExControls, JvLabel,
  dxGDIPlusClasses, JvXPCore, JvXPButtons, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ExtCtrls, Vcl.Mask, Vcl.DBCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter, dxBarBuiltInMenu, cxPC, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, udmPedido;

type
  TfrmCadItemSubPedido = class(TfrmBaseCad)
    cxPageControl1: TcxPageControl;
    tsPadroes: TcxTabSheet;
    Label3: TLabel;
    dbe_CODIGOAUXILIAR: TDBEdit;
    dbe_NOMEFANTASIA: TDBEdit;
    txtVALOR: TDBEdit;
    Label4: TLabel;
    txtQTDE: TDBEdit;
    Label5: TLabel;
    txtTOTAL: TDBEdit;
    Label6: TLabel;
    tsExtras: TcxTabSheet;
    Label26: TLabel;
    edtDescri: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    tsBarramentos: TcxTabSheet;
    Label10: TLabel;
    DBEdit1: TDBEdit;
    Label11: TLabel;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    Label12: TLabel;
    cxDBTextEdit6: TcxDBTextEdit;
    Label13: TLabel;
    procedure dbe_CODIGOAUXILIARExit(Sender: TObject);
  private
    { Private declarations }
    TipoItem: Integer;
  public
    { Public declarations }
    constructor Create(Awner: TComponent; ATipoItem: Integer); reintroduce; overload;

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
  frmCadItemSubPedido: TfrmCadItemSubPedido;

implementation

{$R *.dfm}

uses untFuncoes, Data.DB;

{ TfrmCadItemSubPedido }

constructor TfrmCadItemSubPedido.Create(Awner: TComponent; ATipoItem: Integer);
var
  i: Integer;
begin
  Inherited Create(Awner);
  TipoItem := ATipoItem;

  for i := 0 to cxPageControl1.PageCount - 1 do
  begin
    if i <> TipoItem then
      cxPageControl1.Pages[i].TabVisible := false
    else
      cxPageControl1.ActivePageIndex := i;
  end;

  case TipoItem of
    0: begin //padroes
      cdsPad := dmPedido.cdsCRMESTRUVENDAPRODUTOS;
    end;
    1: begin //extras
      cdsPad := dmPedido.cdsExtra;
    end;
    2: begin
      cdsPad := dmPedido.cdsBarramentos;
    end;
  end;
end;

procedure TfrmCadItemSubPedido.dbe_CODIGOAUXILIARExit(Sender: TObject);
begin
  inherited;
  if TDBEdit(Sender).Modified then
  begin
    Pesquisa(dmPedido.cdsCRMESTRUVENDAPRODUTOS, 'TPRD', 'IDPRD', ['CODIGOAUXILIAR','NOMEFANTASIA','VALOR','IDPRD'],['CODIGOAUXILIAR','NOMEFANTASIA','PRECO1','IDPRD'],['Código Auxiliar','Nome Fantasia','Valor','ID'], ' AND TPRD.INATIVO = 0 ', Sender, false, true);
    dmPedido.cdsCRMESTRUVENDAPRODUTOSCODCOLPRD.AsInteger := fGetColigada;
  end;

  dbe_CODIGOAUXILIAR.Modified := false;
  dbe_NOMEFANTASIA.Modified := false;
end;

function TfrmCadItemSubPedido.fValidaCampos: boolean;
var
  erro: string;
begin
  inherited;

  result := true;
  erro := '';

  case TipoItem of
    0: begin //padroes
      if dbe_NOMEFANTASIA.Text = ''  then
        erro := erro + 'Produto' + #13;
      if (txtQTDE.Text = '') or (StrToInt(txtQTDE.Text) <= 0) then
        erro := erro + 'Qtde.' + #13;
    end;
    1: begin //extras
      if edtDescri.Text = ''  then
        erro := erro + 'Produto' + #13;
      if (cxDBTextEdit1.Text = '') then
        erro := erro + 'Valor Original' + #13;
      if (cxDBTextEdit2.Text = '') then
        erro := erro + 'Qtde.' + #13;
    end;
    2: begin
      if DBEdit1.Text = ''  then
        erro := erro + 'Produto' + #13;
      if (cxDBTextEdit4.Text = '') then
        erro := erro + 'Valor Original' + #13;
      if (cxDBTextEdit5.Text = '') then
        erro := erro + 'Qtde.' + #13;
    end;
  end;

  if Trim(Erro) <> '' then
  begin
    Application.MessageBox(PChar('Atenção, campos obrigatórios:' + #13 + #13 + Erro), 'CRMi', MB_ICONWARNING);
    result := false;
  end;
end;

procedure TfrmCadItemSubPedido.pCancelar;
begin
  inherited;
  case TipoItem of
    0: begin //padroes
      with dmPedido.cdsCRMESTRUVENDAPRODUTOS do
      begin
        if not (State in [dsBrowse]) then
          Cancel;
      end;
    end;
    1: begin //extras
      with dmPedido.cdsExtra do
      begin
        if not (State in [dsBrowse]) then
          Cancel;
      end;
    end;
    2: begin //extras
      with dmPedido.cdsBarramentos do
      begin
        if not (State in [dsBrowse]) then
          Cancel;
      end;
    end;
  end;
end;

procedure TfrmCadItemSubPedido.pEditar;
begin
  inherited;
  case TipoItem of
    0: begin //padroes
      if (dmPedido.cdsCRMESTRUVENDAPRODUTOS.State = dsBrowse) then
        dmPedido.cdsCRMESTRUVENDAPRODUTOS.Edit;
    end;
    1: begin //extras
      if (dmPedido.cdsExtra.State = dsBrowse) then
        dmPedido.cdsExtra.Edit;
    end;
    2: begin //barramentos
      if (dmPedido.cdsBarramentos.State = dsBrowse) then
        dmPedido.cdsBarramentos.Edit;
    end;
  end;
end;

procedure TfrmCadItemSubPedido.pExcluir;
begin
  inherited;
  case TipoItem of
    0: begin //padroes
      if dmPedido.cdsCRMESTRUVENDAPRODUTOS.State = dsBrowse then
        dmPedido.cdsCRMESTRUVENDAPRODUTOS.Delete;
    end;
    1: begin //extras
      if dmPedido.cdsExtra.State = dsBrowse then
        dmPedido.cdsExtra.Delete;
    end;
    2: begin //barramentos
      if dmPedido.cdsBarramentos.State = dsBrowse then
        dmPedido.cdsBarramentos.Delete;
    end;
  end;
end;

function TfrmCadItemSubPedido.pGravar: boolean;
begin
  case TipoItem of
    0: begin //padroes
      if dmPedido.cdsCRMESTRUVENDAPRODUTOS.State <> dsBrowse then
        dmPedido.cdsCRMESTRUVENDAPRODUTOS.Post;
    end;
    1: begin //extras
      if dmPedido.cdsExtra.State <> dsBrowse then
        dmPedido.cdsExtra.Post;
    end;
    2: begin //barramentos
      if dmPedido.cdsBarramentos.State <> dsBrowse then
        dmPedido.cdsBarramentos.Post;
    end;
  end;
end;

procedure TfrmCadItemSubPedido.pNovo;
begin
  inherited;
  case TipoItem of
    0: begin //padroes
      with dmPedido.cdsCRMESTRUVENDAPRODUTOS do
        if (State in [dsBrowse]) then
           Append;
    end;
    1: begin //extras
      with dmPedido.cdsExtra do
        if (State in [dsBrowse]) then
           Append;
    end;
    2: begin //extras
      with dmPedido.cdsBarramentos do
        if (State in [dsBrowse]) then
           Append;
    end;
  end;
end;

procedure TfrmCadItemSubPedido.pRefresh;
begin
  inherited;

end;

procedure TfrmCadItemSubPedido.pSetaDireitos;
begin
  inherited;

end;

end.
