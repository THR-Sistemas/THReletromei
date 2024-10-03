unit untCadInfoTecnica;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBase, Vcl.ComCtrls, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxGroupBox, cxRadioGroup, cxDBEdit, cxMemo, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxTextEdit, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons,
  Data.DB, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid;

type
  TfrmCadInfoTecnica = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabFollowUp: TTabSheet;
    TabDados: TTabSheet;
    cxGroupBox5: TcxGroupBox;
    cxDBTextEdit3: TcxDBTextEdit;
    cxGroupBox1: TcxGroupBox;
    cxDBMemo1: TcxDBMemo;
    cxGroupBox4: TcxGroupBox;
    cxDBTextEdit2: TcxDBTextEdit;
    cxGroupBox2: TcxGroupBox;
    cxDBDateEdit1: TcxDBDateEdit;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1DATA: TcxGridDBColumn;
    cxDBMemo2: TcxDBMemo;
    pnlEdicao: TPanel;
    btnSalvar: TJvXPButton;
    btnCancelar: TJvXPButton;
    pnlInclusao: TPanel;
    btnNovo: TJvXPButton;
    btnSair: TJvXPButton;
    cxGrid1DBTableView1CODUSUARIO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnSairClick(Sender: TObject);
    procedure btnNovoClick(Sender: TObject);
    procedure cxGrid1DBTableView1DblClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    _iIdPedido: Integer;
    _bAtivarQueryMov: Boolean;
    _AIdPedido  :Integer;

  public
    bOrcamento: Boolean;
    constructor Create(Awner: TComponent; AIdInfoTecnica, AIdPedido: Integer; AAtivarQueryMov: Boolean; Atualiza:Boolean = true); reintroduce; overload;
  end;

var
  frmCadInfoTecnica: TfrmCadInfoTecnica;

implementation

{$R *.dfm}

uses udmInfoTecnica, untFuncoes, untCadPedido,untCadOrcamento, untVisaoPedido, udmPedido,udmOrcamento;

procedure TfrmCadInfoTecnica.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if dmInfoTecnica.cdsInfoTecnica.State in [dsInsert,dsEdit] then
    dmInfoTecnica.cdsInfoTecnica.Cancel;
end;

procedure TfrmCadInfoTecnica.btnNovoClick(Sender: TObject);
begin
  inherited;
  if dmInfoTecnica.cdsInfoTecnica.State in [dsInsert,dsEdit] then
    dmInfoTecnica.cdsInfoTecnica.Cancel
  else
  begin
      With dmInfoTecnica do
      begin
        cdsInfoTecnica.Append;
        cdsInfoTecnicaCODCOLIGADA.AsInteger := fGetColigada;
        cdsInfoTecnicaIDINFOTECNICA.AsInteger := GeraCodigo('IDINFOTECNICA', 'C');
        cdsInfoTecnicaDATA.AsDateTime := now;
        cdsInfoTecnicaCODUSUARIO.AsString := fGetUsuario;

        if _AIdPedido <> 0 then
        begin
          cdsInfoTecnicaIDMOVPEDIDO.AsInteger := _AIdPedido;
          cdsInfoTecnicaDESCRICAO.AsString := '';//'INFORMAÇÕES TÉCNICAS REFERENTE AO PEDIDO: ' + IntToStr(_AIdPedido);
        end;
      end;
  end;
end;

procedure TfrmCadInfoTecnica.btnSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmCadInfoTecnica.btnSalvarClick(Sender: TObject);
var
  chv:integer;
begin
  inherited;
  dmInfoTecnica.cdsInfoTecnica.Post;

  {if (bOrcamento) and (Self._iIdPedido <> 0) then
  begin
    if Self._bAtivarQueryMov then
    begin
      chv := dmOrcamento.cdsOrcamento.FieldByName('IDMOV').AsInteger;
      dmOrcamento.cdsOrcamento.Close;
      dmOrcamento.cdsOrcamento.Open;
      dmOrcamento.cdsOrcamento.Locate('IDMOV', chv, []);
    end;

    if not (dmOrcamento.cdsOrcamento.State in [dsEdit, dsInsert]) then
      dmOrcamento.cdsOrcamento.Edit;

    dmOrcamento.cdsOrcamentoIDFOLLOWUP.AsInteger := dmFollowUp.cdsFollowUpIDFOLLOWUP.AsInteger;

    if frmCadOrcamento = nil then
    begin
      dmOrcamento.cdsOrcamento.Post;
      dmOrcamento.cdsOrcamento.ApplyUpdates(0);
    end;
  end

  else  }

