object dmTelaGeralModalItensCom: TdmTelaGeralModalItensCom
  OldCreateOrder = False
  Height = 77
  Width = 314
  object sqlItem: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT I.CODCOLIGADA,I.IDITENSCOM,I.IDPRD,I.IDPRDITEM,QTDE,OBS,'#13 +
      #10'       CODIGOAUXILIAR,NOMEFANTASIA,CODIGOPRD,DESCRICAO,CODUNDCO' +
      'NTROLE CODUND,'#13#10#9'   CODTB2FAT CODGRUPO,CODTB3FAT CODSUBGRUPO,PES' +
      'OLIQUIDO,PRECO1 VALORUNITARIO, I.DATACRIACAO,I.USUARIOCRIACAO, I' +
      '.DATAALTERACAO, I.USUARIOALTERACAO'#13#10#9'   FROM CRMITENSCOMERCIAIS ' +
      'I'#13#10'INNER JOIN TPRD ON TPRD.IDPRD = I.IDPRDITEM AND TPRD.CODCOLIG' +
      'ADA = I.CODCOLIGADA'#13#10'WHERE I.CODCOLIGADA = :CODCOLIGADA'#13#10'AND I.I' +
      'DPRD  = :IDPRD'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 177
    Top = 15
    object sqlItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemIDITENSCOM: TIntegerField
      FieldName = 'IDITENSCOM'
    end
    object sqlItemIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemIDPRDITEM: TIntegerField
      FieldName = 'IDPRDITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlItemQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object sqlItemOBS: TStringField
      FieldName = 'OBS'
      Size = 250
    end
    object sqlItemCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = [pfInWhere]
    end
    object sqlItemNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInWhere]
      Size = 100
    end
    object sqlItemCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object sqlItemDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInWhere]
      Size = 240
    end
    object sqlItemCODUND: TStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInWhere]
      Size = 5
    end
    object sqlItemCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object sqlItemCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object sqlItemPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 4
    end
    object sqlItemVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 4
    end
    object sqlItemDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlItemUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlItemDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlItemUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dspItem: TDataSetProvider
    DataSet = sqlItem
    UpdateMode = upWhereKeyOnly
    Left = 97
    Top = 15
  end
  object cdsItem: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspItem'
    BeforePost = cdsItemBeforePost
    AfterPost = cdsItemAfterPost
    OnCalcFields = cdsItemCalcFields
    OnNewRecord = cdsItemNewRecord
    Left = 25
    Top = 15
    object cdsItemCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItemIDPRDITEM: TIntegerField
      FieldName = 'IDPRDITEM'
    end
    object cdsItemIDITENSCOM: TIntegerField
      FieldName = 'IDITENSCOM'
    end
    object cdsItemIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsItemQTDE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object cdsItemOBS: TStringField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'OBS'
      Size = 250
    end
    object cdsItemCODIGOAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsItemNOMEFANTASIA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsItemCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsItemDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItemCODUND: TStringField
      DisplayLabel = 'Und'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItemCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object cdsItemCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object cdsItemPESOLIQUIDO: TFMTBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsItemVALORUNITARIO: TFMTBCDField
      DisplayLabel = 'Vlr. Unit'#225'rio'
      FieldName = 'VALORUNITARIO'
      Precision = 15
      Size = 4
    end
    object cdsItemVALORTOTAL: TFMTBCDField
      DisplayLabel = 'Valor Total'
      FieldKind = fkCalculated
      FieldName = 'VALORTOTAL'
      currency = True
      Calculated = True
    end
    object cdsItemDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
      DisplayFormat = 'YYYY/MM/DD HH:NN:SS'
    end
    object cdsItemDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
      DisplayFormat = 'YYYY/MM/DD HH:NN:SS'
    end
    object cdsItemUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsItemUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
  end
  object dsItem: TDataSource
    DataSet = cdsItem
    Left = 255
    Top = 15
  end
end
