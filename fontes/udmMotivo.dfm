object DmMotivo: TDmMotivo
  OldCreateOrder = False
  Height = 150
  Width = 215
  object sqlMotivo: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT  *  FROM CRMMOTIVO WHERE'#13#10' (CODCOLIGADA = :CODCOLIGADA OR' +
      ' CODCOLIGADA = 0)'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
    object sqlMotivoIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
      Required = True
    end
    object sqlMotivoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlMotivoTIPOMOTIVO: TStringField
      FieldName = 'TIPOMOTIVO'
      FixedChar = True
      Size = 2
    end
    object sqlMotivoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object cdsMotivo: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspMotivo'
    BeforePost = cdsMotivoBeforePost
    OnNewRecord = cdsMotivoNewRecord
    Left = 24
    Top = 80
    object cdsMotivoIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDMOTIVO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMotivoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsMotivoTIPOMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPOMOTIVO'
      OnGetText = cdsMotivoTIPOMOTIVOGetText
      FixedChar = True
      Size = 2
    end
    object cdsMotivoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 60
    end
  end
  object DsMotivo: TDataSource
    DataSet = cdsMotivo
    OnStateChange = DsMotivoStateChange
    Left = 112
    Top = 80
  end
  object dspMotivo: TDataSetProvider
    DataSet = sqlMotivo
    Left = 112
    Top = 16
  end
end
