unit untCadFollowUp;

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
  TfrmCadFollowUp = class(TfrmBase)
    Panel1: TPanel;
    Panel2: TPanel;
    PageControl1: TPageControl;
    TabFollowUp: TTabSheet;
    TabDados: TTabSheet;
    cxGroupBox3: TcxGroupBox;
    cxDBTextEdit1: TcxDBTextEdit;
    cxGroupBox5: TcxGroupBox;
    cxDBTextEdit3: TcxDBTextEdit;
    cxGroupBox1: TcxGroupBox;
    cxDBMemo1: TcxDBMemo;
    cxGroupBox4: TcxGroupBox;
    cxDBTextEdit2: TcxDBTextEdit;
    cxGroupBox2: TcxGroupBox;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBRadioGroup1: TcxDBRadioGroup;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1CONTATO: TcxGridDBColumn;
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
    _ACodColCfo,_AIdPedido  :Integer;
    _ACodCfo :String;

  public
    bOrcamento: Boolean;
    constructor Create(Awner: TComponent; ACodColCfo, AIdFollowUp, AIdPedido: Integer; ACodCfo: String; AAtivarQueryMov: Boolean; Atualiza:Boolean = true); reintroduce; overload;
  end;

var
  frmCadFollowUp: TfrmCadFollowUp;

implementation

{$R *.dfm}

uses udmFollowUp, untFuncoes, untCadPedido,untCadOrcamento, untVisaoPedido, udmPedido,udmOrcamento;

procedure TfrmCadFollowUp.btnCancelarClick(Sender: TObject);
begin
  inherited;
  if dmFollowUp.cdsFollowUp.State in [dsInsert,dsEdit] then
    dmFollowUp.cdsFollowUp.Cancel;
end;

procedure TfrmCadFollowUp.btnNovoClick(Sender: TObject);
begin
  inherited;
  if dmFollowUp.cdsFollowUp.State in [dsInsert,dsEdit] then
    dmFollowUp.cdsFollowUp.Cancel
  else
  begin
      With dmFollowUp do
      begin
        cdsFollowUp.Append;
        cdsFollowUpCODCOLCFO.AsInteger := _ACodColCfo;
        cdsFollowUpCODCFO.AsString := _ACodCfo;
        cdsFollowUpIDFOLLOWUP.AsInteger := GeraCodigo('IDFOLLOWUP', 'Z');
        cdsFollowUpDATA.AsDateTime := now;
        cdsFollowUpATIVOPASSIVO.AsInteger := 0;
        cdsFollowUpCODUSUARIO.AsString := fGetUsuario;

        if _AIdPedido <> 0 then
        begin
          cdsFollowUpIDMOVPEDIDO.AsInteger := _AIdPedido;
          cdsFollowUpDESCRICAO.AsString := #13 + #13 + #13 + 'FOLLOW-UP REFERENTE AO PEDIDO: ' + IntToStr(_AIdPedido);
        end;
      end;
  end;
end;

procedure TfrmCadFollowUp.btnSairClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmCadFollowUp.btnSalvarClick(Sender: TObject);
var
  chv:integer;
begin
  inherited;
  dmFollowUp.cdsFollowUp.Post;

  if (bOrcamento) and (Self._iIdPedido <> 0) then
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

  else

  if ((frmCadPedido <> nil) or (frmVisaoPedido <> nil)) and (Self._iIdPedido <> 0) then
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
    end;

    //if (frmCadPedido <> nil) then
      //dmPedido.cdsPedido.Edit;

    //if Self._bAtivarQueryMov then
      //dmPedido.cdsPedido.Close;
  end;
  //Close;
end;

constructor TfrmCadFollowUp.Create(Awner: TComponent; ACodColCfo, AIdFollowUp,
  AIdPedido: Integer; ACodCfo: String; AAtivarQueryMov: Boolean; Atualiza:Boolean = true);
begin
  Inherited Create(Awner);

  _ACodColCfo := ACodColCfo;
  _ACodCfo    := ACodCfo;
  _AIdPedido  := AIdPedido;

  Application.CreateForm(TdmFollowUp, dmFollowUp);

  with dmFollowUp do
  begin
    cdsFollowUp.Close;
    cdsFollowUp.Params.ParamByName('CODCOLCFO').AsInteger := ACodColCfo;
    cdsFollowUp.Params.ParamByName('CODCFO').AsString := ACodCfo;
    cdsFollowUp.Params.ParamByName('IDMOVPEDIDO').AsInteger := AIdPedido;
  //  cdsFollowUp.Params.ParamByName('IDFOLLOWUP').AsInteger := AIdFollowUp;
    cdsFollowUp.Open;

    _iIdPedido := AIdPedido;
    _bAtivarQueryMov := AAtivarQueryMov;

    dmFollowUp.dtsFollowUp.AutoEdit := Atualiza;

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
     TabFollowUp.TabVisible := not (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]);
     TabDados.TabVisible := dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert];
     pnlInclusao.Visible := not (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]);
     pnlEdicao.Visible := (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]);
  end;
end;

procedure TfrmCadFollowUp.cxGrid1DBTableView1DblClick(Sender: TObject);
begin
  inherited;
  if not (dmFollowUp.cdsFollowUp.State in [dsEdit,dsInsert]) then
    dmFollowUp.cdsFollowUp.Edit;
end;

procedure TfrmCadFollowUp.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  dmFollowUp.cdsFollowUp.Cancel;
  FreeAndNil(dmFollowUp);
  frmCadFollowUp := nil;
end;

end.
