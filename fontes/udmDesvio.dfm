object dmDesvio: TdmDesvio
  OldCreateOrder = False
  Height = 124
  Width = 364
  object sqlDesvio: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMDESVIO'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'AND I' +
      'DMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA DESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 43
    Top = 30
    object sqlDesvioCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlDesvioIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
      Required = True
    end
    object sqlDesvioIDDESVIO: TIntegerField
      FieldName = 'IDDESVIO'
      Required = True
    end
    object sqlDesvioDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlDesvioDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlDesvioCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dspDesvio: TDataSetProvider
    DataSet = sqlDesvio
    Left = 110
    Top = 30
  end
  object cdsDesvio: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsFollowUpIndex1'
        DescFields = 'DATA'
        Fields = 'DATA'
        Options = [ixDescending]
      end>
    Params = <>
    ProviderName = 'dspDesvio'
    StoreDefs = True
    AfterPost = cdsDesvioAfterPost
    BeforeApplyUpdates = cdsDesvioBeforeApplyUpdates
    Left = 187
    Top = 30
    object cdsDesvioCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsDesvioIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsDesvioIDDESVIO: TIntegerField
      FieldName = 'IDDESVIO'
    end
    object cdsDesvioDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsDesvioDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsDesvioCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsDesvio: TDataSource
    DataSet = cdsDesvio
    OnStateChange = dtsDesvioStateChange
    Left = 268
    Top = 30
  end
end