{  if ((frmCadPedido <> nil) or (frmVisaoPedido <> nil)) and (Self._iIdPedido <> 0) then
  begin
    if Self._bAtivarQueryMov then
    begin
      chv := dmPedido.cdsPedido.FieldByName('IDMOV').AsInteger;
      dmPedido.cdsPedido.Close;
      dmPedido.cdsPedido.Open;
      dmPedido.cdsPedido.Locate('IDMOV', chv, []);
    end;

    if not (dmPedido.cdsPedido.State in [dsEdit, dsInsert]) then
      dmPedido.cdsPedido.Edit;
    dmPedido.cdsPedidoIDFOLLOWUP.AsInteger := dmFollowUp.cdsFollowUpIDFOLLOWUP.AsInteger;

    if frmCadPedido = nil then
    begin
      dmPedido.cdsPedido.Post;
      dmPedido.cdsPedido.ApplyUpdates(0);
    end;             }

    //if (frmCadPedido <> nil) then
      //dmPedido.cdsPedido.Edit;

    //if Self._bAtivarQueryMov then
      //dmPedido.cdsPedido.Close;
 // end;
  //Close;
end;

constructor TfrmCadInfoTecnica.Create(Awner: TComponent; AIdInfoTecnica,
  AIdPedido: Integer; AAtivarQueryMov: Boolean; Atualiza:Boolean = true);
begin
  Inherited Create(Awner);

  _AIdPedido  := AIdPedido;

  Application.CreateForm(TdmInfoTecnica, dmInfoTecnica);

  with dmInfoTecnica do
  begin
    cdsInfoTecnica.Close;
    sqlInfoTecnica.Params.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
    sqlInfoTecnica.Params.ParamByName('IDMOVPEDIDO').AsInteger := AIdPedido;
    cdsInfoTecnica.Open;

    _iIdPedido := AIdPedido;
    _bAtivarQueryMov := AAtivarQueryMov;

    dmInfoTecnica.dtsInfoTecnica.AutoEdit := Atualiza;

  //  if (Atualiza) and (not cdsFollowUp.IsEmpty) and (AIdPedido > 0) then
  //    cdsFollowUp.Edit
  //  else

 {   if (Atualiza) and (AIdPedido > 0) then
    begin
      cdsFollowUp.Append;
      cdsFollowUpCODCOLCFO.AsInteger := ACodColCfo;
      cdsFollowUpCODCFO.AsString := ACodCfo;
      cdsFollowUpIDFOLLOWUP.AsInteger := GeraCodigo('IDFOLLOWUP', 'Z');
      cdsFollowUpDATA.AsDateTime := now;
      cdsFollowUpATIVOPASSIVO.AsInteger := 0;
      cdsFollowUpCODUSUARIO.AsString := fGetUsuario;

      if AIdPedido <> 0 then
      begin
        cdsFollowUpIDMOVPEDIDO.AsInteger := AIdPedido;
        cdsFollowUpDESCRICAO.AsString := #13 + #13 + #13 + 'FOLLOW-UP REFERENTE AO PEDIDO: ' + IntToStr(AIdPedido);
      end;


    end;   }

     TabFollowUp.TabVisible := not (dmInfoTecnica.cdsInfoTecnica.State in [dsEdit,dsInsert]);
     TabDados.TabVisible := dmInfoTecnica.cdsInfoTecnica.State in [dsEdit,dsInsert];
     pnlInclusao.Visible := not (dmInfoTecnica.cdsInfoTecnica.State in [dsEdit,dsInsert]);
     pnlEdicao.Visible := (dmInfoTecnica.cdsInfoTecnica.State in [dsEdit,dsInsert]);
  end;
end;

procedure TfrmCadInfoTecnica.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if not (dmInfoTecnica.cdsInfoTecnica.State in [dsEdit,dsInsert]) then
    dmInfoTecnica.cdsInfoTecnica.Edit;
end;

procedure TfrmCadInfoTecnica.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  dmInfoTecnica.cdsInfoTecnica.Cancel;
  FreeAndNil(dmInfoTecnica);
  frmCadInfoTecnica := nil;
end;

end.
