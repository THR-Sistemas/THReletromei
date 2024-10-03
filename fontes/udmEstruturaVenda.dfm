object dmEstruturaVenda: TdmEstruturaVenda
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 150
  Width = 374
  object sqlProduto: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'select * from ('#13#10'SELECT p.IDPRD, '#13#10'       p.codcoligada,'#13#10'      ' +
      ' p.CODIGOPRD,'#13#10'       p.NOMEFANTASIA,'#13#10'       p.DESCRICAO,'#13#10'    ' +
      '   p.NUMNOFABRIC,'#13#10'       p.CODUNDCONTROLE,'#13#10'       p.CODTB2FAT,' +
      #13#10'       p.CODTB3FAT'#13#10'  FROM TPRD p'#13#10' WHERE p.CODCOLIGADA = :PCO' +
      'LIGADA'#13#10'   AND p.INATIVO = 0'#13#10'   AND p.ULTIMONIVEL = 1'#13#10') x'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 22
  end
  object dspProduto: TDataSetProvider
    DataSet = sqlProduto
    Left = 118
    Top = 22
  end
  object dtsProduto: TDataSource
    DataSet = cdsProduto
    Left = 287
    Top = 22
  end
  object sqlEstruturaVenda: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'select A.id,'#13#10'       A.idprd,'#13#10'       A.codcoligada,'#13#10'       A.d' +
      'escricao,'#13#10'       A.valor,'#13#10'       A.qtde,'#13#10'       A.IDPRDVINCUL' +
      'ADO,'#13#10'       A.CODCOLPRD,'#13#10'       B.DESCRICAO DESCRICAOVINCULADO' +
      #13#10'From crmEstruVenda A'#13#10'LEFT OUTER JOIN TPRD B ON B.ID = A.IDPRD' +
      'VINCULADO AND B.CODCOLIGADA = A.CODCOLPRD'#13#10'WHERE A.idprd = :PIDP' +
      'RD'#13#10'   and A.codcoligada = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PIDPRD'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 35
    Top = 94
    object sqlEstruturaVendaid: TIntegerField
      FieldName = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlEstruturaVendaidprd: TIntegerField
      FieldName = 'idprd'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlEstruturaVendacodcoligada: TSmallintField
      FieldName = 'codcoligada'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlEstruturaVendadescricao: TStringField
      FieldName = 'descricao'
      ProviderFlags = [pfInUpdate]
      Size = 200
    end
    object sqlEstruturaVendavalor: TFMTBCDField
      FieldName = 'valor'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlEstruturaVendaqtde: TFMTBCDField
      FieldName = 'qtde'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlEstruturaVendaIDPRDVINCULADO: TIntegerField
      FieldName = 'IDPRDVINCULADO'
      ProviderFlags = [pfInUpdate]
    end
    object sqlEstruturaVendaCODCOLPRD: TIntegerField
      FieldName = 'CODCOLPRD'
      ProviderFlags = [pfInUpdate]
    end
    object sqlEstruturaVendaDESCRICAOVINCULADO: TStringField
      FieldName = 'DESCRICAOVINCULADO'
      ProviderFlags = []
      Size = 240
    end
  end
  object dspEstruturaVenda: TDataSetProvider
    DataSet = sqlEstruturaVenda
    UpdateMode = upWhereKeyOnly
    Left = 118
    Top = 78
  end
  object cdsEstruturaVenda: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PIDPRD'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspEstruturaVenda'
    AfterInsert = cdsEstruturaVendaAfterInsert
    BeforePost = cdsEstruturaVendaBeforePost
    OnCalcFields = cdsEstruturaVendaCalcFields
    AfterApplyUpdates = cdsEstruturaVendaAfterApplyUpdates
    Left = 203
    Top = 94
    object cdsEstruturaVendaid: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'id'
      Required = True
    end
    object cdsEstruturaVendaidprd: TIntegerField
      DisplayLabel = 'Id Produto'
      FieldName = 'idprd'
      Required = True
    end
    object cdsEstruturaVendacodcoligada: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'codcoligada'
      Required = True
    end
    object cdsEstruturaVendadescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Size = 200
    end
    object cdsEstruturaVendavalor: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'valor'
      Required = True
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsEstruturaVendaqtde: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
    object cdsEstruturaVendaIDPRDVINCULADO: TIntegerField
      DisplayLabel = 'Id Prod.Vinculado'
      FieldName = 'IDPRDVINCULADO'
    end
    object cdsEstruturaVendaCODCOLPRD: TIntegerField
      DisplayLabel = 'Coligada Produto'
      FieldName = 'CODCOLPRD'
    end
    object cdsEstruturaVendaTotal: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Total'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object cdsEstruturaVendaDESCRICAOVINCULADO: TStringField
      DisplayLabel = 'Produto Vinculado'
      FieldName = 'DESCRICAOVINCULADO'
      Size = 240
    end
  end
  object dtsEstruturaVenda: TDataSource
    DataSet = cdsEstruturaVenda
    OnStateChange = dtsEstruturaVendaStateChange
    Left = 295
    Top = 86
  end
  object cdsProduto: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspProduto'
    AfterOpen = cdsProdutoAfterOpen
    Left = 203
    Top = 22
    object cdsProdutoIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id'
      FieldName = 'IDPRD'
      Required = True
    end
    object cdsProdutocodcoligada: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'codcoligada'
      Required = True
    end
    object cdsProdutoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsProdutoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsProdutoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsProdutoNUMNOFABRIC: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'digo Fabrica'#231#227'o'
      FieldName = 'NUMNOFABRIC'
      Size = 100
    end
    object cdsProdutoCODUNDCONTROLE: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CODUNDCONTROLE'
      Size = 5
    end
    object cdsProdutoCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object cdsProdutoCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
  end
end
