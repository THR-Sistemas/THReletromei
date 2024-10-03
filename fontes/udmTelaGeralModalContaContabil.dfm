object dmTelaGeralModalContaContabil: TdmTelaGeralModalContaContabil
  OldCreateOrder = False
  Height = 150
  Width = 366
  object sqlConta: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.*,'#13#10'       B.REDUZIDO,'#13#10'       B.DESCRICAO DESCRICAOCON' +
      'TA,'#13#10'       B.NATUREZA,'#13#10'       CASE WHEN B.NATUREZA = 0 THEN '#39'C' +
      'REDORA'#39#13#10'            WHEN B.NATUREZA = 1 THEN '#39'DEVEDORA'#39' '#13#10'     ' +
      '  END DESCRICAONATUREZA '#13#10'FROM FCFOCONT A'#13#10' LEFT OUTER JOIN CCON' +
      'TA B ON B.CODCOLIGADA = A.CODCOLCONTA AND B.CODCONTA = A.CODCONT' +
      'A'#13#10' WHERE A.CODCFO = :CODCFO'#13#10'     AND A.CODCOLIGADA = :CODCOLIG' +
      'ADA'#13#10'     AND A.TIPO = :TIPO'#13#10'     AND A.IDCFOCONT = :IDCFOCONT'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TIPO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCFOCONT'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
    object sqlContaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlContaIDCFOCONT: TIntegerField
      FieldName = 'IDCFOCONT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlContaCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object sqlContaTIPO: TSmallintField
      FieldName = 'TIPO'
      Required = True
    end
    object sqlContaPAGREC: TSmallintField
      FieldName = 'PAGREC'
      Required = True
    end
    object sqlContaPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      Precision = 15
      Size = 4
    end
    object sqlContaCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object sqlContaCODDEPARTAMENTO: TStringField
      FieldName = 'CODDEPARTAMENTO'
      Size = 25
    end
    object sqlContaCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object sqlContaCODHISTP: TStringField
      FieldName = 'CODHISTP'
      Size = 10
    end
    object sqlContaCOMPLHISTORICO: TStringField
      FieldName = 'COMPLHISTORICO'
      Size = 250
    end
    object sqlContaCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Required = True
    end
    object sqlContaCODCOLCONTA: TSmallintField
      FieldName = 'CODCOLCONTA'
      Required = True
    end
    object sqlContaCODCONTA: TStringField
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object sqlContaCLASSCONTA: TStringField
      FieldName = 'CLASSCONTA'
      Size = 10
    end
    object sqlContaRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlContaRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlContaRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlContaRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object sqlContaREDUZIDO: TStringField
      FieldName = 'REDUZIDO'
      ProviderFlags = []
    end
    object sqlContaDESCRICAOCONTA: TStringField
      FieldName = 'DESCRICAOCONTA'
      ProviderFlags = []
      Size = 40
    end
    object sqlContaNATUREZA: TSmallintField
      FieldName = 'NATUREZA'
      ProviderFlags = []
    end
    object sqlContaDESCRICAONATUREZA: TStringField
      FieldName = 'DESCRICAONATUREZA'
      ProviderFlags = []
      Size = 8
    end
  end
  object dspConta: TDataSetProvider
    DataSet = sqlConta
    UpdateMode = upWhereKeyOnly
    Left = 118
    Top = 22
  end
  object cdsConta: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'CODCFO'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'TIPO'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDCFOCONT'
        ParamType = ptInput
      end>
    ProviderName = 'dspConta'
    AfterInsert = cdsContaAfterInsert
    BeforePost = cdsContaBeforePost
    AfterPost = cdsContaAfterPost
    AfterScroll = cdsContaAfterScroll
    Left = 203
    Top = 22
    object cdsContaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsContaIDCFOCONT: TIntegerField
      FieldName = 'IDCFOCONT'
      Required = True
    end
    object cdsContaCODCFO: TStringField
      FieldName = 'CODCFO'
      Required = True
      Size = 25
    end
    object cdsContaTIPO: TSmallintField
      FieldName = 'TIPO'
      Required = True
    end
    object cdsContaPAGREC: TSmallintField
      FieldName = 'PAGREC'
      Required = True
    end
    object cdsContaPERCENTUAL: TFMTBCDField
      FieldName = 'PERCENTUAL'
      Precision = 15
      Size = 4
    end
    object cdsContaCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object cdsContaCODDEPARTAMENTO: TStringField
      FieldName = 'CODDEPARTAMENTO'
      Size = 25
    end
    object cdsContaCODCCUSTO: TStringField
      FieldName = 'CODCCUSTO'
      Size = 25
    end
    object cdsContaCODHISTP: TStringField
      FieldName = 'CODHISTP'
      Size = 10
    end
    object cdsContaCOMPLHISTORICO: TStringField
      FieldName = 'COMPLHISTORICO'
      Size = 250
    end
    object cdsContaCODCOLCFO: TSmallintField
      FieldName = 'CODCOLCFO'
      Required = True
    end
    object cdsContaCODCOLCONTA: TSmallintField
      FieldName = 'CODCOLCONTA'
      Required = True
    end
    object cdsContaCODCONTA: TStringField
      FieldName = 'CODCONTA'
      Required = True
      Size = 40
    end
    object cdsContaCLASSCONTA: TStringField
      FieldName = 'CLASSCONTA'
      Size = 10
    end
    object cdsContaRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsContaRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsContaRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsContaRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsContaREDUZIDO: TStringField
      FieldName = 'REDUZIDO'
    end
    object cdsContaDESCRICAOCONTA: TStringField
      FieldName = 'DESCRICAOCONTA'
      Size = 40
    end
    object cdsContaDESCRICAONATUREZA: TStringField
      DisplayLabel = 'Descri'#231#227'o Natureza'
      FieldName = 'DESCRICAONATUREZA'
      Size = 8
    end
    object cdsContaNATUREZA: TSmallintField
      DisplayLabel = 'Natureza'
      FieldName = 'NATUREZA'
    end
  end
  object dtsConta: TDataSource
    DataSet = cdsConta
    Left = 287
    Top = 22
  end
end
