object dmInfoTecnica: TdmInfoTecnica
  OldCreateOrder = False
  Height = 124
  Width = 364
  object sqlInfoTecnica: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMINFOTECNICA'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10 +
      'AND IDMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA DESC'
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
    object sqlInfoTecnicaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlInfoTecnicaIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
      Required = True
    end
    object sqlInfoTecnicaIDINFOTECNICA: TIntegerField
      FieldName = 'IDINFOTECNICA'
      Required = True
    end
    object sqlInfoTecnicaDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlInfoTecnicaDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlInfoTecnicaCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dspInfoTecnica: TDataSetProvider
    DataSet = sqlInfoTecnica
    Left = 110
    Top = 30
  end
  object cdsInfoTecnica: TClientDataSet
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
    ProviderName = 'dspInfoTecnica'
    StoreDefs = True
    AfterPost = cdsInfoTecnicaAfterPost
    BeforeApplyUpdates = cdsInfoTecnicaBeforeApplyUpdates
    Left = 187
    Top = 30
    object cdsInfoTecnicaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsInfoTecnicaIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsInfoTecnicaIDINFOTECNICA: TIntegerField
      FieldName = 'IDINFOTECNICA'
    end
    object cdsInfoTecnicaDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsInfoTecnicaDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsInfoTecnicaCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsInfoTecnica: TDataSource
    DataSet = cdsInfoTecnica
    OnStateChange = dtsInfoTecnicaStateChange
    Left = 268
    Top = 30
  end
end
