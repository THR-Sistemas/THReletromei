unit untCadAcessos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, untBaseCad, JvExControls, JvLabel, dxGDIPlusClasses, JvXPCore,
  JvXPButtons, StdCtrls, ComCtrls, ExtCtrls, DBCtrls, JvExComCtrls,
  JvDBTreeView,
  Grids, DBGrids, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinscxPCPainter, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  cxNavigator;

type
  TfrmCadAcessos = class(TfrmBaseCad)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1DBTableView1NOME: TcxGridDBColumn;
    Label3: TLabel;
    Label4: TLabel;
    cxGrid2: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    cxGridDBTableView1CODIGO: TcxGridDBColumn;
    cxGridDBTableView1NOME: TcxGridDBColumn;
    cxGridDBTableView1SELECIONADO: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxGridDBTableView1SELECIONADOPropertiesChange(Sender: TObject);
    procedure btSairClick(Sender: TObject);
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
    // --
    Function fValidaCampos: boolean; override;
    Function pGravar: boolean; override;
    procedure pCancelar; override;
  end;

var
  frmCadAcessos: TfrmCadAcessos;

implementation

uses udmAcessos, untFuncoes, udmPrincipal, untPrincipal, untVisaoAcessos;

{$R *.dfm}
{ TfrmCadAcessos }

procedure TfrmCadAcessos.btSairClick(Sender: TObject);
begin
  inherited;

  frmVisaoAcessos.pRefresh;
end;

procedure TfrmCadAcessos.cxGridDBTableView1SELECIONADOPropertiesChange
  (Sender: TObject);
begin
  inherited;
  dmAcessos.cdsAcess.Post;
  PageControl1.ActivePage := tbs1;
end;

procedure TfrmCadAcessos.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmCadAcessos := nil;
end;

procedure TfrmCadAcessos.FormCreate(Sender: TObject);
begin
  inherited;
  cdsPad := dmAcessos.cdsUsu;
end;

procedure TfrmCadAcessos.FormShow(Sender: TObject);
begin
  inherited;
  pRegistros;
  dmAcessos.cdsUsu.Open;
  dmAcessos.cdsUsu.Locate('CODUSUARIO',
    dmAcessos.cdsAcessos.FieldByName('CODUSUARIO').AsString, []);
  btnAdicionar.Visible := false;
  btnEditar.Visible := false;
  btnConfirmar.Visible := false;
  btnCancelar.Visible := false;
end;

function TfrmCadAcessos.fValidaCampos: boolean;
begin
  result := true;
end;

procedure TfrmCadAcessos.pCancelar;
begin
  inherited;
  with dmAcessos.cdsAcess do
    if (State in [dsInsert, dsEdit]) then
    begin
      Cancel;
      RevertRecord;
    end;
end;

procedure TfrmCadAcessos.pEditar;
begin
  inherited;
  with dmAcessos.cdsAcess do
    if (FieldByName('CODPERFIL').AsInteger > 0) then
      Edit;
end;

procedure TfrmCadAcessos.pExcluir;
var
  txt: string;
begin
  inherited;
  with dmAcessos.cdsAcess do
    if (FieldByName('CODPERFIL').AsInteger > 0) then
    begin
      Try
        txt := 'delete ' + 'from CRMACESSO ' + 'where CODCOLIGADA = ' +
          inttostr(fGetColigada) + ' ' + 'and CODUSUARIO = ' +
          QuotedStr(dmAcessos.cdsUsu.FieldByName('CODUSUARIO').AsString);
        //
        dmPrincipal.sqlAux1.Close;
        dmPrincipal.sqlAux1.CommandText := txt;
        dmPrincipal.sqlAux1.ExecSQL(true);
      Except
      End;
      // Delete;
      // if (ApplyUpdates(0) > 0) then
      // raise Exception.Create('Erro ao excluir registro');
    end;
end;

function TfrmCadAcessos.pGravar: boolean;
begin
  result := false;
  with dmAcessos.cdsAcess do
  begin
    // pGrardarDireitos;
    Post;
    if (ApplyUpdates(0) > 0) then
      raise Exception.Create('Erro ao incluir registro');
    result := true;

    frmVisaoAcessos.btnAtualizarClick(Nil);
  end;
end;

procedure TfrmCadAcessos.pNovo;
begin
  inherited;
    with dmAcessos.cdsAcess do
    if (State in [dsBrowse]) then
      // Append
      Edit
    else if (State in [dsInsert, dsEdit]) then
      raise Exception.Create('Erro salve o registro antes')
    else // if State in [dsInactive] then
      raise Exception.Create('Erro ao criar registro');
end;

procedure TfrmCadAcessos.pRefresh;
var
  chv: string;
begin
  inherited;
  with dmAcessos.cdsUsu do
  begin
    chv := FieldByName('CODUSUARIO').AsString;
    Close;
    Open;
    Locate('CODUSUARIO', chv, []);
  end;
end;

procedure TfrmCadAcessos.pSetaDireitos;
begin
  inherited;

  btnAdicionar.Enabled := frmprincipal.A020101.Enabled;
  btnEditar.Enabled := frmprincipal.A020104.Enabled;
  dmAcessos.dtsAcess.AutoEdit := frmprincipal.A020104.Enabled;
  btnExcluir.Enabled := frmprincipal.A020103.Enabled;
  btnConfirmar.Enabled := frmprincipal.A020102.Enabled;
end;

end.
