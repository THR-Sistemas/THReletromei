object dmTipoPedido: TdmTipoPedido
  OldCreateOrder = False
  Height = 111
  Width = 376
  object sqlTipoPedido: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT * FROM CRMTIPOPEDIDO '#13#10'WHERE CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
    object sqlTipoPedidoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlTipoPedidoIDTIPOPEDIDO: TIntegerField
      FieldName = 'IDTIPOPEDIDO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlTipoPedidoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
  end
  object dspTipoPedido: TDataSetProvider
    DataSet = sqlTipoPedido
    UpdateMode = upWhereKeyOnly
    Left = 118
    Top = 22
  end
  object cdsTipoPedido: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspTipoPedido'
    AfterInsert = cdsTipoPedidoAfterInsert
    BeforePost = cdsTipoPedidoBeforePost
    AfterApplyUpdates = cdsTipoPedidoAfterApplyUpdates
    Left = 203
    Top = 22
    object cdsTipoPedidoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsTipoPedidoIDTIPOPEDIDO: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'IDTIPOPEDIDO'
      Required = True
    end
    object cdsTipoPedidoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
  end
  object dtsTipoPedido: TDataSource
    DataSet = cdsTipoPedido
    OnStateChange = dtsTipoPedidoStateChange
    Left = 287
    Top = 22
  end
end
