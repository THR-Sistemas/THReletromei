object dmFollowUp: TdmFollowUp
  OldCreateOrder = False
  Height = 115
  Width = 363
  object sqlFollowUp: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMFOLLOWUP '#13#10'WHERE CODCOLCFO = :CODCOLCFO '#13#10'AND C' +
      'ODCFO = :CODCFO'#13#10'AND IDMOVPEDIDO = :IDMOVPEDIDO'#13#10'ORDER BY DATA D' +
      'ESC'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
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
  end
  object dspFollowUp: TDataSetProvider
    DataSet = sqlFollowUp
    Left = 110
    Top = 30
  end
  object cdsFollowUp: TClientDataSet
    Aggregates = <>
    FieldDefs = <>
    IndexDefs = <
      item
        Name = 'cdsFollowUpIndex1'
        DescFields = 'DATA'
        Fields = 'DATA'
        Options = [ixDescending]
      end>
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLCFO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOVPEDIDO'
        ParamType = ptInput
      end>
    ProviderName = 'dspFollowUp'
    StoreDefs = True
    AfterPost = cdsFollowUpAfterPost
    BeforeApplyUpdates = cdsFollowUpBeforeApplyUpdates
    Left = 187
    Top = 30
    object cdsFollowUpCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Required = True
    end
    object cdsFollowUpCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsFollowUpIDFOLLOWUP: TIntegerField
      FieldName = 'IDFOLLOWUP'
      Required = True
    end
    object cdsFollowUpATIVOPASSIVO: TSmallintField
      FieldName = 'ATIVOPASSIVO'
    end
    object cdsFollowUpCONTATO: TStringField
      DisplayLabel = 'Contato'
      FieldName = 'CONTATO'
      Size = 250
    end
    object cdsFollowUpDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsFollowUpDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsFollowUpCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
    end
    object cdsFollowUpIDMOVPEDIDO: TIntegerField
      FieldName = 'IDMOVPEDIDO'
    end
    object cdsFollowUpCODUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
  end
  object dtsFollowUp: TDataSource
    DataSet = cdsFollowUp
    OnStateChange = dtsFollowUpStateChange
    Left = 268
    Top = 30
  end
end
