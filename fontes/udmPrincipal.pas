unit udmPrincipal;

interface

uses
  SysUtils, Classes, WideStrings, DB, SqlExpr, DBXMsSQL, ImgList, Controls,
  cxGraphics, cxStyles, cxLookAndFeels, dxSkinsForm, cxLocalization, FMTBcd,
  Provider, DBClient, JvComponentBase, JvCipher, dxSkinsCore,dxSkinTheAsphaltWorld,
  cxClasses, System.Actions, Vcl.ActnList,Windows,
  Vcl.ActnMan, SimpleDS,
  dxSkiniMaginary, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, dxSkinMetropolis, dxSkinMetropolisDark,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, System.ImageList;

type
  TdmPrincipal = class(TDataModule)
    imgGeral: TcxImageList;
    cxStyleGeral: TcxStyleRepository;
    cxGridLinhaImpar: TcxStyle;
    cxGridLinhaPar: TcxStyle;
    cxGridCabecalho: TcxStyle;
    cxGridRodape: TcxStyle;
    cxGridFundo: TcxStyle;
    BalloonHint1: TBalloonHint;
    imgHelp: TImageList;
    dxSkinController1: TdxSkinController;
    cxLocalizer1: TcxLocalizer;
    cdsLocalizar: TClientDataSet;
    dtsLocalizar: TDataSource;
    dspLocalizar: TDataSetProvider;
    sqlLocalizar: TSQLDataSet;
    sqlAux1: TSQLDataSet;
    cxGridGrupoColuna: TcxStyle;
    cxGridFiltro: TcxStyle;
    Cipher: TJvVigenereCipher;
    cdsEmpresa: TClientDataSet;
    dtsEmpresa: TDataSource;
    dspEmpresa: TDataSetProvider;
    sqlEmpresa: TSQLDataSet;
    cdsUsuario: TClientDataSet;
    dtsUsuario: TDataSource;
    dspUsuario: TDataSetProvider;
    sqlUsuario: TSQLDataSet;
    cdsVersao: TClientDataSet;
    dtsVersao: TDataSource;
    dspVersao: TDataSetProvider;
    sqlVersao: TSQLDataSet;
    SQLMonitor1: TSQLMonitor;
    cdsGrid: TClientDataSet;
    dtsGrid: TDataSource;
    dspGrid: TDataSetProvider;
    sqlGrid: TSQLDataSet;
    cdsDireitos: TClientDataSet;
    dtsDireitos: TDataSource;
    dspDireitos: TDataSetProvider;
    sqlDireitos: TSQLDataSet;
    Conn: TSQLConnection;
    dtsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    imgList: TcxImageList;
    sqlAux2: TSQLDataSet;
    sqlAux3: TSQLDataSet;
    qryColaborador: TSQLQuery;
    cdsEmpresaCODCOLIGADA: TSmallintField;
    cdsEmpresaNOME: TStringField;
    cdsEmpresaCGC: TStringField;
    cdsEmpresaNOMEFANTASIA: TStringField;
    cdsUsuarioCODUSUARIO: TStringField;
    cdsUsuarioNOME: TStringField;
    cdsUsuarioSENHA: TStringField;
    cdsUsuarioEMAIL: TStringField;
    cdsUsuarioCODRPR: TStringField;
    cdsUsuarioAPMENU: TSmallintField;
    cdsUsuarioAPSTATUS: TSmallintField;
    cdsUsuarioESCONDEMENU: TSmallintField;
    cdsUsuarioALTERALIMITE: TIntegerField;
    cdsUsuarioID_CRMUSUARIO: TIntegerField;
    cdsGridCODCOLIGADA: TSmallintField;
    cdsGridCODUSUARIO: TStringField;
    cdsGridNOMEGRID: TStringField;
    cdsGridLAYOUT: TMemoField;
    cdsGridFILTRO: TMemoField;
    sqlGridCODCOLIGADA: TSmallintField;
    sqlGridCODUSUARIO: TStringField;
    sqlGridNOMEGRID: TStringField;
    sqlGridLAYOUT: TMemoField;
    sqlGridFILTRO: TMemoField;
    cdsUsuarioIDHIERARQUIA: TIntegerField;
    sqlAux4: TSQLDataSet;
    procedure DataModuleCreate(Sender: TObject);
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure dspGridBeforeApplyUpdates(Sender: TObject;
      var OwnerData: OleVariant);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmPrincipal: TdmPrincipal;

implementation

uses
  Dialogs, Forms, untPrincipal, untLogin, untSetaEmpresa, untFuncoes;

{$R *.dfm}

procedure TdmPrincipal.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmPrincipal.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmPrincipal.DataModuleCreate(Sender: TObject);
var
  result :integer;
begin

  cdsUsuario.Close;

  cxLocalizer1.Active := false;
  cxLocalizer1.FileName := ExtractFilePath(ParamStr(0))+'DevGrid_PTBR.ini';
  cxLocalizer1.Active := true;
  cxLocalizer1.LanguageIndex := 1;

  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  frmLogin := TfrmLogin.Create(Self);
  result := frmLogin.ShowModal;

  if result = 7 then
    try
      frmLogin.Close;
      Application.Terminate;
    except
    end
  else
  begin
    frmLogin.close;
    frmPrincipal.Show;

    frmPrincipal.trocandoEmpresa := false;
  {  if dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString <> '' then
    begin
      dmPrincipal.dxSkinController1.SkinName := dmPrincipal.cdsUsuario.FieldByName('SKIN').AsString;
      frmPrincipal.ribMenu.ColorSchemeName := dmPrincipal.dxSkinController1.SkinName;
    end;      }



 {   if qAux.Fields[0].AsString = '11.52' then
      frmPrincipal.Filial := 2
    else    }
      //frmPrincipal.Filial := 9;

    //qAux.Close;
    //FreeAndNil(qAux);

    cdsEmpresa.close;
    cdsEmpresa.Open;

    Application.CreateForm(TfrmSetaEmpresa, frmSetaEmpresa);
    frmSetaEmpresa.ShowModal;

    if not Application.Terminated then
    begin
      cdsParametros.Close;
      cdsParametros.Params[0].Value := fGetColigada;
      cdsParametros.Open;
    end;

//    frmPrincipal.dxBarLookupCombo3.KeyValue := cdsUsuario.FieldByName('SKIN').AsString;
  end;
end;

procedure TdmPrincipal.dspGridBeforeApplyUpdates(Sender: TObject;
  var OwnerData: OleVariant);
begin
  Conn.CloseDataSets;
end;

end.
