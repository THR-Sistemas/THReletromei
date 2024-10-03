object DMRepresentante: TDMRepresentante
  OldCreateOrder = False
  Height = 150
  Width = 215
  object sqlRepresentante: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT  *  FROM CRMREPRESENTANTE WHERE'#13#10' (CODCOLIGADA = :CODCOLI' +
      'GADA OR CODCOLIGADA = 0)'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 40
    Top = 16
    object sqlRepresentanteIDREPRESENTANTE: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDREPRESENTANTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRepresentanteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlRepresentanteDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 60
    end
  end
  object cdsRepresentante: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspRepresentante'
    BeforePost = cdsRepresentanteBeforePost
    OnNewRecord = cdsRepresentanteNewRecord
    Left = 40
    Top = 80
    object cdsRepresentanteIDREPRESENTANTE: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDREPRESENTANTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsRepresentanteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsRepresentanteDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 60
    end
  end
  object DsRepresentante: TDataSource
    DataSet = cdsRepresentante
    OnStateChange = DsRepresentanteStateChange
    Left = 144
    Top = 80
  end
  object dspRepresentante: TDataSetProvider
    DataSet = sqlRepresentante
    Left = 144
    Top = 16
  end
end
