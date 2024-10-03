object dmMotivos: TdmMotivos
  OldCreateOrder = False
  Height = 113
  Width = 407
  object sqlMotivos: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM CRMMOTIVOS'#13#10' WHERE CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 57
    Top = 22
    object sqlMotivosCODCOLIGADA: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMotivosIDMOTIVO: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDMOTIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlMotivosDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object sqlMotivosTIPO: TStringField
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      ProviderFlags = [pfInUpdate]
      Size = 1
    end
  end
  object dspMotivos: TDataSetProvider
    DataSet = sqlMotivos
    UpdateMode = upWhereKeyOnly
    Left = 140
    Top = 22
  end
  object cdsMotivos: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMotivos'
    AfterInsert = cdsMotivosAfterInsert
    BeforePost = cdsMotivosBeforePost
    AfterApplyUpdates = cdsMotivosAfterApplyUpdates
    Left = 225
    Top = 22
    object cdsMotivosCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsMotivosIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDMOTIVO'
      Required = True
    end
    object cdsMotivosDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object cdsMotivosTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      Size = 1
    end
  end
  object dtsMotivos: TDataSource
    DataSet = cdsMotivos
    OnStateChange = dtsMotivosStateChange
    Left = 309
    Top = 22
  end
end
