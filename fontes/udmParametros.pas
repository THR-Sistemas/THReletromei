unit udmParametros;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.SqlExpr, Data.DB,
  Datasnap.DBClient, Datasnap.Provider, SimpleDS,Dialogs;

type
  TdmParametros = class(TDataModule)
    dsParametros: TDataSource;
    dspParametros: TDataSetProvider;
    cdsParametros: TClientDataSet;
    sqlParametros: TSQLDataSet;
    sqlParametrosCODCOLIGADA: TIntegerField;
    sqlParametrosENTERCOMOTAB: TIntegerField;
    sqlParametrosUSARFILTROANTES: TIntegerField;
    sqlParametrosRELATORIOPEDIDO: TIntegerField;
    sqlParametrosLIMITEREGISTROS: TIntegerField;
    sqlParametrosITEM_NAME: TStringField;
    cdsParametrosCODCOLIGADA: TIntegerField;
    cdsParametrosENTERCOMOTAB: TIntegerField;
    cdsParametrosUSARFILTROANTES: TIntegerField;
    cdsParametrosRELATORIOPEDIDO: TIntegerField;
    cdsParametrosLIMITEREGISTROS: TIntegerField;
    cdsParametrosITEM_NAME: TStringField;
    sqlParametrosEMAILINTEGRACAO: TWideMemoField;
    sqlParametrosEMAILESTORNO: TWideMemoField;
    cdsParametrosEMAILINTEGRACAO: TWideMemoField;
    cdsParametrosEMAILESTORNO: TWideMemoField;
    sqlParametrosEMAILINTEGRACAOTITULO: TWideMemoField;
    sqlParametrosEMAILESTORNOTITULO: TWideMemoField;
    cdsParametrosEMAILINTEGRACAOTITULO: TWideMemoField;
    cdsParametrosEMAILESTORNOTITULO: TWideMemoField;
    procedure cdsParametrosNewRecord(DataSet: TDataSet);
    procedure cdsParametrosAfterPost(DataSet: TDataSet);
    procedure cdsParametrosReconcileError(DataSet: TCustomClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmParametros: TdmParametros;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}
uses untFuncoes, udmPrincipal;

procedure TdmParametros.cdsParametrosAfterPost(DataSet: TDataSet);
begin
  cdsParametros.ApplyUpdates(0);
end;

procedure TdmParametros.cdsParametrosNewRecord(DataSet: TDataSet);
begin
  cdsParametros.fieldbyname('CODCOLIGADA').Value := fgetColigada;
  cdsParametros.fieldbyname('ENTERCOMOTAB').Value := 0;
  cdsParametros.fieldbyname('USARFILTROANTES').Value := 0;
end;

procedure TdmParametros.cdsParametrosReconcileError(
  DataSet: TCustomClientDataSet; E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
begin
  showmessage(E.Message);
end;

end.
