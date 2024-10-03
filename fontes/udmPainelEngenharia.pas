unit udmPainelEngenharia;

interface

uses
  System.SysUtils, System.Classes, Data.FMTBcd, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.SqlExpr, Data.DBXMSSQL, SimpleDS,DateUtils;

type
  TdmPainelEngenharia = class(TDataModule)
    sqlMov: TSQLDataSet;
    cdsMov: TClientDataSet;
    dspMov: TDataSetProvider;
    dsMov: TDataSource;
    sqlMovDATAENTREGA: TSQLTimeStampField;
    sqlMovCODCFO: TStringField;
    sqlMovNUMEROMOV: TStringField;
    sqlMovCODUSUPROJETISTA: TStringField;
    sqlMovINICIOPROJETO: TSQLTimeStampField;
    sqlMovFIMPROJETO: TSQLTimeStampField;
    cdsMovDATAENTREGA: TSQLTimeStampField;
    cdsMovCODCFO: TStringField;
    cdsMovNUMEROMOV: TStringField;
    cdsMovCODUSUPROJETISTA: TStringField;
    cdsMovINICIOPROJETO: TSQLTimeStampField;
    cdsMovFIMPROJETO: TSQLTimeStampField;
    sqlMovNOMEFANTASIA: TStringField;
    cdsMovNOMEFANTASIA: TStringField;
    sqlLog: TSQLDataSet;
    cdsLog: TClientDataSet;
    dspLog: TDataSetProvider;
    dsLog: TDataSource;
    sqlLogSTATUS: TStringField;
    sqlLogDATA: TSQLTimeStampField;
    sqlLogUSUARIO: TStringField;
    cdsLogSTATUS: TStringField;
    cdsLogDATA: TSQLTimeStampField;
    cdsLogUSUARIO: TStringField;
    sqlMovIDMOV: TIntegerField;
    cdsMovIDMOV: TIntegerField;
    sqlMovTEMPOPROJETO: TTimeField;
    cdsMovTEMPOPROJETO: TTimeField;
    sdsUsuProjetista: TSimpleDataSet;
    sdsUsuProjetistaCODUSUARIO: TStringField;
    dsUsuProjetista: TDataSource;
    sqlMovIDMOVORIGEM: TIntegerField;
    cdsMovIDMOVORIGEM: TIntegerField;
    cdsGrafico: TClientDataSet;
    cdsGraficoNOME: TStringField;
    cdsGraficoDATAFINAL: TDateTimeField;
    dsGrafico: TDataSource;
    sqlLogMOTIVOPAUSA: TStringField;
    cdsLogMOTIVOPAUSA: TStringField;
    cdsGraficoHORAS: TDateTimeField;
    cdsGraficoDATAINICIAL: TDateTimeField;
    procedure cdsMovAfterScroll(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    sSQLMov :String;
  end;

var
  dmPainelEngenharia: TdmPainelEngenharia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses udmPrincipal,untFuncoes;

{$R *.dfm}

procedure TdmPainelEngenharia.cdsMovAfterScroll(DataSet: TDataSet);
begin
  if not DataSet.ControlsDisabled then
  begin
    cdsLog.Close;
    sqlLog.ParamByName('CODCOLIGADA').AsInteger := fgetColigada;
    sqlLog.ParamByName('IDMOV').AsInteger := cdsMovIDMOVORIGEM.AsInteger;
    cdsLog.Open;
  end;
end;

procedure TdmPainelEngenharia.DataModuleCreate(Sender: TObject);
var
  qAux :TSQLQuery;
  dtInicio,dtFinal,dtExpediente :TDateTime;
  tTempo,tDiferenca,tInicio,tHoras:TTime;
  iTempo,iHoras :Integer;

begin
  sSQLMov := ' SELECT M.IDMOV, DATAENTREGA,M.CODCFO,FCFO.NOMEFANTASIA, NUMEROMOV,CODUSUPROJETISTA,   ' +
             ' INICIOPROJETO,FIMPROJETO,TEMPOPROJETO,R.IDMOVORIGEM FROM CRMMOVIMENTO M               ' +
             ' INNER JOIN FCFO ON FCFO.CODCFO = M.CODCFO AND FCFO.CODCOLIGADA = M.CODCOLCFO          ' +
             ' INNER JOIN CRMMOVRELAC R ON R.CODCOLDESTINO = M.CODCOLIGADA AND R.IDMOVDESTINO = M.IDMOV '+
             ' WHERE STATUS = ''Engenharia''                                                         ' ;


  sdsUsuProjetista.Close;
  sdsUsuProjetista.Open;

  cdsGrafico.CreateDataSet;


  CriaQuery(qAux);

  qAux.SQL.Text := ' SELECT CODUSUPROJETISTA,INICIOPROJETO,TEMPOPROJETO FROM CRMMOVIMENTO ' +
                   ' WHERE CODUSUPROJETISTA IS NOT NULL                                   ' +
                   ' AND INICIOPROJETO IS NOT NULL                                        ' +
                   ' AND STATUSENG = ''Executando''                                         ' ;


  qAux.Open;

  while not qAux.Eof do
  begin
     dtInicio := qAux.FieldByName('INICIOPROJETO').AsDateTime;
     dtExpediente :=  StrToDateTime(FormatDateTime('DD/MM/YYYY',dtInicio) + ' 17:00:00');
     tInicio :=  qAux.FieldByName('INICIOPROJETO').AsDateTime;
     tTempo := qAux.FieldByName('TEMPOPROJETO').AsDateTime;
     dtFinal := qAux.FieldByName('INICIOPROJETO').AsDateTime;



     tHoras := StrToDateTime(FormatDateTime('HH:MM',TimeOf(dtExpediente) - TimeOf(dtInicio) ));


     While tHoras < tTempo do
     begin
       dtFinal := dtInicio + 1;
       dtInicio :=  StrToDateTime(FormatDateTime('DD/MM/YYYY',dtFinal) + ' 07:00:00');
       dtExpediente :=  StrToDateTime(FormatDateTime('DD/MM/YYYY',dtInicio) + ' 17:00:00');
       tTempo := StrToDateTime(FormatDateTime('HH:MM',TimeOf(tTempo) - TimeOf(tHoras) ));
       tHoras := StrToDateTime('09:00:00');
     end;

     cdsGrafico.Append;
     cdsGraficoDATAINICIAL.AsDateTime :=  qAux.FieldByName('INICIOPROJETO').AsDateTime;
     cdsGraficoNOME.AsString := qAux.FieldByName('CODUSUPROJETISTA').AsString + ' - ' + FormatDateTime('HH:mm',qAux.FieldByName('TEMPOPROJETO').AsDateTime) + ' hrs';
     cdsGraficoDATAFINAL.AsDateTime := dtFinal;
     cdsGraficoHORAS.AsDateTime := qAux.FieldByName('TEMPOPROJETO').AsDateTime;
     cdsGrafico.Post;

     qAux.Next;
  end;

  FreeAndNil(qAux);

end;

end.
