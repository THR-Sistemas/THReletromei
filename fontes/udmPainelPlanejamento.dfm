object dmPainelPlanejamento: TdmPainelPlanejamento
  OldCreateOrder = False
  Height = 195
  Width = 441
  object sqlMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT X.IDMOV,NUMEROMOV,CLIENTE,DATAENTREGA,'#13#10'             CONV' +
      'ERT(VARCHAR, DATEADD(second,T200,0),108) T200,'#13#10'             CON' +
      'VERT(VARCHAR, DATEADD(second,T3000,0),108) T3000,'#13#10#9#9#9' CONVERT(V' +
      'ARCHAR, DATEADD(second,LASER,0),108) LASER'#13#10#13#10'FROM ('#13#10'SELECT MAQ' +
      '.IDMOV,NUMEROMOV,FCFO.NOMEFANTASIA CLIENTE,M.DATAENTREGA,'#13#10'     ' +
      '  T200 = SUM (CASE WHEN MAQ.MAQUINA = '#39'T200'#39' THEN (DATEPART(hh, ' +
      'HORA) * 60 * 60) + (DATEPART(MINUTE, HORA) * 60) + DATEPART(s, H' +
      'ORA) END),'#13#10#9'   T3000 = SUM (CASE WHEN MAQ.MAQUINA = '#39'T3000'#39' THE' +
      'N (DATEPART(hh, HORA) * 60 * 60) + (DATEPART(MINUTE, HORA) * 60)' +
      ' + DATEPART(s, HORA) END),'#13#10#9'   LASER = SUM (CASE WHEN MAQ.MAQUI' +
      'NA = '#39'LASER'#39' THEN (DATEPART(hh, HORA) * 60 * 60) + (DATEPART(MIN' +
      'UTE, HORA) * 60) + DATEPART(s, HORA) END)'#13#10' '#13#10'FROM CRMMOVMAQUINA' +
      ' MAQ'#13#10'    INNER JOIN CRMMOVIMENTO M ON M.IDMOV = MAQ.IDMOV AND M' +
      '.CODCOLIGADA = MAQ.CODCOLIGADA'#13#10'    LEFT JOIN FCFO ON FCFO.CODCF' +
      'O = M.CODCFO AND FCFO.CODCOLIGADA = M.CODCOLCFO'#13#10'    WHERE (M.ST' +
      'ATUS = '#39'Corte'#39' OR M.STATUS = '#39'Reposi'#231#227'o de Estoque'#39') and MAQ.STA' +
      'TUS = '#39'Corte'#39' '#13#10#9'GROUP BY MAQ.IDMOV,NUMEROMOV,FCFO.NOMEFANTASIA,' +
      'M.DATAENTREGA'#13#10')X'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 16
    object sqlMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object sqlMovNUMEROMOV: TStringField
      DisplayLabel = 'N'#176'Mov.'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlMovCLIENTE: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Size = 100
    end
    object sqlMovDATAENTREGA: TSQLTimeStampField
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object sqlMovT200: TStringField
      FieldName = 'T200'
      Size = 30
    end
    object sqlMovT3000: TStringField
      FieldName = 'T3000'
      Size = 30
    end
    object sqlMovLASER: TStringField
      DisplayLabel = 'Laser'
      FieldName = 'LASER'
      Size = 30
    end
  end
  object cdsMov: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMov'
    Left = 112
    Top = 24
    object cdsMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsMovNUMEROMOV: TStringField
      DisplayLabel = 'N'#176'Mov'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsMovCLIENTE: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'CLIENTE'
      Size = 100
    end
    object cdsMovDATAENTREGA: TSQLTimeStampField
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsMovT200: TStringField
      FieldName = 'T200'
      Size = 30
    end
    object cdsMovT3000: TStringField
      FieldName = 'T3000'
      Size = 30
    end
    object cdsMovLASER: TStringField
      DisplayLabel = 'Laser'
      FieldName = 'LASER'
      Size = 30
    end
  end
  object dspMov: TDataSetProvider
    DataSet = sqlMov
    Left = 40
    Top = 80
  end
  object dsMov: TDataSource
    DataSet = cdsMov
    Left = 112
    Top = 80
  end
  object sqlGeral: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT MAQUINA,'#13#10#9'CONVERT(TIME, DATEADD(second,SUM((DATEPART(hh,' +
      ' HORA) * 60 * 60) + (DATEPART(MINUTE, HORA) * 60) + DATEPART(s, ' +
      'HORA)),0),108)'#13#10#9'HORA'#13#10#9'FROM CRMMOVMAQUINA MAQ'#13#10#9'INNER JOIN CRMM' +
      'OVIMENTO M ON M.IDMOV = MAQ.IDMOV AND M.CODCOLIGADA = MAQ.CODCOL' +
      'IGADA'#13#10#9'WHERE (M.STATUS = '#39'Corte'#39' OR M.STATUS = '#39'Reposi'#231#227'o de Es' +
      'toque'#39') and MAQ.STATUS = '#39'Corte'#39#13#10#9'GROUP BY MAQUINA'
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 208
    Top = 16
    object sqlGeralMAQUINA: TStringField
      FieldName = 'MAQUINA'
    end
    object sqlGeralHORA2: TTimeField
      FieldName = 'HORA'
    end
  end
  object cdsGeral: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspGeral'
    Left = 272
    Top = 16
    object cdsGeralMAQUINA: TStringField
      FieldName = 'MAQUINA'
    end
    object cdsGeralHORA: TTimeField
      FieldName = 'HORA'
    end
  end
  object dspGeral: TDataSetProvider
    DataSet = sqlGeral
    Left = 200
    Top = 80
  end
  object dsGeral: TDataSource
    DataSet = cdsGeral
    Left = 272
    Top = 80
  end
end
