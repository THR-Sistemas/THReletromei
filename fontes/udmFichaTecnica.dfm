object dmFichaTecnica: TdmFichaTecnica
  OldCreateOrder = False
  Height = 227
  Width = 467
  object sqlFicha: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 'SELECT *  FROM CRMFICHATECNICA'#13#10' WHERE CODCOLIGADA = :PCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 57
    Top = 30
    object sqlFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object sqlFichaACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object sqlFichaCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object sqlFichaDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 60
    end
    object sqlFichaDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object sqlFichaPERMITEMULTIPLO: TIntegerField
      FieldName = 'PERMITEMULTIPLO'
    end
    object sqlFichaUTILIZAITEMEXTRA: TIntegerField
      FieldName = 'UTILIZAITEMEXTRA'
    end
    object sqlFichaESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
    end
    object sqlFichaESTOQUEMINIMO: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
    end
    object sqlFichaESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      FixedChar = True
      Size = 1
    end
    object sqlFichaESTOQUEMANUAL: TStringField
      FieldName = 'ESTOQUEMANUAL'
      FixedChar = True
      Size = 1
    end
    object sqlFichaPONTOPEDIDO: TIntegerField
      FieldName = 'PONTOPEDIDO'
    end
    object sqlFichaITEMCOMUM: TSmallintField
      FieldName = 'ITEMCOMUM'
    end
    object sqlFichaINJECAOBORRACHA: TIntegerField
      FieldName = 'INJECAOBORRACHA'
    end
    object sqlFichaMATERIAL: TStringField
      FieldName = 'MATERIAL'
      Size = 100
    end
    object sqlFichaPROCESSO: TStringField
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dspFicha: TDataSetProvider
    DataSet = sqlFicha
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspFichaGetTableName
    Left = 140
    Top = 30
  end
  object cdsFicha: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspFicha'
    BeforePost = cdsFichaBeforePost
    AfterScroll = cdsFichaAfterScroll
    OnNewRecord = cdsFichaNewRecord
    Left = 57
    Top = 80
    object cdsFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
      Required = True
    end
    object cdsFichaDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 200
    end
    object cdsFichaACABAMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Acabamento'
      FieldName = 'ACABAMENTO'
      Size = 10
    end
    object cdsFichaCHAPA: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object cdsFichaDESENHO: TStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 60
    end
    object cdsFichaDIMENSAO: TStringField
      Tag = 1
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DIMENSAO'
      Size = 30
    end
    object cdsFichaPERMITEMULTIPLO: TIntegerField
      Tag = 1
      DisplayLabel = 'Permite Mult.'
      FieldName = 'PERMITEMULTIPLO'
    end
    object cdsFichaUTILIZAITEMEXTRA: TIntegerField
      Tag = 1
      DisplayLabel = 'Uti. Extra'
      FieldName = 'UTILIZAITEMEXTRA'
    end
    object cdsFichaESTOQUE: TIntegerField
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUE'
    end
    object cdsFichaESTOQUEMINIMO: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
    end
    object cdsFichaESTOQUEROTATIVO: TStringField
      FieldName = 'ESTOQUEROTATIVO'
      FixedChar = True
      Size = 1
    end
    object cdsFichaESTOQUEMANUAL: TStringField
      FieldName = 'ESTOQUEMANUAL'
      FixedChar = True
      Size = 1
    end
    object cdsFichaPONTOPEDIDO: TIntegerField
      DefaultExpression = '0'
      FieldName = 'PONTOPEDIDO'
    end
    object cdsFichaITEMCOMUM: TSmallintField
      DefaultExpression = '0'
      FieldName = 'ITEMCOMUM'
    end
    object cdsFichaINJECAOBORRACHA: TIntegerField
      FieldName = 'INJECAOBORRACHA'
    end
    object cdsFichaMATERIAL: TStringField
      FieldName = 'MATERIAL'
      Size = 100
    end
    object cdsFichaPROCESSO: TStringField
      FieldName = 'PROCESSO'
      Size = 100
    end
  end
  object dsFicha: TDataSource
    DataSet = cdsFicha
    OnStateChange = dsFichaStateChange
    Left = 141
    Top = 86
  end
  object sqlFichaTecnicaLote: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT * FROM CRMFICHATECNICALOTE'#13#10'WHERE CODCOLIGADA = :CODCOLIG' +
      'ADA'#13#10'AND IDCRMFICHATECNICALOTE IN ('#13#10'SELECT IDLOTE FROM CRMFICHA' +
      'TECNICALOTEVINCULO'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA AND IDFICHA' +
      ' = :IDFICHA'#13#10')'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDFICHA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 59
    Top = 158
    object sqlFichaTecnicaLoteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField
      FieldName = 'IDCRMFICHATECNICALOTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlFichaTecnicaLoteNOME: TStringField
      FieldName = 'NOME'
      Size = 40
    end
    object sqlFichaTecnicaLoteDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlFichaTecnicaLoteUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlFichaTecnicaLoteUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dspFichaTecnicaLote: TDataSetProvider
    DataSet = sqlFichaTecnicaLote
    Left = 166
    Top = 158
  end
  object cdsFichaTecnicaLote: TClientDataSet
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
    ProviderName = 'dspFichaTecnicaLote'
    StoreDefs = True
    Left = 275
    Top = 152
    object cdsFichaTecnicaLoteCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsFichaTecnicaLoteIDCRMFICHATECNICALOTE: TIntegerField
      FieldName = 'IDCRMFICHATECNICALOTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsFichaTecnicaLoteNOME: TStringField
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 40
    end
    object cdsFichaTecnicaLoteDESCRICAO: TMemoField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsFichaTecnicaLoteUSUARIOCRIACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsFichaTecnicaLoteUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsFichaTecnicaLoteDATACRIACAO: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object cdsFichaTecnicaLoteDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
  end
  object dtsFichaTecnicaLote: TDataSource
    DataSet = cdsFichaTecnicaLote
    Left = 388
    Top = 158
  end
end
