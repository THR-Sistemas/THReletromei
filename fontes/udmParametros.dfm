object dmParametros: TdmParametros
  OldCreateOrder = False
  Height = 129
  Width = 344
  object dsParametros: TDataSource
    DataSet = cdsParametros
    Left = 271
    Top = 15
  end
  object dspParametros: TDataSetProvider
    DataSet = sqlParametros
    Left = 104
    Top = 16
  end
  object cdsParametros: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    ProviderName = 'dspParametros'
    AfterPost = cdsParametrosAfterPost
    OnNewRecord = cdsParametrosNewRecord
    OnReconcileError = cdsParametrosReconcileError
    Left = 192
    Top = 16
    object cdsParametrosCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsParametrosENTERCOMOTAB: TIntegerField
      FieldName = 'ENTERCOMOTAB'
    end
    object cdsParametrosUSARFILTROANTES: TIntegerField
      FieldName = 'USARFILTROANTES'
    end
    object cdsParametrosRELATORIOPEDIDO: TIntegerField
      FieldName = 'RELATORIOPEDIDO'
    end
    object cdsParametrosLIMITEREGISTROS: TIntegerField
      FieldName = 'LIMITEREGISTROS'
    end
    object cdsParametrosITEM_NAME: TStringField
      FieldName = 'ITEM_NAME'
      Size = 60
    end
    object cdsParametrosEMAILINTEGRACAO: TWideMemoField
      FieldName = 'EMAILINTEGRACAO'
      BlobType = ftWideMemo
      Size = 1
    end
    object cdsParametrosEMAILESTORNO: TWideMemoField
      FieldName = 'EMAILESTORNO'
      BlobType = ftWideMemo
      Size = 1
    end
    object cdsParametrosEMAILINTEGRACAOTITULO: TWideMemoField
      FieldName = 'EMAILINTEGRACAOTITULO'
      BlobType = ftWideMemo
      Size = 1
    end
    object cdsParametrosEMAILESTORNOTITULO: TWideMemoField
      FieldName = 'EMAILESTORNOTITULO'
      BlobType = ftWideMemo
      Size = 1
    end
  end
  object sqlParametros: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,'#13#10'       B.ITEM_NAME'#13#10'FROM CRMPARAMETROS A '#13#10'LEFT OUT' +
      'ER JOIN CRMITEM B ON B.ITEM_ID = A.RELATORIOPEDIDO'#13#10'WHERE A.CODC' +
      'OLIGADA = :PCOLIG'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIG'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 24
    Top = 16
    object sqlParametrosCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlParametrosENTERCOMOTAB: TIntegerField
      FieldName = 'ENTERCOMOTAB'
    end
    object sqlParametrosUSARFILTROANTES: TIntegerField
      FieldName = 'USARFILTROANTES'
    end
    object sqlParametrosRELATORIOPEDIDO: TIntegerField
      FieldName = 'RELATORIOPEDIDO'
    end
    object sqlParametrosLIMITEREGISTROS: TIntegerField
      FieldName = 'LIMITEREGISTROS'
    end
    object sqlParametrosITEM_NAME: TStringField
      FieldName = 'ITEM_NAME'
      ProviderFlags = []
      Size = 60
    end
    object sqlParametrosEMAILINTEGRACAO: TWideMemoField
      FieldName = 'EMAILINTEGRACAO'
      BlobType = ftWideMemo
      Size = 1
    end
    object sqlParametrosEMAILESTORNO: TWideMemoField
      FieldName = 'EMAILESTORNO'
      BlobType = ftWideMemo
      Size = 1
    end
    object sqlParametrosEMAILINTEGRACAOTITULO: TWideMemoField
      FieldName = 'EMAILINTEGRACAOTITULO'
      BlobType = ftWideMemo
      Size = 1
    end
    object sqlParametrosEMAILESTORNOTITULO: TWideMemoField
      FieldName = 'EMAILESTORNOTITULO'
      BlobType = ftWideMemo
      Size = 1
    end
  end
end
