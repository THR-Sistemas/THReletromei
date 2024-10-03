object dmPainelEngenharia: TdmPainelEngenharia
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 236
  Width = 361
  object sqlMov: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT M.IDMOV, DATAENTREGA,M.CODCFO,FCFO.NOMEFANTASIA, NUMEROMO' +
      'V,CODUSUPROJETISTA,'#13#10'INICIOPROJETO,FIMPROJETO,TEMPOPROJETO,R.IDM' +
      'OVORIGEM FROM CRMMOVIMENTO M'#13#10'INNER JOIN FCFO ON FCFO.CODCFO = M' +
      '.CODCFO AND FCFO.CODCOLIGADA = M.CODCOLCFO'#13#10'INNER JOIN CRMMOVREL' +
      'AC R ON R.CODCOLDESTINO = M.CODCOLIGADA AND R.IDMOVDESTINO = M.I' +
      'DMOV'#13#10'WHERE STATUS = '#39'Engenharia'#39#13#10'AND STATUSENG <> '#39'Conclu'#237'do'#39
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 24
    object sqlMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlMovCODCFO: TStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlMovNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object sqlMovNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlMovCODUSUPROJETISTA: TStringField
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object sqlMovINICIOPROJETO: TSQLTimeStampField
      FieldName = 'INICIOPROJETO'
    end
    object sqlMovFIMPROJETO: TSQLTimeStampField
      FieldName = 'FIMPROJETO'
    end
    object sqlMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlMovTEMPOPROJETO: TTimeField
      FieldName = 'TEMPOPROJETO'
    end
    object sqlMovIDMOVORIGEM: TIntegerField
      FieldName = 'IDMOVORIGEM'
      Required = True
    end
  end
  object cdsMov: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspMov'
    AfterScroll = cdsMovAfterScroll
    Left = 112
    Top = 24
    object cdsMovDATAENTREGA: TSQLTimeStampField
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsMovCODCFO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsMovNOMEFANTASIA: TStringField
      DisplayLabel = 'Cliente'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsMovNUMEROMOV: TStringField
      DisplayLabel = 'N'#176'Mov.'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsMovCODUSUPROJETISTA: TStringField
      DisplayLabel = 'Projetista'
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object cdsMovINICIOPROJETO: TSQLTimeStampField
      DisplayLabel = 'Inicio Projeto'
      FieldName = 'INICIOPROJETO'
    end
    object cdsMovFIMPROJETO: TSQLTimeStampField
      DisplayLabel = 'Fim Projeto'
      FieldName = 'FIMPROJETO'
    end
    object cdsMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsMovTEMPOPROJETO: TTimeField
      DisplayLabel = 'Tempo Projeto'
      FieldName = 'TEMPOPROJETO'
      DisplayFormat = 'HH:mm'
    end
    object cdsMovIDMOVORIGEM: TIntegerField
      FieldName = 'IDMOVORIGEM'
      Required = True
    end
  end
  object dspMov: TDataSetProvider
    DataSet = sqlMov
    UpdateMode = upWhereKeyOnly
    Left = 40
    Top = 88
  end
  object dsMov: TDataSource
    DataSet = cdsMov
    Left = 112
    Top = 80
  end
  object sqlLog: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT STATUS,DATA,USUARIO,MOTIVOPAUSA FROM CRMLOGSTATUS'#13#10'WHERE ' +
      'IDMOV = :IDMOV AND CODCOLIGADA = :CODCOLIGADA'#13#10'ORDER BY DATA DES' +
      'C'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 184
    Top = 24
    object sqlLogSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 50
    end
    object sqlLogDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlLogUSUARIO: TStringField
      FieldName = 'USUARIO'
      Size = 30
    end
    object sqlLogMOTIVOPAUSA: TStringField
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
  end
  object cdsLog: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspLog'
    Left = 256
    Top = 24
    object cdsLogSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 50
    end
    object cdsLogDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsLogUSUARIO: TStringField
      DisplayLabel = 'Usuario'
      FieldName = 'USUARIO'
      Size = 30
    end
    object cdsLogMOTIVOPAUSA: TStringField
      DisplayLabel = 'Motivo Pausa'
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
  end
  object dspLog: TDataSetProvider
    DataSet = sqlLog
    UpdateMode = upWhereKeyOnly
    Left = 184
    Top = 80
  end
  object dsLog: TDataSource
    DataSet = cdsLog
    Left = 256
    Top = 80
  end
  object sdsUsuProjetista: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT DISTINCT(U.CODUSUARIO) FROM CRMUSUARIO U'#13#10'INNER JOIN CRMA' +
      'CESSO A ON A.CODUSUARIO = U.CODUSUARIO'#13#10'INNER JOIN CRMPERFIL P O' +
      'N P.CODPERFIL = A.CODPERFIL AND (MENUS LIKE ('#39'%A060411%'#39')'#13#10'OR ME' +
      'NUS LIKE ('#39'%A060414%'#39'))'#13#10'WHERE U.ATIVO = 1'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 39
    Top = 160
    object sdsUsuProjetistaCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Required = True
      Size = 30
    end
  end
  object dsUsuProjetista: TDataSource
    DataSet = sdsUsuProjetista
    Left = 135
    Top = 160
  end
  object cdsGrafico: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 216
    Top = 160
    object cdsGraficoNOME: TStringField
      FieldName = 'NOME'
      Size = 30
    end
    object cdsGraficoDATAFINAL: TDateTimeField
      FieldName = 'DATAFINAL'
    end
    object cdsGraficoHORAS: TDateTimeField
      FieldName = 'HORAS'
      DisplayFormat = 'HH:mm'
    end
    object cdsGraficoDATAINICIAL: TDateTimeField
      FieldName = 'DATAINICIAL'
    end
  end
  object dsGrafico: TDataSource
    Left = 296
    Top = 160
  end
end
