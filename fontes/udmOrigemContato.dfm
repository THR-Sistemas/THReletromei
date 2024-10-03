object dmOrigemContato: TdmOrigemContato
  OldCreateOrder = False
  Height = 150
  Width = 215
  object sqlOrigemContato: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMORIGEMCONTATO'#13#10'WHERE (CODCOLIGADA = :CODCOLIGAD' +
      'A OR CODCOLIGADA = 0)'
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
    object sqlOrigemContatoIDORIGEMCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDORIGEMCONTATO'
      Required = True
    end
    object sqlOrigemContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlOrigemContatoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object cdsOrigemContato: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspOrigemContato'
    BeforePost = cdsOrigemContatoBeforePost
    OnNewRecord = cdsOrigemContatoNewRecord
    Left = 40
    Top = 80
    object cdsOrigemContatoIDORIGEMCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDORIGEMCONTATO'
      Required = True
    end
    object cdsOrigemContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsOrigemContatoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object DsOrigemContato: TDataSource
    DataSet = cdsOrigemContato
    OnStateChange = DsOrigemContatoStateChange
    Left = 144
    Top = 80
  end
  object dspOrigemContato: TDataSetProvider
    DataSet = sqlOrigemContato
    Left = 144
    Top = 16
  end
end
