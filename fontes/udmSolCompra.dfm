object dmsolcompra: Tdmsolcompra
  OldCreateOrder = False
  Height = 182
  Width = 325
  object cdsItmSolCompra: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspItemPedido'
    Left = 115
    Top = 46
    object cdsItmSolCompraSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsItmSolCompraCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItmSolCompraIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItmSolCompraNSEQITEM: TIntegerField
      Tag = 1
      DisplayLabel = 'Seq.'
      FieldName = 'NSEQITEM'
      Required = True
    end
    object cdsItmSolCompraIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
    end
    object cdsItmSolCompraCODUND: TStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItmSolCompraDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItmSolCompraQUANTIDADE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraSELECAOPRECO: TStringField
      Tag = 1
      DisplayLabel = 'Sele'#231#227'o Pre'#231'o'
      FieldName = 'SELECAOPRECO'
      Size = 10
    end
    object cdsItmSolCompraVALORUNITARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'VALORUNITARIO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORTOTAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsItmSolCompraPERCENTUALDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = '% Desconto'
      FieldName = 'PERCENTUALDESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Desconto'
      FieldName = 'VALORDESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraDESENHO: TStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 240
    end
    object cdsItmSolCompraHISTORICO: TMemoField
      Tag = 1
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItmSolCompraBASEICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ICMS'
      FieldName = 'BASEICMS'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraALIQUOTAICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'ALIQUOTAICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS'
      FieldName = 'VALORICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraBASEIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base IPI'
      FieldName = 'BASEIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraALIQUOTAIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota IPI'
      FieldName = 'ALIQUOTAIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'VALORIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraBASEST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ST'
      FieldName = 'BASEST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraALIQUOTAST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ST'
      FieldName = 'ALIQUOTAST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'VALORST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraCODGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Grupo'
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object cdsItmSolCompraCODSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Sub-Grupo'
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object cdsItmSolCompraVALORQUILO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o por Quilo'
      FieldName = 'VALORQUILO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraVALORUNITORIGINAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit. Original'
      FieldName = 'VALORUNITORIGINAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      Size = 255
    end
    object cdsItmSolCompravalormanual: TStringField
      FieldName = 'valormanual'
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsItmSolCompraobsOPC: TMemoField
      FieldName = 'obsOPC'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItmSolCompraobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItmSolCompraPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsItmSolCompraCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 100
    end
    object cdsItmSolCompraNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsItmSolCompraCODIGOAUXILIAR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsItmSolCompraDESCRICAOGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Grupo'
      FieldName = 'DESCRICAOGRUPO'
      Size = 100
    end
    object cdsItmSolCompraDESCRICAOSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Sub-Grupo'
      FieldName = 'DESCRICAOSUBGRUPO'
      Size = 100
    end
    object cdsItmSolCompraENVIADO: TIntegerField
      DisplayLabel = ' '
      FieldName = 'ENVIADO'
    end
  end
end
