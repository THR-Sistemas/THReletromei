unit untVisaoAcessos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseVisao, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, StdCtrls,
  ComCtrls, dxGDIPlusClasses, JvExControls, JvXPCore, JvXPButtons, JvLabel,
  ExtCtrls, Grids, DBGrids, dxSkinsCore,dxSkinTheAsphaltWorld, dxSkinscxPCPainter,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxNavigator;

type
  TfrmVisaoAcessos = class(TfrmBaseVisao)
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    cxGrid1DBTableView1NOMEUSU: TcxGridDBColumn;
    cxGrid1DBTableView1Column1: TcxGridDBColumn;
    procedure cxGrid1DBTableView1CellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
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
    Procedure pAbrirTela;
  end;

var
  frmVisaoAcessos: TfrmVisaoAcessos;

implementation

uses udmAcessos, untCadAcessos, untFuncoes, udmPrincipal, untPrincipal;

{$R *.dfm}

procedure TfrmVisaoAcessos.cxGrid1DBTableView1CellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
pAbrirTela;
end;

procedure TfrmVisaoAcessos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if frmCadAcessos <> nil then
    frmCadAcessos.Close;
  frmVisaoAcessos := nil;
  FreeAndNil(dmAcessos);
end;

procedure TfrmVisaoAcessos.FormCreate(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TdmAcessos, dmAcessos);
  cdsPad := dmAcessos.cdsAcessos;
  sqlPad := dmAcessos.sqlAcessos;
  Tabela := 'CRMACESSO';
end;

procedure TfrmVisaoAcessos.FormShow(Sender: TObject);
begin
  inherited;
  pRefresh;
  btnFiltrar.Visible := false;
  dmAcessos.cdsUsu.Open;
end;

procedure TfrmVisaoAcessos.pAbrirTela;
begin
  if frmCadAcessos <> nil then
    frmCadAcessos.Show
  else
  begin
    Application.CreateForm(TfrmCadAcessos, frmCadAcessos);
    frmCadAcessos.Show;
  end;
end;

procedure TfrmVisaoAcessos.pEditar;
begin
  inherited;
  if (dmAcessos.cdsAcessos.RecNo <= 0) then
    Exit;

  pAbrirTela;
  if dmAcessos.cdsAcessos.State <> dsBrowse then
    frmCadAcessos.btnCancelarClick(self);
  //frmCadAcessos.btnEditarClick(self);
end;

procedure TfrmVisaoAcessos.pExcluir;
var
  txt :string;
begin
  inherited;
  with dmAcessos.cdsAcessos do
  begin
    Try
      txt := 'delete '+
               'from CRMACESSO '+
              'where CODCOLIGADA = '+inttostr(fGetColigada)+' '+
                'and CODUSUARIO = '+QuotedStr(dmAcessos.cdsAcessosCODUSUARIO.AsString) +
                'and CODPERFIL  = '+QuotedStr(dmAcessos.cdsAcessosCODPERFIL.AsString)+
                'and APLICACAO  = '+QuotedStr(dmAcessos.cdsAcessosAPLICACAO.AsString);
      //
      pExec(txt);

      pRefresh;
    Except
    End;
    //Delete;
    //if ApplyUpdates(0) > 0 then
    //  raise Exception.Create('Erro ao Excluir Registro.');
  end;
end;

procedure TfrmVisaoAcessos.pNovo;
begin
  inherited;
  pAbrirTela;
  if dmAcessos.cdsAcessos.State <> dsBrowse then
    frmCadAcessos.btnCancelarClick(self);
  //frmCadAcessos.btnAdicionarClick(self);
end;

procedure TfrmVisaoAcessos.pRefresh;
var
  chv, chv2 :string;
begin
  inherited;
  chv := '';
  chv2 := '';
  with dmAcessos.cdsAcessos do
  begin
    if Active then
    begin
      chv := FieldByName('CODUSUARIO').AsString;
      chv2 := FieldByName('CODPERFIL').AsString;
    end;

    Close;
    Params.ParamByName('PCOLIG').AsInteger := fGetColigada;
    Open;
    if (chv <> '') then
      Locate('CODUSUARIO;CODPERFIL', VarArrayOf([chv,chv2]), []);
  end;
  pRegistros;
end;

procedure TfrmVisaoAcessos.pSetaDireitos;
begin
  inherited;
  btnAdicionar.Enabled := frmprincipal.A020101.Enabled;
  btnEditar.Enabled := frmprincipal.A020104.Enabled;
  dmAcessos.dtsAcess.AutoEdit := frmprincipal.A020104.Enabled;
  btnExcluir.Enabled := frmprincipal.A020103.Enabled;
  panel1.Enabled := frmprincipal.A020106.Enabled;
end;

end.
