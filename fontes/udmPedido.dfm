object dmPedido: TdmPedido
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 932
  Width = 980
  object dtsPedido: TDataSource
    DataSet = cdsPedido
    OnStateChange = dtsPedidoStateChange
    Left = 288
    Top = 24
  end
  object cdsPedido: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPedido'
    BeforePost = cdsPedidoBeforePost
    AfterScroll = cdsPedidoAfterScroll
    OnNewRecord = cdsPedidoNewRecord
    BeforeApplyUpdates = cdsPedidoBeforeApplyUpdates
    AfterApplyUpdates = cdsPedidoAfterApplyUpdates
    Left = 200
    Top = 24
    object cdsPedidoCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsPedidoIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsPedidoSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 50
    end
    object cdsPedidoIDTIPOPEDIDO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Tipo Pedido'
      FieldName = 'IDTIPOPEDIDO'
    end
    object cdsPedidoDATAEMISSAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsPedidoDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsPedidoPRAZOENTREGA: TStringField
      Tag = 1
      DisplayLabel = 'Prazo Entrega'
      FieldName = 'PRAZOENTREGA'
      Size = 30
    end
    object cdsPedidoCODFILIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
    end
    object cdsPedidoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsPedidoCODCOLCFO: TIntegerField
      DisplayLabel = 'C'#243'd.Coligada Cliente'
      FieldName = 'CODCOLCFO'
    end
    object cdsPedidoCODLOC: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Local'
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsPedidoIDNAT: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Natureza'
      FieldName = 'IDNAT'
    end
    object cdsPedidoCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Cond.Pagto.'
      FieldName = 'CODCPG'
      Size = 5
    end
    object cdsPedidoNUMPEDIDO: TStringField
      Tag = 1
      DisplayLabel = 'N'#186' Pedido'
      DisplayWidth = 20
      FieldName = 'NUMPEDIDO'
    end
    object cdsPedidoCODRPR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Representante'
      FieldName = 'CODRPR'
      Size = 15
    end
    object cdsPedidoIDREVISAOORCAMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Rev. Or'#231'amento'
      FieldName = 'IDREVISAOORCAMENTO'
    end
    object cdsPedidoCONTATOORCAMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Contato Or'#231'amento'
      FieldName = 'CONTATOORCAMENTO'
      Size = 100
    end
    object cdsPedidoTIPOFRETE: TIntegerField
      Tag = 1
      DisplayLabel = 'Tipo Frete'
      FieldName = 'TIPOFRETE'
    end
    object cdsPedidoCODTRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Transportadora'
      FieldName = 'CODTRA'
      Size = 5
    end
    object cdsPedidoHISTORICO: TMemoField
      Tag = 1
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsPedidoDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsPedidoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsPedidoDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsPedidoVALORBRUTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Bruto'
      FieldName = 'VALORBRUTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidoVALORLIQUIDO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidoVALORIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'VALORIPI'
      DisplayFormat = '###,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidoVALORST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'VALORST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidoCOMISSAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'COMISSAO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidoINTEGRADO: TStringField
      Tag = 1
      DisplayLabel = 'Integrado'
      FieldName = 'INTEGRADO'
      Size = 1
    end
    object cdsPedidoIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Motivo'
      FieldName = 'IDMOTIVO'
    end
    object cdsPedidoCODTMV: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'CODTMV'
      Size = 10
    end
    object cdsPedidoSERIE: TStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Size = 3
    end
    object cdsPedidoSTATUSORIGINAL: TStringField
      Tag = 1
      DisplayLabel = 'Status Original'
      FieldName = 'STATUSORIGINAL'
      Size = 50
    end
    object cdsPedidoMOTIVOBLOQUEIO: TMemoField
      Tag = 1
      DisplayLabel = 'Motivo Bloqueio'
      FieldName = 'MOTIVOBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoMOTIVODESBLOQUEIO: TMemoField
      Tag = 1
      DisplayLabel = 'Motivo Desbloqueio'
      FieldName = 'MOTIVODESBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoUSUARIODESBLOQUEIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Desbloqueio'
      FieldName = 'USUARIODESBLOQUEIO'
      Size = 30
    end
    object cdsPedidoDATADESBLOQUEIO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Desbloqueio'
      FieldName = 'DATADESBLOQUEIO'
    end
    object cdsPedidoUSUARIOBLOQUEIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Bloqueio'
      FieldName = 'USUARIOBLOQUEIO'
      Size = 30
    end
    object cdsPedidoDATABLOQUEIO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Bloqueio'
      FieldName = 'DATABLOQUEIO'
    end
    object cdsPedidoUSUARIOINTEGRACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Integra'#231#227'o'
      FieldName = 'USUARIOINTEGRACAO'
      Size = 30
    end
    object cdsPedidoDATAINTEGRACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Integra'#231#227'o'
      FieldName = 'DATAINTEGRACAO'
    end
    object cdsPedidoIDMOVGERADO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Mov. Gerado'
      FieldName = 'IDMOVGERADO'
    end
    object cdsPedidoNORDEMGERADO: TStringField
      Tag = 1
      DisplayLabel = 'N'#176' Mov. Gerado'
      FieldName = 'NORDEMGERADO'
      Size = 25
    end
    object cdsPedidoUSUARIOESTORNO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Estorno'
      FieldName = 'USUARIOESTORNO'
      Size = 30
    end
    object cdsPedidoDATAESTORNO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Estorno'
      FieldName = 'DATAESTORNO'
    end
    object cdsPedidoOBS: TMemoField
      Tag = 1
      DisplayLabel = 'Obs.'
      FieldName = 'OBS'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoDESCONTO: TFMTBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DESCONTO'
      OnChange = cdsPedidoDESCONTOChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsPedidocomentario: TMemoField
      Tag = 1
      DisplayLabel = 'Coment'#225'rio'
      FieldName = 'comentario'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoIDFOLLOWUP: TIntegerField
      DisplayLabel = 'Id FollowUp'
      FieldName = 'IDFOLLOWUP'
    end
    object cdsPedidoDATAFOLLOWUP: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data FollowUp'
      FieldName = 'DATAFOLLOWUP'
    end
    object cdsPedidoNOMECLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOMECLIENTE'
      Size = 60
    end
    object cdsPedidoCNPJCLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ'
      FieldName = 'CNPJCLIENTE'
    end
    object cdsPedidoNOMETRANSP: TStringField
      Tag = 1
      DisplayLabel = 'Transportadora'
      FieldName = 'NOMETRANSP'
      Size = 40
    end
    object cdsPedidoDESCRICAOTIPOPEDIDO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Pedido'
      FieldName = 'DESCRICAOTIPOPEDIDO'
      Size = 200
    end
    object cdsPedidoNOMEFILIAL: TStringField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object cdsPedidoNOMELOCALESTOQUE: TStringField
      Tag = 1
      DisplayLabel = 'Local Estoque'
      FieldName = 'NOMELOCALESTOQUE'
      Size = 40
    end
    object cdsPedidoNOMENATUREZA: TStringField
      Tag = 1
      DisplayLabel = 'Natureza'
      FieldName = 'NOMENATUREZA'
      Size = 50
    end
    object cdsPedidoCODNATUREZA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Natureza'
      FieldName = 'CODNATUREZA'
    end
    object cdsPedidoDESCRICAOCPG: TStringField
      Tag = 1
      DisplayLabel = 'Condi'#231#227'o Pagto.'
      FieldName = 'DESCRICAOCPG'
      Size = 100
    end
    object cdsPedidoNOMEREPRESENTANTE: TStringField
      Tag = 1
      DisplayLabel = 'Representante'
      FieldName = 'NOMEREPRESENTANTE'
      Size = 40
    end
    object cdsPedidoDESCRICAOREVISAO: TStringField
      Tag = 1
      DisplayLabel = 'Revis'#227'o'
      FieldName = 'DESCRICAOREVISAO'
      Size = 200
    end
    object cdsPedidoDESCRICAOMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Motivo'
      FieldName = 'DESCRICAOMOTIVO'
      Size = 200
    end
    object cdsPedidoFRETE: TStringField
      Tag = 1
      DisplayLabel = 'Frete'
      FieldName = 'FRETE'
      Size = 9
    end
    object cdsPedidoNOMETIPOMOVIMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'NOMETIPOMOVIMENTO'
      Size = 100
    end
    object cdsPedidoDESCRICAOSTATUS: TStringField
      DisplayLabel = 'Descri'#231#227'o Status'
      FieldName = 'DESCRICAOSTATUS'
      Size = 50
    end
    object cdsPedidoDESCRICAOINTEGRADO: TStringField
      DisplayLabel = 'Descri'#231#227'o Integrado'
      FieldName = 'DESCRICAOINTEGRADO'
      Size = 1
    end
    object cdsPedidoCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 32
    end
    object cdsPedidoCODETD: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CODETD'
      Size = 2
    end
    object cdsPedidoDESCRICAOFOLLOWUP: TMemoField
      DisplayLabel = 'FollowUp'
      FieldName = 'DESCRICAOFOLLOWUP'
      BlobType = ftMemo
      Size = 1
    end
    object cdsPedidoNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N'#176' Movimento'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsPedidoSTATUSENG: TStringField
      Tag = 1
      DisplayLabel = 'Status Processo'
      FieldName = 'STATUSENG'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsPedidoEMBALAGEM: TStringField
      DisplayLabel = 'Embalagem'
      FieldName = 'EMBALAGEM'
      Size = 15
    end
    object cdsPedidoVOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'VOLUME'
    end
    object cdsPedidoPESOLIQUIDO: TFMTBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsPedidoPESOBRUTO: TFMTBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object cdsPedidoIDMOVSOL: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Sol.Compra'
      FieldName = 'IDMOVSOL'
    end
    object cdsPedidoDATAFECHAMENTO: TSQLTimeStampField
      DisplayLabel = 'Fechamento'
      FieldName = 'DATAFECHAMENTO'
    end
    object cdsPedidoDTPREVLIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Previs'#227'o Libera'#231#227'o'
      FieldName = 'DTPREVLIBERACAO'
    end
    object cdsPedidoCODUSUPROJETISTA: TStringField
      Tag = 1
      DisplayLabel = 'Projetista'
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object cdsPedidoDTSOLICITACAO: TSQLTimeStampField
      DisplayLabel = 'Data Sol.Compra'
      FieldName = 'DTSOLICITACAO'
    end
    object cdsPedidoINICIOPROJETO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'In'#237'cio Projeto'
      FieldName = 'INICIOPROJETO'
    end
    object cdsPedidoFIMPROJETO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Fim Projeto'
      FieldName = 'FIMPROJETO'
    end
    object cdsPedidoTEMPOPROJETO: TTimeField
      Tag = 1
      DisplayLabel = 'Tempo Projeto'
      FieldName = 'TEMPOPROJETO'
    end
    object cdsPedidoTEMSOLICITACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'Tem Solicita'#231#227'o ?'
      FieldName = 'TEMSOLICITACAO'
    end
    object cdsPedidoMOTIVOPAUSA: TStringField
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
    object cdsPedidoPINTURAEXTINT: TStringField
      FieldName = 'PINTURAEXTINT'
      Size = 35
    end
    object cdsPedidoPLACAMONTAGEM: TStringField
      FieldName = 'PLACAMONTAGEM'
      Size = 35
    end
    object cdsPedidoBASESOLEIRA: TStringField
      FieldName = 'BASESOLEIRA'
      Size = 35
    end
    object cdsPedidoESPECIALPINTURAEXTINT: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT'
      Size = 60
    end
    object cdsPedidoESPECIALPLACAMONTAGEM: TStringField
      FieldName = 'ESPECIALPLACAMONTAGEM'
      Size = 60
    end
    object cdsPedidoESPECIALBASESOLEIRA: TStringField
      FieldName = 'ESPECIALBASESOLEIRA'
      Size = 60
    end
    object cdsPedidoCAMADAMEDIATEMPO: TStringField
      FieldName = 'CAMADAMEDIATEMPO'
      Size = 10
    end
    object cdsPedidoCAMADAMEDIAABRIGADO: TStringField
      FieldName = 'CAMADAMEDIAABRIGADO'
      Size = 10
    end
    object cdsPedidoESPECIALPINTURAEXTINT2: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT2'
      Size = 60
    end
    object cdsPedidoFUNDOPRIMER: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'FUNDOPRIMER'
    end
    object cdsPedidoLOTERAL7032: TStringField
      FieldName = 'LOTERAL7032'
      Size = 30
    end
    object cdsPedidoLOTEMUNSELLN65: TStringField
      FieldName = 'LOTEMUNSELLN65'
      Size = 30
    end
    object cdsPedidoLOTERAL7035: TStringField
      FieldName = 'LOTERAL7035'
      Size = 30
    end
    object cdsPedidoLOTELARANJAMUNSELL25: TStringField
      FieldName = 'LOTELARANJAMUNSELL25'
      Size = 30
    end
    object cdsPedidoLOTEPRETORAL9011: TStringField
      FieldName = 'LOTEPRETORAL9011'
      Size = 30
    end
    object cdsPedidoCAMADAMEDIA: TStringField
      FieldName = 'CAMADAMEDIA'
      Size = 10
    end
    object cdsPedidoCAMADAENCONTRADA1: TStringField
      FieldName = 'CAMADAENCONTRADA1'
      Size = 60
    end
    object cdsPedidoCAMADAENCONTRADA2: TStringField
      FieldName = 'CAMADAENCONTRADA2'
      Size = 60
    end
    object cdsPedidoESPECIALLOTE: TStringField
      FieldName = 'ESPECIALLOTE'
      Size = 60
    end
    object cdsPedidoGERAEXPEDICAO: TSmallintField
      Tag = 1
      DisplayLabel = 'Expedi'#231#227'o'
      FieldName = 'GERAEXPEDICAO'
    end
    object cdsPedidoUSUARIOPVAPROVADO: TStringField
      FieldName = 'USUARIOPVAPROVADO'
      Size = 30
    end
    object cdsPedidoDATAPVAPROVADO: TSQLTimeStampField
      FieldName = 'DATAPVAPROVADO'
    end
    object cdsPedidoIDMOVINTEGRACAOPAI: TIntegerField
      FieldName = 'IDMOVINTEGRACAOPAI'
    end
    object cdsPedidoGRAUPROTECAO: TStringField
      FieldName = 'GRAUPROTECAO'
      Size = 100
    end
    object cdsPedidoFORMACONSTRUTIVA: TStringField
      FieldName = 'FORMACONSTRUTIVA'
      Size = 100
    end
    object cdsPedidoATIVIDADE: TStringField
      FieldName = 'ATIVIDADE'
      Size = 25
    end
    object cdsPedidoVALIDADEATIVIDADE: TStringField
      DisplayWidth = 50
      FieldName = 'VALIDADEATIVIDADE'
      Size = 50
    end
    object cdsPedidoPEDIDOCOPIADO: TSmallintField
      FieldName = 'PEDIDOCOPIADO'
    end
    object cdsPedidoUSUARIOSTATUSAGUARDANDO: TStringField
      FieldName = 'USUARIOSTATUSAGUARDANDO'
      Size = 40
    end
    object cdsPedidoDATAPROCESSAMENTOAGUARDANDO: TSQLTimeStampField
      FieldName = 'DATAPROCESSAMENTOAGUARDANDO'
    end
    object cdsPedidoDATASTATUSAGUARDANDO: TSQLTimeStampField
      FieldName = 'DATASTATUSAGUARDANDO'
    end
    object cdsPedidoORCAMENTOELABORADOPOR: TStringField
      FieldName = 'ORCAMENTOELABORADOPOR'
      Size = 40
    end
    object cdsPedidoACESSOMANUTENCAO: TStringField
      FieldName = 'ACESSOMANUTENCAO'
    end
    object cdsPedidoALIMENTACAOENTRADA: TStringField
      FieldName = 'ALIMENTACAOENTRADA'
    end
    object cdsPedidoACESSOPINTURA: TStringField
      FieldName = 'ACESSOPINTURA'
    end
    object cdsPedidoUSUARIOSTATUSEXECUCAO: TStringField
      FieldName = 'USUARIOSTATUSEXECUCAO'
      Size = 40
    end
    object cdsPedidoUSUARIOSTATUSPAUSA: TStringField
      FieldName = 'USUARIOSTATUSPAUSA'
      Size = 40
    end
    object cdsPedidoDATASTATUSEXECUCAO: TSQLTimeStampField
      FieldName = 'DATASTATUSEXECUCAO'
    end
    object cdsPedidoDATASTATUSPAUSA: TSQLTimeStampField
      FieldName = 'DATASTATUSPAUSA'
    end
    object cdsPedidoFIMESTIMADOPROJETO: TSQLTimeStampField
      FieldName = 'FIMESTIMADOPROJETO'
    end
    object cdsPedidoBLOQUEIOEDICAO: TStringField
      FieldName = 'BLOQUEIOEDICAO'
      Size = 40
    end
    object cdsPedidoTIPOACESSOTRASEIRO: TStringField
      FieldName = 'TIPOACESSOTRASEIRO'
      Size = 30
    end
    object cdsPedidoACESSOMANUTENCAOSAIDA: TStringField
      FieldName = 'ACESSOMANUTENCAOSAIDA'
      Size = 15
    end
    object cdsPedidoENTRADACAMPO: TStringField
      FieldName = 'ENTRADACAMPO'
      Size = 15
    end
    object cdsPedidoSAIDACAMPO: TStringField
      FieldName = 'SAIDACAMPO'
      Size = 15
    end
    object cdsPedidoACESSOMANUTENCAOENTRADA: TStringField
      FieldName = 'ACESSOMANUTENCAOENTRADA'
      Size = 15
    end
    object cdsPedidoDATAMETAFINALIZACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Meta Finaliza'#231#227'o'
      FieldName = 'DATAMETAFINALIZACAO'
      DisplayFormat = 'DD/MM/YYYY'
    end
    object cdsPedidoHORASPROJETO: TIntegerField
      Tag = 1
      DisplayLabel = 'Horas Projeto'
      FieldName = 'HORASPROJETO'
    end
    object cdsPedidoUSUARIOVALIDADOR: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Validador'
      FieldName = 'USUARIOVALIDADOR'
      Size = 40
    end
    object cdsPedidoDATAVALIDADORALT: TSQLTimeStampField
      FieldName = 'DATAVALIDADORALT'
    end
    object cdsPedidoUSUARIOVALIDADORALT: TStringField
      FieldName = 'USUARIOVALIDADORALT'
      Size = 40
    end
    object cdsPedidoDATAVALIDADOR: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Valida'#231#227'o'
      FieldName = 'DATAVALIDADOR'
    end
    object cdsPedidoFLAGOPERACAOTRIANGULAR: TSmallintField
      FieldName = 'FLAGOPERACAOTRIANGULAR'
    end
    object cdsPedidoCODCFOTRIANGULAR: TStringField
      FieldName = 'CODCFOTRIANGULAR'
      Size = 15
    end
    object cdsPedidoNOMECLIENTETRIANGULAR: TStringField
      FieldName = 'NOMECLIENTETRIANGULAR'
      Size = 100
    end
    object cdsPedidoCORRENTENOMINAL: TStringField
      FieldName = 'CORRENTENOMINAL'
      Size = 50
    end
    object cdsPedidoCORRENTECC: TStringField
      FieldName = 'CORRENTECC'
      Size = 50
    end
    object cdsPedidoMODELODISJUNTOR: TStringField
      FieldName = 'MODELODISJUNTOR'
      Size = 50
    end
    object cdsPedidoTENSAONOMINAL: TStringField
      FieldName = 'TENSAONOMINAL'
      Size = 10
    end
    object cdsPedidoCLIENTEFINAL: TStringField
      FieldName = 'CLIENTEFINAL'
      Size = 80
    end
    object cdsPedidoDISJUNTORENTRADA: TStringField
      FieldName = 'DISJUNTORENTRADA'
      Size = 50
    end
    object cdsPedidoLATERALPERSONALIZADA: TStringField
      FieldName = 'LATERALPERSONALIZADA'
      Size = 40
    end
    object cdsPedidoPOLODISJUNTORENTRADA: TStringField
      FieldName = 'POLODISJUNTORENTRADA'
      Size = 40
    end
    object cdsPedidoPOLODISJUNTORALIMENTADOR: TStringField
      FieldName = 'POLODISJUNTORALIMENTADOR'
      Size = 40
    end
    object cdsPedidoCNPJCLIENTETRIANGULAR: TStringField
      FieldName = 'CNPJCLIENTETRIANGULAR'
      ProviderFlags = []
    end
    object cdsPedidoCODCOLCFOTRIANGULAR: TIntegerField
      FieldName = 'CODCOLCFOTRIANGULAR'
    end
    object cdsPedidoSTATUSREPOSICAO: TStringField
      FieldName = 'STATUSREPOSICAO'
      Size = 30
    end
    object cdsPedidoTERMINALALIMENTADORRENTRADA: TStringField
      FieldName = 'TERMINALALIMENTADORRENTRADA'
      Size = 40
    end
    object cdsPedidoTERMINALDISJUNTORENTRADA: TStringField
      FieldName = 'TERMINALDISJUNTORENTRADA'
      Size = 40
    end
    object cdsPedidoINSPECAOFINAL: TIntegerField
      FieldName = 'INSPECAOFINAL'
    end
    object cdsPedidoDATAREPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAREPROGRAMACAO'
    end
    object cdsPedidoMOTIVOCANCELAMENTO: TMemoField
      FieldName = 'MOTIVOCANCELAMENTO'
      BlobType = ftMemo
    end
    object cdsPedidoUSUARIOCANCELAMENTO: TStringField
      FieldName = 'USUARIOCANCELAMENTO'
      Size = 30
    end
    object cdsPedidoDATACANCELAMENTO: TSQLTimeStampField
      FieldName = 'DATACANCELAMENTO'
    end
    object cdsPedidoFINALIDADE: TStringField
      FieldName = 'FINALIDADE'
      Size = 1
    end
  end
  object dspPedido: TDataSetProvider
    DataSet = sqlPedido
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspPedidoGetTableName
    Left = 120
    Top = 24
  end
  object sqlPedido: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.CODCOLIGADA,A.IDMOV,A.STATUS,A.IDTIPOPEDIDO,A.DATAEMISS' +
      'AO,A.DATAENTREGA,A.PRAZOENTREGA'#13#10'           ,A.CODFILIAL,A.CODCF' +
      'O,A.CODCOLCFO,A.CODLOC,A.IDNAT,A.CODCPG,A.NUMPEDIDO,A.CODRPR,A.I' +
      'DREVISAOORCAMENTO'#13#10'           ,A.CONTATOORCAMENTO,A.TIPOFRETE,A.' +
      'CODTRA,A.HISTORICO,A.USUARIOCRIACAO,A.DATACRIACAO,A.USUARIOALTER' +
      'ACAO'#13#10'           ,A.DATAALTERACAO,A.VALORBRUTO,A.VALORLIQUIDO,A.' +
      'VALORIPI,A.VALORST,A.COMISSAO,A.INTEGRADO,A.IDMOTIVO'#13#10'          ' +
      ' ,A.CODTMV,A.SERIE,A.STATUSORIGINAL,A.MOTIVOBLOQUEIO,A.MOTIVODES' +
      'BLOQUEIO,A.USUARIODESBLOQUEIO,A.DATADESBLOQUEIO'#13#10'           ,A.U' +
      'SUARIOBLOQUEIO,A.DATABLOQUEIO,A.USUARIOINTEGRACAO,A.DATAINTEGRAC' +
      'AO,A.IDMOVGERADO,A.NORDEMGERADO'#13#10'           ,A.USUARIOESTORNO,A.' +
      'DATAESTORNO,A.OBS,A.DESCONTO,A.comentario,A.IDFOLLOWUP,A.DATAFOL' +
      'LOWUP,A.NUMEROMOV'#13#10'           ,A.STATUSENG,A.STATUSREPOSICAO,A.E' +
      'MBALAGEM,A.VOLUME,A.PESOLIQUIDO,A.PESOBRUTO,A.DATAFECHAMENTO,A.I' +
      'DMOVSOL,A.TEMPOPROJETO'#13#10'           ,A.INICIOPROJETO,A.FIMESTIMAD' +
      'OPROJETO, A.FIMPROJETO,A.DTPREVLIBERACAO,A.CODUSUPROJETISTA,A.TE' +
      'MSOLICITACAO,A.MOTIVOPAUSA'#13#10'           ,A.PINTURAEXTINT,A.PLACAM' +
      'ONTAGEM,A.BASESOLEIRA,A.ESPECIALPINTURAEXTINT, A.ESPECIALPLACAMO' +
      'NTAGEM'#13#10'           ,A.USUARIOVALIDADOR, A.DATAVALIDADOR, A.USUAR' +
      'IOVALIDADORALT, A.DATAVALIDADORALT'#13#10',A.MOTIVOCANCELAMENTO, A.USU' +
      'ARIOCANCELAMENTO, A.DATACANCELAMENTO'#13#10', A.TERMINALDISJUNTORENTRA' +
      'DA, A.TERMINALALIMENTADORRENTRADA , A.CORRENTENOMINAL, A.CORRENT' +
      'ECC, A.MODELODISJUNTOR , A.TENSAONOMINAL, A.CLIENTEFINAL, A.DISJ' +
      'UNTORENTRADA, A.LATERALPERSONALIZADA, A.POLODISJUNTORENTRADA, A.' +
      'POLODISJUNTORALIMENTADOR'#13#10', A.TIPOACESSOTRASEIRO,  A.ACESSOMANUT' +
      'ENCAOSAIDA,  A.ACESSOMANUTENCAOENTRADA, A.ENTRADACAMPO, A.SAIDAC' +
      'AMPO       '#13#10' , A.FINALIDADE, A.ACESSOMANUTENCAO ,A.INSPECAOFINA' +
      'L, A.HORASPROJETO, A.ACESSOPINTURA, A.ALIMENTACAOENTRADA ,A.PEDI' +
      'DOCOPIADO , A.ORCAMENTOELABORADOPOR, A.ESPECIALBASESOLEIRA,A.CAM' +
      'ADAMEDIATEMPO,A.CAMADAMEDIAABRIGADO,A.ESPECIALPINTURAEXTINT2,A.F' +
      'UNDOPRIMER, A.ATIVIDADE, A.VALIDADEATIVIDADE, '#13#10'        A.DATAST' +
      'ATUSEXECUCAO, A.USUARIOSTATUSEXECUCAO, A.DATASTATUSPAUSA, A.USUA' +
      'RIOSTATUSPAUSA'#13#10'           , LOTERAL7032,LOTEMUNSELLN65,LOTERAL7' +
      '035,LOTELARANJAMUNSELL25,LOTEPRETORAL9011,CAMADAMEDIA, A.GERAEXP' +
      'EDICAO, A.USUARIOPVAPROVADO, A.DATAPVAPROVADO, A.IDMOVINTEGRACAO' +
      'PAI,  A.GRAUPROTECAO, A.FORMACONSTRUTIVA,      '#13#10'           CAMA' +
      'DAENCONTRADA1,CAMADAENCONTRADA2,ESPECIALLOTE,'#13#10'       FCFO.NOME ' +
      'NOMECLIENTE, A.DATAREPROGRAMACAO,'#13#10'       FCFO.CGCCFO CNPJCLIENT' +
      'E,'#13#10'       TTRA.NOME NOMETRANSP,   A.BLOQUEIOEDICAO,'#13#10'       CRM' +
      'TIPOPEDIDO.DESCRICAO DESCRICAOTIPOPEDIDO,'#13#10'       GFILIAL.NOMEFA' +
      'NTASIA NOMEFILIAL,'#13#10'       TLOC.NOME NOMELOCALESTOQUE,'#13#10'       D' +
      'NATUREZA.NOME NOMENATUREZA,'#13#10'       DNATUREZA.CODNAT CODNATUREZA' +
      ','#13#10'       TCPG.NOME DESCRICAOCPG,'#13#10'       TRPR.NOME  NOMEREPRESE' +
      'NTANTE,'#13#10'       CRMREVISAOORCAMENTO.DESCRICAO DESCRICAOREVISAO,'#13 +
      #10'       CRMMOTIVOS.DESCRICAO DESCRICAOMOTIVO,'#13#10'       TTMV.NOME ' +
      'NOMETIPOMOVIMENTO,'#13#10'       CASE WHEN A.TIPOFRETE = 0 THEN '#39'TERCE' +
      'IROS'#39' WHEN A.TIPOFRETE = 1 THEN '#39'CIF'#39' WHEN A.TIPOFRETE = 2  THEN' +
      ' '#39'FOB'#39' ELSE '#39'CIF AT'#201' SP'#39' END FRETE, '#13#10'       A.STATUS DESCRICAOS' +
      'TATUS, '#13#10'       A.INTEGRADO DESCRICAOINTEGRADO, '#13#10'       FCFO.CI' +
      'DADE, FCFO.CODETD,'#13#10'                         A.CODCOLCFO CODCOLC' +
      'FOTRIANGULAR, '#13#10'                        FCFO2.NOME NOMECLIENTETR' +
      'IANGULAR, '#13#10'                       FCFO2.CGCCFO CNPJCLIENTETRIAN' +
      'GULAR, '#13#10'       CRMFOLLOWUP.DESCRICAO DESCRICAOFOLLOWUP,'#13#10'      ' +
      ' SOL.DATAEMISSAO DTSOLICITACAO,'#13#10'       A.DATASTATUSAGUARDANDO,'#13 +
      #10'       A.USUARIOSTATUSAGUARDANDO,'#13#10'       A.DATAPROCESSAMENTOAG' +
      'UARDANDO,'#13#10'       A.DATAMETAFINALIZACAO, A.FLAGOPERACAOTRIANGULA' +
      'R, A.CODCFOTRIANGULAR'#13#10'FROM CRMMOVIMENTO A (NOLOCK)'#13#10'LEFT OUTER ' +
      'JOIN FCFO (NOLOCK) ON A.CODCOLCFO = FCFO.CODCOLIGADA AND A.CODCF' +
      'O = FCFO.CODCFO'#13#10'LEFT OUTER JOIN FCFO FCFO2 (NOLOCK) ON A.CODCOL' +
      'CFOTRIANGULAR = FCFO2.CODCOLIGADA AND A.CODCFOTRIANGULAR = FCFO2' +
      '.CODCFO'#13#10'LEFT OUTER JOIN TTRA (NOLOCK) ON A.CODCOLIGADA = TTRA.C' +
      'ODCOLIGADA AND A.CODTRA = TTRA.CODTRA'#13#10'LEFT OUTER JOIN CRMTIPOPE' +
      'DIDO (NOLOCK) ON A.CODCOLIGADA = CRMTIPOPEDIDO.CODCOLIGADA AND A' +
      '.IDTIPOPEDIDO = CRMTIPOPEDIDO.IDTIPOPEDIDO'#13#10'LEFT OUTER JOIN GFIL' +
      'IAL (NOLOCK) ON A.CODCOLIGADA = GFILIAL.CODCOLIGADA AND A.CODFIL' +
      'IAL = GFILIAL.CODFILIAL'#13#10'LEFT OUTER JOIN TLOC (NOLOCK) ON A.CODC' +
      'OLIGADA = TLOC.CODCOLIGADA AND A.CODLOC = TLOC.CODLOC'#13#10'LEFT OUTE' +
      'R JOIN DNATUREZA (NOLOCK) ON A.CODCOLIGADA = DNATUREZA.CODCOLIGA' +
      'DA AND A.IDNAT = DNATUREZA.IDNAT'#13#10'LEFT OUTER JOIN TCPG (NOLOCK) ' +
      'ON A.CODCOLIGADA = TCPG.CODCOLIGADA AND A.CODCPG = TCPG.CODCPG'#13#10 +
      'LEFT OUTER JOIN TRPR (NOLOCK) ON A.CODCOLIGADA = TRPR.CODCOLIGAD' +
      'A AND A.CODRPR = TRPR.CODRPR'#13#10'LEFT OUTER JOIN CRMREVISAOORCAMENT' +
      'O (NOLOCK) ON A.CODCOLIGADA = CRMREVISAOORCAMENTO.CODCOLIGADA AN' +
      'D A.IDREVISAOORCAMENTO = CRMREVISAOORCAMENTO.IDREVISAOORCAMENTO'#13 +
      #10'LEFT OUTER JOIN CRMMOTIVOS (NOLOCK) ON A.CODCOLIGADA = CRMMOTIV' +
      'OS.CODCOLIGADA AND A.IDMOTIVO = CRMMOTIVOS.IDMOTIVO'#13#10'LEFT OUTER ' +
      'JOIN TTMV (NOLOCK) ON A.CODCOLIGADA = TTMV.CODCOLIGADA AND A.COD' +
      'TMV = TTMV.CODTMV'#13#10'LEFT OUTER JOIN CRMFOLLOWUP (NOLOCK) ON A.COD' +
      'COLCFO = CRMFOLLOWUP.CODCOLCFO AND A.CODCFO = CRMFOLLOWUP.CODCFO' +
      ' AND A.IDFOLLOWUP = CRMFOLLOWUP.IDFOLLOWUP'#13#10'LEFT OUTER JOIN TMOV' +
      ' SOL (NOLOCK)  ON SOL.IDMOV = A.IDMOVSOL AND SOL.CODCOLIGADA = A' +
      '.CODCOLIGADA'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 24
    object sqlPedidoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlPedidoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlPedidoSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 50
    end
    object sqlPedidoIDTIPOPEDIDO: TIntegerField
      FieldName = 'IDTIPOPEDIDO'
    end
    object sqlPedidoDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlPedidoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlPedidoPRAZOENTREGA: TStringField
      FieldName = 'PRAZOENTREGA'
      Size = 30
    end
    object sqlPedidoCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
    end
    object sqlPedidoCODCFO: TStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlPedidoCODCOLCFO: TIntegerField
      FieldName = 'CODCOLCFO'
    end
    object sqlPedidoCODLOC: TStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlPedidoIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object sqlPedidoCODCPG: TStringField
      FieldName = 'CODCPG'
      Size = 5
    end
    object sqlPedidoNUMPEDIDO: TStringField
      FieldName = 'NUMPEDIDO'
      Size = 30
    end
    object sqlPedidoCODRPR: TStringField
      FieldName = 'CODRPR'
      Size = 15
    end
    object sqlPedidoIDREVISAOORCAMENTO: TIntegerField
      FieldName = 'IDREVISAOORCAMENTO'
    end
    object sqlPedidoCONTATOORCAMENTO: TStringField
      FieldName = 'CONTATOORCAMENTO'
      Size = 100
    end
    object sqlPedidoTIPOFRETE: TIntegerField
      FieldName = 'TIPOFRETE'
    end
    object sqlPedidoCODTRA: TStringField
      FieldName = 'CODTRA'
      Size = 5
    end
    object sqlPedidoHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlPedidoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlPedidoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlPedidoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlPedidoVALORBRUTO: TFMTBCDField
      FieldName = 'VALORBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlPedidoVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlPedidoVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object sqlPedidoVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object sqlPedidoCOMISSAO: TFMTBCDField
      FieldName = 'COMISSAO'
      Precision = 15
      Size = 4
    end
    object sqlPedidoINTEGRADO: TStringField
      FieldName = 'INTEGRADO'
      Size = 1
    end
    object sqlPedidoIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlPedidoCODTMV: TStringField
      FieldName = 'CODTMV'
      Size = 10
    end
    object sqlPedidoSERIE: TStringField
      FieldName = 'SERIE'
      Size = 3
    end
    object sqlPedidoSTATUSORIGINAL: TStringField
      FieldName = 'STATUSORIGINAL'
      Size = 50
    end
    object sqlPedidoMOTIVOBLOQUEIO: TMemoField
      FieldName = 'MOTIVOBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoMOTIVODESBLOQUEIO: TMemoField
      FieldName = 'MOTIVODESBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoUSUARIODESBLOQUEIO: TStringField
      FieldName = 'USUARIODESBLOQUEIO'
      Size = 30
    end
    object sqlPedidoDATADESBLOQUEIO: TSQLTimeStampField
      FieldName = 'DATADESBLOQUEIO'
    end
    object sqlPedidoUSUARIOBLOQUEIO: TStringField
      FieldName = 'USUARIOBLOQUEIO'
      Size = 30
    end
    object sqlPedidoDATABLOQUEIO: TSQLTimeStampField
      FieldName = 'DATABLOQUEIO'
    end
    object sqlPedidoUSUARIOINTEGRACAO: TStringField
      FieldName = 'USUARIOINTEGRACAO'
      Size = 30
    end
    object sqlPedidoDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
    end
    object sqlPedidoIDMOVGERADO: TIntegerField
      FieldName = 'IDMOVGERADO'
    end
    object sqlPedidoNORDEMGERADO: TStringField
      FieldName = 'NORDEMGERADO'
      Size = 25
    end
    object sqlPedidoUSUARIOESTORNO: TStringField
      FieldName = 'USUARIOESTORNO'
      Size = 30
    end
    object sqlPedidoDATAESTORNO: TSQLTimeStampField
      FieldName = 'DATAESTORNO'
    end
    object sqlPedidoOBS: TMemoField
      FieldName = 'OBS'
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoDESCONTO: TFMTBCDField
      FieldName = 'DESCONTO'
      Precision = 15
      Size = 4
    end
    object sqlPedidocomentario: TMemoField
      FieldName = 'comentario'
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoIDFOLLOWUP: TIntegerField
      FieldName = 'IDFOLLOWUP'
    end
    object sqlPedidoDATAFOLLOWUP: TSQLTimeStampField
      FieldName = 'DATAFOLLOWUP'
    end
    object sqlPedidoNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlPedidoSTATUSENG: TStringField
      FieldName = 'STATUSENG'
      Size = 30
    end
    object sqlPedidoEMBALAGEM: TStringField
      FieldName = 'EMBALAGEM'
      Size = 15
    end
    object sqlPedidoVOLUME: TIntegerField
      FieldName = 'VOLUME'
    end
    object sqlPedidoPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlPedidoPESOBRUTO: TFMTBCDField
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlPedidoDATAFECHAMENTO: TSQLTimeStampField
      FieldName = 'DATAFECHAMENTO'
    end
    object sqlPedidoIDMOVSOL: TIntegerField
      FieldName = 'IDMOVSOL'
    end
    object sqlPedidoTEMPOPROJETO: TTimeField
      FieldName = 'TEMPOPROJETO'
    end
    object sqlPedidoINICIOPROJETO: TSQLTimeStampField
      FieldName = 'INICIOPROJETO'
    end
    object sqlPedidoFIMPROJETO: TSQLTimeStampField
      FieldName = 'FIMPROJETO'
    end
    object sqlPedidoDTPREVLIBERACAO: TSQLTimeStampField
      FieldName = 'DTPREVLIBERACAO'
    end
    object sqlPedidoCODUSUPROJETISTA: TStringField
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object sqlPedidoTEMSOLICITACAO: TIntegerField
      FieldName = 'TEMSOLICITACAO'
    end
    object sqlPedidoMOTIVOPAUSA: TStringField
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
    object sqlPedidoNOMECLIENTE: TStringField
      FieldName = 'NOMECLIENTE'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoCNPJCLIENTE: TStringField
      FieldName = 'CNPJCLIENTE'
      ProviderFlags = []
    end
    object sqlPedidoNOMETRANSP: TStringField
      FieldName = 'NOMETRANSP'
      ProviderFlags = []
      Size = 40
    end
    object sqlPedidoDESCRICAOTIPOPEDIDO: TStringField
      FieldName = 'DESCRICAOTIPOPEDIDO'
      ProviderFlags = []
      Size = 200
    end
    object sqlPedidoNOMEFILIAL: TStringField
      FieldName = 'NOMEFILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoNOMELOCALESTOQUE: TStringField
      FieldName = 'NOMELOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
    object sqlPedidoNOMENATUREZA: TStringField
      FieldName = 'NOMENATUREZA'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoCODNATUREZA: TStringField
      FieldName = 'CODNATUREZA'
      ProviderFlags = []
    end
    object sqlPedidoDESCRICAOCPG: TStringField
      FieldName = 'DESCRICAOCPG'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoNOMEREPRESENTANTE: TStringField
      FieldName = 'NOMEREPRESENTANTE'
      ProviderFlags = []
      Size = 40
    end
    object sqlPedidoDESCRICAOREVISAO: TStringField
      FieldName = 'DESCRICAOREVISAO'
      ProviderFlags = []
      Size = 200
    end
    object sqlPedidoDESCRICAOMOTIVO: TStringField
      FieldName = 'DESCRICAOMOTIVO'
      ProviderFlags = []
      Size = 200
    end
    object sqlPedidoNOMETIPOMOVIMENTO: TStringField
      FieldName = 'NOMETIPOMOVIMENTO'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoFRETE: TStringField
      FieldName = 'FRETE'
      ProviderFlags = []
      Size = 10
    end
    object sqlPedidoDESCRICAOSTATUS: TStringField
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 50
    end
    object sqlPedidoDESCRICAOINTEGRADO: TStringField
      FieldName = 'DESCRICAOINTEGRADO'
      ProviderFlags = []
      Size = 1
    end
    object sqlPedidoCIDADE: TStringField
      FieldName = 'CIDADE'
      ProviderFlags = []
      Size = 32
    end
    object sqlPedidoCODETD: TStringField
      FieldName = 'CODETD'
      ProviderFlags = []
      Size = 2
    end
    object sqlPedidoDESCRICAOFOLLOWUP: TMemoField
      FieldName = 'DESCRICAOFOLLOWUP'
      ProviderFlags = []
      BlobType = ftMemo
      Size = 1
    end
    object sqlPedidoDTSOLICITACAO: TSQLTimeStampField
      FieldName = 'DTSOLICITACAO'
      ProviderFlags = []
    end
    object sqlPedidoPINTURAEXTINT: TStringField
      FieldName = 'PINTURAEXTINT'
      Size = 35
    end
    object sqlPedidoPLACAMONTAGEM: TStringField
      FieldName = 'PLACAMONTAGEM'
      Size = 35
    end
    object sqlPedidoBASESOLEIRA: TStringField
      FieldName = 'BASESOLEIRA'
      Size = 35
    end
    object sqlPedidoESPECIALPINTURAEXTINT: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT'
      Size = 60
    end
    object sqlPedidoESPECIALPLACAMONTAGEM: TStringField
      FieldName = 'ESPECIALPLACAMONTAGEM'
      Size = 60
    end
    object sqlPedidoESPECIALBASESOLEIRA: TStringField
      FieldName = 'ESPECIALBASESOLEIRA'
      Size = 60
    end
    object sqlPedidoCAMADAMEDIATEMPO: TStringField
      FieldName = 'CAMADAMEDIATEMPO'
      Size = 10
    end
    object sqlPedidoCAMADAMEDIAABRIGADO: TStringField
      FieldName = 'CAMADAMEDIAABRIGADO'
      Size = 10
    end
    object sqlPedidoESPECIALPINTURAEXTINT2: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT2'
      Size = 60
    end
    object sqlPedidoFUNDOPRIMER: TIntegerField
      FieldName = 'FUNDOPRIMER'
    end
    object sqlPedidoLOTERAL7032: TStringField
      FieldName = 'LOTERAL7032'
      Size = 30
    end
    object sqlPedidoLOTEMUNSELLN65: TStringField
      FieldName = 'LOTEMUNSELLN65'
      Size = 30
    end
    object sqlPedidoLOTERAL7035: TStringField
      FieldName = 'LOTERAL7035'
      Size = 30
    end
    object sqlPedidoLOTELARANJAMUNSELL25: TStringField
      FieldName = 'LOTELARANJAMUNSELL25'
      Size = 30
    end
    object sqlPedidoLOTEPRETORAL9011: TStringField
      FieldName = 'LOTEPRETORAL9011'
      Size = 30
    end
    object sqlPedidoCAMADAMEDIA: TStringField
      FieldName = 'CAMADAMEDIA'
      Size = 10
    end
    object sqlPedidoCAMADAENCONTRADA1: TStringField
      FieldName = 'CAMADAENCONTRADA1'
      Size = 60
    end
    object sqlPedidoCAMADAENCONTRADA2: TStringField
      FieldName = 'CAMADAENCONTRADA2'
      Size = 60
    end
    object sqlPedidoESPECIALLOTE: TStringField
      FieldName = 'ESPECIALLOTE'
      Size = 60
    end
    object sqlPedidoGERAEXPEDICAO: TSmallintField
      FieldName = 'GERAEXPEDICAO'
    end
    object sqlPedidoUSUARIOPVAPROVADO: TStringField
      FieldName = 'USUARIOPVAPROVADO'
      Size = 30
    end
    object sqlPedidoDATAPVAPROVADO: TSQLTimeStampField
      FieldName = 'DATAPVAPROVADO'
    end
    object sqlPedidoIDMOVINTEGRACAOPAI: TIntegerField
      FieldName = 'IDMOVINTEGRACAOPAI'
    end
    object sqlPedidoGRAUPROTECAO: TStringField
      FieldName = 'GRAUPROTECAO'
      Size = 100
    end
    object sqlPedidoFORMACONSTRUTIVA: TStringField
      FieldName = 'FORMACONSTRUTIVA'
      Size = 100
    end
    object sqlPedidoATIVIDADE: TStringField
      FieldName = 'ATIVIDADE'
      Size = 25
    end
    object sqlPedidoVALIDADEATIVIDADE: TStringField
      DisplayWidth = 50
      FieldName = 'VALIDADEATIVIDADE'
      Size = 50
    end
    object sqlPedidoPEDIDOCOPIADO: TSmallintField
      FieldName = 'PEDIDOCOPIADO'
    end
    object sqlPedidoDATASTATUSAGUARDANDO: TSQLTimeStampField
      FieldName = 'DATASTATUSAGUARDANDO'
    end
    object sqlPedidoUSUARIOSTATUSAGUARDANDO: TStringField
      FieldName = 'USUARIOSTATUSAGUARDANDO'
      Size = 40
    end
    object sqlPedidoDATAPROCESSAMENTOAGUARDANDO: TSQLTimeStampField
      FieldName = 'DATAPROCESSAMENTOAGUARDANDO'
    end
    object sqlPedidoORCAMENTOELABORADOPOR: TStringField
      FieldName = 'ORCAMENTOELABORADOPOR'
      Size = 40
    end
    object sqlPedidoACESSOMANUTENCAO: TStringField
      FieldName = 'ACESSOMANUTENCAO'
    end
    object sqlPedidoALIMENTACAOENTRADA: TStringField
      FieldName = 'ALIMENTACAOENTRADA'
    end
    object sqlPedidoACESSOPINTURA: TStringField
      FieldName = 'ACESSOPINTURA'
    end
    object sqlPedidoUSUARIOSTATUSEXECUCAO: TStringField
      FieldName = 'USUARIOSTATUSEXECUCAO'
      Size = 40
    end
    object sqlPedidoUSUARIOSTATUSPAUSA: TStringField
      FieldName = 'USUARIOSTATUSPAUSA'
      Size = 40
    end
    object sqlPedidoDATASTATUSEXECUCAO: TSQLTimeStampField
      FieldName = 'DATASTATUSEXECUCAO'
    end
    object sqlPedidoDATASTATUSPAUSA: TSQLTimeStampField
      FieldName = 'DATASTATUSPAUSA'
    end
    object sqlPedidoFIMESTIMADOPROJETO: TSQLTimeStampField
      FieldName = 'FIMESTIMADOPROJETO'
    end
    object sqlPedidoBLOQUEIOEDICAO: TStringField
      FieldName = 'BLOQUEIOEDICAO'
      Size = 40
    end
    object sqlPedidoTIPOACESSOTRASEIRO: TStringField
      FieldName = 'TIPOACESSOTRASEIRO'
      Size = 30
    end
    object sqlPedidoACESSOMANUTENCAOSAIDA: TStringField
      FieldName = 'ACESSOMANUTENCAOSAIDA'
      Size = 15
    end
    object sqlPedidoENTRADACAMPO: TStringField
      FieldName = 'ENTRADACAMPO'
      Size = 15
    end
    object sqlPedidoSAIDACAMPO: TStringField
      FieldName = 'SAIDACAMPO'
      Size = 15
    end
    object sqlPedidoACESSOMANUTENCAOENTRADA: TStringField
      FieldName = 'ACESSOMANUTENCAOENTRADA'
      Size = 15
    end
    object sqlPedidoDATAMETAFINALIZACAO: TSQLTimeStampField
      FieldName = 'DATAMETAFINALIZACAO'
    end
    object sqlPedidoHORASPROJETO: TIntegerField
      FieldName = 'HORASPROJETO'
    end
    object sqlPedidoUSUARIOVALIDADOR: TStringField
      FieldName = 'USUARIOVALIDADOR'
      Size = 40
    end
    object sqlPedidoDATAVALIDADOR: TSQLTimeStampField
      FieldName = 'DATAVALIDADOR'
    end
    object sqlPedidoUSUARIOVALIDADORALT: TStringField
      FieldName = 'USUARIOVALIDADORALT'
      Size = 40
    end
    object sqlPedidoDATAVALIDADORALT: TSQLTimeStampField
      FieldName = 'DATAVALIDADORALT'
    end
    object sqlPedidoFLAGOPERACAOTRIANGULAR: TSmallintField
      FieldName = 'FLAGOPERACAOTRIANGULAR'
    end
    object sqlPedidoCODCFOTRIANGULAR: TStringField
      FieldName = 'CODCFOTRIANGULAR'
      Size = 15
    end
    object sqlPedidoNOMECLIENTETRIANGULAR: TStringField
      FieldName = 'NOMECLIENTETRIANGULAR'
      ProviderFlags = []
      Size = 100
    end
    object sqlPedidoCORRENTENOMINAL: TStringField
      FieldName = 'CORRENTENOMINAL'
      Size = 50
    end
    object sqlPedidoCORRENTECC: TStringField
      FieldName = 'CORRENTECC'
      Size = 50
    end
    object sqlPedidoMODELODISJUNTOR: TStringField
      FieldName = 'MODELODISJUNTOR'
      Size = 50
    end
    object sqlPedidoTENSAONOMINAL: TStringField
      FieldName = 'TENSAONOMINAL'
      Size = 10
    end
    object sqlPedidoCLIENTEFINAL: TStringField
      FieldName = 'CLIENTEFINAL'
      Size = 80
    end
    object sqlPedidoDISJUNTORENTRADA: TStringField
      FieldName = 'DISJUNTORENTRADA'
      Size = 50
    end
    object sqlPedidoLATERALPERSONALIZADA: TStringField
      FieldName = 'LATERALPERSONALIZADA'
      Size = 40
    end
    object sqlPedidoPOLODISJUNTORENTRADA: TStringField
      FieldName = 'POLODISJUNTORENTRADA'
      Size = 40
    end
    object sqlPedidoPOLODISJUNTORALIMENTADOR: TStringField
      FieldName = 'POLODISJUNTORALIMENTADOR'
      Size = 40
    end
    object sqlPedidoCNPJCLIENTETRIANGULAR: TStringField
      FieldName = 'CNPJCLIENTETRIANGULAR'
      ProviderFlags = []
    end
    object sqlPedidoCODCOLCFOTRIANGULAR: TIntegerField
      FieldName = 'CODCOLCFOTRIANGULAR'
    end
    object sqlPedidoSTATUSREPOSICAO: TStringField
      FieldName = 'STATUSREPOSICAO'
      Size = 30
    end
    object sqlPedidoTERMINALDISJUNTORENTRADA: TStringField
      FieldName = 'TERMINALDISJUNTORENTRADA'
      Size = 40
    end
    object sqlPedidoTERMINALALIMENTADORRENTRADA: TStringField
      FieldName = 'TERMINALALIMENTADORRENTRADA'
      Size = 40
    end
    object sqlPedidoINSPECAOFINAL: TIntegerField
      FieldName = 'INSPECAOFINAL'
    end
    object sqlPedidoDATAREPROGRAMACAO: TSQLTimeStampField
      FieldName = 'DATAREPROGRAMACAO'
    end
    object sqlPedidoMOTIVOCANCELAMENTO: TMemoField
      FieldName = 'MOTIVOCANCELAMENTO'
      BlobType = ftMemo
    end
    object sqlPedidoUSUARIOCANCELAMENTO: TStringField
      FieldName = 'USUARIOCANCELAMENTO'
      Size = 30
    end
    object sqlPedidoDATACANCELAMENTO: TSQLTimeStampField
      FieldName = 'DATACANCELAMENTO'
    end
    object sqlPedidoFINALIDADE: TStringField
      FieldName = 'FINALIDADE'
      Size = 1
    end
  end
  object sqlRastrear: TSQLDataSet
    CommandText = 
      'SELECT  X.TIPO, X.MOV, X.PEDIDO, X.DATAEMISSAO, UPPER(X.USUARIOC' +
      'RIACAO) CRIACAO, X.VALORLIQUIDO'#13#10'FROM ('#13#10'-- 1 ETAPA'#13#10'SELECT '#39'CRM' +
      #39' TIPO, '#39'PEDIDO'#39' MOV, CAST(IDMOV AS VARCHAR) PEDIDO, DATAEMISSAO' +
      ', USUARIOCRIACAO, A.VALORLIQUIDO'#13#10'  FROM CRMMOVIMENTO A'#13#10' WHERE ' +
      'A.IDMOV = :pIDMOV'#13#10'   AND CODCOLIGADA = :pCodColigada'#13#10#13#10'UNION A' +
      'LL'#13#10#13#10'-- 2 ETAPA'#13#10'SELECT '#39'NUCLEUS'#39' TIPO, B.CODTMV + '#39' - '#39' + B.NO' +
      'ME MOV, NUMEROMOV, DATAEMISSAO, USUARIOCRIACAO, A.VALORLIQUIDO'#13#10 +
      '  FROM TMOV A,'#13#10'       TTMV B'#13#10' WHERE A.CODCOLIGADA = B.CODCOLIG' +
      'ADA'#13#10'   AND A.CODTMV = B.CODTMV'#13#10'   AND IDMOV IN (SELECT IDMOVGE' +
      'RADO'#13#10'                   FROM CRMMOVIMENTO A'#13#10'                  ' +
      'WHERE A.IDMOV = :pIDMOV )'#13#10'                    AND A.CODCOLIGADA' +
      ' = :pCodColigada'#13#10#13#10'UNION ALL'#13#10#13#10'-- 3 ETAPA'#13#10'SELECT '#39'NUCLEUS'#39' TI' +
      'PO, B.CODTMV + '#39' - '#39' + B.NOME MOV, NUMEROMOV, DATAEMISSAO, USUAR' +
      'IOCRIACAO, A.VALORLIQUIDO'#13#10'  FROM TMOV A,'#13#10'       TTMV B'#13#10' WHERE' +
      ' A.CODCOLIGADA = B.CODCOLIGADA'#13#10'   AND A.CODTMV = B.CODTMV'#13#10'   A' +
      'ND IDMOV IN (SELECT IDMOVDESTINO'#13#10'                   FROM TMOVRE' +
      'LAC'#13#10'                  WHERE IDMOVORIGEM IN (SELECT IDMOV'#13#10'     ' +
      '                                     FROM TMOV A'#13#10'              ' +
      '                           WHERE IDMOV IN ( SELECT IDMOVGERADO'#13#10 +
      '                                                            FROM' +
      ' CRMMOVIMENTO A'#13#10'                                               ' +
      '            WHERE A.IDMOV = :pIDMOV )))'#13#10'                       ' +
      '                    AND A.CODCOLIGADA = :pCodColigada'#13#10#13#10'UNION A' +
      'LL'#13#10#13#10'-- 4 ETAPA'#13#10'SELECT '#39'NUCLEUS'#39' TIPO, B.CODTMV + '#39' - '#39' + B.NO' +
      'ME MOV, NUMEROMOV, DATAEMISSAO, USUARIOCRIACAO, A.VALORLIQUIDO'#13#10 +
      '  FROM TMOV A,'#13#10'       TTMV B'#13#10' WHERE A.CODCOLIGADA = B.CODCOLIG' +
      'ADA'#13#10'   AND A.CODTMV = B.CODTMV'#13#10'   AND IDMOV IN (SELECT IDMOVDE' +
      'STINO'#13#10'                   FROM TMOVRELAC'#13#10'                  WHER' +
      'E IDMOVORIGEM IN (SELECT IDMOV'#13#10'                                ' +
      '          FROM TMOV A'#13#10'                                         ' +
      'WHERE IDMOV IN (SELECT IDMOVDESTINO'#13#10'                           ' +
      '                                FROM TMOVRELAC'#13#10'                ' +
      '                                          WHERE IDMOVORIGEM IN (' +
      'SELECT IDMOV'#13#10'                                                  ' +
      '                                FROM TMOV A'#13#10'                   ' +
      '                                                              WH' +
      'ERE IDMOV IN (SELECT IDMOVGERADO'#13#10'                              ' +
      '                                                                ' +
      '     FROM CRMMOVIMENTO A'#13#10'                                      ' +
      '                                                            WHER' +
      'E A.IDMOV = :pIDMOV )))))'#13#10'                                     ' +
      '                                              AND A.CODCOLIGADA ' +
      '= :pCodColigada'#13#10#13#10'UNION ALL'#13#10#13#10'-- 5 ETAPA'#13#10'SELECT '#39'NUCLEUS'#39' TIP' +
      'O, B.CODTMV + '#39' - '#39' + B.NOME MOV, NUMEROMOV, DATAEMISSAO, USUARI' +
      'OCRIACAO, A.VALORLIQUIDO'#13#10'  FROM TMOV A,'#13#10'       TTMV B'#13#10' WHERE ' +
      'A.CODCOLIGADA = B.CODCOLIGADA'#13#10'   AND A.CODTMV = B.CODTMV'#13#10'   AN' +
      'D IDMOV IN (SELECT IDMOVDESTINO'#13#10'                   FROM TMOVREL' +
      'AC'#13#10'                  WHERE IDMOVORIGEM IN (SELECT IDMOVDESTINO'#13 +
      #10'                                          FROM TMOVRELAC'#13#10'     ' +
      '                                    WHERE IDMOVORIGEM IN (SELECT' +
      ' IDMOV'#13#10'                                                        ' +
      '         FROM TMOV A'#13#10'                                          ' +
      '                      WHERE IDMOV IN (SELECT IDMOVDESTINO'#13#10'     ' +
      '                                                                ' +
      '             FROM TMOVRELAC'#13#10'                                   ' +
      '                                              WHERE IDMOVORIGEM ' +
      'IN (SELECT IDMOV'#13#10'                                              ' +
      '                                                           FROM ' +
      'TMOV A'#13#10'                                                        ' +
      '                                                WHERE  IDMOV IN ' +
      '(SELECT IDMOVGERADO'#13#10'                                           ' +
      '                                                                ' +
      '                FROM CRMMOVIMENTO A'#13#10'                           ' +
      '                                                                ' +
      '                               WHERE A.IDMOV = :pIDMOV ))))))'#13#10' ' +
      '                                                                ' +
      '                                                           AND A' +
      '.CODCOLIGADA = :pCodColigada'#13#10#13#10'UNION ALL'#13#10#13#10'-- 6 ETAPA'#13#10'SELECT ' +
      #39'NUCLEUS'#39' TIPO, B.CODTMV + '#39' - '#39' + B.NOME MOV, NUMEROMOV, DATAEM' +
      'ISSAO, USUARIOCRIACAO, A.VALORLIQUIDO'#13#10'  FROM TMOV A,'#13#10'       TT' +
      'MV B'#13#10' WHERE A.CODCOLIGADA = B.CODCOLIGADA'#13#10'   AND A.CODTMV = B.' +
      'CODTMV'#13#10'   AND IDMOV IN (SELECT IDMOVDESTINO'#13#10'                  ' +
      ' FROM TMOVRELAC'#13#10'                  WHERE IDMOVORIGEM IN (SELECT ' +
      'IDMOVDESTINO'#13#10'                                          FROM TMO' +
      'VRELAC'#13#10'                                         WHERE IDMOVORIG' +
      'EM IN (SELECT IDMOVDESTINO'#13#10'                                    ' +
      '                             FROM TMOVRELAC'#13#10'                   ' +
      '                                             WHERE IDMOVORIGEM I' +
      'N (SELECT IDMOV'#13#10'                                               ' +
      '                                         FROM TMOV A'#13#10'          ' +
      '                                                                ' +
      '             WHERE  IDMOV IN (SELECT IDMOVDESTINO'#13#10'             ' +
      '                                                                ' +
      '                             FROM TMOVRELAC'#13#10'                   ' +
      '                                                                ' +
      '                      WHERE IDMOVORIGEM IN (SELECT IDMOV'#13#10'      ' +
      '                                                                ' +
      '                                                           FROM ' +
      'TMOV A'#13#10'                                                        ' +
      '                                                                ' +
      '        WHERE  IDMOV IN (SELECT IDMOVGERADO'#13#10'                   ' +
      '                                                                ' +
      '                                                                ' +
      'FROM CRMMOVIMENTO A'#13#10'                                           ' +
      '                                                                ' +
      '                                       WHERE A.IDMOV = :pIDMOV )' +
      '))))))'#13#10'                                                        ' +
      '                                                                ' +
      '                            AND A.CODCOLIGADA = :pCodColigada'#13#10')' +
      ' X'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'pCodColigada'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 88
  end
  object dspRastrear: TDataSetProvider
    DataSet = sqlRastrear
    Left = 120
    Top = 88
  end
  object cdsRastrear: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'pIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'pCodColigada'
        ParamType = ptInput
      end>
    ProviderName = 'dspRastrear'
    Left = 200
    Top = 88
  end
  object dtsRastrear: TDataSource
    DataSet = cdsRastrear
    OnStateChange = dtsPedidoStateChange
    Left = 288
    Top = 88
  end
  object sqlSerie: TSQLDataSet
    CommandText = 
      'SELECT TTMV.CODTMV, TTMV.NOME,'#13#10'(SELECT TOP 1 X.SERIE FROM TTMVS' +
      'ERIE X '#13#10'WHERE X.CODCOLIGADA=TTMV.CODCOLIGADA AND X.CODTMV=TTMV.' +
      'CODTMV) SERIE'#13#10'FROM   TTMV'#13#10'WHERE  '#13#10'TTMV.CODTMV =:P_CODTMV AND'#13 +
      #10'CODCOLIGADA =:P_CODCOLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftString
        Name = 'P_CODTMV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 152
  end
  object dspSerie: TDataSetProvider
    DataSet = sqlSerie
    Left = 120
    Top = 152
  end
  object cdsSerie: TClientDataSet
    Aggregates = <>
    Params = <
      item
        DataType = ftString
        Name = 'P_CODTMV'
        ParamType = ptInput
      end
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'dspSerie'
    BeforePost = cdsPedidoBeforePost
    Left = 200
    Top = 152
  end
  object dtsSerie: TDataSource
    DataSet = cdsSerie
    OnStateChange = dtsPedidoStateChange
    Left = 288
    Top = 152
  end
  object sqlItemPedido: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.* , B.CODIGOPRD CODIGOPRD, B.NOMEFANTASIA, B.CODIGOAUXI' +
      'LIAR,(A.QUANTIDADE - A.QTDEBAIXADA)SALDO,'#13#10'(SELECT DESCRICAO FRO' +
      'M TTB2 (NOLOCK) WHERE A.CODCOLIGADA = TTB2.CODCOLIGADA AND A.COD' +
      'GRUPO = TTB2.CODTB2FAT) DESCRICAOGRUPO,'#13#10'(SELECT DESCRICAO FROM ' +
      'TTB3 (NOLOCK) WHERE A.CODCOLIGADA = TTB3.CODCOLIGADA AND A.CODGR' +
      'UPO = TTB3.CODTB3FAT) DESCRICAOSUBGRUPO'#13#10#9', CASE WHEN EXISTS(SEL' +
      'ECT 1 FROM CRMITMFICHATECNICA I                                 ' +
      '                                                         '#13#10#9#9#9#9'I' +
      'NNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNI' +
      'CA AND F.CODCOLIGADA = I.CODCOLIGADA                            ' +
      '                                   '#13#10#9#9#9#9'WHERE I.CODCOLIGADA = A' +
      '.CODCOLIGADA'#13#10#9#9#9#9'  AND IDPRD = A.IDPRD) THEN 1 ELSE 0 '#13#10#9'END AS' +
      ' EXISTEFICHA '#13#10'FROM CRMITEMMOVIMENTO A (NOLOCK), TPRD B (NOLOCK)' +
      ', CRMMOVIMENTO C  (NOLOCK)'#13#10'WHERE '#13#10'A.IDMOV =:IDMOV'#13#10'AND A.IDPRD' +
      ' = B.IDPRD'#13#10'AND A.CODCOLIGADA = B.CODCOLIGADA'#13#10'AND C.CODCOLIGADA' +
      ' = A.CODCOLIGADA AND C.IDMOV = A.IDMOV'#13#10'AND A.CODCOLIGADA =:CODC' +
      'OLIGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 224
    object sqlItemPedidoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemPedidoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemPedidoNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemPedidoIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
    end
    object sqlItemPedidoCODUND: TStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlItemPedidoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlItemPedidoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoSELECAOPRECO: TStringField
      FieldName = 'SELECAOPRECO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemPedidoVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlItemPedidoPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoDESENHO: TStringField
      FieldName = 'DESENHO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlItemPedidoHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemPedidoBASEICMS: TFMTBCDField
      FieldName = 'BASEICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoALIQUOTAICMS: TFMTBCDField
      FieldName = 'ALIQUOTAICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORICMS: TFMTBCDField
      FieldName = 'VALORICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoBASEIPI: TFMTBCDField
      FieldName = 'BASEIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoALIQUOTAIPI: TFMTBCDField
      FieldName = 'ALIQUOTAIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoBASEST: TFMTBCDField
      FieldName = 'BASEST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoALIQUOTAST: TFMTBCDField
      FieldName = 'ALIQUOTAST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORST: TFMTBCDField
      FieldName = 'VALORST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemPedidoCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemPedidoVALORQUILO: TFMTBCDField
      FieldName = 'VALORQUILO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoVALORUNITORIGINAL: TFMTBCDField
      FieldName = 'VALORUNITORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object sqlItemPedidovalormanual: TStringField
      FieldName = 'valormanual'
      ProviderFlags = [pfInUpdate]
      Required = True
      FixedChar = True
      Size = 1
    end
    object sqlItemPedidoobsOPC: TMemoField
      FieldName = 'obsOPC'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemPedidoobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemPedidoPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemPedidoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemPedidoCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
    end
    object sqlItemPedidoDESCRICAOGRUPO: TStringField
      FieldName = 'DESCRICAOGRUPO'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemPedidoDESCRICAOSUBGRUPO: TStringField
      FieldName = 'DESCRICAOSUBGRUPO'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemPedidoENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object sqlItemPedidoVOLUME: TStringField
      FieldName = 'VOLUME'
      Size = 15
    end
    object sqlItemPedidoQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
    object sqlItemPedidoSALDO: TFMTBCDField
      FieldName = 'SALDO'
      ProviderFlags = []
      Precision = 19
      Size = 4
    end
    object sqlItemPedidoEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
    object sqlItemPedidoDESCONTOACESSORIOS: TFMTBCDField
      FieldName = 'DESCONTOACESSORIOS'
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoDESCONTOBARRAMENTOS: TFMTBCDField
      FieldName = 'DESCONTOBARRAMENTOS'
      Precision = 15
      Size = 4
    end
    object sqlItemPedidoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemPedidoTAG: TMemoField
      FieldName = 'TAG'
      BlobType = ftMemo
    end
  end
  object dspItemPedido: TDataSetProvider
    DataSet = sqlItemPedido
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspItemPedidoGetTableName
    Left = 120
    Top = 224
  end
  object cdsItemPedido: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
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
    AfterOpen = cdsItemPedidoAfterOpen
    AfterPost = cdsItemPedidoAfterPost
    AfterScroll = cdsItemPedidoAfterScroll
    OnCalcFields = cdsItemPedidoCalcFields
    OnNewRecord = cdsItemPedidoNewRecord
    Left = 200
    Top = 224
    object cdsItemPedidoSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsItemPedidoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItemPedidoIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItemPedidoNSEQITEM: TIntegerField
      Tag = 1
      DisplayLabel = 'Seq.'
      FieldName = 'NSEQITEM'
      Required = True
    end
    object cdsItemPedidoIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      OnChange = cdsItemPedidoIDPRDChange
    end
    object cdsItemPedidoCODUND: TStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItemPedidoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItemPedidoQUANTIDADE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      OnChange = cdsItemPedidoQUANTIDADEChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoSELECAOPRECO: TStringField
      Tag = 1
      DisplayLabel = 'Sele'#231#227'o Pre'#231'o'
      FieldName = 'SELECAOPRECO'
      Size = 10
    end
    object cdsItemPedidoVALORUNITARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'VALORUNITARIO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORTOTAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsItemPedidoPERCENTUALDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = '% Desconto'
      FieldName = 'PERCENTUALDESCONTO'
      OnChange = cdsItemPedidoPERCENTUALDESCONTOChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Desconto'
      FieldName = 'VALORDESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoDESENHO: TStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 240
    end
    object cdsItemPedidoHISTORICO: TMemoField
      Tag = 1
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemPedidoBASEICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ICMS'
      FieldName = 'BASEICMS'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoALIQUOTAICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'ALIQUOTAICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS'
      FieldName = 'VALORICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoBASEIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base IPI'
      FieldName = 'BASEIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoALIQUOTAIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota IPI'
      FieldName = 'ALIQUOTAIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'VALORIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoBASEST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ST'
      FieldName = 'BASEST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoALIQUOTAST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ST'
      FieldName = 'ALIQUOTAST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'VALORST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoCODGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Grupo'
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object cdsItemPedidoCODSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Sub-Grupo'
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object cdsItemPedidoVALORQUILO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o por Quilo'
      FieldName = 'VALORQUILO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoVALORUNITORIGINAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit. Original'
      FieldName = 'VALORUNITORIGINAL'
      OnChange = cdsItemPedidoVALORUNITORIGINALChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      Size = 255
    end
    object cdsItemPedidovalormanual: TStringField
      FieldName = 'valormanual'
      Required = True
      OnChange = cdsItemPedidovalormanualChange
      FixedChar = True
      Size = 1
    end
    object cdsItemPedidoobsOPC: TMemoField
      FieldName = 'obsOPC'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemPedidoobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemPedidoPESOLIQUIDO: TFMTBCDField
      DisplayLabel = 'Peso Liq.'
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 100
    end
    object cdsItemPedidoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsItemPedidoCODIGOAUXILIAR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsItemPedidoDESCRICAOGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Grupo'
      FieldName = 'DESCRICAOGRUPO'
      Size = 100
    end
    object cdsItemPedidoDESCRICAOSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Sub-Grupo'
      FieldName = 'DESCRICAOSUBGRUPO'
      Size = 100
    end
    object cdsItemPedidoENVIADO: TIntegerField
      DisplayLabel = ' '
      FieldName = 'ENVIADO'
    end
    object cdsItemPedidoVOLUME: TStringField
      DisplayLabel = 'Volume'
      FieldName = 'VOLUME'
      Size = 15
    end
    object cdsItemPedidoQTDEBAIXADA: TFMTBCDField
      DisplayLabel = 'Qtde Baixada'
      FieldName = 'QTDEBAIXADA'
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsItemPedidoSALDO: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'SALDO'
      ProviderFlags = []
      DisplayFormat = '###,###,##0.00'
      Precision = 19
      Size = 4
    end
    object cdsItemPedidoEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
    object cdsItemPedidoDESCONTOACESSORIOS: TFMTBCDField
      FieldName = 'DESCONTOACESSORIOS'
      OnChange = cdsItemPedidoDESCONTOACESSORIOSChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoDESCONTOBARRAMENTOS: TFMTBCDField
      FieldName = 'DESCONTOBARRAMENTOS'
      OnChange = cdsItemPedidoDESCONTOBARRAMENTOSChange
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemPedidoTOTALBRUTOPORITEM: TFMTBCDField
      FieldKind = fkCalculated
      FieldName = 'TOTALBRUTOPORITEM'
      Calculated = True
    end
    object cdsItemPedidoOBSERVACAO: TMemoField
      FieldName = 'OBSERVACAO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemPedidoTAG: TMemoField
      FieldName = 'TAG'
      BlobType = ftMemo
    end
    object cdsItemPedidoTOTALBRUTOITEM: TAggregateField
      FieldName = 'TOTALBRUTOITEM'
      Active = True
      DisplayName = ''
      Expression = 'SUM(QUANTIDADE*VALORUNITARIO)'
    end
    object cdsItemPedidoTOTALIPIITEM: TAggregateField
      FieldName = 'TOTALIPIITEM'
      Active = True
      DisplayName = ''
      Expression = 'SUM(VALORIPI)'
    end
    object cdsItemPedidoTOTALSTITEM: TAggregateField
      FieldName = 'TOTALSTITEM'
      Active = True
      DisplayName = ''
      Expression = 'SUM(VALORST)'
    end
    object cdsItemPedidoTOTALLIQUIDOITEM: TAggregateField
      FieldName = 'TOTALLIQUIDOITEM'
      Active = True
      DisplayName = ''
      Expression = 'SUM(QUANTIDADE*VALORUNITARIO+VALORIPI+VALORST)'
    end
    object cdsItemPedidoPROXNSEQ: TAggregateField
      FieldName = 'PROXNSEQ'
      Active = True
      DisplayName = ''
      Expression = 'MAX(NSEQITEM)+1'
    end
  end
  object dtsItemPedido: TDataSource
    DataSet = cdsItemPedido
    OnStateChange = dtsItemPedidoStateChange
    Left = 288
    Top = 224
  end
  object dtsExtra: TDataSource
    DataSet = cdsExtra
    Left = 288
    Top = 352
  end
  object sqlBarramentos: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *, (valor * qtde) as TOTAL FROM crmPedItemAcessBARRAMENTO' +
      'S (NOLOCK)'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'  AND IDMOV = :IDM' +
      'OV'#13#10'ORDER BY ID'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 416
    object sqlBarramentosid: TIntegerField
      FieldName = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlBarramentoscodcoligada: TSmallintField
      FieldName = 'codcoligada'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlBarramentosidmov: TIntegerField
      FieldName = 'idmov'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlBarramentosnseqitem: TIntegerField
      FieldName = 'nseqitem'
      ProviderFlags = [pfInUpdate]
      Required = True
    end
    object sqlBarramentosdescricao: TStringField
      FieldName = 'descricao'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 200
    end
    object sqlBarramentosvalor: TFMTBCDField
      FieldName = 'valor'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlBarramentosqtde: TFMTBCDField
      FieldName = 'qtde'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlBarramentosSEL: TSmallintField
      FieldName = 'SEL'
      ProviderFlags = []
    end
    object sqlBarramentosTOTAL: TFMTBCDField
      FieldName = 'TOTAL'
      ProviderFlags = []
      Precision = 32
    end
    object sqlBarramentosVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 18
      Size = 4
    end
  end
  object dspBarramentos: TDataSetProvider
    DataSet = sqlBarramentos
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 416
  end
  object cdsBarramentos: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptUnknown
        Value = 0
      end>
    ProviderName = 'dspBarramentos'
    AfterPost = cdsBarramentosAfterPost
    AfterDelete = cdsBarramentosAfterDelete
    OnCalcFields = cdsBarramentosCalcFields
    OnNewRecord = cdsBarramentosNewRecord
    Left = 200
    Top = 416
    object cdsBarramentosid: TIntegerField
      FieldName = 'id'
      Origin = 'BD.crmPedItemAcessBARRAMENTOS.id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsBarramentoscodcoligada: TSmallintField
      FieldName = 'codcoligada'
      Origin = 'BD.crmPedItemAcessBARRAMENTOS.codcoligada'
    end
    object cdsBarramentosidmov: TIntegerField
      FieldName = 'idmov'
      Origin = 'BD.crmPedItemAcessBARRAMENTOS.idmov'
    end
    object cdsBarramentosnseqitem: TIntegerField
      FieldName = 'nseqitem'
      Origin = 'BD.crmPedItemAcessBARRAMENTOS.nseqitem'
    end
    object cdsBarramentosdescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Origin = 'BD.crmPedItemAcessBARRAMENTOS.descricao'
      FixedChar = True
      Size = 200
    end
    object cdsBarramentosSEL: TSmallintField
      FieldName = 'SEL'
    end
    object cdsBarramentosvalor: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'valor'
      Required = True
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsBarramentosqtde: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
    object cdsBarramentosTOTAL: TFMTBCDField
      DisplayLabel = 'Total'
      FieldName = 'TOTAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
    end
    object cdsBarramentosVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      OnChange = cdsBarramentosVALORORIGINALChange
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsBarramentosTOTALITEM: TFMTBCDField
      DisplayLabel = 'Total'
      FieldKind = fkCalculated
      FieldName = 'TOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object cdsBarramentosTOTALGERAL: TAggregateField
      Alignment = taRightJustify
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      DisplayFormat = '###,###,##0.00'
      Expression = 'SUM(qtde*valor)'
    end
  end
  object dtsBarramentos: TDataSource
    DataSet = cdsBarramentos
    Left = 288
    Top = 416
  end
  object frxPedidoProducao: TfrxReport
    Version = '5.5'
    DataSet = dbRelMov
    DataSetName = 'dbRelMov'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42250.424007476900000000
    ReportOptions.Name = 'Report'
    ReportOptions.LastChange = 42250.450293101900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 56
    Top = 518
    Datasets = <
      item
        DataSet = dbColigada
        DataSetName = 'dbColigada'
      end
      item
        DataSet = dbRelItens
        DataSetName = 'dbRelItens'
      end
      item
        DataSet = dbRelMov
        DataSetName = 'dbRelMov'
      end>
    Variables = <>
    Style = <>
    object DataPage1: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 6.350000000000000000
      RightMargin = 6.350000000000000000
      TopMargin = 6.350000000000000000
      BottomMargin = 6.350000000000000000
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 236.999208180000000000
        Top = 18.897650000000000000
        Width = 745.701269000000000000
        ReprintOnNewPage = True
        object Label4: TfrxMemoView
          Left = 6.001893640000000000
          Top = 96.000062000000000000
          Width = 119.939605020000000000
          Height = 20.738281110000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Data de Emiss'#227'o:')
          ParentFont = False
        end
        object DBText10: TfrxMemoView
          Left = 130.998509800000000000
          Top = 96.000062000000000000
          Width = 112.781175200000000000
          Height = 20.738281110000000000
          DataField = 'DATAEMISSAO'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."DATAEMISSAO"]')
          ParentFont = False
        end
        object Label12: TfrxMemoView
          Left = 6.001893640000000000
          Top = 159.998843490000000000
          Width = 166.779320310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'N'#176' do Pedido do Cliente:')
          ParentFont = False
        end
        object DBText11: TfrxMemoView
          Left = 176.001373510000000000
          Top = 159.998843490000000000
          Width = 74.778001050000000000
          Height = 20.779855940000000000
          DataField = 'NUMPEDIDO'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."NUMPEDIDO"]')
          ParentFont = False
        end
        object DBText12: TfrxMemoView
          Left = 6.001893640000000000
          Top = 116.999130680000000000
          Width = 150.780569820000000000
          Height = 20.738281110000000000
          DataField = 'REVISAO'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."REVISAO"]')
          ParentFont = False
        end
        object Label11: TfrxMemoView
          Left = 6.001893640000000000
          Top = 181.999487620000000000
          Width = 79.778319240000000000
          Height = 20.738281110000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Nome:')
          ParentFont = False
        end
        object DBText13: TfrxMemoView
          Left = 90.999743810000000000
          Top = 181.999487620000000000
          Width = 632.780251190000000000
          Height = 20.738281110000000000
          DataField = 'CLIENTE'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."CLIENTE"]')
          ParentFont = False
        end
        object Shape2: TfrxShapeView
          Top = 216.000139500000000000
          Width = 123.998820240000000000
          Height = 20.999068680000000000
        end
        object Shape3: TfrxShapeView
          Left = 123.001024320000000000
          Top = 216.000139500000000000
          Width = 516.000333250000000000
          Height = 20.999068680000000000
        end
        object Shape4: TfrxShapeView
          Left = 638.003561650000000000
          Top = 216.000139500000000000
          Width = 54.999720560000000000
          Height = 20.999068680000000000
        end
        object Shape5: TfrxShapeView
          Left = 692.001706760000000000
          Top = 216.000139500000000000
          Width = 54.999720560000000000
          Height = 20.999068680000000000
        end
        object Label401: TfrxMemoView
          Left = 646.001047130000000000
          Top = 219.001086320000000000
          Width = 41.778924620000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Quant.')
          ParentFont = False
        end
        object Label5: TfrxMemoView
          Left = 46.998455550000000000
          Top = 219.001086320000000000
          Width = 44.779871440000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Label6: TfrxMemoView
          Left = 123.001024320000000000
          Top = 219.001086320000000000
          Width = 516.000333250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Material ou Servi'#231'o')
          ParentFont = False
        end
        object Label8: TfrxMemoView
          Left = 712.002979520000000000
          Top = 219.001086320000000000
          Width = 21.059541160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'UN')
          ParentFont = False
        end
        object Label31: TfrxMemoView
          Left = 361.001807950000000000
          Top = 138.001978890000000000
          Width = 106.820856390000000000
          Height = 21.698281730000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'N'#176' Or'#231'amento:')
          ParentFont = False
        end
        object DBText8: TfrxMemoView
          Left = 469.001877700000000000
          Top = 138.001978890000000000
          Width = 74.778001050000000000
          Height = 21.781431390000000000
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[dbRelMov."NUMEROMOV"]')
          ParentFont = False
        end
        object Shape8: TfrxShapeView
          Width = 747.001427320000000000
          Height = 85.999425620000000000
        end
        object Label1: TfrxMemoView
          Left = 6.001893640000000000
          Top = 61.001614200000000000
          Width = 39.998765990000000000
          Height = 17.378278940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'CNPJ:')
          ParentFont = False
        end
        object Label28: TfrxMemoView
          Left = 435.001225820000000000
          Top = 42.001916890000000000
          Width = 277.209627850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'CEP: [dbColigada."CEP"] - [dbColigada."CIDADE"] - [dbColigada."E' +
              'STADO"]')
          ParentFont = False
        end
        object Label29: TfrxMemoView
          Left = 435.001225820000000000
          Top = 61.001614200000000000
          Width = 307.445867850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fone: [dbColigada."TELEFONE"] / Fax: [dbColigada."FAX"]')
          ParentFont = False
        end
        object Image2: TfrxPictureView
          Left = 6.001893640000000000
          Top = 3.000946820000000000
          Width = 142.000721630000000000
          Height = 39.998765990000000000
          Picture.Data = {
            0A544A504547496D6167656A710000FFD8FFE000104A46494600010101004800
            480000FFE10CBC4578696600004D4D002A000000080007011200030000000100
            010000011A00050000000100000062011B0005000000010000006A0128000300
            00000100020000013100020000001C0000007201320002000000140000008E87
            69000400000001000000A2000000CE000AFC8000002710000AFC800000271041
            646F62652050686F746F73686F70204353342057696E646F777300323031303A
            30343A32392031333A32313A3339000003A00100030000000100010000A00200
            040000000100000189A003000400000001000000520000000000000006010300
            030000000100060000011A0005000000010000011C011B000500000001000001
            2401280003000000010002000002010004000000010000012C02020004000000
            0100000B870000000000000048000000010000004800000001FFD8FFDB004300
            080606070605080707070909080A0C140D0C0B0B0C1912130F141D1A1F1E1D1A
            1C1C20242E2720222C231C1C2837292C30313434341F27393D38323C2E333432
            FFDB0043010909090C0B0C180D0D1832211C2132323232323232323232323232
            3232323232323232323232323232323232323232323232323232323232323232
            3232323232FFC0001108002100A003012100021101031101FFC4001F00000105
            01010101010100000000000000000102030405060708090A0BFFC400B5100002
            010303020403050504040000017D010203000411051221314106135161072271
            14328191A1082342B1C11552D1F02433627282090A161718191A25262728292A
            3435363738393A434445464748494A535455565758595A636465666768696A73
            7475767778797A838485868788898A92939495969798999AA2A3A4A5A6A7A8A9
            AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE1E2E3E4
            E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F010003010101010101010101
            0000000000000102030405060708090A0BFFC400B51100020102040403040705
            040400010277000102031104052131061241510761711322328108144291A1B1
            C109233352F0156272D10A162434E125F11718191A262728292A35363738393A
            434445464748494A535455565758595A636465666768696A737475767778797A
            82838485868788898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6
            B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3E4E5E6E7E8E9EAF2
            F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00F6EBFD54DB5B4B259DAC
            9A8491E43456EEB9523D7273F9027DAB84D4BC55E279CEE65B5D06DF920DD7FA
            C207FB24166E7FBA9DEBD2C161A94DDEABBBFE55BBFEBFE1D9E563B175A1EED1
            565FCCF65FD7DFD932D69BE3FB8774B386CEE359981F9E6820F2BE5F5DB939FA
            9DB5DA43AADB3CB05BCCEB6F7930256D6575F371C9E8A4F604D4E2F05EC9FBAF
            5DEDBB4BFAFE99783C7FB65EF2D36E6D937E9DFF00AD0BA5954658803DE93CC8
            FF00BEBF9D70599E8DD07989BB6EE19F4CD29200C938148771BE6C7FDF5FCE94
            C883ABA8FC69D98B9907991E71BD73F5A635CC08E11A68D58F40580268516FA0
            9CA2B764A083D0D433DDDB5B6DF3EE228B71C2F98E1727DB3428B93B25A84A51
            8ABC9D912820F439A41221380EB9F4CD2B0EE819D14E1980FA9A0BA80096001E
            9934582E804884E03A93EC680E84E03027D334ECC2E8E6AEBC3F0DDDDCD71A7D
            FECB8123171BB3B5B3D32395EFEB58DAB5DDF69C8F6BA9C1697EA919745B98C4
            83BF20F5EDDEBD4A13559A8495A4BAA3C6C4539508BA906A517BA7AA3034A9FC
            4DE2D12DAE9B3DB69D650E0BA5B0F211739E3E5CB1CF3C74E2BA5F0FF8434BF0
            FEB76F25C6ADE7EABF318E2CAAE415393B7963C6EE735D38AAD0A0A587A31BB6
            BDE7F2FEBC91CF84A12C438626BCAD14FDD5B75DBCB5F9B27F89BFF229AFFD7C
            A7F235CD786745F0ACC9A65C4DAB4CBA91746F2048B8F3377031B73E9DEA70D5
            2B43057A4AFABBFA58BC5D3A33C75AB4ADA2B7ADC9751FF92C70FF00D758BFF4
            58AEEBC5BFF2296A9FF5EED58D7F8F0FE9135C37C189F597EA796786F49F0CDF
            E9D24BACEAB2DADC894AAA248AA0A6060F2A7B93F9574FE36F08E9D1E9177AE2
            4F726E238E25552CBB081B1071B73D3DFAD76D6C557862A31715CADD97A36AFD
            4E0A384C3D4C24A5193E64AED79A4EDD0ADE03F08D85FD8DAEB524D722E61B82
            CAAACBB0ED231918CFEB5CF685A5699AB7883518B55BA36D6F1ABB89048A983B
            C0EAC31DCD5AC55573ACE2B58E8BEF644B094A30A3CCECA7ABDB4D8D8F01EAD7
            5A6E9BAE481CCB67690F9B1862400FCE001DB7639FA537C31E18FF0084D22BED
            5B56BDB832197CB564619DD8C9CE41E391803151564B0D2AB5E0B5D17E4D9A51
            83C5428E1E4FDDD5FDD748BFF0F350BBB1D6EFFC39733078E1DFE5F390AEAD86
            0BEC793F87B9AE4340D45ED3C5B65A912155EEB0EC7A00DC37E8C6B48528BA95
            ADF692FC5333A95A51A7439BECC9FE0D1A1F10EF1EFBC557014662B4448030CE
            3382C73EF92C3F0AD1F1CB993C25E1773C96B604FF00DFB4A54E3CAB0EBFAF84
            2A4DC9E25FF5F11A9E15D1BC2D06A9637365AB4B36A2109101914824A1DC31B4
            1E013DFB551F0C7FC955D4FF00EBADC7FE875CF2A95A7ED5D6567CBF85D9D30A
            7461EC55195D737E365E875775E1E82EEEE6B9D3F50D970246671BB3B589E991
            CAF7F5AE67C450DF41E6457F279922C042BEECE579EFD7AE7AD6385ACA73519A
            B491AE330EE9C1CA12BC59CE78534CD7B555BBB7D22F3ECB0650DC3F98533D42
            8E3E63D5B8E9EBDABB7F0F78434BD035BB796E356F3F55F98C716E0B9054E4ED
            E58F1BB9CD7563F14A0E74A946F26B57E56FF2FB8E6CBF08E6A15AACAD14FDD5
            E77FF3FBC9BE26FF00C8A6BFF5F29FC8D73BE1C9FC0D6D65A7DC5E36DD5222AE
            CD89CE1C1C83C7CBE9ED5861D57783B50DEEEFB6D6F33A714F0EB1CDE236B2B6
            FBDFC88B5DBC82C3E2B8BBB97D9045244CED82703CB5EC39AEB357F11E95AE78
            5F588F4EBAF39A2B625C796CB807FDE028AB42A4951A8968946E4D0AF4E0EBD2
            93F79B95BF1386F0B7FC21DFD9727FC243FF001F7E71D9FEBBEE6063EE71D777
            BD779E329A1B8F87B773DBB6E8248E178CE08CA97423AF3D2AB14ABFD6E0EA7C
            3CCADB775F3FBC584787FA9D454FE2E577DFB3F97DC47F0DBFE4508FFEBB3FF3
            AE0FC3BA041E22D7F54B49E478D9639248D97B3EF0064771CF4AAA555D2A9889
            AE9FE6C8AD4955A586A6FAFF00C035BC1924BAB78575BD036A79AB1978171825
            8E7209F660BC9F5F4152780FC4FA7685A65E586A92B5B48B39906E4624F00118
            038236F7F5AAAF4655156A54F5774FEF270F5E349D1AD534566BEE6278194DFF
            008A356F10BC463B5512C99273B59DB7633DF0B9CFD47AD60DB69C2E3E1D5EDE
            2801EDEFD4B13FDDDA1703F171F956BCFC95A4BB382FCFFCCC5C39E8C5B5BA9C
            BF2FF22C5C5B4979E0AD4F5B990A4979A92C98C7181BB91ED9761F855BF18CAB
            2F837C2CCBD041B7F10880FF002A69DEAC2DD24D7DD11356A33BEEE29FDF236F
            C393781ADEF6C1EC9B6EA84045389CFCEC3691CFCBDCFB567F863FE4AAEA7FF5
            D6E3FF0043AE56B11FBD75F7E5D36DAFE475A787BD1587DB9B5DF7B2EE7617DE
            17F36E5EEAD2EDE29D98B9DDD324F62391FAD73BAE695AC98246B98E4B92B114
            574F9F2393DB9EFDEB9F0D8AA7292E7D1AEA7462F07521193A6EE9F430341F0B
            78B5E1923B532E9B6F39064791CC45B1900607CDFC47B60D765E1CF005BE877F
            1EA135ECB71769BB180150657078E49EA79CFE15D18DC7D24A50A2AEE5BBFC3E
            7F91CF80CB6B3709D77651D52FC7E5F99D36A1A6D9EAB6DF67BE816687706DAC
            4E323BF15983C15E1C0411A54391EEDFE35E552C5D6A51E584AC8F62AE0E8569
            73D48DD93DEF86345D4AEDEEAF34F8E59DF1B9C93938181DFD296DBC33A359C3
            710DBD84691DC26C95413F3AFA75A7F5CAFC8A1CDA2FD05F51C3F3B9F2EAEFF8
            EE56FF008427C39FF40A87F36FF1AD4974BB29F4C1A6CB6EAD66115044738DAB
            8C0FC30289E2EB5469CA57B6A874F05429A6A11B5F462D869D69A5DB0B6B2816
            18412422E7193F5A82C741D2F4DBA92EACECD219E4043BA939209C9EFEB59FB7
            A9EF6BF16FE65FD5E97BBA7C3B79059E85A5D85F4B7B69671C3712821DD49E72
            7278E9D4541A8785743D56E3ED179A744F37775250B7D76919FC6AE38BAD19FB
            452D7622582A12A7ECDC74DCBE9A7D9C562D651DB451DAB2943122ED5C1EBC0F
            5A82D743D2ECAC65B282CA25B594EE9222372B1E3A83F4150ABD449ABEEEFF00
            334787A4DA7CBB2B7CBB0B368BA6CFA68D39ECA2FB183910A8DAA0E73D07BF35
            0CFE1AD1EE6CEDED26B08DE0B7CF94849C267AF7AA8E26AC76975BFCC996128C
            B78F4B7CBB115BF84741B4B98EE20D362496360E8C0B704743D6ACDBE85A65AE
            A526A1059A25DC858BCA09C92C727BD54F175E77E696EADF226182C3C2DCB1D9
            DFE668D15CC750514005140051400514005140051400514005140051401FFFD9
            00FFED11CC50686F746F73686F7020332E30003842494D042500000000001000
            0000000000000000000000000000003842494D03ED0000000000100048000000
            01000200480000000100023842494D042600000000000E000000000000000000
            003F8000003842494D040D000000000004000000783842494D04190000000000
            040000001E3842494D03F3000000000009000000000000000001003842494D27
            1000000000000A000100000000000000023842494D03F5000000000048002F66
            660001006C66660006000000000001002F6666000100A1999A00060000000000
            01003200000001005A00000006000000000001003500000001002D0000000600
            00000000013842494D03F80000000000700000FFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FF03E800000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF03E800
            003842494D040000000000000200013842494D04020000000000040000000038
            42494D043000000000000201013842494D042D00000000000600010000000238
            42494D0408000000000010000000010000024000000240000000003842494D04
            1E000000000004000000003842494D041A000000000349000000060000000000
            00000000000052000001890000000A0055006E007400690074006C0065006400
            2D00310000000100000000000000000000000000000000000000010000000000
            0000000000018900000052000000000000000000000000000000000100000000
            00000000000000000000000000000010000000010000000000006E756C6C0000
            000200000006626F756E64734F626A6300000001000000000000526374310000
            000400000000546F70206C6F6E6700000000000000004C6566746C6F6E670000
            00000000000042746F6D6C6F6E670000005200000000526768746C6F6E670000
            018900000006736C69636573566C4C73000000014F626A630000000100000000
            0005736C6963650000001200000007736C69636549446C6F6E67000000000000
            000767726F757049446C6F6E6700000000000000066F726967696E656E756D00
            00000C45536C6963654F726967696E0000000D6175746F47656E657261746564
            0000000054797065656E756D0000000A45536C6963655479706500000000496D
            672000000006626F756E64734F626A6300000001000000000000526374310000
            000400000000546F70206C6F6E6700000000000000004C6566746C6F6E670000
            00000000000042746F6D6C6F6E670000005200000000526768746C6F6E670000
            01890000000375726C54455854000000010000000000006E756C6C5445585400
            0000010000000000004D7367655445585400000001000000000006616C745461
            67544558540000000100000000000E63656C6C54657874497348544D4C626F6F
            6C010000000863656C6C546578745445585400000001000000000009686F727A
            416C69676E656E756D0000000F45536C696365486F727A416C69676E00000007
            64656661756C740000000976657274416C69676E656E756D0000000F45536C69
            636556657274416C69676E0000000764656661756C740000000B6267436F6C6F
            7254797065656E756D0000001145536C6963654247436F6C6F72547970650000
            00004E6F6E6500000009746F704F75747365746C6F6E67000000000000000A6C
            6566744F75747365746C6F6E67000000000000000C626F74746F6D4F75747365
            746C6F6E67000000000000000B72696768744F75747365746C6F6E6700000000
            003842494D042800000000000C000000023FF00000000000003842494D041400
            0000000004000000023842494D040C000000000BE400000001000000A0000000
            21000001E000003DE000000BC800180001FFD8FFE000104A4649460001020000
            4800480000FFED000C41646F62655F434D0001FFEE000E41646F626500648000
            000001FFDB0084000C08080809080C09090C110B0A0B11150F0C0C0F15181313
            15131318110C0C0C0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0C0C0C0C010D0B0B0D0E0D100E0E10140E0E0E14140E0E0E0E14110C
            0C0C0C0C11110C0C0C0C0C0C110C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0C0C0C0C0CFFC0001108002100A003012200021101031101FFDD0004
            000AFFC4013F0000010501010101010100000000000000030001020405060708
            090A0B0100010501010101010100000000000000010002030405060708090A0B
            1000010401030204020507060805030C33010002110304211231054151611322
            718132061491A1B14223241552C16233347282D14307259253F0E1F163733516
            A2B283264493546445C2A3743617D255E265F2B384C3D375E3F3462794A485B4
            95C4D4E4F4A5B5C5D5E5F55666768696A6B6C6D6E6F637475767778797A7B7C7
            D7E7F71100020201020404030405060707060535010002110321311204415161
            7122130532819114A1B14223C152D1F0332462E1728292435315637334F12506
            16A2B283072635C2D2449354A317644555367465E2F2B384C3D375E3F34694A4
            85B495C4D4E4F4A5B5C5D5E5F55666768696A6B6C6D6E6F62737475767778797
            A7B7C7FFDA000C03010002110311003F00F49CBEA069A2CB3129767D9592D753
            4399B811FBFEA3D9FF00437D9FF06B96CDFAC3F596D1B9DE8F43A0C969C8205A
            E0396B6AB5AFBEDFFACE12D9C8E89464645B918395B6F0F717899DAF9F7377D7
            B2DABDCB3F3EFCDC50EC6EA55D39CD6D65ED65CD160887439B6435FF009BF9EA
            FF002F1C40E918E497513044E3FDD8CBF57273F98C996AE4658E3D258C896397
            F7A51FD6456C2FAE5738B3169A2DEB1734FE92FA6AF47DBA7B9B4EEBBFCEB7EC
            8BA4AB3F1DCFAA9B48A32AD04B716C733D5800BBE854FB3F347E6B970FD3ADFA
            C9D7C3F1F02DAB0316982FAE8FD056DDD3007A41F7BF76D77E7EC5B5D17EAD74
            DE91D4AA7DB9DEB75221DE9D32D6482D3BDDE8CBEE7FB7F3F7A3CCE0C31E206A
            190032E085E491FEFF00CB8F1FF888E5B3E6970900CF19223C73AC71F1E0F9B2
            64FF0019E95CE6B04B8868F126137AD49302C6C9E350B9FF00AF801E86244FE9
            EBE7FB4B0FA2748FAAD6B306EBB38B3A839D5BBECE1CC8F50386CAF61A8BFE97
            F2D458F958CB0FBB29486A63C3187B9B3364E6A51CDED08C7612E294F83E67BD
            F52B0ED85C377EEC89FB93921A097180392570D9AD6FFE38559813EA55AFFD65
            74FF0059803D033C1D47A2E4C9F2E232C238AFDE8C65B7CBC6BB1F33C6331E1A
            F66528EFF37037FD7A3FD237EF09CDD50305ED07C090BCDFA3F4BFAB39584EB3
            AAE69C5BF7B9A2B6B98DF600DDAFDAFAAC7775B5F5A7EAC60578591D5DB658EB
            595D4D630ECD8437D3C66CFE8F7FF37FCB534B93C71CB1C67248191E107DBF4F
            17A6B87D4C51E7324B14B28C712223888F73D421ADDFA5EB85D512007B493C00
            42676463B5DB5D6B1AEE20B802B8DFAA3F56B072A8C7EAEE7D8DBE9B9C5AC6EC
            D87D330DE585FF00F4D65747E97D33A8755CEAFA8D9E85358B2C160735907D4D
            BABAC0E6FD1725F73C5C5907BB23ECFCF50D78AF87F79079DC82388FB407BDF2
            7AFA78FA5F4AE750A16E463D11EB5ACAB7186EF706C9F2DCB87FAA3D4AFC1C3E
            AAFDC6DC3C3ABD4AC190DF53DFB1AC1FE0FD7FCF6A8F41FABFFF00391B95D4BA
            9E458EB0BFD36B9B125E035EE73B7B5CDF499BD8DAEA6212E4842590E4C958F1
            988E211B948CFF00AA91CECA71C631E3BC99048F093518C61B9E27BDE750A22D
            ADCEDAD7B4BBC0113A2E3FEA5E66562F52C9E857BF7D757A9E98ECD7D4FF004E
            D154FF0083B777A9B3FF00335CFF0046C838DD671BA9101AC765163DFD87ABED
            B7FF0003BB7223E1E4CB2C78FE488940D7F39C7C5C3FDDF9507E2004714B83F9
            C9184C5FF37C1C3C5FF49F517595B3E9B8367892024EB2B6805CE0D0789312BC
            EBEBA58733ACE4B8343AAC265741779BB759FF0056F7B7FEB6AD7D6E87F44E86
            F80E269913E755494790BF66E75EF6FA7C9E8F702A5CFD7BD50BF67C7E7F57B6
            F742DA9C406BDA49E002138B2B2EDA1C0B872D044E8B90E81D27EAB55D4312FC
            4CE75B9CD05CDA773082E35BBD46ED6D4D77B1AE7FE7AAFD01ADFF009F39C604
            EFC9D7FB6D4C3CA47F595297EAE1EE7AA1C1C5FCBF7978E6E5FABB8C7F5B3E0F
            4CF8F85FFFD0EE6FE894E4645B918395B6F0F717899DAF9F7377D7B6CABDCB23
            AB579B539F5E6BFD4B5B4BB6BA774B21FB7DD0D77D2DFF004D6D65FD5E165EFC
            9C5BDD55CF717EBE24EEF6595ECB19FF004D65753C0EAE2B7BB258EBF6D4E636
            C67BF401C7F347ABF9DF9EC5A38320263FAC12D3698E1C91FEECBF49CBE67148
            465FAA940937703C78E5E328FE8B83F57B07ADE7B6FA3A5DFF0066ABD8725FBC
            B3B3FD36EEAC3AEFF49ED67B3F7D74BD17EAD74DE91D4AAB2ECEF5BA890EF4E9
            96B24169DEEF465F73FDBF9FBD61748E81F5A9D53D98DBFA7D37C1B1F63BD273
            B6486FB580E57E7BBFD1B1747D0BEA7E3F4ACA6E75990FBF25A1C0400C67B86D
            74B7DF63DDFF005C52F399A3FAC03344090AE0C71E29CCF0FF0095C8C7C96195
            63270C8989B33CB2E1840717F92C6C7EBDFF00C863FE3EBFFBF2C9E8967D4CA7
            1F0EECB3B7A957B1EE3FA7316832DD19FA1FA5FD85D8E6E061E7D3E866542EAB
            7076C74C48FA2745487D56FABE08230AB90411CF235FDE5570F338E383DA91C9
            1F5195E222377FA25B79B96C92CFEEC06297A446B2832AAFD28BCBF56C9A717E
            BD7DA721DB29A9F539EE82607A407D1687396E754EB9D2FA9F43EA55E0DDEB3A
            AA0B9E36BDB00E83F9C633C168E5740E8D9990EC9C9C565B73E373CCC981B5BD
            FF0075353F57FA3515DD5558AC63325BE9DCD13EE68FCD3AF9A32E6304862244
            FDCC318474E1E0F47CC8872D9E12CC01C7EDE694E5FA5C638FE578BE843EA89C
            177EDBFE93EA3A3F9EFE6E1BB7FA3FB3F7D751F59EDAAEFAAB916D0775365753
            EB3A896B9F5B987DDEEFA28FFF00357EAF7FDC1AFF001FFC92BD6F4FC3B70BEC
            1654D76286B59E9198DAC8D8DFECED4B37338E7961901C878662663320C231FF
            00571561E572C30E4C44621C50301280225291FF00385C7FA8FF00F20B3FE36C
            FF00AA5CB746E8F4758EA99F8D71731CC6DB652F6F67FA9B5A5C3F39BEE5E858
            783898340C7C4AC535025C18DE24EAEE5070FA3F4CC1BDF91898EDAAEB410F7B
            6648277BB93FBE9479C11967947884B29B81FDDD7F4953E48CE3CBC2462462D2
            7FD6FEEBC97D59B2EEA5D0BA9F44F6FA8DACBF1C406925FBA5AE77B7E8DEC67B
            DFFE914BEA87D60E9FD370F230FA83CE3BDB69B1BB9AE3321ACB2ADAC6BB6D95
            BEAFA2BACC5E8FD331329F978D8EDAAFB7707BDB22779F51FDF6FD308599F57F
            A3675DEBE56231F69FA4F12D27FAFE9966FF00EDA74B9AC33392328C863CA44F
            D3C3C71C83E6FF001911E53340639465039710963F571704B19F97FC5796FAA8
            2CCBEB5D43AD161650C173E4F67DAEF54573F9CEAE9FA6B2F1B10DDF54726F1C
            E3E65761F81ADB49FF00A57EE5E915E1E2D78DF64AEA6578C5A59E93406B61DF
            4C6D6FEF4A0E3F47E978D8B661D38CC6E35C66CA8896B8901BEE0FDDF9AC6A3F
            7F8F14A42247AB1F08FF00578BA7F848FB84B8631E207D39388FFACCDE1FBAF0
            76D165FF0057337AB5A22CCCCE6BC81C4377B65BFF005EC8B5AAC7D657EFFABB
            D05CDE7D18F9B6BADBFF007D5DAD9D27A6D984301F8ECFB234C8A40DAD041F53
            46B36FE7FB90EDE85D22EC7A71ADC563E8C691430CC367E96DD511CF438A3231
            97A724A400AFE6CC3DB8C569E427C1288947D78E3024DFF3919FB929385D16CF
            A97565E2BB10C75030C61FD39F7BDBB1FF00CE7E87F39EA9F41FFC5C677F5F27
            FEADABA6A3EAE743C7B997D386C65B538398F13208EFCA353D1FA65198FCEA71
            DACCAB0B8BED1324BCEEB3BFE728CF358FF59472CBDC8705E5224627FEF1923C
            AE5FD558C51F6A7C758818F10FFBF7FFD1F55497CAA924A7EAA497CAA924A7EA
            A497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7EAA497CAA9
            24A7EAA497CAA924A7EAA497CAA924A7EAA497CAA924A7FFD93842494D042100
            000000005500000001010000000F00410064006F00620065002000500068006F
            0074006F00730068006F00700000001300410064006F00620065002000500068
            006F0074006F00730068006F0070002000430053003400000001003842494D04
            060000000000070006000000010100FFE1112C687474703A2F2F6E732E61646F
            62652E636F6D2F7861702F312E302F003C3F787061636B657420626567696E3D
            22EFBBBF222069643D2257354D304D7043656869487A7265537A4E54637A6B63
            3964223F3E0D0A3C783A786D706D65746120786D6C6E733A783D2261646F6265
            3A6E733A6D6574612F2220783A786D70746B3D2241646F626520584D5020436F
            726520342E322E322D633036332035332E3335323632342C20323030382F3037
            2F33302D31383A31323A31382020202020202020223E0D0A093C7264663A5244
            4620786D6C6E733A7264663D22687474703A2F2F7777772E77332E6F72672F31
            3939392F30322F32322D7264662D73796E7461782D6E7323223E0D0A09093C72
            64663A4465736372697074696F6E207264663A61626F75743D222220786D6C6E
            733A786D703D22687474703A2F2F6E732E61646F62652E636F6D2F7861702F31
            2E302F2220786D6C6E733A786D704D4D3D22687474703A2F2F6E732E61646F62
            652E636F6D2F7861702F312E302F6D6D2F2220786D6C6E733A73744576743D22
            687474703A2F2F6E732E61646F62652E636F6D2F7861702F312E302F73547970
            652F5265736F757263654576656E74232220786D6C6E733A64633D2268747470
            3A2F2F7075726C2E6F72672F64632F656C656D656E74732F312E312F2220786D
            6C6E733A70686F746F73686F703D22687474703A2F2F6E732E61646F62652E63
            6F6D2F70686F746F73686F702F312E302F2220786D6C6E733A746966663D2268
            7474703A2F2F6E732E61646F62652E636F6D2F746966662F312E302F2220786D
            6C6E733A657869663D22687474703A2F2F6E732E61646F62652E636F6D2F6578
            69662F312E302F2220786D703A43726561746F72546F6F6C3D2241646F626520
            50686F746F73686F70204353342057696E646F77732220786D703A4D65746164
            617461446174653D22323031302D30342D32395431333A32313A33392D30333A
            30302220786D703A4D6F64696679446174653D22323031302D30342D32395431
            333A32313A33392D30333A30302220786D703A437265617465446174653D2232
            3031302D30342D32395431333A32313A33392D30333A30302220786D704D4D3A
            496E7374616E636549443D22786D702E6969643A343336444244304641423533
            44463131394345304331463636363231394346462220786D704D4D3A446F6375
            6D656E7449443D22786D702E6469643A34323644424430464142353344463131
            394345304331463636363231394346462220786D704D4D3A4F726967696E616C
            446F63756D656E7449443D22786D702E6469643A343236444244304641423533
            4446313139434530433146363636323139434646222064633A666F726D61743D
            22696D6167652F6A706567222070686F746F73686F703A436F6C6F724D6F6465
            3D2233222070686F746F73686F703A49434350726F66696C653D227352474220
            49454336313936362D322E312220746966663A4F7269656E746174696F6E3D22
            312220746966663A585265736F6C7574696F6E3D223732303030302F31303030
            302220746966663A595265736F6C7574696F6E3D223732303030302F31303030
            302220746966663A5265736F6C7574696F6E556E69743D22322220746966663A
            4E61746976654469676573743D223235362C3235372C3235382C3235392C3236
            322C3237342C3237372C3238342C3533302C3533312C3238322C3238332C3239
            362C3330312C3331382C3331392C3532392C3533322C3330362C3237302C3237
            312C3237322C3330352C3331352C33333433323B333946373930444635393544
            35414335334235333432444536413932323836432220657869663A506978656C
            5844696D656E73696F6E3D223339332220657869663A506978656C5944696D65
            6E73696F6E3D2238322220657869663A436F6C6F7253706163653D2231222065
            7869663A4E61746976654469676573743D2233363836342C34303936302C3430
            3936312C33373132312C33373132322C34303936322C34303936332C33373531
            302C34303936342C33363836372C33363836382C33333433342C33333433372C
            33343835302C33343835322C33343835352C33343835362C33373337372C3337
            3337382C33373337392C33373338302C33373338312C33373338322C33373338
            332C33373338342C33373338352C33373338362C33373339362C34313438332C
            34313438342C34313438362C34313438372C34313438382C34313439322C3431
            3439332C34313439352C34313732382C34313732392C34313733302C34313938
            352C34313938362C34313938372C34313938382C34313938392C34313939302C
            34313939312C34313939322C34313939332C34313939342C34313939352C3431
            3939362C34323031362C302C322C342C352C362C372C382C392C31302C31312C
            31322C31332C31342C31352C31362C31372C31382C32302C32322C32332C3234
            2C32352C32362C32372C32382C33303B37303242313039343239384136343935
            42383034373944443037333032383236223E0D0A0909093C786D704D4D3A4869
            73746F72793E0D0A090909093C7264663A5365713E0D0A09090909093C726466
            3A6C692073744576743A616374696F6E3D226372656174656422207374457674
            3A696E7374616E636549443D22786D702E6969643A3432364442443046414235
            334446313139434530433146363636323139434646222073744576743A776865
            6E3D22323031302D30342D32395431333A32313A33392D30333A303022207374
            4576743A736F6674776172654167656E743D2241646F62652050686F746F7368
            6F70204353342057696E646F7773222F3E0D0A09090909093C7264663A6C6920
            73744576743A616374696F6E3D227361766564222073744576743A696E737461
            6E636549443D22786D702E6969643A3433364442443046414235334446313139
            434530433146363636323139434646222073744576743A7768656E3D22323031
            302D30342D32395431333A32313A33392D30333A3030222073744576743A736F
            6674776172654167656E743D2241646F62652050686F746F73686F7020435334
            2057696E646F7773222073744576743A6368616E6765643D222F222F3E0D0A09
            0909093C2F7264663A5365713E0D0A0909093C2F786D704D4D3A486973746F72
            793E0D0A09093C2F7264663A4465736372697074696F6E3E0D0A093C2F726466
            3A5244463E0D0A3C2F783A786D706D6574613E0D0A2020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020200A202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020200A20
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020200A20202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020200A2020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020200A202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020200A20202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020200A2020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020200A202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            200A202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020200A20202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020200A2020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020200A202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020200A20202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020202020202020202020202020200A2020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020202020202020202020202020200A
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020200A202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020200A20202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            20202020202020202020202020200A2020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020202020202020202020200A202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            2020202020202020202020202020202020202020202020202020202020202020
            202020202020202020203C3F787061636B657420656E643D2777273F3EFFE20C
            584943435F50524F46494C4500010100000C484C696E6F021000006D6E747252
            47422058595A2007CE00020009000600310000616373704D5346540000000049
            454320735247420000000000000000000000010000F6D6000100000000D32D48
            5020200000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000001163707274000001500000003364
            657363000001840000006C77747074000001F000000014626B70740000020400
            0000147258595A00000218000000146758595A0000022C000000146258595A00
            00024000000014646D6E640000025400000070646D6464000002C40000008876
            7565640000034C0000008676696577000003D4000000246C756D69000003F800
            0000146D6561730000040C0000002474656368000004300000000C7254524300
            00043C0000080C675452430000043C0000080C625452430000043C0000080C74
            65787400000000436F70797269676874202863292031393938204865776C6574
            742D5061636B61726420436F6D70616E79000064657363000000000000001273
            5247422049454336313936362D322E3100000000000000000000001273524742
            2049454336313936362D322E3100000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000058
            595A20000000000000F35100010000000116CC58595A20000000000000000000
            0000000000000058595A200000000000006FA2000038F50000039058595A2000
            000000000062990000B785000018DA58595A2000000000000024A000000F8400
            00B6CF64657363000000000000001649454320687474703A2F2F7777772E6965
            632E636800000000000000000000001649454320687474703A2F2F7777772E69
            65632E6368000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000064657363000000000000002E49
            45432036313936362D322E312044656661756C742052474220636F6C6F757220
            7370616365202D207352474200000000000000000000002E4945432036313936
            362D322E312044656661756C742052474220636F6C6F7572207370616365202D
            2073524742000000000000000000000000000000000000000000006465736300
            0000000000002C5265666572656E63652056696577696E6720436F6E64697469
            6F6E20696E2049454336313936362D322E3100000000000000000000002C5265
            666572656E63652056696577696E6720436F6E646974696F6E20696E20494543
            36313936362D322E310000000000000000000000000000000000000000000000
            00000076696577000000000013A4FE00145F2E0010CF140003EDCC0004130B00
            035C9E0000000158595A2000000000004C09560050000000571FE76D65617300
            00000000000001000000000000000000000000000000000000028F0000000273
            696720000000004352542063757276000000000000040000000005000A000F00
            140019001E00230028002D00320037003B00400045004A004F00540059005E00
            630068006D00720077007C00810086008B00900095009A009F00A400A900AE00
            B200B700BC00C100C600CB00D000D500DB00E000E500EB00F000F600FB010101
            07010D01130119011F0125012B01320138013E0145014C015201590160016701
            6E0175017C0183018B0192019A01A101A901B101B901C101C901D101D901E101
            E901F201FA0203020C0214021D0226022F02380241024B0254025D0267027102
            7A0284028E029802A202AC02B602C102CB02D502E002EB02F50300030B031603
            21032D03380343034F035A03660372037E038A039603A203AE03BA03C703D303
            E003EC03F9040604130420042D043B0448045504630471047E048C049A04A804
            B604C404D304E104F004FE050D051C052B053A05490558056705770586059605
            A605B505C505D505E505F6060606160627063706480659066A067B068C069D06
            AF06C006D106E306F507070719072B073D074F076107740786079907AC07BF07
            D207E507F8080B081F08320846085A086E0882089608AA08BE08D208E708FB09
            100925093A094F09640979098F09A409BA09CF09E509FB0A110A270A3D0A540A
            6A0A810A980AAE0AC50ADC0AF30B0B0B220B390B510B690B800B980BB00BC80B
            E10BF90C120C2A0C430C5C0C750C8E0CA70CC00CD90CF30D0D0D260D400D5A0D
            740D8E0DA90DC30DDE0DF80E130E2E0E490E640E7F0E9B0EB60ED20EEE0F090F
            250F410F5E0F7A0F960FB30FCF0FEC1009102610431061107E109B10B910D710
            F511131131114F116D118C11AA11C911E81207122612451264128412A312C312
            E31303132313431363138313A413C513E5140614271449146A148B14AD14CE14
            F01512153415561578159B15BD15E0160316261649166C168F16B216D616FA17
            1D17411765178917AE17D217F7181B18401865188A18AF18D518FA1920194519
            6B199119B719DD1A041A2A1A511A771A9E1AC51AEC1B141B3B1B631B8A1BB21B
            DA1C021C2A1C521C7B1CA31CCC1CF51D1E1D471D701D991DC31DEC1E161E401E
            6A1E941EBE1EE91F131F3E1F691F941FBF1FEA20152041206C209820C420F021
            1C2148217521A121CE21FB22272255228222AF22DD230A23382366239423C223
            F0241F244D247C24AB24DA250925382568259725C725F726272657268726B726
            E827182749277A27AB27DC280D283F287128A228D429062938296B299D29D02A
            022A352A682A9B2ACF2B022B362B692B9D2BD12C052C392C6E2CA22CD72D0C2D
            412D762DAB2DE12E162E4C2E822EB72EEE2F242F5A2F912FC72FFE3035306C30
            A430DB3112314A318231BA31F2322A3263329B32D4330D3346337F33B833F134
            2B3465349E34D83513354D358735C235FD3637367236AE36E937243760379C37
            D738143850388C38C839053942397F39BC39F93A363A743AB23AEF3B2D3B6B3B
            AA3BE83C273C653CA43CE33D223D613DA13DE03E203E603EA03EE03F213F613F
            A23FE24023406440A640E74129416A41AC41EE4230427242B542F7433A437D43
            C044034447448A44CE45124555459A45DE4622466746AB46F04735477B47C048
            05484B489148D7491D496349A949F04A374A7D4AC44B0C4B534B9A4BE24C2A4C
            724CBA4D024D4A4D934DDC4E254E6E4EB74F004F494F934FDD5027507150BB51
            065150519B51E65231527C52C75313535F53AA53F65442548F54DB5528557555
            C2560F565C56A956F75744579257E0582F587D58CB591A596959B85A075A565A
            A65AF55B455B955BE55C355C865CD65D275D785DC95E1A5E6C5EBD5F0F5F615F
            B36005605760AA60FC614F61A261F56249629C62F06343639763EB6440649464
            E9653D659265E7663D669266E8673D679367E9683F689668EC6943699A69F16A
            486A9F6AF76B4F6BA76BFF6C576CAF6D086D606DB96E126E6B6EC46F1E6F786F
            D1702B708670E0713A719571F0724B72A67301735D73B87414747074CC752875
            8575E1763E769B76F8775677B37811786E78CC792A798979E77A467AA57B047B
            637BC27C217C817CE17D417DA17E017E627EC27F237F847FE5804780A8810A81
            6B81CD8230829282F4835783BA841D848084E3854785AB860E867286D7873B87
            9F8804886988CE8933899989FE8A648ACA8B308B968BFC8C638CCA8D318D988D
            FF8E668ECE8F368F9E9006906E90D6913F91A89211927A92E3934D93B6942094
            8A94F4955F95C99634969F970A977597E0984C98B89924999099FC9A689AD59B
            429BAF9C1C9C899CF79D649DD29E409EAE9F1D9F8B9FFAA069A0D8A147A1B6A2
            26A296A306A376A3E6A456A4C7A538A5A9A61AA68BA6FDA76EA7E0A852A8C4A9
            37A9A9AA1CAA8FAB02AB75ABE9AC5CACD0AD44ADB8AE2DAEA1AF16AF8BB000B0
            75B0EAB160B1D6B24BB2C2B338B3AEB425B49CB513B58AB601B679B6F0B768B7
            E0B859B8D1B94AB9C2BA3BBAB5BB2EBBA7BC21BC9BBD15BD8FBE0ABE84BEFFBF
            7ABFF5C070C0ECC167C1E3C25FC2DBC358C3D4C451C4CEC54BC5C8C646C6C3C7
            41C7BFC83DC8BCC93AC9B9CA38CAB7CB36CBB6CC35CCB5CD35CDB5CE36CEB6CF
            37CFB8D039D0BAD13CD1BED23FD2C1D344D3C6D449D4CBD54ED5D1D655D6D8D7
            5CD7E0D864D8E8D96CD9F1DA76DAFBDB80DC05DC8ADD10DD96DE1CDEA2DF29DF
            AFE036E0BDE144E1CCE253E2DBE363E3EBE473E4FCE584E60DE696E71FE7A9E8
            32E8BCE946E9D0EA5BEAE5EB70EBFBEC86ED11ED9CEE28EEB4EF40EFCCF058F0
            E5F172F1FFF28CF319F3A7F434F4C2F550F5DEF66DF6FBF78AF819F8A8F938F9
            C7FA57FAE7FB77FC07FC98FD29FDBAFE4BFEDCFF6DFFFFFFDB00430002010102
            0101020202020202020203050303030303060404030507060707070607070809
            0B0908080A0807070A0D0A0A0B0C0C0C0C07090E0F0D0C0E0B0C0C0CFFDB0043
            01020202030303060303060C0807080C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0CFFC00011080052018903012200021101031101FFC4001F0000010501010101
            010100000000000000000102030405060708090A0BFFC400B510000201030302
            0403050504040000017D01020300041105122131410613516107227114328191
            A1082342B1C11552D1F02433627282090A161718191A25262728292A34353637
            38393A434445464748494A535455565758595A636465666768696A7374757677
            78797A838485868788898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4
            B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE1E2E3E4E5E6E7E8
            E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301010101010101010100000000
            00000102030405060708090A0BFFC400B5110002010204040304070504040001
            0277000102031104052131061241510761711322328108144291A1B1C1092333
            52F0156272D10A162434E125F11718191A262728292A35363738393A43444546
            4748494A535455565758595A636465666768696A737475767778797A82838485
            868788898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BA
            C2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3E4E5E6E7E8E9EAF2F3F4F5F6
            F7F8F9FAFFDA000C03010002110311003F00FDFCA28AF0FF00DAFF00F6AED73F
            663F0FADE691F0C3C61E3CDD1F98D71A72AFD8AD9467779CE9E64B190003930E
            C21BEFE41C76603015F1B888E1B0CAF396C9B4BF16D2FC4E0CCF33C3E5F87962
            F14DA8477694A5F84537F81EE15C17C64FDA53C05FB3FE9DF69F1A78AF45F0F8
            31F9890DCDC0373328382638573249CFF754D7E477C79FF82BD7C68F8C866B5B
            4D6A1F04E9CC71F66D0636B79B83904DC316983763B1901FEED7847817E1878D
            7F682F14CD0F87F45F10F8BB5799FCCB86B7824BB932CDCBCAE01DA093CB3903
            D4D7ED194F82B5943EB19D6215382D5A8EAEDE72768AFBA48FC2339F1E694A7F
            57C8B0CEA49ECE7A2BF94237935F38BF23F4EFC55FF05E5F865A378DE0B1D37C
            3BE2BD67440CCB75AA2245032E3EE9860760CEA7BEF3191E86BE88F809FB74FC
            2CFDA50430F857C61A6CFA8CB851A65DB1B3BEDD8C90B14815A4C0EA5372FBD7
            E6BF83BFE08FDAD7857448B5CF8C9E3AF09FC29D1599818EEAEE2B9BB91946ED
            A007111246EC6D91DBFD8AD883E3CFECA1FB234C8DE04F056AFF00183C496843
            47AB7881BCAB2048CE42C881772B0C822D81F47EF5B669C0FC378BA5EC320556
            AD55A7343DE837FDF9CF961FF80C97A1CB94F883C5383ADEDF88A546952934F9
            6A7B9512D2EA1087354DBF9E0F7B5CFD72A2BF193C5FFF0005ADF8E1E22F1747
            A8586A1A1683611107FB2EDB4B8E582500E7E77943CA491C1DAEBEC057D5BFB1
            97FC15FB5CFDA0F588B45D67E15F88AFEFD4AACDA8785207BCB584B3050D3452
            10608C679632B7D2BE3B36F0A73FC061BEB538C6514AEF964AF1F5E6E55FF80B
            67DDE51E3270EE618AFAA41CE126ED1728692F4E5727FF0081247DDD451457E6
            C7EAA14514500145145001451450014514500145145001451450014514500145
            1450014514500145145001451450014514500145145001451450014514500145
            14500145145001451450014514500145145007C6BFB5EFC63F13FC2EFDA2EE1B
            41D6EFF4F4FB1DBB1855F740E769E4C6D953F88AB5F0EFFE0A3DA9588487C4FA
            2C17F18C037360DE4CB8EE4A312AC7E85457AFFC78FD8FB41F8E5ACBEAB2DF5F
            E99ABB44B109A2DB244C17A6E8CE338F6615F39FC43FD82FC6FE0DF326D3A2B5
            F10DA2E486B36DB328F78DB049F642D5FAB65388E1EC7E0A961716A2AA462936
            D72BBAED2D2FF37F23F14CEF0BC539763EB63302E52A52936945F32B3D7E077B
            7C97CCF5BD4B4CFD9DBF6B7D5EDAF35DD0BC2D7BADA4AB36753B51697B2B2FDD
            57906DF397FD82CEA7B8AD7FDA47E04FC47BFF008756DA2FC10F15785BE1A5AD
            B46C86C63D11238E6DC4EE2B320610000E47970EECF3BC76F8AF59D0EF7C39A8
            3DA6A16775637511C3C3711345221F704022BA7F879FB40F8C3E176C5D1B5EBD
            82D93A5B487CEB7F7F91B2A33EA0035EAD5E14C4D374EAE0311CF186B1855F7E
            1AF64EEBFF0025F4773C6A1C6984AB1A94B32C2FB39CF4954A2DD3A8FD5A6A5B
            F7959F556D0F96FF0068BFD85BF686D13C6AD75E30F0C78C7C5D7F7CFB1753B5
            924D73ED1F36D5CC919764C9C61640A7DABBDF80BFF0451F8B3F150DBDDF897F
            B3BC05A54A559DAFDFED17C508CEE5B78CE011DD6478CD7D5DE2EFF82B36A1F0
            A3E1ADE6ABAC7842D758BDB628918B5BD3691C859C2FCDB9242319CF1F4C0AF8
            CFE39FFC160BE347C65492DAC759B5F056992F1E468319825201C826E18B4A1B
            D4A3A03E95FA065B9971AE614550A1468D051D1D4DD7FDBB0BCBF156F43F3DCC
            B2CE04CBABBAF5ABD7C437AAA76B3FFB7E6D46E9EBF0BBFA9F5FF87FFE09D5FB
            347EC4BA55BEADF1375EB2D6F528A213A9F105E2C714ECA7E63058C6774A093C
            A309AB1BE297FC16EBE1BFC23D27FB07E15F8367D620B2DD0DBB189348D2E25C
            643451AA9919727952917D6BF2FB5BD6EF7C47AA4F7DA85DDD5FDEDCB179679E
            66964949E4966625893EA4D7A8FC0CFD857E2BFED18229BC2FE0CD5EE34E9465
            751BA416766CB9C12B34A555F1DC2163ED5BD7E01C125F5DE29C6CABDBF9E5C9
            4D3F257D3E4D5FB1861FC44C7F37D4784B031C3DFF00921ED2AB5E7269DFA6F1
            76EE767F1C7FE0AB1F1ABE3979B0BF8A1FC2FA64BFF2E5E1F4362A38C106504C
            EC08EA0C847B57EBDFEC877125D7EC9DF0C269A479659BC27A53C8EE4B33B1B3
            88924F5249EA6BE1DF81BFF0408044573F11FC699E0EFD3FC3D1FB707ED332FE
            6043F46AFD10F01782EC7E1BF81B44F0EE98B247A6E8363069D68B2317711431
            AC68093C9215464F7AFCB3C4ACEB876BE1A8E03218C6D09372E58D96D6DECB99
            F9EBEA7EBFE15E43C4B87C5D7CC7881CBDF8A51E79F34B7BED77CABCB4F436EB
            E37FF82A37FC1417C65FB126BBE0DB6F0AE99E19D423F115BDD4B72756B79E52
            8626882ECF2E68F00EF39CE6BEC8AFCC3FF8383FFE470F85FF00F5E9A8FF00E8
            CB7AF9AF0DB2DC363F8828E17190538352BA7B3B45B5F89F59E296698ACBB86E
            BE2F0551C2A45C2CD6EAF38A7F81C47FC3FC7E2FFF00D0B7F0DBFF00002F7FF9
            2E8FF87F8FC5FF00FA16FE1B7FE005EFFF0025D7CE1FB19FECFB6FFB537ED23E
            1DF01DD6A73E9106BBF69DD771442678BCAB59A71852403931E3AFF157DDFF00
            F10FAF87FF00E8A5EB1FF8288FFF008ED7EE59F61780F26C42C2E6342309B8A9
            25CB37A36D74BADD33F9F787B17E21E7787962F2CAF39C232E56F9E0B5493B5A
            4D3D9A3D23FE0975FF000507F1A7EDB3E24F1859F8AB4CF0C69F0F87EDADA6B7
            3A4DBCF133B4AD2060FE64D26400831803AD64FF00C14E3FE0A49E38FD8ABE2D
            E83A0785F4BF0AEA369AAE9235099F55B69E5911FCE923C298E68C05C20EA09C
            F7AF4AFD843FE09CFA77EC33ADF88EF6C7C4F7BE216F1141042EB3D9ADB88044
            CE7230CD9CEFAF8D3FE0BF3FF2725E0FFF00B1687FE954F5F9D64581C8335E33
            74B054D4B0AE3A46CD2BA82BBB3B3F8AE7E95C4598F11E4FC0F0AD8EAB2862D4
            ED295E2DD9C9D95D5D6D6D8F4FFD833FE0ACBF117F6A7FDA87C3FE09D7F44F05
            D9697AAC774F34B6167731DC2F956D24ABB4BDC3AF2C801CA9E2BF44EBF12FFE
            08E5FF002904F067FD70D47FF4867AFDB4AF23C5AC9B05966714E86029AA7074
            D3B2DAFCD357FB923DBF05B3DC7E6B92D6C466355D49AACE29BEDC94DDBEF6DF
            CC2BF35BF6C4FF0082C2FC4CFD9E3F697F17783345D0BC0D75A5E8176B05BCB7
            B6776F3B29891C972970AA4E58F4515FA535F84FFF000540FF0093F4F895FF00
            6124FF00D278AB7F08F24C0E6799D6A38FA4AA4553BA4FA3E68ABFDCC8F1A33E
            C7E559550AF975574E4EA24DAEDCB276FBD23D97FE1FE3F17FFE85BF86DFF801
            7BFF00C9747FC3FC7E2FFF00D0B7F0DBFF00002F7FF92EB81FF8270FFC13E6C3
            F6EA8BC626FBC4B7BE1EFF00845CD904F22D12E3ED1E7FDA339CB2E31E48FAE6
            BE9EFF00887D7C3FFF00452F58FF00C1447FFC76BF4CCDDF87D9662E781C6D18
            C6A42D75C937BA4D6A935B347E4D92FF00C449CD7070C7E02B4E54E77B3E7A6A
            F66E2F46D3DD3DD1EA3A47EDFBE31BFF00F825D5E7C6E6D2FC34BE2AB7760B68
            2DE7FECF206A4B6BF73CDF33FD59CFFACFBDEDC57C9DFF000FF1F8BFFF0042DF
            C36FFC00BDFF00E4BAFB793FE09E76D63FB02DDFC0BB4F154E96F74C5BFB625D
            3D5E45CDF2DD9FDC89003D367DFF007F6AF9B7FE21E88FFE8AE37FE1303FF92E
            BE3786F1FC0B078AFED28C75AD374EF0A8FF0075A72EC9D96FA3D51F6FC51977
            8853784FECB72D2853552D3A6BF7A9CB9EF792BBB72EAAE9F46799FF00C3FC7E
            2FFF00D0B7F0DBFF00002F7FF92E8FF87F8FC5FF00FA16FE1B7FE005EFFF0025
            D7C47776FF0064BA963CEEF2DCAE7D79C57D8FFB107FC12553F6C7F81B1F8CCF
            8F5FC3A64BE9ACFEC63451778F2F6FCDBFCF4EBBBA6DE2BF51CEB86B83B29C37
            D6F30C3C210BA57E593D5EDA46EFA763F25C878AF8DB39C47D532DC4CE73B376
            E68AD15AEEF2B2EABA9F527FC1327FE0A51E39FDB47E31EB9E1EF14693E14D3A
            CF4DD19B5189F4AB6B88A53209E28F69324D202B8909E0039EF5E6BFB587FC16
            7BE21FC14FDA07C5BE10D07C35E0C92CBC39A8CB611CD7F15CCD2CBB0E37B6C9
            900CFA015EF3FB04FF00C13013F61DF89FAB78897C6CFE273AAE96DA6FD9CE92
            2C8420CB1C9BF779D26EFF00578C6075AFCC4FF8284FFC9EEFC51FFB186EBFF4
            3AF84E18C9F86738E24C4AC1528CF0F1A717156925CD75776767F81F7FC539CF
            16649C338678FAD2A78895595DF345BE5E5D15E3756BDF4BFA9ECD3FFC173BE3
            6CD2EE587C170A839D89A5C847D39989FD6BABF017FC17DBE21699A8C3FF0009
            2783BC23AC58202255D3CCF6170E7B10ED24AA3E9B39F6AE63FE0941FB0AF81B
            F6C9B0F1C4FE313AC96F0F49651DA2D8DDAC03132CE58B6558923CB18E7D7AD6
            47FC14EFFE09CD63FB15DC685AD786753D4B53F0BEBD2BDA14BFD8D716370A81
            829745557575DE57E5046C20E7835F4F5303C135337970F54C2C635BFC2E29B7
            152B29277BDBBDBB2D4F96A39971E43268F12D2C54A542EF5E6526AD370BB8B4
            F4E65D9E9ABD0FD31FD8F3F6E8F04FED9FE169EEFC393DC59EAFA72A9D4348BC
            DA2EAD3770186090F193C0753E990A4E2BDB2BF073FE09C9F13F51F857FB6B7C
            3BBBB099906ADACDBE8B751EE212682EDD6075603A81BC38CFF1229ED5FAF3FB
            787ED32BFB257ECCFAEF8AE2689B5760B61A44520CACB772E4212304108A1E42
            0F511119E6BF1EE38E02FECCCEE965F975E51AF6E44F74DBB34DF64F5BF67AED
            73F6FE00F113FB4F21AD9966968CB0F7E76968D2574D2EEF5565D76DEC703FB7
            2FFC151BC1FF00B1DDEBE816B6CDE2BF1AF97BDB4D8261143A78600AB5CCB83B
            4907704552C4019D81958FC25E31FF0082DC7C70F125FF009B6173E19F0F44B8
            C4365A5ACAB81EA6732373DF047B62BE4ED735CBDF146B577A96A575717FA86A
            133DC5CDC4EE6496E2576259D9892598B12493D6BF467F652FF821BE8DE2FF00
            85561ADFC4DD67C49A7EB5ABC11DD47A5E9462B63A7230C8498CB13969704654
            2AEC3B97E6EB5FAB4B85F84F84B034EAE6F155672D2F28F3393EBCB1D9457DFB
            5DDDA3F1C5C57C63C659854A5934E54A9C75E58CB91463D39A7A49B76FBEF649
            5CE37E097FC178FC73E1DD5EDA0F1DF87744F11E959DB34FA7AB595FA0247CE3
            9689F03385DA99FEF8AFD25F80BF1FBC2FFB4AFC36B2F157847524D474BBB251
            C15D935A4A305A1950F2922E4641EA08604A9527F18BF6FDFD86353FD883E285
            B69D25EB6B3E1DD6E26B8D235131796F20420490C83A0910B2E769C15746E325
            57A9FF00824B7ED4977FB3D7ED4DA56917172C9E19F1D4F1691A8447EEACCCC5
            6DA7192002B23852C7A2492719C63CEE2BF0FF0025CD72879CF0F45464A3CC94
            6FCB34B75CBF664B54AC96AACD755EA708788F9E6519D2C9788E4E5172507CDA
            CA1276B3E6FB51774DDDBF75F327D1FED7138E4F4AFC8D97FE0BDFF17567611F
            86BE1B9404E09B1BDCE3B7FCBD57EA4FC66D7FFE113F843E2AD577EC3A668F77
            77BBA6DD90BB67F4AFE7542976000C93C003BD7CF783DC33976674F155330A2A
            A28B828DFA7C57EBD74FB8FA7F1BB8AF32CAAAE0E965B5E54DC94DCACF7D62A3
            7F4F78FD55FF0082757FC1573C5DFB56FED171F833C63A5F8574E82FF4DB89B4
            F7D2AD6E22964B98F6BED6324F20DBE5098F033951CD7DFD5FCFBFEC73F15FFE
            1487ED4FE02F13BDC35ADB699AC41F6C91792B6D21F2A7F4EB13C82BFA01BAB9
            8AC2D649A591228A252EEEE4054007249E8062BC5F16F8670D94E654A581A6A1
            4EA4365B7345D9DBE4E27BBE0CF1562B37CB2B4330AAE75694F77BF2C92B5FE6
            A47E7D7EDFBFF0571F1A7ECCBFB4BEA9E08F08E8DE13BFB3D12DED85D4DAA5BC
            F34AF712C6263B4C73C6028478C608CEE57E7A63CA7C19FF0005D6F8ABAEF8BF
            49B1BEF0FF00C3B8ACEF2F21B7B8921B1BC5748D9D431526E88040271906BE3E
            F8F3F12E5F8D7F1BFC57E2A7460DE22D5AE2FD2339631A492B32264F6542147B
            2D72BA6CFF0064D42093A7952039FC41AFDBB2BF0D724A797D2A588C345D5505
            CCDDEEE56D5EFDCFC0738F14F882A63EB57C2E2A4A9B949C63D146EF956DDB4E
            E7F49B5F94BF123FE0B93F163C1BF10FC41A3DAF87BE1ECB6DA56A37367134B6
            17864648E56452D8BA0092179C015FAB55FCEB7C77FF0092E1E33FFB0E5EFF00
            E943D7E3FE0F64197E695F151CC292A8A2A36BF4BB773F6FF1B788F32CA68612
            5975674DCDCEF6EB651B7E67D6DFF0FF001F8BFF00F42DFC36FF00C00BDFFE4B
            A3FE1FE3F17FFE85BF86DFF8017BFF00C97593FF0004F8FF00825B697FB6BFC1
            5BFF00165EF8BEFB4096CB599B4B16F05824EAE1218240F92EA413E6E318ED5E
            EDFF0010FAF87FFE8A5EB1FF008288FF00F8ED7DD6655FC3BC062A783C5528A9
            C1D9AE49BD7D52699F9E65743C4BCC70B0C6E12ACE54E6AE9FB4A6AEBD1C935F
            347DB3FB3AFC41BDF8B9F013C15E2AD4A2B68750F11E8967A9DCC76C8CB14724
            D0A48CA818B10A0B1C02C4E3B9AFCCBBFF00F82F47C5EB4BF9E25F0D7C372B14
            85413637B9C02473FE955FA85F067E1C47F077E11F863C2715CBDEC5E19D2ADB
            4B4B87408D3086258C39009009DB9C67BD7F3C3AD7FC862EFF00EBB49FCCD7CA
            F853906519B6271EF134554845C792F7D1373DBD525F71F5BE2FF1267593D0CB
            6385AF2A739C67CF66B594552DFA3B36F6EE7EE57FC1397F6A4D7FF6BDFD9E3F
            E12FF12D969163A8FF006A5C58F95A64724706C8C2153891DDB2771CFCDF857D
            015F1CFF00C10E3FE4C847FD8C379FFA0C35F6357E5DC6184A385CEF1586C3C7
            96119B492D92EC7EBDC0D8DAF8BC830989C4C9CA72826DBDDB3C9BE217ED6FE1
            AF855F12DFC39AEC77F685618E61791C7E6C2038CFCC01DC31EC0D773E0CF893
            A07C44B4F3F44D5EC35345196104A19E3FF797EF2FE2057C99FB79FC32F105F7
            C5A9F5EB7D1EFE7D1DACE243750C2648D0A820EE2BF7707FBD8AF9FB4FD46E34
            9BC4B8B49E6B5B888E52589CA3A1F50410457D5E07823059865F4B1187ABCB37
            157FB4AF6D6EB75F7FC8F87CC7C42C7E599955C362A8A953527CBBC5DBA59EA9
            AF97CCFD3CF16F81F47F1D69FF0065D634CB1D4E0C1C25CC2B26D3EA091907DC
            735F0C7ED9DF0B745F84BF16A0D3F42B53676773A747766232BC815DA4914ED2
            C49030838CD4FF000F3F6E4F1DF81B645737B0EBD68BC797A82EF931ED2021B3
            FEF16AE7BF690F8DD1FC7CF1BD9EB49A73E9A61D3E3B4921328946E57918B038
            1C10E3A8AF4786787733CB31F6AB2E6A2D3D9E97E978BB3BFCBE6795C5DC5394
            66F96DE8C796BA6B78FBD6EB692BAB7CFE47CF1FB56FFC915D47FEBB43FF00A3
            16BE4BAFAD3F6ADFF922BA8FFD7687FF00462D7C975FD11C2DFEE8FF00C4FF00
            247F347137FBDFC97EA7EDC7EC53FB077C27F875F08BC1FE24B3F0669377E20D
            5346B2BF9F50D454DF4CB33C292178C4A59623B9B8F2C2F02BE8DD6358B4F0FE
            973DEDFDD5BD9D9DAA19269E790471C4A3AB3312001EE4D7E496B7FF0005B6F1
            C68BF0B340F0AF82740D23C3A345D26DB4D7D4AF18DFDD48D0C691F9B1A90B1A
            676FDD7593EB5F2F7C60FDA33C75F1FB53FB5F8CBC55ADF881C3B48915D5CB1B
            7818F5F2E2188E31EC8A057E23FF00109F3ECDF193C4E6D88E48B6ED76EA4AD7
            D1257B256DBDED3B1FD034FC61E1FC9B014F0B9361B9E4A31BDA2A9C6F6D5B76
            E66EFBFBBAF7D4FD76F8E7FF00057AF831F05E49ADAD75C9FC67A9444A1B6D02
            35B889582F04DC31584A93C128CE47F76BDFBE1178F93E2AFC27F0CF8A12D8D9
            A789749B4D556DDA4F30DB89E1594216C0DC46FC670335FCF9F807E187893E2B
            EBC34CF0C683AC7886FD817FB369D66F72E147562101200CF24F02BF7E3F664F
            0C5FF82BF66DF87DA36AB6CF67AA693E1AD3ACAF20720B433476B1A3A1209048
            6523835E0F88FC159570FE1284307372AB26F9B99ABDADFCAAD657EB6F99F47E
            1871DE6FC498EC44F1B051A318AE5518B493BFF33BB6EDE76F23BDAFCC3FF838
            3FFE470F85FF00F5E9A8FF00E8CB7AFD3CAFCC3FF8383FFE470F85FF00F5E9A8
            FF00E8CB7AF2FC26FF00929F0FE93FFD2247B5E32FFC92589F5A7FFA7227C6FF
            00B1E7ED091FECABFB46F87BC792692FAE2685F69FF425B816E67F3ADA583EF9
            56DB8F3377DD39DB8F7AFB93FE2213B2FF00A25377FF00851AFF00F2357C0FFB
            367C02D53F6A0F8D3A3F81B45BAB0B2D4F5BF3FC99EF59D604F2A09266DC5158
            F2B19030A79C57D5DFF0E08F8A9FF435FC3EFF00C08BCFFE47AFDE38CB07C1F5
            71B1971034AAF22B5E535EEDE56D22D2DF9BCCFE72E0CC7F1AD0C14A1C37CFEC
            79DDF961092E7B46FACA327F0F2E9B796A7DC7FB037EDDB07EDCFE1AF116A10F
            86A6F0D3787AEA1B768DEF85DF9DE623306CF969B71B48C60D7C49FF0005F9FF
            009392F07FFD8B43FF004AA7AFAEBFE098BFB0E7893F624F0978AEC7C4BAA689
            A95C6BF7905C4474C795D2258D194EE32221C92DD857C8BFF05F9FF9392F07FF
            00D8B43FF4AA7AFCBF82A9E5B4F8EA50CA1DE828CB96CDBFB0AFACB5DEFB9FAB
            F1DD6CD2AF87D4A79D5FEB0E6B9AE927F1CAD751492F76DB24796FFC11CBFE52
            09E0CFFAE1A8FF00E90CF5FB695F897FF0472FF94827833FEB86A3FF00A433D7
            EDA57178DFFF0023DA5FF5EA3FFA5D43D1FA3EFF00C93F88FF00AFF2FF00D374
            82BF09FF00E0A81FF27E9F12BFEC249FFA4F157EEC57E13FFC1503FE4FD3E257
            FD8493FF0049E2AE9F033FE4715FFEBDFF00EDF123E901FF00225C3FFD7D5FFA
            448E87FE09D9FF00050B83F6108FC5EB2F8525F130F141B3236EA22CFECDE479
            FD7F74FBB3E77B636F7CD7D2FF00F1109D97FD129BBFFC28D7FF0091ABE41FD8
            C3F605F157EDC11F88CF86756F0FE97FF08C9B6173FDA724CBE679FE6EDD9E5C
            6F9C792D9CE3B75AF74FF87047C54FFA1AFE1F7FE045E7FF0023D7E8BC4D81E0
            5A999D59E70E3F587CBCD79D44FE15CBA45DBE1B6C7E51C2F98F8814B2CA54F2
            3E7FABAE6E5B53A725F13E6D6506DFBD7DDF91FA5DFB397C654FDA13E08F86FC
            691D836969E21B31762D0CC2636E4B11B77E177723AE057795E69FB26FC20BFF
            00807FB38784BC1FA9DC5A5DDFE8162B6D3CD6A58C323E598952C0311CF702BD
            2EBF9733354238CAD1C2FF000D4A5CBBFC3776DF5DADBEA7F5FE4F2C44B01425
            8CFE2B8479F65EF72AE6D169BDF63F9B4D57FE42571FF5D5FF0099AFD8AFF822
            1FFC98CDAFFD872F7F9A57E3AEABFF00212B8FFAEAFF00CCD7EC57FC110FFE4C
            66D7FEC397BFCD2BFA8FC67FF92757FD7C8FE4CFE43F023FE4A35FF5EA5F9C4F
            B06BF03FFE0A13FF0027BBF147FEC61BAFFD0EBF7C2BF03FFE0A13FF0027BBF1
            47FEC61BAFFD0EBF3FF02FFE46789FFAF6BFF4A47E9BF482FF00915E17FEBE3F
            FD24FA53FE08B3FB4CF80BF677D0FE237FC269E27D33C3CDA9CBA7BDA2DC96DD
            70235B9DFB42824E37AFFDF5581FF0570FF8281F86BF6A99741F09F8226B8BFF
            000EE8370D7F73A949134297D7253620891C070B1AB480B301B8BF030A19BE68
            F82BFB2CF8FF00F68AB0D5EEBC15E1ABCF1043A1F97F6EFB34918680B862836B
            3066276360283D2B8BD7742BDF0C6B775A76A76771617F61335BDCDB5CC4D14B
            048AC4323A90195811820F22BF5EA5C239454E24A99D7B5E7C446D787346D0F7
            5453714AFF000EAAEEDADEDB5BF129F196714B8629E42A9A861A4E569F2BBCFD
            F726949BE5B293B3E557D2CDEE9FD15FF04A4FD9D354F8EFFB5F786EFE08274D
            17C13790EB9A95E2A7C91185F7C111278DD24AA802F5DAB230FBA6BE97FF0083
            823C6F34563F0D3C3514F22DBCD25F6A5730FF0003328863858FB80F381FEF1A
            F65FF823F7C7EF057C53F80571A0F86BC31A5F83B58F0D4ABFDADA7D91778EE9
            A50765D89242D23EFD8CA77B3326C0B9DBB6BE7FFF00838334292DBC6DF0CF54
            CFEE6EAC6FED473D0C7242C78FA4A2BF3BA59C57CCBC43A34B174FD9FB1538C6
            2ECDFC127CCF75777BAB74B6FBBFD32AE4B432CF0D2B56C1D5551D77094A4AE9
            7C718F2ABD9DA2D72BBA4DBBDD5B43E34FD8F3C176DF113F6AAF875A2DEDB2DE
            58EA1E21B18EE60619596013A19148F4280E7DABFA0BAFC12FF827A6BE9E1EFD
            B77E185C4A372BEBF6D6A00C7DE99BC907F0320AFDEDAF1FC74A9379861A0FE1
            506D7AB96BF8247BDF47CA74D65D8BA8BE2738A7E8A3A7E6FF00A67C5DFF0005
            C9F0245E25FD8DA0D5F647F68F0D6B96D70242B9658E40F03203D402D2464FAE
            C15F9036975258DD453C4ED1CB0B874653828C0E4107D8D7ECC7FC16AFC4D168
            9FB09EAF6923624D6755B1B3887AB2CBE791FF007CC2D5F8C4AA5DB03927A0AF
            BEF05E5525C3CD4F6552497A5A2FF3B9F9C78EB0A51E25BD3DDD38397ADDAFC9
            23F7CFF691F1747AFF00EC25E3AD772889A8F816FAF131D332583B281F8B002B
            F077C2962FA9F89F4DB64197B8BA8A351FEF3003F9D7ED3FEDBB0C9F0BFF00E0
            977E24B17568A5D3BC2D67A53A7752C60B72BFF8F62BF1E7F679D24EBFF1F7C0
            F6206E37BE20B0831EBBAE235FEB5E4F83B08D0CAF1B8887C3ED1A5E918A7FAA
            3D6F1BA52C4E6B81C2D4F8DD28DFD6526BF34C77ED13F0F87C27F8FBE34F0D26
            EF2B41D72F2C6262082F1C733AA37E2A01AFD68F8C7FB511BFFF0082455CF8F3
            ED2B777FAF78460D3E590B6D637B7016CA7239C96495E56FF801AF857FE0B41F
            0C9BC01FB71EAB7EA224B7F1669D69AB46106029D86DDF3EE5EDD98FFBF58DE3
            2FDA1DF56FF8256F837C06F2FEFED7C6D7AA8AAFCFD961856E0861E865BFC8CF
            F73DABD8CDF2E8F1160727C76EF9E9CA5FE171E69AFBE291E264F9A3E19C7E73
            97DEC9C2A423FE25251A6FEE936AF7E8B4BB3CD3F654F8567E2A78EF5D492092
            7B3D07C2BAD6B772CBFF002CBC8B09CC2E7DBED0611FF02AF31AFBC3FE0935F0
            49F58FD9C7E3F78CA489D5AEBC3377E1BB09BF8496B5926B85C7723FD14D7C1F
            5F6D95E6AB1599E330F17A51F671F9B8B93FCECFD0F81CD72796132DC1E2A4AC
            EBA9CAFE4A5CA97E175FE2BF53FA37F877AD9F13FC3DD0B512771D434FB7B9CF
            AEF8D5B3FAD7F3E7F1DFFE4B878CFF00EC397BFF00A50F5FBCDFB26DE35FFECB
            1F0D2E1C9669FC29A5C84F724DA4449FD6BF067E3BFF00C970F19FFD872F7FF4
            A1EBF1DF05A92A598E61496D1E55F74A47EE3E395775B2ACB2B4B7926FEF8C19
            F4C7EC0BFF00054DB7FD89BE0CDF784E4F04CFE236BDD5E5D545CAEAA2D426F8
            618F66D313E71E4E739FE2E9C57B8FFC442765FF0044A6EFFF000A35FF00E46A
            F97FF645FF00826478D7F6CBF86375E29F0EEB9E16D32C6CB51934B78B529674
            94C891C5216012275DA44A00E739CF15EADFF0E08F8A9FF435FC3EFF00C08BCF
            FE47AFA3CF72FE019E3EACF3371F6CDFBF79D44EFE89DBEE3E4F20CCFC45A797
            D28653CFEC12F72D4E9B56F5706DFCD9FAABE12F102F8ABC2DA66A891342BA9D
            A457423272503A06009EF8CE2BF9CAD6BFE43177FF005DA4FE66BFA31F036832
            785BC11A369733AC9369B650DABB2FDD7291AA9233D8915FCE76B5FF00218BBF
            FAED27F335F3DE05A8AAB8FE4F87F776F4BD43EA3E902E6D659ED3E2E5AB7F5F
            DCDCFD84FF00821C7FC9908FFB186F3FF4186BEC6AF8E7FE0871FF0026423FEC
            61BCFF00D061AFB1ABF22E3CFF00928B19FF005F247ED7E1CFFC93382FFAF682
            B81F885FB35782BE28091F53D0AD05DC9926EEDD7ECF3E7FBC5931B8FF00BD9A
            F9B7F6C2F8ABE23F869FB475C4BA16B37FA693656ECC914A7CA90ED3F7A33F2B
            7E20D58F87BFF051AD6F4AF2E1F126936BAB44383716A7ECF3FD48E518FB00B5
            D785E13CD6187A78FCBE777249D937192BF4ECFEFF0091E7E338DF269E2AAE5B
            99D3B28C9ABCA3CD1767BF75F77CCD3F887FF04DD9A2DF378575C5957922D752
            4DADF8488304FD507D6BE78F88DF0CF5AF851E233A56BB67F63BCF2C4CABE62C
            8AC8490181524104A9AFBABE1DFED79E03F88A12287594D36E9C7FC7BEA4BF66
            7CFA6E27613EC189AF9CBFE0A2D2AC9F1C74E656055B4484820E410669F041AF
            A8E17CEF379639603324F66EF28D9E9E7A27F89F1DC63C3D91C32E79965525F1
            2568CAF1D7CB569FCD7A1F1F7ED5BFF245751FFAED0FFE8C5AF92EBEB4FDAB7F
            E48AEA3FF5DA1FFD18B5F25D7F44F0B7FBA3FF0013FC91FCCDC4DFEF7F25FA9F
            5B7ECE5FF0471F8A9F1D749D3B59D45B49F08787B52862BB82E6F6713DC5C412
            28657482224E4A907123475F69FC09FF0082287C25F85E90DCF893FB53C77A92
            005BEDD29B6B30C0E72B04441C762B23C80D7A97833F69DF87FF00B3E7ECC3E0
            09FC67E2ED134161E17D3A45B79EE375D4ABF668C65205CCAE3FDD535F387C78
            FF0082F4F8634017169F0EBC2D7FAFDC80C91EA1AB3FD8ED0367E57589774B22
            9F46311AFC1F179EF1BF106227432F8CA14936AF05C91B276FE2377DB74A5AF6
            3FA2F0390700F0E6169E2733946A55714ED37CF2BB49D9538AB5BB371D3AC8FB
            B7C1DE02D0FE1CE869A6787F46D2B43D3A162C96BA7DA25B40AC7A908800C9EE
            715B75F859F1D3FE0A73F19BE3EBDC457DE2DBAD0F4C9D988D3B42CE9F084618
            28CC87CD7523B48ED5FB15FB1F4864FD91FE16162599BC23A4924F524D9455F1
            DC5DC078DC8B0D4F178FAAA53A926ACAEEDA5EEE4ED77F2F99F75C15E21E033F
            C5D5C165D45C29D28A777657D6D65157B2F9FC8F49AFCC3FF8383FFE470F85FF
            00F5E9A8FF00E8CB7AFD3CAFCD2FF82F9784756F1378B3E1A369BA66A37EB159
            EA02436D6CF28425EDF00950719ADFC289463C4F877276569FFE91232F18E129
            709E263157D69FFE9C89F2DFFC12DFC69A37C3BFDBA7C0FAC788355D3744D26C
            C5FF009F7D7F7296D6F06ED3EE51773B90ABB9D940C9E4B015FB05FF000DA9F0
            77FE8AAFC38FFC292CFF00F8E57E0D7FC2ACF147FD0B7AEFFE0BE6FF00E268FF
            008559E28FFA16F5DFFC17CDFF00C4D7EEFC61E1F6038831B1C6D7C43838C546
            CB95E89C9DF5FF0017E07F3C704F8959870DE06781A18653529B9DDF32D5C631
            B69FE13F7F3C03FB42F803E2AEB5269BE17F1B784FC47A8C7135C3DAE99AB5BD
            DCC9182AACE52372C1416504E31961EB5F9ABFF05F9FF9392F07FF00D8B43FF4
            AA7A87FE0869E0AD67C39FB5DEB73EA1A46A9610B784EE50497168F121637566
            4282C00CE01E2B5FFE0BB9E0AD67C4BFB43F83E7D3F48D4EFE14F0E88DA4B7B4
            795037DA66254950467041C57E7BC31C3F87C8B8DE182A5579E2A9B77765AB8B
            D343F45E2FE24C4F10F01CB1F5A9724BDAA56577A27BEBA9E09FF04B2F883A17
            C2CFDB6FC29AE788F55B0D0F48B586F84D797B3AC30C45ACE6450CC480373300
            3DEBF5C3FE1BE3E0AFFD152F02FF00E0DE1FF1AFC27FF8559E28FF00A16F5DFF
            00C17CDFFC4D1FF0AB3C51FF0042DEBBFF0082F9BFF89AFD0F8BFC3ECBB8831B
            1C6E2310E0D4546CB96D64DBBEBEA7E6DC13E24665C35829E0B0D8753539B9DE
            5CD7BB8C636D3A7BA8FDFDF861FB44781BE365E5D5B7843C5BA0788E7B14592E
            23D3AF52768158900B053C02462BF17BFE0A81FF0027E9F12BFEC249FF00A4F1
            57D3FF00F0416F07EADE19F897F10DF51D2F52D3E3934DB5446B9B67883912C8
            700B01935F3C7FC14B7E1EF88355FDBA3E235CDAE85ACDC5BCDA823472C56523
            A38FB3C5C820106BE4B80B25C3649C5B8BC051A9CD08D2566EDADDC1FA1F6BE2
            267D89CFB837079857A7CB3956774AF6D14D75D7A1EE1FF0432F8D5E0EF83F07
            C4E1E2CF167873C307516D2FECBFDABA94367F69D82F37ECF31977637A671D37
            0F5AFD01FF0086D4F83BFF004557E1C7FE14967FFC72BF06BFE15678A3FE85BD
            77FF0005F37FF1347FC2ACF147FD0B7AEFFE0BE6FF00E26BDDE25F0C32ECE732
            A99955C4B8CA76D172D95A2A3D7C91F3DC2BE2CE6591E574B2BA385538D3E6D5
            F35DF349CBA7F8AC7F421F0FFE27F86BE2C68F2EA5E17F1068BE24B082636F25
            CE997B1DDC31CA1558A168D8A860AEA48CE70C3D6BA4AF8A3FE085BA05FF0086
            FF00649F10DBEA365776133F8BAE6458EE21689CA9B3B21B80600E3208CFB57D
            AF5FCD7C479553CB733AD81A52E68C2564FBFDC7F5370B66F5334CA686615A3C
            B2A91BB4AFA7DE7F369AAFFC84AE3FEBABFF00335FB15FF0443FF9319B5FFB0E
            5EFF0034AFC94D5BE14F8A1354B907C37AF82256C8FECF9BD4FF00B35FAE9FF0
            45CD0AF7C3BFB145B5BEA167756370759BC7F2EE22689F6929838619C1C57F49
            78CB5E9CB87928C937ED23D7C99FCAFE05D1A91E234E516AD4A5D3CE27D715F8
            1FFF000509FF0093DDF8A3FF00630DD7FE875FBE15F853FB7E7C39F10EA7FB68
            7C4AB8B7D07599E09F5DB8923923B19592452D90CA4020823B8AF81F03AA4219
            9E2399DBF77FFB723F4BF1FE9CA596617955FF0078FF00F4967D6BFF0006F77F
            C807E2AFFD77D2FF00F41BBAF2CFF82EE7C274F077ED3FA278A2DAD7C983C5FA
            3AF9F28E93DD5B318DCFD442D6C2BD8BFE081BE14D53C31A27C4FF00ED2D3750
            D3FCFB8D37CB3730345E66D5BACEDDC0671B874F5AECFF00E0B8BF02AF3E26FE
            CEDA0F88B4AB0BCD4351F086AD874B78CBB25ADCA8490ED1927F7A96FD3A0DD5
            EAFF006BC309E25CE4E56854E58377D35A51B7FE4C91E152C9A78CF0A69C546F
            3A4E734ADAE95A777B7F2393FF00807C73FF000466F8ACFF000E7F6DFD1F4E69
            922B1F17D95CE913EF3F2EED9E7458FF0068C90AA0FF007CFAD7DC5FF05A3FD9
            FA6F8C3FB2736BDA7DB0B8D53C0776354F9519A46B365D972AB8E80031C8C4F4
            580D7E587C24D33C5FF097E2AF86FC516DE19D764B9F0E6A96FA9C6874F9B121
            865570A7E5E876E0D7F4036F35978AB418E4D897561A8C0182C919D92C6EB9C3
            2B0E854F208FAD2F14710F29E22C167D85B3D2CECF7E47AA6D7F34656F434F09
            70D1CE786B1FC3B8ABA57BA6FA73AD1AEFCB38737ABF43F9CAF0FEBD77E16D7E
            CB53B19A4B6BDD3AE23BAB7953EF4522306561EE18035FB95FB2F7FC1413E1DF
            ED23F0BEC3596F11E87A0EB6B081AA6937F7B1DB4F63328064C07605E2CF2B20
            C823AE18328F83FF006F1FF823C78A3E1A78A6FF00C45F0B74CB9F12784AE58C
            DFD936C4CBA869049E63543F34F1027E52BB9C0E181DBBDBE24D63C3D7FE1FD4
            65B3BFB2BCB1BB81CA490DC42D1488C3AA9560083EC457DC66F94649C7382A55
            F0F5ED286A9AB3946F6BC651F92FCD3B3D7E0325CEF3EF0FF1F56862685E33D1
            A95F9656BDA5097DFF0026D495D69F6CFF00C1663F6DFD13E3FF0089B45F02F8
            3B538356F0F786A67BED42F6DA4125B5EDE95288B19030EB121906F562AC6720
            7DDC9F9E3F614F8073FED25FB53F843C32B03CDA7B5E2DEEA8C14958ECE12249
            B24021772AF96A4F1B9D077ACCF819FB1FFC48FDA2F5582DBC25E12D5EFEDE59
            3CB6BF781A1B18481CF993B811AE00CE3764F4009E2BF5E3FE09EFFB01693FB1
            2780E632CD0EAFE33D6D10EADA8A29F2D02E48820C80C2252724900B9F988185
            55E0CF73DCAF83F21FEC9C054E6ADCAD455EF24E57BCE56DACDDD77D12D36F43
            87B20CDB8DF883FB5F30A76A0E49C9DAD1E58DAD085F7BA4969B6B26EEF5A5FF
            000582D4D34EFF00827CF8E518E1EF1F4F8231FDE3F6FB7623FEF9535F92DFB1
            3C3E7FED89F0A948C8FF0084BF4A6FCAF223FD2BF517FE0B6906A5A8FEC651D9
            69B65777F2DF7882D23912DE17959515269376D504E37228FF008157E73FEC15
            F097C432FED99F0CDEE742D66DE1B6F105ADCC92C96522222C4E2424923007C9
            5E5F8612A74383F1539492E6755EFF00DC8AFD0F5BC5AF6988E34C3429C5B718
            D28EDFDF72DFFEDE3EC6FF0082FF007C2DFB7F803C07E348922074CBF9F46B96
            03F79209D04B164FF754C12FE3257E61B5D48D6C90991CC51B33AA127682C141
            207A90A33FEE8AFDD9FF00828CFC12BAF8F7FB1BF8D342D36CE4BFD5E3B64D43
            4F86342F2C935BC8B36C8C0E4BBA23C600EBBF15F91FE03FF827BFC5FF0017F8
            E746D2AEBE1DF8CF4AB6D4EFA1B59AF6EF47B88A0B347755695D8A80AAA09624
            9E8B5DDE1371261170FF00B0C5D58C5D19496AD27CAFDEBFE2D7C8F3FC65E1AC
            57FACBEDF0B4E52F6F18BD15D732F72DE4FDD4FA6FEA7EA17FC13AFE070F87BF
            F04E2D1B4C7B748AFF00C57A4DD6AF75B4EEF38DDA31898FBF9061523FD9AFC4
            FAFE91746D22D7C3BA45AE9F670C76D67670A5BC10A0C2C71AA855503D000057
            F3BB75F09BC516F75247FF0008DEBE3631523FB3E6F5C7F76B83C20CE3EBB8BC
            CF1559D9D49C67ABFE67534F9688F4BC6AC916030594E0E8ABFB384E1A2FE554
            F5F9BBB3F753F608D6FF00B7FF0062DF85B719CECF0CD8DB7FDFA8562FFD92BF
            0CFE3BFF00C970F19FFD872F7FF4A1EBF69FFE097D1DEC1FB07FC3C8B50B79ED
            2EADED6E2278668DA3740B753AAE54F232A01AFC76F8E7F0BBC4D37C6CF18BA7
            87B5C747D72F59596C25208370F820EDACFC2DF67433ECD69B6ACA765F29CCD7
            C5A954C470E64D5795DDC137A6D7A70DCFBF3FE08BBFB42F80BE147ECA7ACE9B
            E28F1B784FC39A8CBE28B9B84B6D5357B7B499E26B5B45120491C3152CAC338C
            654FA57D81FF000DA9F077FE8AAFC38FFC292CFF00F8E57E0D7FC2ACF147FD0B
            7AEFFE0BE6FF00E268FF008559E28FFA16F5DFFC17CDFF00C4D7A99E78519766
            78FAB8FA98A71751DECB96C8F2787BC61CCF29CBA8E5D4B0919469AB26F9AEFF
            00AB9FD0D783BC6BA3FC43F0E5BEB1E1FD5B4ED6B49BBDDF67BDB0B94B8B79F6
            B146DB2212AD86565383C1522BF9CFD6BFE43177FF005DA4FE66BF6EFF00E093
            BA55D689FB017806D6F2DA7B3B9857500F14D198E44CEA172C32A70464107F1A
            FC65D77E14F8A175ABB07C39AFE44EF91FD9F37A9FF66BCCF0830F4B0198E6B8
            353BAA738C537D5465515CF4BC69C556CC72FC9F1F2859D4A73934AFA392A2ED
            FE57EC7EB1FF00C10E3FE4C847FD8C379FFA0C35F6357C83FF000453D0AF7C3B
            FB180B7D42CAEAC673AEDE388AE21689CA958806C30071C1E7DABEBEAFC5F8EA
            49F10E31ADBDA4BF33F79F0EE2D70D6093567ECE27927C70FD90FC3BF1C3557D
            4EE6E2FF004FD5CC62217303064703EEEE8DB8381FDD2B5F3AFC44FF00827FF8
            CFC27E64DA43D9F88ED5724081FC9B8C0EE51CE3F056635F72D159657C5D9960
            62A9D39F3416CA4AEBE5B35F7D8D338E07CA73194AAD5872CDEF28BB3F9AD53F
            BAE7E59F883C31A9784F506B4D52C2F34EBA4EB15CC0D13FD70C01AA925C492A
            A0777711AEC40C49D8B927033D0649AFD43F12F8534CF17E9E6D356D3ECB51B5
            6E4C5730ACAB9F5C1CE0FBD78BFC41FF00827EF837C55BE5D1E5BDF0E5CB7204
            47CFB7CFA94639FC980AFBBCBBC45C254B47194DC1F75EF2FF0035F733F34CD3
            C2BC6D2BCB0151545D9FBAFF0054FEF47E6DFED5BFF245751FFAED0FFE8C5AF9
            2EBF4DBF6ADFF826A7C4CD73C0573A4F86ED34DF113DD4D16C786F23B628A1C1
            2CE262A0600CFCA5AB27E05FFC102AE2E0C575F11FC671C0B9CBE9FE1F8F7BB0
            C03CDC4CA0290782044C3D1ABF56CA78FB21C0E5EEAD7C4C756EC96B2D97D95A
            AF9D91F90E69E1CF11E3B31F63430B2D12BB7A47AFDA7A3F936FC8FCE29647B8
            9773B1663D493926BDA3E057FC13E3E2F7ED0CB04FE1FF00066A7169738574D4
            F52516366C8C76EF47976F980753E5873ED5FB01F02FF606F849FB3AF9137873
            C19A5FF69DB9575D4AF97ED97AAEA31BD6497718C9EFE5ED1ED5ED35F1B9D78E
            5BC329C3FF00DBD53FF918BFFDBBD51FA0643F47F7A4F38C4FFDBB4D7FEDF25F
            7FB9F33F38BE06FF00C10334EB1F2AEBE23F8CA7BE93AB69FA047E544083C66E
            2552CC08EA04487FDAAFD03F04F83EC3E1F783749D074B85ADF4BD0ECA1D3ECE
            22E5CC70C48A91A96624B61540C9393DEB6A8AFC6F3FE2ACD33A9A966355C92D
            96892BF64ACBE6EEFCCFDC386F83728C8A0E396D2E572DDB6DC9FAB7F92B2F20
            A28A2BE78FA80A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
            A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD9}
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
        object DBText1: TfrxMemoView
          Left = 49.001606450000000000
          Top = 61.001614200000000000
          Width = 243.998897740000000000
          Height = 17.378278940000000000
          DataField = 'CGC'
          DataSet = dbColigada
          DataSetName = 'dbColigada'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbColigada."CGC"]')
          ParentFont = False
        end
        object Label30: TfrxMemoView
          Left = 435.001225820000000000
          Top = 22.998440050000000000
          Width = 299.886807850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[dbColigada."RUA"], [dbColigada."NUMERO"] - [dbColigada."BAIRRO"' +
              ']')
          ParentFont = False
        end
        object DBText26: TfrxMemoView
          Left = 6.001893640000000000
          Top = 42.001916890000000000
          Width = 342.999906560000000000
          Height = 17.378278940000000000
          DataField = 'NOME'
          DataSet = dbColigada
          DataSetName = 'dbColigada'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbColigada."NOME"]')
          ParentFont = False
        end
        object SystemVariable3: TfrxMemoView
          Left = 661.002001700000000000
          Top = 3.000946820000000000
          Width = 73.920047740000000000
          Height = 13.220795940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Now]')
          ParentFont = False
        end
        object SystemVariable4: TfrxMemoView
          Left = 690.323595440000000000
          Top = 14.999379120000000000
          Width = 45.078454310000000000
          Height = 13.220795940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Page#] de [TotalPages#]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 78.992125980000000000
        Top = 279.685220000000000000
        Width = 745.701269000000000000
        DataSet = dbRelItens
        DataSetName = 'dbRelItens'
        RowCount = 0
        Stretched = True
        object DBText2: TfrxMemoView
          Left = 1.001575450000000000
          Top = 3.000946820000000000
          Width = 127.778350240000000000
          Height = 18.980799660000000000
          DataField = 'CODIGOPRD'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."CODIGOPRD"]')
          ParentFont = False
        end
        object DBText3: TfrxMemoView
          Left = 128.001342510000000000
          Top = 3.000946820000000000
          Width = 505.780484130000000000
          Height = 16.100797800000000000
          DataField = 'NOMEFANTASIA'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelItens."NOMEFANTASIA"]')
          ParentFont = False
        end
        object DBText4: TfrxMemoView
          Left = 638.003561650000000000
          Top = 2.963151520000000000
          Width = 54.999720560000000000
          Height = 18.980799660000000000
          DataField = 'QUANTIDADE'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."QUANTIDADE"]')
          ParentFont = False
        end
        object DBText6: TfrxMemoView
          Left = 692.001706760000000000
          Top = 2.963151520000000000
          Width = 54.999720560000000000
          Height = 18.980799660000000000
          DataField = 'CODUND'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."CODUND"]')
          ParentFont = False
        end
        object DBMemo2: TfrxMemoView
          Left = 128.001342510000000000
          Top = 22.000644130000000000
          Width = 616.781500700000000000
          Height = 51.998773740000000000
          StretchMode = smActualHeight
          DataField = 'HISTORICO'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            '[dbRelItens."HISTORICO"]')
          ParentFont = False
          WordWrap = False
        end
      end
      object Line4: TfrxLineView
        Top = 1112.686072940000000000
        Width = 747.001427320000000000
        Color = clBlack
        Frame.Typ = [ftTop]
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 275.905690000000000000
        Top = 381.732530000000000000
        Width = 745.701269000000000000
        object dbRelMovOBS: TfrxMemoView
          Left = 3.779530000000000000
          Top = 28.897650000000000000
          Width = 737.008350000000000000
          Height = 105.826840000000000000
          StretchMode = smActualHeight
          DataField = 'OBS'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Memo.UTF8W = (
            '[dbRelMov."OBS"]')
        end
        object dbRelMovHISTORICO: TfrxMemoView
          Left = 3.779530000000000000
          Top = 161.181200000000000000
          Width = 737.008350000000000000
          Height = 105.826840000000000000
          DataField = 'HISTORICO'
          DataSet = dbRelMov
          DataSetName = 'dbRelMov'
          Memo.UTF8W = (
            '[dbRelMov."HISTORICO"]')
        end
        object Memo1: TfrxMemoView
          Left = 3.779530000000000000
          Top = 10.000000000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Obs:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 3.779530000000000000
          Top = 142.283550000000000000
          Width = 94.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Hist'#243'rico:')
          ParentFont = False
        end
      end
    end
  end
  object qRelMov: TSQLQuery
    SchemaName = 'dbo'
    AfterScroll = qRelMovAfterScroll
    MaxBlobSize = 1
    Params = <>
    SQL.Strings = (
      
        'SELECT A.DATAEMISSAO, A.DATAENTREGA, A.PRAZOENTREGA, A.CODCFO, B' +
        '.NOME CLIENTE, B.RUA, B.NUMERO, B.CIDADE, B.CODETD, B.CGCCFO, B.' +
        'INSCRESTADUAL,'
      
        'A.CONTATOORCAMENTO CONTATO, B.TELEFONE, A.CODCPG, C.NOME PAGAMEN' +
        'TO, A.CODTRA, D.NOME TRANSPORTADORA, A.VALORBRUTO, A.VALORLIQUID' +
        'O, A.VALORST, A.VALORIPI, A.HISTORICO,'
      
        'CASE WHEN TIPOFRETE = 0 THEN '#39'TERCEIROS'#39' WHEN TIPOFRETE = 1 THEN' +
        ' '#39'CIF'#39' WHEN TIPOFRETE = 2 THEN '#39'FOB'#39' ELSE '#39'CIF AT'#201' SP'#39' END FRETE' +
        ','
      'A.IDMOV, A.NUMPEDIDO, A.IDREVISAOORCAMENTO, E.DESCRICAO REVISAO,'
      'A.OBS, B.EMAIL, F.NOME USUARIO, F.EMAIL EMAILUSUARIO,A.NUMEROMOV'
      'FROM CRMMOVIMENTO A'
      
        'LEFT JOIN FCFO B ON ( B.CODCOLIGADA = A.CODCOLCFO AND B.CODCFO =' +
        ' A.CODCFO )'
      
        'LEFT JOIN TCPG C ON ( C.CODCOLIGADA = A.CODCOLIGADA AND C.CODCPG' +
        ' = A.CODCPG )'
      
        'LEFT JOIN TTRA D ON ( D.CODCOLIGADA = A.CODCOLIGADA AND D.CODTRA' +
        ' = A.CODTRA )'
      
        'LEFT JOIN CRMREVISAOORCAMENTO E ON ( E.CODCOLIGADA = A.CODCOLIGA' +
        'DA AND E.IDREVISAOORCAMENTO = A.IDREVISAOORCAMENTO )'
      'LEFT JOIN CRMUSUARIO F ON F.CODUSUARIO = A.USUARIOCRIACAO'
      '')
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 576
    object qRelMovDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object qRelMovDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object qRelMovPRAZOENTREGA: TStringField
      FieldName = 'PRAZOENTREGA'
      Size = 30
    end
    object qRelMovCODCFO: TStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object qRelMovCLIENTE: TStringField
      FieldName = 'CLIENTE'
      Size = 60
    end
    object qRelMovRUA: TStringField
      FieldName = 'RUA'
      Size = 100
    end
    object qRelMovNUMERO: TStringField
      FieldName = 'NUMERO'
      Size = 8
    end
    object qRelMovCIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 32
    end
    object qRelMovCODETD: TStringField
      FieldName = 'CODETD'
      Size = 2
    end
    object qRelMovCGCCFO: TStringField
      FieldName = 'CGCCFO'
    end
    object qRelMovINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
    end
    object qRelMovCONTATO: TStringField
      FieldName = 'CONTATO'
      Size = 40
    end
    object qRelMovTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Size = 15
    end
    object qRelMovCODCPG: TStringField
      FieldName = 'CODCPG'
      Size = 5
    end
    object qRelMovPAGAMENTO: TStringField
      FieldName = 'PAGAMENTO'
      Size = 100
    end
    object qRelMovCODTRA: TStringField
      FieldName = 'CODTRA'
      Size = 5
    end
    object qRelMovTRANSPORTADORA: TStringField
      FieldName = 'TRANSPORTADORA'
      Size = 40
    end
    object qRelMovVALORBRUTO: TFMTBCDField
      FieldName = 'VALORBRUTO'
      Precision = 15
      Size = 4
    end
    object qRelMovVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 15
      Size = 4
    end
    object qRelMovVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object qRelMovVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object qRelMovHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object qRelMovFRETE: TStringField
      FieldName = 'FRETE'
      Required = True
      Size = 9
    end
    object qRelMovIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object qRelMovNUMPEDIDO: TStringField
      FieldName = 'NUMPEDIDO'
      Size = 30
    end
    object qRelMovIDREVISAOORCAMENTO: TIntegerField
      FieldName = 'IDREVISAOORCAMENTO'
    end
    object qRelMovREVISAO: TStringField
      FieldName = 'REVISAO'
      Size = 200
    end
    object qRelMovOBS: TMemoField
      FieldName = 'OBS'
      BlobType = ftMemo
      Size = 1
    end
    object qRelMovEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 60
    end
    object qRelMovUSUARIO: TStringField
      FieldName = 'USUARIO'
      Size = 50
    end
    object qRelMovEMAILUSUARIO: TStringField
      FieldName = 'EMAILUSUARIO'
      Size = 255
    end
    object qRelMovNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
  end
  object dsRelMov: TDataSource
    DataSet = qRelMov
    Left = 104
    Top = 576
  end
  object qRelItens: TSQLQuery
    SchemaName = 'dbo'
    AfterScroll = qRelItensAfterScroll
    MaxBlobSize = 1
    Params = <>
    SQL.Strings = (
      
        'SELECT A.NSEQITEM, A.IDPRD, A.CODUND, B.CODIGOPRD, CASE WHEN A.M' +
        'EDIDAS IS NULL OR A.MEDIDAS = '#39#39' THEN B.NOMEFANTASIA ELSE A.MEDI' +
        'DAS END NOMEFANTASIA, B.NUMNOFABRIC, B.DESCRICAO,'
      
        '       A.QUANTIDADE, A.VALORUNITARIO, A.VALORTOTAL, A.ALIQUOTAIC' +
        'MS, A.ALIQUOTAIPI, B.NUMEROCCF NCM,  A.VALORICMS, A.VALORIPI, A.' +
        'VALORST,'
      '       A.HISTORICO'
      'FROM CRMITEMMOVIMENTO A '
      
        'LEFT JOIN TPRD B ON ( B.CODCOLIGADA = A.CODCOLIGADA AND B.IDPRD ' +
        '= A.IDPRD ) '
      
        'INNER JOIN CRMMOVIMENTO C ON (C.CODCOLIGADA = A.CODCOLIGADA AND ' +
        'C.IDMOV = A.IDMOV )')
    SQLConnection = dmPrincipal.Conn
    Left = 381
    Top = 521
    object qRelItensNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      Required = True
    end
    object qRelItensIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qRelItensCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object qRelItensCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object qRelItensNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 255
    end
    object qRelItensNUMNOFABRIC: TStringField
      FieldName = 'NUMNOFABRIC'
      Size = 100
    end
    object qRelItensDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object qRelItensQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object qRelItensVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      Precision = 15
      Size = 4
    end
    object qRelItensVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Precision = 15
      Size = 4
    end
    object qRelItensALIQUOTAICMS: TFMTBCDField
      FieldName = 'ALIQUOTAICMS'
      Precision = 15
      Size = 4
    end
    object qRelItensALIQUOTAIPI: TFMTBCDField
      FieldName = 'ALIQUOTAIPI'
      Precision = 15
      Size = 4
    end
    object qRelItensNCM: TStringField
      FieldName = 'NCM'
      Size = 14
    end
    object qRelItensVALORICMS: TFMTBCDField
      FieldName = 'VALORICMS'
      Precision = 15
      Size = 4
    end
    object qRelItensVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object qRelItensVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object qRelItensHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dsRelItens: TDataSource
    DataSet = qRelItens
    Left = 441
    Top = 521
  end
  object dbRelItens: TfrxDBDataset
    UserName = 'dbRelItens'
    CloseDataSource = False
    FieldAliases.Strings = (
      'NSEQITEM=NSEQITEM'
      'IDPRD=IDPRD'
      'CODUND=CODUND'
      'CODIGOPRD=CODIGOPRD'
      'NOMEFANTASIA=NOMEFANTASIA'
      'NUMNOFABRIC=NUMNOFABRIC'
      'DESCRICAO=DESCRICAO'
      'QUANTIDADE=QUANTIDADE'
      'VALORUNITARIO=VALORUNITARIO'
      'VALORTOTAL=VALORTOTAL'
      'ALIQUOTAICMS=ALIQUOTAICMS'
      'ALIQUOTAIPI=ALIQUOTAIPI'
      'NCM=NCM'
      'VALORICMS=VALORICMS'
      'VALORIPI=VALORIPI'
      'VALORST=VALORST'
      'HISTORICO=HISTORICO')
    DataSource = dsRelItens
    BCDToCurrency = False
    Left = 322
    Top = 521
  end
  object sqlColigada: TSQLQuery
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <>
    SQL.Strings = (
      
        'SELECT CODCOLIGADA, NOMEFANTASIA, CGC, NOME, INSCRICAOESTADUAL, ' +
        'TELEFONE, FAX, EMAIL, RUA, NUMERO, COMPLEMENTO, BAIRRO, CIDADE, ' +
        'ESTADO, PAIS, CEP, ATIVO'
      'FROM GCOLIGADA'
      'WHERE CODCOLIGADA = 1')
    SQLConnection = dmPrincipal.Conn
    Left = 258
    Top = 576
    object sqlColigadaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlColigadaNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 60
    end
    object sqlColigadaCGC: TStringField
      FieldName = 'CGC'
    end
    object sqlColigadaNOME: TStringField
      FieldName = 'NOME'
      Size = 60
    end
    object sqlColigadaINSCRICAOESTADUAL: TStringField
      FieldName = 'INSCRICAOESTADUAL'
    end
    object sqlColigadaTELEFONE: TStringField
      FieldName = 'TELEFONE'
      Size = 15
    end
    object sqlColigadaFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object sqlColigadaEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 60
    end
    object sqlColigadaRUA: TStringField
      FieldName = 'RUA'
      Size = 100
    end
    object sqlColigadaNUMERO: TStringField
      FieldName = 'NUMERO'
      Size = 8
    end
    object sqlColigadaCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Size = 60
    end
    object sqlColigadaBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Size = 80
    end
    object sqlColigadaCIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 32
    end
    object sqlColigadaESTADO: TStringField
      FieldName = 'ESTADO'
      Size = 2
    end
    object sqlColigadaPAIS: TStringField
      FieldName = 'PAIS'
    end
    object sqlColigadaCEP: TStringField
      FieldName = 'CEP'
      Size = 9
    end
    object sqlColigadaATIVO: TStringField
      FieldName = 'ATIVO'
      Size = 1
    end
  end
  object dtsColigada: TDataSource
    DataSet = sqlColigada
    Left = 320
    Top = 576
  end
  object dbColigada: TfrxDBDataset
    UserName = 'dbColigada'
    CloseDataSource = False
    FieldAliases.Strings = (
      'CODCOLIGADA=CODCOLIGADA'
      'NOMEFANTASIA=NOMEFANTASIA'
      'CGC=CGC'
      'NOME=NOME'
      'INSCRICAOESTADUAL=INSCRICAOESTADUAL'
      'TELEFONE=TELEFONE'
      'FAX=FAX'
      'EMAIL=EMAIL'
      'RUA=RUA'
      'NUMERO=NUMERO'
      'COMPLEMENTO=COMPLEMENTO'
      'BAIRRO=BAIRRO'
      'CIDADE=CIDADE'
      'ESTADO=ESTADO'
      'PAIS=PAIS'
      'CEP=CEP'
      'ATIVO=ATIVO')
    DataSource = dtsColigada
    BCDToCurrency = False
    Left = 384
    Top = 576
  end
  object frxPedidoCompleto: TfrxReport
    Version = '5.5'
    DataSetName = 'dbRelMov'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 42250.424007476900000000
    ReportOptions.Name = 'Report'
    ReportOptions.LastChange = 42360.361877962960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <valores> = '#39'S'#39' then'
      '  begin'
      '    Memo65.Visible := true;                                    '
      '    Memo66.Visible := true;    '
      '    dbRelPadraovalor.Visible := true;    '
      '    Memo51.Visible := true;    '
      '    Memo69.Visible := true;    '
      '    Memo54.Visible := true;    '
      '    Memo70.Visible := true;    '
      '    Memo55.Visible := true;    '
      '    Memo73.Visible := true;    '
      '    Memo58.Visible := true;    '
      '    Memo74.Visible := true;    '
      '    Memo59.Visible := true;'
      '    Footer1.Visible := true;'
      '    Footer2.Visible := true;'
      
        '    Footer3.Visible := true;                                    ' +
        '                        '
      '  end'
      '  else'
      '  begin'
      '    Memo65.Visible := false;                                    '
      '    Memo66.Visible := false;    '
      '    dbRelPadraovalor.Visible := false;    '
      '    Memo51.Visible := false;    '
      '    Memo69.Visible := false;    '
      '    Memo54.Visible := false;    '
      '    Memo70.Visible := false;    '
      '    Memo55.Visible := false;    '
      '    Memo73.Visible := false;    '
      '    Memo58.Visible := false;    '
      '    Memo74.Visible := false;    '
      '    Memo59.Visible := false;'
      '    Footer1.Visible := false;'
      '    Footer2.Visible := false;'
      '    Footer3.Visible := false;        '
      '  end;'
      'end;'
      ''
      'procedure DetailData4OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <dbRelObsItem."OBSDIGITADA"> = '#39#39' then'
      '    DetailData4.Visible := false'
      '  else'
      
        '    DetailData4.Visible := true;                                ' +
        '                     '
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxPedidoCompletoAcessoriosOnReportPrint'
    Left = 40
    Top = 640
    Datasets = <
      item
        DataSet = dbColigada
        DataSetName = 'dbColigada'
      end
      item
        DataSet = dbRelBarramento
        DataSetName = 'dbRelBarramento'
      end
      item
        DataSet = dbRelExtra
        DataSetName = 'dbRelExtra'
      end
      item
        DataSet = dbRelItens
        DataSetName = 'dbRelItens'
      end
      item
        DataSet = dbRelMov
        DataSetName = 'dbRelMov'
      end
      item
        DataSet = dbRelObsItem
        DataSetName = 'dbRelObsItem'
      end
      item
        DataSet = dbRelPadrao
        DataSetName = 'dbRelPadrao'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'valores'
        Value = ''
      end>
    Style = <>
    object DataPage1: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 6.350000000000000000
      RightMargin = 6.350000000000000000
      TopMargin = 6.350000000000000000
      BottomMargin = 6.350000000000000000
      object Header1: TfrxHeader
        FillType = ftBrush
        Height = 354.164638180000000000
        Top = 18.897650000000000000
        Width = 745.701269000000000000
        ReprintOnNewPage = True
        object Label4: TfrxMemoView
          Left = 557.899853640000000000
          Top = 180.590662000000000000
          Width = 67.026185020000000000
          Height = 20.738281110000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o:')
          ParentFont = False
        end
        object DBText10: TfrxMemoView
          Left = 621.203519800000000000
          Top = 179.590662000000000000
          Width = 112.781175200000000000
          Height = 20.738281110000000000
          DataField = 'DATAEMISSAO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."DATAEMISSAO"]')
          ParentFont = False
        end
        object Label12: TfrxMemoView
          Left = 6.001893640000000000
          Top = 236.589443490000000000
          Width = 72.291070310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Endere'#231'o:')
          ParentFont = False
        end
        object DBText11: TfrxMemoView
          Left = 527.190613510000000000
          Top = 258.266623490000000000
          Width = 214.620611050000000000
          Height = 20.779855940000000000
          DataField = 'USUARIO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."USUARIO"]')
          ParentFont = False
        end
        object DBText12: TfrxMemoView
          Left = 619.710923640000000000
          Top = 203.589730680000000000
          Width = 120.544329820000000000
          Height = 20.738281110000000000
          DataField = 'REVISAO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."REVISAO"]')
          ParentFont = False
        end
        object DBText13: TfrxMemoView
          Left = 7.070553810000000000
          Top = 181.660897620000000000
          Width = 474.039991190000000000
          Height = 20.738281110000000000
          DataField = 'CLIENTE'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[dbRelMov."CLIENTE"]')
          ParentFont = False
        end
        object Shape3: TfrxShapeView
          Left = 0.835594320000000000
          Top = 321.826979500000000000
          Width = 746.551663250000000000
          Height = 32.337658680000000000
          Fill.BackColor = clBtnFace
        end
        object Label401: TfrxMemoView
          Left = 29.858267720000000000
          Top = 324.827926320000000000
          Width = 41.778924620000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Label5: TfrxMemoView
          Left = 74.896105550000000000
          Top = 324.827926320000000000
          Width = 67.457051440000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Label6: TfrxMemoView
          Left = 143.001024320000000000
          Top = 324.827926320000000000
          Width = 243.874173250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Label8: TfrxMemoView
          Left = 1.451339520000000000
          Top = 324.827926320000000000
          Width = 28.618601160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Item')
          ParentFont = False
        end
        object Label31: TfrxMemoView
          Left = 6.047244090000000000
          Top = 134.883858890000000000
          Width = 148.395686390000000000
          Height = 21.698281730000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Proposta de Venda.:')
          ParentFont = False
        end
        object DBText8: TfrxMemoView
          Left = 152.859947700000000000
          Top = 134.883858890000000000
          Width = 86.116591050000000000
          Height = 21.781431390000000000
          DataField = 'IDMOV'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[dbRelMov."IDMOV"]')
          ParentFont = False
        end
        object Shape8: TfrxShapeView
          Width = 747.001427320000000000
          Height = 127.574255620000000000
        end
        object Label28: TfrxMemoView
          Left = 4.134805820000000000
          Top = 45.781446890000000000
          Width = 401.934117850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[dbColigada."CIDADE"] | [dbColigada."ESTADO"] | [dbColigada."CEP' +
              '"]')
          ParentFont = False
        end
        object Label29: TfrxMemoView
          Left = 5.914335820000000000
          Top = 83.678794200000000000
          Width = 371.697877850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Tel: [dbColigada."TELEFONE"] | Email: eletromei@eletromei.com.br')
          ParentFont = False
        end
        object Image2: TfrxPictureView
          Left = 545.765963640000000000
          Top = 4.157480310000001000
          Width = 196.535433070000000000
          Height = 70.677165350000000000
          Picture.Data = {
            0A544A504547496D616765B7890000FFD8FFE000104A46494600010201004800
            480000FFEE000E41646F626500640000000001FFE10FCC4578696600004D4D00
            2A000000080007011200030000000100010000011A0005000000010000006201
            1B0005000000010000006A012800030000000100020000013100020000001C00
            00007201320002000000140000008E8769000400000001000000A2000000C200
            48000000010000004800000001000041646F62652050686F746F73686F702043
            53342057696E646F777300323031303A30343A32392031333A32303A30310000
            02A00200040000000100000189A0030004000000010000008D00000000000000
            06010300030000000100060000011A00050000000100000110011B0005000000
            0100000118012800030000000100020000020100040000000100000120020200
            040000000100000EA30000000000000048000000010000004800000001FFD8FF
            E000104A46494600010200004800480000FFED000C41646F62655F434D0001FF
            EE000E41646F626500648000000001FFDB0084000C08080809080C09090C110B
            0A0B11150F0C0C0F1518131315131318110C0C0C0C0C0C110C0C0C0C0C0C0C0C
            0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C010D0B0B0D0E0D100E0E1014
            0E0E0E14140E0E0E0E14110C0C0C0C0C11110C0C0C0C0C0C110C0C0C0C0C0C0C
            0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0CFFC0001108003900A00301
            2200021101031101FFDD0004000AFFC4013F0000010501010101010100000000
            000000030001020405060708090A0B0100010501010101010100000000000000
            010002030405060708090A0B1000010401030204020507060805030C33010002
            110304211231054151611322718132061491A1B14223241552C16233347282D1
            4307259253F0E1F163733516A2B283264493546445C2A3743617D255E265F2B3
            84C3D375E3F3462794A485B495C4D4E4F4A5B5C5D5E5F55666768696A6B6C6D6
            E6F637475767778797A7B7C7D7E7F71100020201020404030405060707060535
            0100021103213112044151617122130532819114A1B14223C152D1F0332462E1
            728292435315637334F1250616A2B283072635C2D2449354A317644555367465
            E2F2B384C3D375E3F34694A485B495C4D4E4F4A5B5C5D5E5F55666768696A6B6
            C6D6E6F62737475767778797A7B7C7FFDA000C03010002110311003F00F49CCE
            A069A2CB7169767D9592D7554399B811FBFBDECFFA1BECFF00835CB66FD61FAC
            B77B9C29E874192D764902D76DE436AB5AFBEDFF00ACE12D9C8E895645F6E4E0
            E56DBF7B8BC4CED793EE6EFAB6D952CFCFBB37183B1BA9D54E7359597B5B7343
            F4877B996ED6BDBF47F3DBBD5FE5E3881D231C92EA27F3C7FBB197EAA4E7F319
            32D7A8CB1C7A4B19BC72FEF4A3FAC8AD87F5CEE2598B5516F58B9A7F4975151A
            7DBA7B9B4975CE77F5ACFB231749567E3B9F5536914655C0B9B8B6399EAC0F71
            F656FB3F347E6B970FD3AEFAC9D783F1FA7D956062D305F5D1FA0ADBBA63F9A0
            FC87EFDBFBDB16D744FAB3D3FA4752AADBB3BD6EA2E0EF4EA96B24169F51DE91
            365D67B7F3F7A3CCE0C31B048864009E085E491FEFFC98F1FF00888E5B3E6951
            00CF19223C73AC711DF83E6C993FC67A6739AD12E200F13A28FAB571BDBAF985
            CFFD7C00F431227F4F5F3FDA589D13A37D58B59837DD9E599EE756EFB38757FC
            E077B2AD86BDFEE70FDE50E3E5632C3EECA721A98D461EE6CCD939A94737B423
            13A09714A7C1F33DE6F66EDBB86EF09D53920092600E495C366B5BFF008E1566
            04FA956BFF00595D3FD6600F40CF0751E8B9367CBF0CB08E2BF7A3196DF2F1AE
            C7CCF18CC786BD994A3BFCDC0E87AD57EFB7EF091B6B060BDA0F8485E6FD1FA4
            FD5ACBC275BD5337EC97EF734561D5B7D80376BF6D95BDDDDCB67EB4FD58C1AF
            0F27ABB6CB1D6B2BA9AC61D9B086FA58CD9F66FF00A1FCA52CB93C51CA319C92
            0647841F6F4E2F4D57A98A3CE649623946389111C447B9AF075BF4BD78B6A260
            3DA49E0484CEBE86BB6BAC6B5C7B17005719F547EAD6165538FD5DD658DBE9B9
            C431BB761F4CC37966FF00FA6B2FA3F4AE9BD47AAE757D42CF429A85967A81CD
            641166DF73AC6B9BF9C8FDCF171641EE93ECFCF50FD2BE1FDE41E77208E33ED0
            1EF7C9EBE9E3E97D2D0EDBE8A63D6B195EE30DDEE0D93E5B970FF547A9E46161
            F547EE36E1E1D5EAD60C86FA9EFD8D67FA3F5E3E828742FABE7EB2372BA8F53C
            8B0D85E6B6B9B125E007B8BB7B5CDF459BD8DAEA62079210964393270E3C6623
            8846E5233FEAA473A671C631E3BC99048F093518886FEA7BF5116564ED0E04F8
            022745C77D4BCCCAC5EA393D0B21FBEBA7D4F4C4C86BEB7FA76B6A9FF076EEF5
            362E7FA3641C6EB58BD4480D63B24B1EFEC3D5F6DBFF0081DDB911F0F265963C
            7FCDC44A040FE738F8B87FBBF2A0FC422238A5C07F5923098BFE6F83878BFE93
            EA2E7B1BF49C1B3E261273D8D8DCE0278930BCEBEBA58733AD6490D0EAB0995D
            05DE6EDD67FD5BDCDFFADAB5F5BA1FD13A1BE0389A644F9D55251E42FD9B9D7B
            DBE9F27A3DC1D552E7EBDEA85FB3E3F3FABDB7BB16564C07B493C004241EC2ED
            A1C0B8769D5723D07A3FD58ABA8626462679B735A0B9B46FACCB8D6EF51BB5B5
            B5FEC6B9FF009CAB7406B7FE7CE71813BF275FEDB530F291FD654E5FAB87B9EA
            8705F87FE84BC7372FD5DC63FAD9F07A67C7C2FF00FFD0EE723A1D77DF6E4E0E
            56DBB7B8BC4CC3C9F737D4AB6D957FD3591D5ABCEADCFAF39DBED6D2E0D74832
            C87EDF7437F3B7FD3F7AD9CBFABC5D7BF2B12F75573DC5E7769AB8EEF6D95EC7
            B3FF0004595D530FAB0AEC7E5B1F76CA9CC16B7DE3680E3AEC1BFF003BFC2316
            8E098263FAC8CB4DA4387247C227F49CAE67191197EAA50B37703C78A5FD6947
            F45C2FABD85D7739B7D1D2AFFB3D6761C9B37FA7AC3BD21BEB6BAFFF0049FCDF
            FD7174BD13EACE0748EA555D7E77ADD45C1DE9D5ED6482D3EA3BD371B2EB76FE
            FEF583D1BA27D6B754F66187E0537C1B2CB1DE893B01D9F441CBFCFF00CD6AE8
            FA17D4FABA5E5B73EEC975F94D062006B3DC36BF76EF52CB3FADBD4DCE658FEB
            00CD18890AE0C71E29E43C3FE5727E8ACE4B0CAB1938644C4D99E4970C318E2F
            F258FF0097AD6FAF7FF218FF008FAFFEFCB27A23BEA6558F877653837A95658F
            719BB4B43A5BED67E87E97F617639DD3F0FA851F67CCA85D56E0EDA491A8FA27
            DA5AA80FAA7F578104613641047B9FC8D7F7D55C3CCE38E0F6A472C4F1195E22
            2377FA25B79B96CB2CFEEC06290E111ACA252AAFD28BCCF55C8A717EBD7DA721
            DB29A9F539EF82607A43B377396E755EB7D2FA9F43EA4CC1BFD67554173C6D73
            601D1BFCE359E0AFE5FD5DE8D9B90EC9CAC56DB73E373C9702768DADFA2E1F9A
            953F577A2D15DF5538AD633259E9DCD05DEE68FCDFA5E694B98C121889193DCC
            318474E1E0F47CC8872DCC42598038FDBCD29CBF4B8FD7F2BC67426FD52382EF
            DB46327D4746B70FD1C376FF0031ECFDF5D47D68B2ABBEAAE45B41DD5595D4EA
            DDAEAD2FADCC3EEF77D146FF009A5F577FEE137FCE7FFE4D5EB7A7615D83FB3E
            CA83B1035B5FA52636B236366777B76259B99C73CB0C80E53C331331991C318F
            FAB8AB0F2B961872622310E281809404B8A5223FCA1723EA3FFC82CFF8DB3FEA
            972DD1FA351D63AA67E35AE731CC6DB652E6C68FF536B7703F499EE5E8385818
            98140C7C3AC554825C18093AB8CBBE91720E1745E978391664E2502ABAD043DE
            0B89209F51DF49C7F3D28F38232E6271E212CA6F19FDDD7F4953E48CE3CBC25C
            2462D327F5BFBAF25F565F7751E83D4FA2C37D46D7BF1C40692E7EEF6BDDEDDD
            B6EAD9EFB3FD2227D4EEBFD3BA761646267D9F677B6D36B77071996B58FAE1AD
            77E92B7D7F417558BD17A661E559998B436AC8B770B1ED2750F77A8FF6EED9F4
            C2166FD5CE899D71BF27118FB4FD27B4B985DFD7F49CCDFF00DB4E9F35826724
            65198C794C67E9E1E38E41F37F8CB61CA6780C728CA072E212C7EAE2E09633F2
            FF008AF2FF005503F2FADF50EB458594305CF93D9F6BBD46D7FCA7329DDBD65E
            3621BBEA8E4DE39C7CCADE4F7835B693FF004AF5E8F5E0E2558A70EAA5B5E316
            961A9836B61DF4FE8FEF2063F45E958D87660D38CC6E2DC66DA8CB83890D6EBB
            CBBF358D4473F1E2948448F563E11FEAF17FDD491F70970C63C40FA72711FF00
            5B9BC3F75E16DA2CBFEAE67756B4459999EC711DA1BBC7B7FEBB916B158FACAF
            DFF577A0B9BCFA31F36D75B7F82ED2CE8FD32CC11D3DD8EDFB1B4EE6D225AD04
            3BD4FCCDBF9FEE42BBEAFF0047BF1A8C5B719AEA316450C25DED9FA5F9DB911C
            F63E38C8C65E8C929002BF9B30F6E1141E432704A2251F5E38C4937FCE467EE4
            8FF75C4E8AEFA97565E2BF11C075030D66B79F7BDBB1FA3FF45F9CF54FA0FF00
            E2E33BFAF93FF56D5D251F567A163DF5E45388D65B5383AB7073B423BEAE47A3
            A374CC7CD7E7D340665585C5F682E925E7759A176DF7261E6B17EB28E59FB90E
            0BCA632A3FF78BE3CAE5FD558C50F6E7C75884A3C43FEFDFFFD1F55492492529
            2492494A4924925292492494A4924925292492494A4924925292492494A49249
            25292492494FFFD2F55492492538FD647571958CFC20F340DA1C6B23D8F36D21
            D6E4D4E2D75F8FF65F5DBE9D7BFF00F3D5F453C7ABEB437ECA5EC796D7635D7B
            5F6B3739ADAB1F0EC1ED2E6BFD4B5F9B9CCF757FCDD5FE17F40BA4495AC77C03
            F9AD8FCD7C54D5C95C67F9CDC7CB5C36F3071FEB3DB5D3FCFD56368A993EA55A
            64B596B1D917ECB1FEAE37ADE9D9733F4BEA33FED329598DF599D638CDA37DD6
            5D4165ACDB5EF0D6E2D594DF66FA317D3DD7D55FDA77FAFF00A3F59FF43A5493
            FD57FE47F159E9AFF2DBEBB3858C7AE6361B18E63DF956E559B8BE1FFA3DB65B
            53B77AF632BA3732AAFF00C07FC1E37ABFA4479EBD6557B5E0544D368A8B76EE
            F5886FA5B0976DF45AEF53D1758D63ECFF000FE97F85D649472DCDFB576C91D8
            57BBC34E46EEBCD0F635836561C2B32D739C4115D5B5D659EE67A7FA77BAEFD3
            596FAB5FE8FF004687D4A9EB1978F8D7630B69C9632F6DD5B2CF4DBEA7A56369
            76D2FDB633EDACABD1FF0083FE73F46B6D24A37C42BDBE2D7BFEEEBC4A35C26F
            DCE1D3B7EF69C2F395E2F5FDBB47AEDB7F57F46C7DAD35B1AC7D6ECBAF269FB4
            5D65975CF6DAE7BFD5CAFD53F454DD559FA343AEAFAD4D3559632D7160A5D6B1
            B6D64398D388EB31ABDD631BF6A6B9B9FEB5EFD95DF5BFF9DFE67ECFD3A4A41C
            5ADFB3F5B59E8A15EEFD29E6EFC7FAC8EB2F737D63539EE73EB16B1A5EDDD6BB
            11987B6CAFECCDAAAFB357D43F4B8CFBBF49F677FABFA6BEC61B7EB10EA38EFC
            86462B7D66DEDF51AEFE75F6DD53DAD1F4DB8CDAB171EBFF0009FA6B3F44B712
            4D95F09BF6B63B715FCBFA298F0F1E9EEEE2FE5E1F99C4AB23EB25B8CCB052D6
            D8FAF7343C35B0E2C0E70B99EAEEAF6587F56FCF7FD0CBF43F9D46CA3D70653F
            ECED06A6336D6EF690777A1BAD7337B1CFBD9FACFE8FD957A5FF0008B5524DFD
            2D3DAEBE4BB5E1D7DEE9E6E5BBF6EFAA3DCD0D2E20ED6B7680E7EC0E76E7EFFD
            150CF59BFF000B6FF996302CEA0E0F19B5EC332C236C4437737D8F7FB77EFF00
            45DFE8BF9DFD22B89264BE53FCDFF83F32F8FCC3F9CFF0BE5524924A1667FFD9
            00FFE20C584943435F50524F46494C4500010100000C484C696E6F021000006D
            6E74725247422058595A2007CE00020009000600310000616373704D53465400
            00000049454320735247420000000000000000000000010000F6D60001000000
            00D32D4850202000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000011637072740000015000
            00003364657363000001840000006C77747074000001F000000014626B707400
            000204000000147258595A00000218000000146758595A0000022C0000001462
            58595A0000024000000014646D6E640000025400000070646D6464000002C400
            000088767565640000034C0000008676696577000003D4000000246C756D6900
            0003F8000000146D6561730000040C0000002474656368000004300000000C72
            5452430000043C0000080C675452430000043C0000080C625452430000043C00
            00080C7465787400000000436F70797269676874202863292031393938204865
            776C6574742D5061636B61726420436F6D70616E790000646573630000000000
            000012735247422049454336313936362D322E31000000000000000000000012
            735247422049454336313936362D322E31000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000058595A20000000000000F35100010000000116CC58595A200000000000
            000000000000000000000058595A200000000000006FA2000038F50000039058
            595A2000000000000062990000B785000018DA58595A2000000000000024A000
            000F840000B6CF64657363000000000000001649454320687474703A2F2F7777
            772E6965632E636800000000000000000000001649454320687474703A2F2F77
            77772E6965632E63680000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000646573630000000000
            00002E4945432036313936362D322E312044656661756C742052474220636F6C
            6F7572207370616365202D207352474200000000000000000000002E49454320
            36313936362D322E312044656661756C742052474220636F6C6F757220737061
            6365202D20735247420000000000000000000000000000000000000000000064
            657363000000000000002C5265666572656E63652056696577696E6720436F6E
            646974696F6E20696E2049454336313936362D322E3100000000000000000000
            002C5265666572656E63652056696577696E6720436F6E646974696F6E20696E
            2049454336313936362D322E3100000000000000000000000000000000000000
            0000000000000076696577000000000013A4FE00145F2E0010CF140003EDCC00
            04130B00035C9E0000000158595A2000000000004C09560050000000571FE76D
            6561730000000000000001000000000000000000000000000000000000028F00
            0000027369672000000000435254206375727600000000000004000000000500
            0A000F00140019001E00230028002D00320037003B00400045004A004F005400
            59005E00630068006D00720077007C00810086008B00900095009A009F00A400
            A900AE00B200B700BC00C100C600CB00D000D500DB00E000E500EB00F000F600
            FB01010107010D01130119011F0125012B01320138013E0145014C0152015901
            600167016E0175017C0183018B0192019A01A101A901B101B901C101C901D101
            D901E101E901F201FA0203020C0214021D0226022F02380241024B0254025D02
            670271027A0284028E029802A202AC02B602C102CB02D502E002EB02F5030003
            0B03160321032D03380343034F035A03660372037E038A039603A203AE03BA03
            C703D303E003EC03F9040604130420042D043B0448045504630471047E048C04
            9A04A804B604C404D304E104F004FE050D051C052B053A054905580567057705
            86059605A605B505C505D505E505F6060606160627063706480659066A067B06
            8C069D06AF06C006D106E306F507070719072B073D074F076107740786079907
            AC07BF07D207E507F8080B081F08320846085A086E0882089608AA08BE08D208
            E708FB09100925093A094F09640979098F09A409BA09CF09E509FB0A110A270A
            3D0A540A6A0A810A980AAE0AC50ADC0AF30B0B0B220B390B510B690B800B980B
            B00BC80BE10BF90C120C2A0C430C5C0C750C8E0CA70CC00CD90CF30D0D0D260D
            400D5A0D740D8E0DA90DC30DDE0DF80E130E2E0E490E640E7F0E9B0EB60ED20E
            EE0F090F250F410F5E0F7A0F960FB30FCF0FEC1009102610431061107E109B10
            B910D710F511131131114F116D118C11AA11C911E81207122612451264128412
            A312C312E31303132313431363138313A413C513E5140614271449146A148B14
            AD14CE14F01512153415561578159B15BD15E0160316261649166C168F16B216
            D616FA171D17411765178917AE17D217F7181B18401865188A18AF18D518FA19
            201945196B199119B719DD1A041A2A1A511A771A9E1AC51AEC1B141B3B1B631B
            8A1BB21BDA1C021C2A1C521C7B1CA31CCC1CF51D1E1D471D701D991DC31DEC1E
            161E401E6A1E941EBE1EE91F131F3E1F691F941FBF1FEA20152041206C209820
            C420F0211C2148217521A121CE21FB22272255228222AF22DD230A2338236623
            9423C223F0241F244D247C24AB24DA250925382568259725C725F72627265726
            8726B726E827182749277A27AB27DC280D283F287128A228D429062938296B29
            9D29D02A022A352A682A9B2ACF2B022B362B692B9D2BD12C052C392C6E2CA22C
            D72D0C2D412D762DAB2DE12E162E4C2E822EB72EEE2F242F5A2F912FC72FFE30
            35306C30A430DB3112314A318231BA31F2322A3263329B32D4330D3346337F33
            B833F1342B3465349E34D83513354D358735C235FD3637367236AE36E9372437
            60379C37D738143850388C38C839053942397F39BC39F93A363A743AB23AEF3B
            2D3B6B3BAA3BE83C273C653CA43CE33D223D613DA13DE03E203E603EA03EE03F
            213F613FA23FE24023406440A640E74129416A41AC41EE4230427242B542F743
            3A437D43C044034447448A44CE45124555459A45DE4622466746AB46F0473547
            7B47C04805484B489148D7491D496349A949F04A374A7D4AC44B0C4B534B9A4B
            E24C2A4C724CBA4D024D4A4D934DDC4E254E6E4EB74F004F494F934FDD502750
            7150BB51065150519B51E65231527C52C75313535F53AA53F65442548F54DB55
            28557555C2560F565C56A956F75744579257E0582F587D58CB591A596959B85A
            075A565AA65AF55B455B955BE55C355C865CD65D275D785DC95E1A5E6C5EBD5F
            0F5F615FB36005605760AA60FC614F61A261F56249629C62F06343639763EB64
            40649464E9653D659265E7663D669266E8673D679367E9683F689668EC694369
            9A69F16A486A9F6AF76B4F6BA76BFF6C576CAF6D086D606DB96E126E6B6EC46F
            1E6F786FD1702B708670E0713A719571F0724B72A67301735D73B87414747074
            CC7528758575E1763E769B76F8775677B37811786E78CC792A798979E77A467A
            A57B047B637BC27C217C817CE17D417DA17E017E627EC27F237F847FE5804780
            A8810A816B81CD8230829282F4835783BA841D848084E3854785AB860E867286
            D7873B879F8804886988CE8933899989FE8A648ACA8B308B968BFC8C638CCA8D
            318D988DFF8E668ECE8F368F9E9006906E90D6913F91A89211927A92E3934D93
            B69420948A94F4955F95C99634969F970A977597E0984C98B89924999099FC9A
            689AD59B429BAF9C1C9C899CF79D649DD29E409EAE9F1D9F8B9FFAA069A0D8A1
            47A1B6A226A296A306A376A3E6A456A4C7A538A5A9A61AA68BA6FDA76EA7E0A8
            52A8C4A937A9A9AA1CAA8FAB02AB75ABE9AC5CACD0AD44ADB8AE2DAEA1AF16AF
            8BB000B075B0EAB160B1D6B24BB2C2B338B3AEB425B49CB513B58AB601B679B6
            F0B768B7E0B859B8D1B94AB9C2BA3BBAB5BB2EBBA7BC21BC9BBD15BD8FBE0ABE
            84BEFFBF7ABFF5C070C0ECC167C1E3C25FC2DBC358C3D4C451C4CEC54BC5C8C6
            46C6C3C741C7BFC83DC8BCC93AC9B9CA38CAB7CB36CBB6CC35CCB5CD35CDB5CE
            36CEB6CF37CFB8D039D0BAD13CD1BED23FD2C1D344D3C6D449D4CBD54ED5D1D6
            55D6D8D75CD7E0D864D8E8D96CD9F1DA76DAFBDB80DC05DC8ADD10DD96DE1CDE
            A2DF29DFAFE036E0BDE144E1CCE253E2DBE363E3EBE473E4FCE584E60DE696E7
            1FE7A9E832E8BCE946E9D0EA5BEAE5EB70EBFBEC86ED11ED9CEE28EEB4EF40EF
            CCF058F0E5F172F1FFF28CF319F3A7F434F4C2F550F5DEF66DF6FBF78AF819F8
            A8F938F9C7FA57FAE7FB77FC07FC98FD29FDBAFE4BFEDCFF6DFFFFFFDB004300
            0202020202020202020203020202030403020203040504040404040506050505
            050505060607070807070609090A0A09090C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            FFDB004301030303050405090606090D0A090A0D0F0E0E0E0E0F0F0C0C0C0C0C
            0F0F0C0C0C0C0C0C0F0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C
            0C0C0C0C0CFFC0001108008D018903011100021101031101FFC4001F00000007
            01010101010000000000000000040503020601000708090A0BFFC400B5100002
            0103030204020607030402060273010203110400052112314151061361227181
            143291A10715B14223C152D1E1331662F0247282F12543345392A2B26373C235
            442793A3B33617546474C3D2E2082683090A181984944546A4B456D355281AF2
            E3F3C4D4E4F465758595A5B5C5D5E5F566768696A6B6C6D6E6F6374757677787
            97A7B7C7D7E7F738485868788898A8B8C8D8E8F82939495969798999A9B9C9D9
            E9F92A3A4A5A6A7A8A9AAABACADAEAFAFFC4001F010002020301010101010000
            0000000000010002030405060708090A0BFFC400B51100020201020305050405
            06040803036D0100021103042112314105511361220671819132A1B1F014C1D1
            E1234215526272F1332434438216925325A263B2C20773D235E2448317549308
            090A18192636451A2764745537F2A3B3C32829D3E3F38494A4B4C4D4E4F46575
            8595A5B5C5D5E5F5465666768696A6B6C6D6E6F6475767778797A7B7C7D7E7F7
            38485868788898A8B8C8D8E8F839495969798999A9B9C9D9E9F92A3A4A5A6A7A
            8A9AAABACADAEAFAFFDD00040032FFDA000C03010002110311003F00FBF98ABB
            15762AC1FCE7F997E41FCBDB6FACF9D3CD9A7797C14F562B6B9981B99501A130
            DB2729A4DFF910E6C7B3FB2357AF9569F1CA7E606C3DF23E91F12EABB4FB7343
            D9B1BD4E58C36BA27D4479405CA5F005F286ABFF0039EBF96167AE4163A6F973
            5DD67430CEB7DAF22C3030A7D86B7B695C348ADDF9B464781CED707FC0D75D3C
            4653C908CFA4773FE9A406DF012F7BC16A3FE0ABA186611C78A73C7BDCB607CB
            8627EA07FA52811DCFA2BC83F9EDF953F995E8C5E55F38D94FA94DC40D0AEC9B
            3BEE6579155B79C2349C7B98F92FBE72BDA7ECDF6876759CD88F08FE21EA8FCC
            5D7F9D45EC3B2BDABECCED32238330E33FC32F4CEEAE84655C55D4C78879BD77
            346F44EC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB1576
            2AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC
            55D8ABB15762AEC55D8ABB15762AEC55D8ABB157FFD0FBF98ABC53F38BF3675C
            FCAFD396F347FCAEF3079F4BC7EAB5E69A13EA302AF2E7F58923F5E78CA800D4
            C1C083F6EB5A743D83D898BB4A7C393510C5E52FA8F77083C3137FD6BF2797F6
            93DA1CFD930BC7A5C99B6BB8D700E77C44714A3405EF0E1360715DD7CBCF3F7F
            CE607E7579D0CD6B69AD47E48D358D3EA3A0A35BCDF09A82D76ECF701BB1E0E8
            0FF2E7B0F66FB0DD99A3A261E2CBBE7B8FF4BB47E609F37C47B53DBFED6D78A1
            93C281E98FD3D6C7AECCFDF5200F73C1B41F2B79DBF30B559A1F2F689AB79BB5
            79DFD4BC7B68A5BB92AEDBC93C80371049DD9C81E273A4D4EB34DA1C60E59C71
            C472B2223DC3F50797D2E8B53AEC8638612C9326CF08323B9FAA55DE79C8FBC9
            7D3DA37FCE1E6B7A558C5AEFE72F9EF41FCA8D118B830DD5CC37378EC8397050
            244809615A7195DBFC8CE433FB758B2CCE3D0619EA27E4088FDC65F3881E6F69
            83D80CF8A032F68E6C7A581BFAA4253247400111363715332FE8A711F9F7FE71
            37F285D1BC89E48D43F387CCB684341E62F3037A564188AD5526882F24615045
            A03E1277CA0F66FB41DAA3FC273474D8CFF0C3797CC1EBFF000CFF0035BE3DA9
            ECDF649074B827AAC8394F27A61BFF00448E71E97881FE9B16D63FE736BF3CB5
            1D622D474FD474BD034F85948D02D6C2296DE40A7A4B25C89662586C78C8BEC0
            66660FF81F76563C7C128CA72FE719107E02351F983E76E1EA3FE08FDB397289
            C72461115E98C63C268F532129EFC8D487F4784BEAFF00C97FF9CC2D73F30AF2
            2D135AFCA9D5F50BF0516E758F29C2F796B1191C2ABDC413106DE315DD8CCDF2
            CE2FB7FD84C5A18F898F5318C7A0C84449A1D08FA8F97087B9F677FE08D9B5F3
            18B2E967396D6708320388D03289FA223AC8CCF23B3EEBCF377D59D8ABB15762
            AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC5
            5D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8A
            BB15762AEC55D8ABFFD1FA69F9C1E72F34795BF31EE5B41D6EEB4F4FA9DAB35B
            2B72818F13BB42FC90FD233D07B03B3F4FAAD08F16025B9DFAFCF9BE61ED376A
            6AB47DA27C1C863E98EDD3E476457977FE72475283D387CD1A2457F18A06BEB0
            6F465A7726272518FC8A8CAF57EC86396F8664794B71F3E7F7B6687DBAC91DB5
            18C4BCE3B1F91D8FCC330BAB6FF9C74FCDEBCB6BDD7B42D0EF75C595260DA9DB
            AD9DEBBA538A493029EBAFF905DD4F719AF8CBB6BB262638E7310AAF49E28FC0
            6FC3EFA05DA4E3ECFF006DCC4F2C2072583EA1C132472048AE31FD1B944F509C
            7E65790BF326E3CB96DA2FE46F9B343FCB3B5B64646D263D2E38A397D427914B
            9896416E00DC7A76FCABBF31DB1FB23B4F451CC72768E39E727F8B889AAFE89A
            E2F8CEABA395DB7D91DA07047176565C7A788FE1E01106F9FAC09706DB8E185D
            FF00107E54FE637E457FCE44596B6D75E70F2BF987CDF7F7AFC135DB57975CF5
            BE2E0959A1333A7234E2B2053ED9ECDD97ED1F63CF1560C90C711FC26B1D75E4
            687BC8B1E6F85F6B7B33DB58B35EA30E4C923FC42F2F156C2E51E23BFF000895
            4BC99F7907FE7097F36FCD5F57BBF32FD4FC83A54A519DAFDBEB17C63615E496
            9012011DD6592339ACED3FF820F67696E38AF34BFA3B46FCE47EF8893B7ECAFF
            0081BF6A6B2A5940C303FCEDE555CC423D7CA6605F51D87FCE397FCE337E485A
            5BEADF99FAFDB6B7A9C7109D0F986E5638E568CFC4D6BA5C2794C093BA309B38
            FC9ED576E76CC8C3470308DD7A05917FCEC8768FBC703DA63F647D9FEC188C9D
            A1944E605D4CD5F0F330C51F5486FF0049F1126F34FF00CE70FE5AF942CFF40F
            E55792E5D620B20F0D948634D234B8D695578614469596A77531C5F3CBF47FF0
            3CD6EAE5E2EB72F093B9DFC49FC4F2F8DC9A75BFF04CD0E8A1E0F67E0E28C761
            B0C78C0AD8C62019117D0883E3FF003D7FCE57FE7679EBD5864F343795B4C97F
            E957E5E5362A0528419C335CB023A83291ED9DD766FB17D99A2A231F892EF9FA
            BECFA7E51B7CFF00B4FDB9ED6D7ED2CBE1C7F9B8FD03E77C747A83221FB01F94
            32C937E537E57CD348D2CD2F94B4479657259999AC2125989DC927A9CF0BEDD0
            07686A00E5E2CFFDD17E82F66E465D97A5277270E3FF00701E899AA774F8EBFE
            7297FE7217CE7F9217FE4DB5F2A697A2EA11F98ADEF65BD6D5A1B894A9B67855
            3D3F42E60A03EA1AD6B9DE7B1BECBE9BB6619659A531C0401C240E77CEE32EE7
            CEFDB8F6B757D873C31C1184B8C489E204F2AE5C328F7BE51FFA1FAFCE0FFA96
            BC9DFF00487A87FDE433B4FF009369D9DFEA997E71FF0088784FF93A9DA9FEA7
            87FD2CFF00E2DDFF0043F5F9C1FF0052D793BFE90F50FF00BC863FF26D3B3BFD
            532FCE3FF10BFF002753B53FD4F0FF00A59FFC5BEABFF9C5BFF9C86F3A7E776A
            5E70B3F35E97A2E9F1797EDACE6B36D261B98999AE1E556127AF7338200414A0
            19C5FB63ECB69BB1B1E296194C99920F11079572A8C7BDEEFD87F6BB57DB9932
            C73C61110008E10473279F14A5DC957FCE4FFF00CE4AF9E7F253CDDE5FD03CAD
            A4E85A859EABA40D42E25D560B9964590DC4B1510C173000B441D4135EF97FB2
            1EC9697B634D3CB9A530633E1F49005503D632EF713DB5F6D759D8BAC860C10C
            66271897A8489B3290E928EDE9619F907FF396DF98DF9A9F9A5E5FF24798344F
            2DD9E95AB457AF7171A7DBDE4770A6DAD259D3834B792A0AB2006AA76CD87B4B
            EC468BB334193518A790CA3C35C4635BC847A441EBDEEB3D99FF00820F68769F
            69E1D2E586210C8656622425E984A62AE647388E8767E8867963EC4EC55F9B1F
            9C9FF398DF999F979F99BE6EF25E8BA17962EB4BD02ED20B3B8BDB6BD7B86568
            6390991A3BD8D49AB1E8A33D67B0BD83D0EBF438B51927904A62CD18D733CAE2
            7EF7C6BDA1FF00821F6876776865D3638623181A16257C81DEA607D8F33FFA1F
            AFCE0FFA96BC9DFF00487A87FDE4336FFF0026D3B3BFD532FCE3FF0010E97FE4
            EA76A7FA9E1FF4B3FF008B77FD0FD7E707FD4B5E4EFF00A43D43FEF218FF00C9
            B4ECEFF54CBF38FF00C42FFC9D4ED4FF0053C3FE967FF16FAD2CFF00E7203CE3
            71FF0038B57BF9DEFA668C3CD76CECA9A7886E3F47903565B0DE3FAC7ABFDDB5
            7FBDFB5EDB67133F6634D1EDE1D9DC53F0C8E7638BE833E7C35CFF00A3C9EEFF
            00D176AFFD0E1ED3E1878A08154783FBC18F97171723FCEE7F27C97FF43F5F9C
            1FF52D793BFE90F50FFBC8676DFF0026D3B3BFD532FCE3FF0010F09FF2753B53
            FD4F0FFA59FF00C5BBFE87EBF383FEA5AF277FD21EA1FF00790C7FE4DA7677FA
            A65F9C7FE217FE4EA76A7FA9E1FF004B3FF8B77FD0FD7E707FD4B5E4EFFA43D4
            3FEF218FFC9B4ECEFF0054CBF38FFC42FF00C9D4ED4FF53C3FE967FF0016FA4F
            FE7187FE725FCF5F9D5E72D77CBBE69D2342D3ECF4CD15F51B7974A82EA294CA
            B71043C58CF75382B4949D8035EF9C9FB5FEC8E93B1F4B0CD8653265311F5104
            5513D231EE7ADF62FDB7D6F6D6BE5A6CF0C62231CA7711206E32847ACA5B7ACB
            CCFF00367FE734BF313C93F985E6EF28683E59F2E3D8F973519AC20B9BF8EEE6
            9A4F48D39B7A5730A8AF8019B7EC5F60345ACD1E2CF93264E29C44B631037F7C
            4BA6EDCFF82476868F5F97062C78B831C8C47109191E135762711BF753C864FF
            009CE8FCED77E4B0F97215AD7D34B0948F97C570C7F1CDE0FF0081D76581FE50
            FF009C3F53A497FC13BB589FF263FCD3FAD95E81FF0039FBF9876B7307F897C9
            DA06B3608089D2C0DCD85C39EC44B24B7483E5E9EFED985A9FF819E8A513E165
            9C65E7521F2A89FF0064E669BFE0ABDA1098F1B1639C6B90E28489FEB5CC0FF4
            8FBE3F273F3D7C91F9D5A5CF75E5B9A5B2D5F4E543ACF972F78ADD5BF2D838E2
            4AC9193B0753FEB052699E69DBDECDEABB1F2019403197D321C8FEA3E47E16FA
            B7B3BED4E93B6F19386E338FD503F50F3F38F98F880767B3E681E91F2E7E7A7F
            CE53F93BF27277F2FDADAB79B3CEDE98793448251143661C028D793D1B896079
            2A2A9623AF00CAC7B2F673D8CD4F6B0F1647C3C5FCE22CCBFAA3ECB3B775D10F
            0BED47B77A6EC69F8108F8B9AB7883518F771CB7DC8DC44026B9F083127C1DAC
            FF00CE6FFE78EA53FAB6173A2F97A114A5B5969EB2AD078B5DB5C36FDE847B53
            3D234FFF0003DECAC62A4273F332FF0089E17CAF53FF00049ED9CD5C33863FEA
            C07FD3CE3E7EF66DE48FF9CF5F3DE9D776D079F3CBBA6F99349AF1B9BBD3D5AC
            AFD4311F18AB3C0FC4568BC12BFCE335FDA3FF00036D264893A69CA12E80FAA3
            FF00142FBECD771769D9BFF052D762981AA847243A903827CC6F7662685FA784
            59FE20FD2AF20FE607957F333CB567E6BF286A4BA8E97764C72291C26B79D402
            F05C46774912A2A0F5043292A549F25ED3ECBD4766E73833C6A43E4474313D41
            FD868821F66EC7ED8D376AE9C6A34F2E289D8F4319758C87423E445481312099
            A74DCF4CD7BB47E473FF00CE7CFE6F07609E5AF279404F126D350AD3B7FD2C33
            DBFF00E4DA7677FAA65F9C7FE21F001FF055ED5ADF1E1FF4B3FF00AA8F77FF00
            9C72FF009CB2F37FE6BFE632792BCE5A5685A6DBEA1A6DD4DA3CBA5417514AF7
            76FC25E0E67BA9D78FA2B29D96B5037CE73DAAF6274FD99A2FCC69E53918C871
            71104709DBA446FC5C2F51EC87B7DAAED5D78D36A638E2251970F08902643D55
            BCA42B8448F2EE7DF59E66FABBF3DBFE7207FE72F3CE9F963F99BAAF91FCA1A2
            E837D65A25B5A0BFBAD521B99A56BAB8885C304305D40A155244142B5E41B7E9
            4F50F663D86D2F68E863A8CF398332684480281E1EB13BD83F0A7C8FDABFF820
            EAFB33B427A5D3C2063011B3304932204B6E19476A901B8BB05E51A27FCE77FE
            6B5F6B3A4595F7977CA31D95E5EDBC1792456B7EAEB14922AB952D7EC010A4D2
            A0E6EB3FFC0DFB3E18E528CF2D8048DE3CEBFA8E8707FC14FB4A5922278F0F09
            22FD33E57BFF001BF5833C55F7A7E53F997FE73A3F36746F31F98347B5F2EF94
            A4B6D2B52BBB3B7796D2FCC8D1C13346A5CADFA82485DE8067B4693FE073D9F9
            70C266796E51079C7A8BFE63E13ACFF827F69E1CF3C71C786A32207A67D0D7F3
            D24FFA1FAFCE0FFA96BC9DFF00487A87FDE43323FE4DA7677FAA65F9C7FE21C6
            FF0093A9DA9FEA787FD2CFFE2DDFF43F5F9C1FF52D793BFE90F50FFBC863FF00
            26D3B3BFD532FCE3FF0010BFF2753B53FD4F0FFA59FF00C5BF503F2E7CC57BE6
            FF0020792BCD7A945041A8799343B0D4EFA1B65658525BA8125758D5D9D8282C
            680B134EE73C7FB574B1D26AF2E18126309CA22F9D0246FCBEE7DB7B1F593D66
            8B0E798025921191AE572009ABBDBE2FCC4B8FF9CF6FCDF8AE27897CB7E4F2B1
            48C8A4DA6A15A29237FF007219EBE3FE06BD9C47F7997E71FF00887C431FFC15
            BB565107C3C3B8FE6CFF00EAA3EF3FF9C70FCD3F307E707E5D7F8BFCCB67A7D8
            EA5FA52EAC7D0D32396383D381632A78CD2CCD53CCD7E2FA33CDBDABEC6C3D93
            ACF0309918F083EAA277BEE03BBB9F55F637B773F6CE84E7CE22242663E9040A
            001EA647AF7BDEF3997AC7FFD2FB3FE7DFC9DD07CF57AFAB4B7D75A66B0D1245
            F598B8C91154D97944D4AD3D9866FBB2FDA0CDA1878622250BBAE47E7FB0BCDF
            6C7B3183B467E21918CEAAC6E3E23F510F9C3CC5F909E78D1BD49B4E8A0F315A
            25487B36E3301EF0C9424FB216CEBF49ED469336D32607CF97CC7E9A785D77B1
            BADC1BE3AC83CB9FC8FE8B78E5ED8DEE9B70F69A859CF637511A496D711B4522
            9F756008CE831E58648F140823BC6EF2F970CF14B86713123A1145947977F307
            CE3E56E0BA36BD7305B274B190FAD6FEFF00BA93928AF8800E616AFB2B4BAAFE
            F2009EFE47E61D8E8BB6F59A3FEEB2103B8EF1F91DBE4F49D5FF00E72DB50F29
            F966F355D63C9F06B37D6BE9A402D6E9AD23767709F1878E72295AEDF2A0CD2E
            2F61A1A9CE218F298C4F78E2F96F17A0CBFF00045C9A5C06593089CB6AA9708F
            8ED2FC6DB737C61E7AFF009CC4FCEAF39896DACB5A87C95A649B7D53404304C4
            03504DDBB49386F128E80F86779D9BEC2F6668F7940E5977CF71FE9768FCC1F7
            BC076A7FC103B5B5D71193C28F763F49FF004D6677EE9007B9F315EDEDEEA375
            3DF6A17735FDEDCB17B8BCB891A596463B9677725893E24E75D0C71C71118800
            0E406C1E2E7394E46523649B24F327BCBD4BC8BF913F9B1F98FE94DE56F25DFD
            C69D36EBAD5D28B3B22B5A12B71706347A770858FB669FB4BDA3ECFECFB19B2C
            44BF9A3D52FF004B1B23E341DD765FB35DA3DA7474F865289FE23E98777D52A8
            9AEE049F27D9FE45FF009C001FBABAFCC9F3B78FA9A379753DBE13F5CBA4FBC0
            83E4D9C0F68FFC137A69317F9D3FF8989FF7FF0007D1BB33FE05123BEB33D73F
            4E31F23C731F31E19F7BF44F41D16C7CB7A168BE5DD2D5D34CD02C2DB4ED3924
            62EE20B5896188331DC90AA2A7BE7966A7513D4659E59FD539191F7C8D97D834
            9A586970C30E3FA611111EE88A1F604DB28721F987FF003F09FF008EC7E57FFC
            C1EABFF272DB3D83FE061FDD6A3DF1FB8BE27FF05AFEF74DFD59FDF17C71F92F
            F97B6FF9ABF995E5CF215D6A7268F06BBF5CE7A8C51899E3FAAD9CF74288CCA0
            F23171EBDF3BBEDFED43D99A2C9A911E230ADAEAEE423CFE2F9DFB3DD923B5B5
            F8F4A65C1C7C5BD5D70C4CB958FE6D737DE3FF0044F8F2FF00FE5CCD43FEE1D1
            7FD57CF37FF939F97FE51C7FA63FA9F4FF00F934B0FF0094A3FE93FE3CF7FF00
            C86FF9C72D37F22AF7CC97B63E68B9F313798A0B682449ED92DC442DDA46A8E2
            EF5AF3CE67DA5F6AE7DB51C7196310E024EC6EEEBC8773D6FB29EC747B067924
            329C9C600FA786AAFCCF7BE30FF9CFEFFC995E4DFF00C0657FEA32E33BFF00F8
            19FF0088E5FF00867FBD8BE69FF054FF008D4C7FF098FF00BB9BCB7FE70DFF00
            F5A0FC99FF0030FAAFFDD3AE3371EDDFFC63E6FF0033FDDC5D0FB07FF1BDA5F7
            CFFE99647EDA67CF6FD3AEC55F84DFF3941FF93EFF0032BFEDA51FFD43439F47
            FB21FF00193A7FEAFE92FCBDEDAFFC6CEA3FADFA0328FF009C6EFF009C7AD3FF
            003DD3CE4D7DE66B8F2EFF00858E9E22F42D92E3D6FAEFD66B5E4E9C78FA03E7
            5CC3F6AFDA89F62785C38C4FC4E2E66AB8787C8FF39CBF63FD938F6F9CD797C3
            F0F87F878AF8F8BCC5570FDAFA7FFE89F1E5FF00FCB99A87FDC3A2FF00AAF9C7
            FF00C9CFCBFF0028E3FD31FD4F6BFF0026961FF2947FD27FC79F40AFFCE3BDAC
            3F90379F9136BE6B952DEE98B0F32CB66AEEA4EA2BA81FF4759901FB3C3EDFBF
            B6733FE8AA47B5C7691C7B8FE1E2FE8707D55F1E5E4F572F6387F221ECA19B99
            078F87BB20C9F4F10EEAFABCFC9F357FD13CA3FF00CBB8DFF7011FF790CEB3FE
            4E89FF00946FFA59FF001C78FF00F93467FE52FF00E957FD5C7E6ACA9E94B2C7
            5E5E9BB2D7C68699EB20D87C6612E200F7BEC9FC8EFF009C484FCE5F22C7E746
            F3F37970C97D7165FA346962EE9E871F8FD5FADC3D7974E3B6707ED17B6DFC91
            AAFCBF83C7E906F8B879F9709FBDF44F667D823DB7A4FCCF8FE1FA8C6B838B95
            6F7C71EFEE7DADF905FF0038BB1FE46F99F57F322F9DDBCCEDAAE96DA60B33A7
            0B211869A298C9CFEB33F2FEEA94A0EB9E7FED37B627B6B4F1C3E0F87C32E2BE
            2E2E8457D31EF7D1BD95F60FF90F572D49CFE213030AE0E0FAA5195DF14BF99F
            6BF303FE7217FF00277FE68FFE04379FF13CF60F663FE32F4FFF000B8FDCF8AF
            B53FF1ABA9FF0086CFEF2F6AFF009C4CFC88F22FE735BF9E67F391D44B79764D
            3E3D3D6C6E16014BB5B82E5EA8E491E90A6FE3D7341EDB7B49AAEC838460E1F5
            F15D8BFA786AB71DEF41EC17B31A5EDC9EA06A0C80C6215C240FAF8EEEC1FE60
            AF8DDA51FF00393FFF0038E163F9272683AD796753BCD4FCADAFCB25A18EFF00
            D36B8B4BA8D0384692358D5D645E457E0047120D763977B1FED5CBB644F1E688
            8E4851F4DD481F23755B5EFD587B69EC747B08E39E194A78A762E55C5190AD89
            1C20F16E4544551BE97CE3FE71BFCD1A8F953F3B7F2EEEF4F98C6356D66D745B
            F8B91092DB6A722DAC8AE07503D40E2BFB4A0F6CDAFB57A386A7B2F3C663E981
            90F2301C43EEAF712E9FD91D6E4D276B69E58FF8A7181F38CCF01BEFA06C5F50
            0F47EC07E7D7E67A7E527E596BDE6C88C6DAC305B0F2DC120AAC97F735119228
            4111A869483D42115DF3C33D9AEC7FE55D74309FA3EA97F5473F99A8F95DBF41
            FB59DB9FC8FD9F3CE2B8CFA600F59CB97FA5172AEA234FC1ABEBEBDD52F6EF52
            D4AEE6BFD435099EE2FAF677324B34D2B16791DD892CCCC4924F5CFA471E38E3
            8884001102801B000740FCB739CA723291249364936493B9249DC93CC93CDFA3
            FF0094FF00F382FA36B1E53D3F5CFCCED6F58D3F5AD6208EEA1D074A30DB1B28
            E41C952E1AE2098B4B42392855E06ABF175CF29EDBFF0082364C3A8963D1C212
            8C491C52B3C55D63C246DDC6CDF3D9F60EC0FF00818E3D469639B5B927194C02
            231A89883D25C7191E2E562A3C276DDF28FF00CE407E456A9F91DE68B5D3A4BD
            3ACF96F5C89EE3CB9AD14F4DDC44409A09945409222CB5E2685595B6A955ED7D
            99F68F1F6D60330386703528F3E7C88F23F7823CCF0BED57B3397B0B5231C8F1
            63982612E56073047F3A362EB62083B5F0894FFCE247E6A5DFE5DFE6A695A45C
            5C95F2CF9EE78748D66DDBECACF2315B2B815650A52570A58F4467DAB4A617B6
            DD8D1ED0D04A607EF310328FB87D43E2072FE700E67B07DB72ECDED2846FF779
            8884FE37C0798AE191E66EA267B59B1F62FCE7A87E89F27F9AF55E5C3F4668F7
            D77CFA53D1B777AFD14CF09ECFC5E2EA7143F9D388F9901FA1FB575034FA3CD9
            49A1084A5FE9624BF9D0009200152760077CFA9DF91393D2BF26FCD9FE07FCD4
            F2179A1EE0DADB699ACDB7E92997A8B39DBD0BAF0EB0C8E3353DBBA2FCEE8336
            1AB3281AFEB0DE3FEC8076FD83DA1F90D7E0D413C22131C47FA1753FF60487F4
            0D2CB1C31C934D22C5144A5E595C855555152493B00067CC60191A1CCBF594A4
            222CEC03F9DDF3EF99A5F3B79E3CD9E6B7560DE63D5EEEFE28492C5239E6678E
            304D76442147B0CFA97B3748347A5C7807F04447E4289F8F37E42ED2D69D66A7
            2EA0D8F12729513CB88935F0E4C5AD9FD2B8824E9E9C8AD5F91073308B0E0648
            F1448EF0FE93B3E4D7ECD7F3ADE7CFF94E3CE7FF006DDD47FEA264CFA9FB3BFC
            5717F523F707E43ED3FF001BCBFD797DE5F50FFCE3D7FCE2C697F9DBE49D43CD
            97BE70BAD025B2D667D2859416893AB2C305BCC24E4D22104FAD4A53B671FED4
            7B653EC6D547047109DC04AC9AE648AE47F9AF67EC97B111EDDD2CF39CC71F0C
            CC2B878B94632BBE21FCEFB1EEDFF44F8F2FFF00E5CCD43FEE1D17FD57CE6FFE
            4E7E5FF9471FE98FEA7A8FF934B0FF0094A3FE93FE3CFBB3C99E5B8BC9BE50F2
            C794A1BA6BE87CB3A55A6971DEBA846956D2158839504805B8D695CF38ED0D59
            D5EA726722B8E4655DDC46E9F54ECDD10D1697169C1E2F0E318DF2BE11574FE7
            6EF7FDECBBFF008CD27FC48E7D4B1E41F8FB0FD11F707EC2FF00CE0D7FE490FF
            00C18350FF0088439E15FF00046FF8D4FF009271FBCBF447FC0BFF00E32A5FF0
            D97DD17D8B9C1BE8CFFFD3FB51E62FCDDF2CF953CCD2796F5E8AEAD4AC314CBA
            9469EAC349457E3553CC53D94E6EF49D839F558066C441DC8AE476FB3EE79ED6
            FB4BA6D16A7C0CD636078AAC6FF6FD859C68BE65D03CC70FAFA1EAF6BA9A0157
            58240CE83FCB4FB4BFEC80CD6EA3479B4E6B2C0C7DE3F4F22EDB4BAEC1AA8F16
            19890F23F78E63E288D5B43D1F5DB736BACE976BA9C14348EE625938D7BA9604
            A9F71BE4706A72E03C58E4627C8D33D46930EA23C3960243CC5BE15FCE9F2B68
            9E51F3741A7E836A6CACAE74E8AEDADCC8F20591E5951B8972C40A20DAB9E97E
            CEEB72EAF4C6794D91222FCA8777BDF22F6ABB3F0E8756218470C4C41AB277B2
            3AFB9F2E7E6BFF00CA15A8FF00C66B7FF93AB9D8F647F8C0F71FB9E17B63FB8F
            887C999D83CA3F6F7F24BF217F297CB9E50F277992CFC976379E61D5346D3AFE
            EF58D494DF4C2E26812667885C17484866DBD255DB3E7BF68BDA5ED0CFA9CB84
            E522119CA2231F48A048A35465FE712FD21ECAFB29D9987478351E0C659278E1
            23297AFD44095C44AE313679C40E8FA3EEEF2D34FB69EF6FEEA1B2B3B54325CD
            DDC3AC714683AB3BB10140F127393C78E59242310493C80DC97B7CB9618A2673
            22311B924D003CCBE64F3DFF00CE607E4AF928CB6D6BAE4BE74D4E22C86CBCBE
            8B711060B505AEDDA380A93B128EE47F2E75FD9BEC2F69EB28CA03147BE7B1FF
            004A2E57EF03DEF11DA9FF00044EC9D11E1848E69776316395DF19222474F499
            1F27D03E50F30279B3CA7E58F34C76A6CA3F32E9365AAA5933FA861179024E23
            2E02F22BCE95A0AE72FAED2FE5751930DDF04A51BEFE1245FD8F5BD9BACFCE69
            716A2B87C484675CEB880955ED756C8B315CD7E61FFCFC27FE3B1F95FF00F307
            AAFF00C9CB6CF60FF8187F75A8F7C7EE2F89FF00C16BFBDD37F567F7C5F1AFE4
            E7E61A7E54FE63F977CFB2692DAE2685F5BAE96B30B732FD6AD26B5FEF4A49C7
            8FABCBEC9AD29EF9DE76EF65FF0029E8A7A6E2E0E3ADEAEB86425CAC775737CE
            7B03B5CF64EB71EAC438F82FD37C37C5131FAAA555C57C8F73EE6FFA285D97FE
            5A89FF00EE34BFF6459E77FF0026B8FF00CA4FFB0FF8FBE91FF277727FCA18FF
            0095A7FEA93E9EFC81FCF983F3DB4CF316A10F9624F2C9F2F5D416EF0BDD8BBF
            57D74670C18430F1A71229439C7FB4FECD1EC49E389C9E271827970D57C4F7BD
            D7B21ED59EDFC79247178471902B8B8EF8AFAF0C3BBBBE2F87FF00E73FBFF265
            7937FF000195FF00A8CB8CF44FF819FF0088E5FF00867FBD8BE61FF054FF008D
            4C7FF098FF00BB9BCB7FE70DFF00F5A0FC99FF0030FAAFFDD3AE3371EDDFFC63
            E6FF0033FDDC5D0FB07FF1BDA5F7CFFE99647EDA67CF6FD3AEC55F84DFF3941F
            F93EFF0032BFEDA51FFD43439F47FB21FF00193A7FEAFE92FCBDEDAFFC6CEA3F
            ADFA0321FF009C74FF009C8783F2197CE0B3794DFCCFFE2936054A5E8B3F43EA
            5F58EB5826E5CBD7F6A53BD7317DA9F658F6DF85FBDF0FC3E2FE1E2BE2E1F38D
            570B77B27ED74BD9F396B08CBE2F0FF1F0570717F46777C5E555D6DF4C7FD142
            ECBFF2D44FFF0071A5FF00B22CE4BFE4D71FF949FF0061FF001F7B1FF93BB93F
            E50C7FCAD3FF00549F757E5C79CE3FCC3F23796BCEB169EDA52798ACC5D8D39A
            413186AC54AFA815396EBD788CF38ED6ECF3D9FABC9A732E2E0357557F0DDF56
            EC4ED2FE52D162D4F0F07882EAEEBA55D0BF7D0F7336CD73B47F36775FEF55CF
            FC657FF891CFACA3C83F1962FA07B83F637FE707FF00F2465BFF00DB7351FD71
            E783FF00C113FE353FCC8FE97E8AFF00818FFC64FF00C9497DC1F5FE70AFA1BF
            03FF00E7217FF277FE68FF00E04379FF0013CFA5BD98FF008CBD3FFC2E3F73F2
            9FB53FF1ABA9FF0086CFEF2FA5BFE70A7F33BC83F97563F991FE36F3459F974E
            A72E96FA7A5C97E530816EBD4E0A8AC4F1E6BF7E727FF040EC7D5F684B07E5F1
            99F0F1DD56D7C35CFDC5EBBFE06DDB5A3ECC9EA8EAB208090C7577BF0F897540
            F2E21F363FFF003977FF003909E59FCD76D03CA5E47965BFF2EE8170F7F7DADC
            B1BC297776F1FA718862955640B12B382CC0722DB0A2866C8F61FD97CFD96279
            F514324C508DDF0C6ECD91B5935CB901CECD0A7DBDF6BB076C1860D2D9C503C4
            64411C72236A89A9011163D401249DA8032E77FF0038A1F973AAF9F3F383CB57
            F6F04A9A2F922F20D775BD4957E08CDA3FAB6B1163B729A645017AF10EC3EC9C
            DAFB69DAB8F43D9D92248E3CA0C223BF88548FF9A0FCE875753EC3763E4ED0ED
            4C4636218643248F7709B88EEF5485573AE223E92FA6BFE7E0FAE4CB07E59F96
            A29DD6DE69352D4EF6DBF619E310436EE7DD43CA07CF390FF81869C5EA3311BF
            A620FCCCBFDEFC9ED7FE0B5A997F836104D7AE447427D2227E1EAF9BE17FC9DD
            16DBCC5F9ADF973A25EDB0BCB1D43CC5A7477F68C2AB25B8B8469958781406BE
            D9E8DDB9A8969F419F244D4A38E441EE346BED7CBBB134E353AFD3E29478A32C
            B0121DF1321C57E5C36FE8333E617EB67C65FF0039D1A0C5A9FE4CC1ABFA69F5
            8F2D6BB6772B395AB88AE164B6740DD40669509F1E233BEFF81CEA4E3ED238FA
            4E047C45487D80FCDF37FF00828693C5ECB8E41578F203E7C3206240EEDCC4FC
            1F8F914B2412C53C4E6396175789D4D0AB29A820FB1CF74201145F9F5FBE7F99
            3AC47A87E43F9EF5DAAC69A9791352BC4A74ADC69B23A81F32C00CF9ABB2701C
            7DAD871FF373447CA61FA9BB7338D4761E7C9D27A799FF004D8CFEB7E0BE9503
            DD6A9A6DB462AF71750C483DDDC01FAF3E93CB2118127A02FCB12C72C80C63CC
            EC3DE5927E62F978794BCFFE75F2CA57D2D035CBFB1B762082D14170E91B6FFC
            CA01CC4ECBD57E6B498B37F3E1197C4804B9FDA7A41A3D5E5C039639CA22FBA3
            2311F73F5B7CE5F9A3EBFF00CE20DCF9F45D0BAD435EF285BE9D3CE5B8B1D42F
            C269B72577A968E5791BFD8E788E83B1B87DA31A6AA8C32990FEAC6F247E6001
            F17DE7B47B73C4F654EAAF8A53C4204F2F5CAB14EBCE32323F07E567E54F954F
            9AF5ED7524B779ECF40F2AF9875BBD65FF0075FD4B4CB86B773EDF59310FA73D
            9FB635BF95C5020D19E4C701E7C530243FD2F13E13D9BA1FCDCB2031B8C31659
            9F2E0C72944FFA7E01F179966D5D73FA3BF2E5F1D4FCBDA0EA45B91D434EB5B9
            2DE3EAC2AF5FC73E54D5E3F0B34E1FCD911F22FD81A1CBE369F1E4FE74627E60
            17F3DFE7CFF94E3CE7FF006DDD47FEA264CFA7FB3BFC5717F523F707E4DED3FF
            001BCBFD797DE5F4C7E407FCE54DBFE48F92EFFCA52F9224F3235EEB13EABF5E
            4D405A0513416F0FA7C0DBCD5A7A15AD7BF4DB392F69BD8C3DB3A98E7F1B82A0
            235C3C5C89377C43F9CF5BECB7B732EC1D34F00C032F14CCEF8F82AE318D5704
            FF009B777D793DC7FE8A1765FF0096A27FFB8D2FFD91673BFF0026B8FF00CA4F
            FB0FF8FBD2FF00C9DDC9FF002863FE569FFAA4FD10D23505D5B4AD3355488C2B
            A95A4374B093528268C385276AD2B4CF2CCF8BC2C92873E1247C8D3EC9A6CDE3
            628E402B8803F316FE716F7FDECBBFF8CD27FC48E7D591E41F8DF0FD11F707EC
            2FFCE0D7FE490FFC18350FF88439E15FF046FF008D4FF9271FBCBF447FC0BFFE
            32A5FF000D97DD17D8B9C1BE8CFF00FFD4FA57F9F7E58F30CDE6E9F5E8347BAB
            8D1DACE043A84319923528086E652BC687F9A99E89ECBEB708D30C46604ECEC4
            D1FDAF96FB63D9FA896ACE68C098708DC0B1B77D72F8BE7CB7B9B8B4992E2D27
            92D6E22358E7898A3A9F10CA4119D54E1198A90B1E6F150C92C72E289208EA36
            2F5DF2EFE79F9F342E115CDEC7AFDA2EDE8EA0BCE4A7B4CA55EBFEB16CD0EAFD
            9AD1E7DC0E03FD1FD5CBE54F4BA1F6BB5DA6DA521907F4B9FF00A6E7F3B63DF9
            93E788FCFF00AE59EB69A73698D0E9F15A4D6C64128E6924AE595B8AEC438EA3
            32FB1FB34E8311C7C5C57226EABA0FD4E176EF6B0ED3CF1CA23C35102AEF9127
            CBBDF3B7E6BFFCA15A8FFC66B7FF0093AB9D47647F8C0F71FB9E3FB63FB8F887
            C999D83CA3EDABEFF9CDEF3D597953CBFE54F24797F4FF002E0D1748B4D324D7
            2EC9BFBA77B58922F5A24658E18F971FB2E927CF3CFE1FF03DD24F513CFA89CA
            7C7332E11E98FA893479C8FBC18BE87FF27235F8B478B4DA78471F0638C38BEB
            95C401C51B02239729467EF7CB5E71FCC7F3DFE605D7D6FCE7E6BD4BCC2E1DA4
            8A0BA9D8DBC4CDD7D1B75A4518F645033B1D0F65697431E1D3E38C3DC373EF3C
            CFC4BC676876AEAFB427C7A9CB2C86EC59D87F563CA3EE880127F2FF0095FCC9
            E6CBF1A5F95F41D43CC3A8B297FA969D6D25CC8147562B1AB100577276197EA7
            57874B0E3CD38C23DF2200FB5C6D369736A67E1E184A73ABA88329577D0B34FD
            FF00FCB1D2EFF44FCB5FCBDD1755B66B3D5348F2CE9365A95A3905A29EDECE28
            E58C952412ACA46C73E65ED8CD0CDAECF9206E32C9320F78322417EAEEC2C13D
            3F67E9F1641528628448EE222011F02CE335CED5F987FF003F09FF008EC7E57F
            FCC1EABFF272DB3D83FE061FDD6A3DF1FB8BE27FF05AFEF74DFD59FDF17C45F9
            69F97FAAFE68F9D746F22E89776963AA6B9F59FAB5D5F348B02FD5ADA5B97E66
            2491B758881453BD33D0BB5BB4F1F66E9A7A9C8098C6AC0ABDC88F520733DEF9
            9F6476566ED4D5434B84C44E775C4488FA4191B2048F207A1DDF577FD081FE6A
            FF00D4D9E54FF91F7DFF006479C5FF00C9CBECFF00F53CBF28FF00C5BDAFFC9A
            CED7FE7E0FF4F3FF00AA4FB1FF00E717FF00233CCBF921A479B2C3CCBAAE99A9
            CFAFDE5B5C5B1D31A67444823753CCCD1446A4B7619C1FB63ED1E0ED9C98A586
            32888020F157523B89EE7D1FD85F66355D878F30D44A04CCC6B80922A20F3E28
            C7BFB9F20FFCE7F7FE4CAF26FF00E032BFF519719DD7FC0CFF00C472FF00C33F
            DEC5F3CFF82A7FC6A63FF84C7FDDCDE5BFF386FF00FAD07E4CFF00987D57FEE9
            D719B8F6EFFE31F37F99FEEE2E87D83FF8DED2FBE7FF004CB23F6D33E7B7E9D7
            62AFC26FF9CA0FFC9F7F995FF6D28FFEA1A1CFA3FD90FF008C9D3FF57F497E5E
            F6D7FE36751FD6FD014BF25BF203CD7F9E4BE646F2CEADA4E97FE183662F7F4A
            3CE9CFEBBEB70F4FD1866AD3D06AD69DBAE1EDFF0069B4FD8BE1F8D194BC4BAE
            103F86AEEC8FE734FB3FECB6B3B70E4FCB180F0F86F8CCA3F55D570C67FCD377
            5D1EE7FF004207F9ABFF005367953FE47DF7FD91E73BFF00272FB3FF00D4F2FC
            A3FF0016F49FF26B3B5FF9F83FD3CFFEA93F49BF297C9D7FF97FF96FE50F26EA
            9736F79A8797EC16D6EEE6D4B985DF9331285D5188F8BB819E4DDB9AF86BF5B9
            7510044666C03CFE356FB57B3DD9D93B3BB3F0E9B2106508D1ABABB276B00FD8
            3DCF45CD53B97F36775FEF55CFFC657FF891CFACA3C83F1962FA07B83F637FE7
            07FF00F2465BFF00DB7351FD71E783FF00C113FE353FCC8FE97E8AFF00818FFC
            64FF00C9497DC1F5FE70AFA1BF03FF00E7217FF277FE68FF00E04379FF0013CF
            A5BD98FF008CBD3FFC2E3F73F29FB53FF1ABA9FF0086CFEF2C73C93F957F981F
            98D6FABDD7927CB371E628742F4BF4AFD59E20D1198398C70775662DE9B50283
            D332BB43B6349D9E6235190438EEAEF7AABE9E639B89D9BD8DACED2E3FCB6339
            3C300CAAB6E2BAF7DF09E57C984DF58DEE977D75A76A7673586A16133C17D617
            28D14B0CB1B1578E4460195948A107719B0C792392227020C48B046E083D4175
            D384A12319022409041D882362083C883B107917EC6FFCE1DFE607927CD7F97F
            75A0F967CAF65E4DD67CB32A7F88B48B2323C770D700FA77A25999E57F538153
            EA3B32710B5E3C73C23DBCECCD569B5632E6C8724263D24D6D5CE34280ABBD80
            06EF9DBF42FF00C0EBB5749AAD14B0E1C4314F191C605D4B8B94EE5723755465
            231A03E9E17CF9FF003F08B0963D6FF2CB543FDCDD58EA56ABBF46B796073B7C
            A619D3FF00C0C32838B510EA2513F3047FBD794FF82CE2ACFA69F7C643FD2907
            FDF3E50FF9C78BF8F4EFCF0FCAFB89472593CC1696A00A7DABA6FABA9DFC0C83
            3B5F6A319C9D97A803F9923FE945FE8782F65738C3DADA6911779623FD31E1FB
            2EDFBDD9F353F55BE4AFF9CD8D4A2B1FC87D5ED646A3EB5AAE9B6700F1749BEB
            447FC0C073B7FF0081F6133ED58C87F0C647ECE1FF007CF01FF04BD4471763CA
            27F8E7188F7FD7F744BF184024D06E4F419EF8FCE8FDBAFCEF593CADFF0038B5
            E64B1914C52E9FE56B0D2A48FBA990DBDA153FF054CF9F3D9D2355DBF090DC4B
            24A5FEEA4FD21ED3FF00807B35381DB871E387CCC71FE97E3AFE5E5A1BFF003F
            F91AC40E46F7CC1A640078FA9751AFF1CF75ED39F87A4CB2EE848FCA25F9FF00
            B2B1F8BACC30FE76488F9C83E81FF9CD3F2C3797FF003CF56D415512DFCDBA75
            8EAF02A0A004466CE4AFBB496CCC7FD6CE63D80D678FD9518F5C72944FCF887D
            9203E0F53FF045D19D3F6CE496D592319803A0AE037EF94247E292EB3F988F77
            FF0038A9E4DF213CBFE916BE77D4563456DFEA7696EB76438F069B52A8AFF2FB
            664E0ECB11EDECBA91C8E18FFA69131FF738FED70F51DAE67ECFE1D19E71CF32
            2BF9B18891BF7CF31AFEADBD67FE712BC8ED79F971FF003901E7396160D73E58
            BEF2D69373FB24C96725C5DAD3B91FE8E734BEDAF68F06B745A7079648E490F7
            48463FEFDDDFB15D9073767F68EA2B738278A27A7AA265315E558FE6F83B3D19
            F377F429F94D335C7E55FE59CEEC59A7F2A68D2331EA4B58C249FC73E60EDC15
            DA1A803FD567FEE8BF577B3249EC9D25EE7C1C7FEE22FC16F3E7FCA71E73FF00
            B6EEA3FF00513267D27D9DFE2B8BFA91FB83F2FF0069FF008DE5FEBCBEF2F69F
            C9FF00F9C60F3B7E747962EFCD5E5CD7344D36C6CB52974B960D4A4B9494CB14
            50CC58086DE55E244C00DEB5AED9A0EDCF6BF4BD919C61CD09C898897A40AA24
            8EB21BECEFBB03D8CD776DE0967D3CB188C646278E5206C012FE1848554875EF
            D9EABFF4207F9ABFF5367953FE47DF7FD91E697FE4E5F67FFA9E5F947FE2DDDF
            FC9ACED7FE7E0FF4F3FF00AA4FD56D0AC24D2B44D1B4B99D65974DB1B7B59644
            AF1668625424577A1233C63539465CB398E52913F336FBDE9309C38618CEE631
            03E429FCE55EFF00BD977FF19A4FF891CFAAA3C83F1CE1FA23EE0FD85FF9C1AF
            FC921FF8306A1FF10873C2BFE08DFF001A9FF24E3F797E88FF00817FFC654BFE
            1B2FBA2FB173837D19FFD5FBF98AB04F317E5A7927CD1EA3EA9A0C02EE4A93A8
            5B0FABCFC8FED178E9C8FF00AD5CD9E93B6355A5DA1335DC771F6F2F83A8D776
            168B59BE4C62FBC6C7E639FC6DE0FE62FF009C6C993D49BCABAEACABB95B0D49
            78B7C84D10A13F341F3CE9F49ED803B678579C7F51FD6F1FAEF6108DF4F92FCA
            5FF143F53E77F3279635BF296A4749D7ACFEA57BE9899139A48AD1B1215D590B
            0209539D668F5B8B570F1311B1CBE3F1789D7F67E6D0E4F0F346A557D0EDDFB3
            C67F35FF00E50AD47FE335BFFC9D5CDEF647F8C0F71FB9E77B63FB8F887C999D
            83CA3EB7FCB7FF009C35FCD6F3E5A69BACEA2D61E4EF2F6A70C3756B7D7D289E
            E26B69D43AC915B5B96352A41A4AD1E713DADEDE767E8652C71E2C9389208028
            023A191FF7A24F75D8BFF03EED2ED184329E1C58A4011291B263217718C6CFC2
            5C0FB5BC89FF003847F947E5710DCF994DF79F752400B9BE90DAD9075350C96B
            6EC0D3B15924901CF3FED2FF00821F686A6C61AC31F2F54BFD34BEF11897D27B
            2FFE065D9BA6A3A832CD2DB99E08583CC4626FDE25390F27D65A2E83A1F972C5
            34BF2F68D63A169B13168F4FD3EDE3B68159BA911C4AAB53DCD3389D46A72EA2
            7C796729CBBE4493F32F7DA5D1E0D243C3C108E38F744088DF9EC286E9AE50E4
            BB157E61FF00CFC27FE3B1F95FFF00307AAFFC9CB6CF60FF008187F75A8F7C7E
            E2F89FFC16BFBDD37F567F7C5F357FCE2C6B7A37973F3DFC8DACF98356B3D0F4
            8B31A9FD6F54BF9E3B6B78BD4D32EE34E72CA555793B05153B9206759ED969F2
            EA3B2B363C513391E1A00124FAE2790F278DF61F538B4DDB1832659084071D99
            1000B8480B276E7B3F60FF00E5767E4E7FE5D7F287FDC6EC7FEAB6785FFA1FED
            2FF946CBFE925FA9FA0FFD12F65FFCA561FF009591FD69E797FF00313C81E6CB
            D934DF2B79DF41F326A3142D712D8699A8DB5DCCB0AB2AB4863864660A19D413
            4A548F1CC6D57656AF4B1E3CD86708DD5CA2622FBAC872B49DAFA2D5CF83066C
            792405D465191AEFA0796EFCCFFF009CFEFF00C995E4DFFC0657FEA32E33D77F
            E067FE2397FE19FEF62F88FF00C153FE3531FF00C263FEEE6F15FF009C56F30E
            85E55FCEFF002A6B9E64D5AD743D1ED21D485CEA57B2AC30C664B19E340CEC40
            1C99801EF9D07B65A5CBA9ECBCB8F144CA478680DCED289FB9E6BD8CD562D2F6
            CE9F2E5908C226764EC05E398167DE40F797EB87FCAFCFC94FFCBA7E59FF00B8
            8C1FF356787FFA19ED3FF947C9FE94BF427FA2BEC9FF00949C7FE98329F2B7E6
            27913CEF35DDBF943CDDA579927B04592F61D3EEA39DA247242B3842680914CC
            3D67656AF4401CF8A5007971022DCED0F6C68F5C48D3E58E4239F09069F8B3FF
            003941FF0093EFF32BFEDA51FF00D43439EFFEC87FC64E9FFABFA4BF387B6BFF
            001B3A8FEB7E80FA2FFE7057CEDE4DF2747F9A03CDBE6CD1FCB07516D17EA035
            5BD82CFD7F485F7A9E9FACE9CB8F35AD3A5478E72BFF00046ECFD4EAFF002FE0
            63964E1E3BE189955F055D0EB45EB7FE05FDA5A5D19D57E632C31F17875C5211
            BAF12EAC8BAB17EF7E807FCAECFC9CFF00CBAFE50FFB8DD8FF00D56CF32FF43F
            DA5FF28D97FD24BF53EB3FE897B2FF00E52B0FFCAC8FEB663E5EF34796BCDB65
            2EA5E56F3069BE64D3E199ADA6BED2EEA2BB8526555768D9E16650C15D4915AD
            08F1CC0D568F3E965C19A128488BA903135DF47A6CEC749AED3EAE0678324724
            41AB891217CEAC75DC27B98CE53F9B3BAFF7AAE7FE32BFFC48E7D651E41F8CB1
            7D03DC1FB1BFF383FF00F9232DFF00EDB9A8FEB8F3C1FF00E089FF001A9FE647
            F4BF457FC0C7FE327FE4A4BEE0FAFF003857D0DF81FF00F390BFF93BFF00347F
            F021BCFF0089E7D2DECC7FC65E9FFE171FB9F94FDA9FF8D5D4FF00C367F797DA
            3FF3EF4FF787F35BFE33E8DFF11BDCE07FE0A3CF4DFE7FFBC7D0BFE045FDE6B3
            DD87EFCAF2BFF9CF0F2947A37E68689E68B5B5F420F3868EBF5B9C7496F6C1CC
            321F9881A019B8FF0081BEB8E6D04B093671CF6F28CB71FECB89D4FF00C143B3
            FC0ED28E78C686580B3DF38FA4FCA3C0C37FE70C3CD8FE5BFCF1D1F4E69962B2
            F37D95DE9177CCEDCBD3FACC14FF0028CB02A0FF0058F8E67FB7DA21A8ECA9CA
            ACE32243E7C27FD8C89F83AEFF0081DEB8E9BB631C76ACA25037EEE21F1328C4
            7C5F72FF00CE6AFE5F4DE71FCA53AFE9D6BF58D57C85763543C559E436122FA5
            78AB4E814149589E8B19CF3AFF0081F76A0D27687852351CC387CB886F1FD311
            E727D37FE097D90759D9A33C05CF01E2E56780ED3AF2FA672F283F1DF4FBFBBD
            2EFECB53B099ADAFB4EB88AEACAE13ED472C2C1D1C7B8600E7BB64C71C913090
            B04104791E6FCF98F24B1C84E06A40D83DC4722FDD1FCACFF9C85FCBAFCC9F2A
            D86B4DE64D3341D6D601FA7FCBB7F7715B4F6B3A28F54AACAEA5E2A9AA482A08
            EB460CA3E74ED9F65B5BD9FA896318E5385FA65104823A721B4BBC77F2B144FD
            33D83ED9E83B4F4F1C92C91C792BD509484482399167D50DEC486D46A552B88F
            04FF00CE67FE78E89F983AA68BE44F276A71EADE5DF2CCD25EEAFAADB3892DAE
            B50653146B13014758232E39AB15632103ECD4FA4FB03ECEE5D0639EA73C7872
            641401E718F3DFBB88D6C771C23BDF2EFF00822FB4F8BB4B2C34DA697162C764
            C81B8CA676DB6E50175206A5C676D813E76FC88F204FF995F9ABE50F2C2C0D36
            9ED7A97BAF3804AA585A1135C7260085E6ABE9A93B72651DF3AAF68FB4C76768
            32E6BA95547FAD2DA3F2E67C81790F66FB24F6A76862D3D5C4CAE5FD48EF2BEE
            B1B0BDB8881D5FAB9FF3985751DB7FCE3D79E918D1EF1F4B8211E2C752B6723F
            E050E78B7B09032ED8C2474E23FEC243F4BEF1FF00044901D89981EA61FEEE27
            F43F24FF0024D3D4FCE3FCA9522A3FC5FA2B53FD5BE84FF0CF6DF680D766EA7F
            E153FF00725F03F678D769E97FE1D8FF00DDC5F7B7FCFC0BCABEBF97BC83E758
            9101D32FEE746BE900F8DD6F2313C153FCA86DA4FA5B3CD7FE063ADACB9B4E7F
            88098FF34F09F9F147E4FA9FFC1674578B4FA9142A5281EF3C438A3F01C13F9B
            F2FCCB218D2132318A366748893C433850C40F121457E433D8285DBE2B6FDAFF
            00F9C74F237F873FE71BB47D324B758AFF00CD9A4DE6AF7FC4D7D43AA23340C7
            DFEAC62523DB3E7FF6ABB47F31DB72983E9C728C479701F57FB2E27E8EF637B2
            FF002FD81189004B3465335D78C7A0FBFC3E005F8999F40BF383F7E7F212FBF4
            87E4AFE565C56BC3CB3A6DB1FF00A368160FF8D33E68F6971F87DA7A81FED923
            F337FA5FAABD94CBE2764E98FF00B5C47FA51C3FA1F863E7CFF94E3CE7FF006D
            DD47FEA264CFA2FB3BFC5717F523F707E63ED3FF001BCBFD797DE5FA3BFF0038
            55F989E40F29FE546B5A6F9A7CEFA0F96F5197CD17771158EA7A8DB5A4CD0B59
            D92AC8239A4562A5918034A541F0CF29FF00820765EAF55AF84F0E29CE231817
            18990BE296D6073DDF5EFF0081A76B68F47D9D9219F3431C8E624094844D7040
            5D1236B07E4FAFBFE5767E4E7FE5D7F287FDC6EC7FEAB670DFE87FB4BFE51B2F
            FA497EA7D0FF00D12F65FF00CA561FF9591FD6CEF46D6B47F3169B6DACE81AAD
            9EB7A45E73FAA6A9613C7716F2FA6ED1BF09622CADC5D4A9A1D882335B9F4F93
            4F338F2C4C6439820823AF23E4ED34DA9C5A9C63262909C0F2312083468D11B7
            3D9FCE45EFFBD977FF0019A4FF00891CFAAE3C83F1C61FA23EE0FD85FF009C1A
            FF00C921FF008306A1FF0010873C2BFE08DFF1A9FF0024E3F797E88FF817FF00
            C654BFE1B2FBA2FB173837D19FFFD6FA5DF9C7E6BF31F967F326E65D0B59BAD3
            09B2B5678A290FA4E429FB711AA37D20E7A1FB3FA1C1A9D08196025B9E7CFE7C
            DF2EF6A3B4753A4ED1270CCC7D31E476F88E47E488F2EFFCE47EB769E9C3E65D
            220D5A21B35E5A9FABCFF365F8A363EC02E4357EC8E29EF864627B8EE3F5FDEC
            F43EDCE686DA88098EF1E93F2E47EC7BC7977F383C85E63E11C1ACAE9976FD2C
            B5202D9EBE01D898C9F60E4E731ABEC0D669B730E21DF1DFF6FD8F5FA1F69B41
            ABDA33E13DD2F49FD5F22F9BFF00E723195BCF3A732B0656D12DCAB0350419EE
            2841CEBFD9215A497F5CFDC1E1BDB837AE8FFC2C7DF27C79F9AFFF002856A3FF
            0019ADFF00E4EAE777D91FE303DC7EE7CE3B63FB8F887C999D83CA3F78345FCC
            FF00CBEFCBCFCAFF00CBE9FCE9E6ED37403FE17D2644B39E60D75229B488728E
            D63E73483FD5439F386A7B1F59AFD7E71A7C529FEF27B81E9FA8F391A88F897E
            9BECFEDDD0F66F65694EA734607C1C66AEE44708E501723F005F36F9F3FE73E3
            CB1602E2CFF2EBCAB75E60B901D22D63566FA9DA0707E1758139CD2A9F06311C
            EAFB37FE0699E752D564101FCD8FAA5FE98EC0FB8483C976B7FC1570C2E3A2C4
            6677F54FD31BE87847AA43C8CB197C65E7BFF9C9FF00CE8F3F99E1BFF37CFA1E
            97316A68BA1574F80238E2D1B3C67D69148ED248D9DF766FB21D99A1A30C4252
            1FC53F51F7EFE907FAA03E75DA9ED9F6AF681232663189FE187A23CAAB6F5487
            94E527EC6FE4E92DF947F958CC4B33794343249DC926C21CF08EDEFF008D1D47
            FC367FEE8BF437B322BB2B49FF0009C7FEE03D1B352EEDF9A7FF0039F7A46ADA
            9EAFF966DA6E9977A82C567AA095ADA09250A4C96D40C514D2B9EB7FF033CD8F
            1E2D471480DE3CCD742F8C7FC15B0CE7974DC312769F217D62FCF6FF000AF9A3
            FEA5BD53FE90E7FF009A33D43F3787F9F1F987C93F299BF992F9177F857CD1FF
            0052DEA9FF004873FF00CD18FE6F0FF3E3F30BF94CDFCC97C8BECEFF009C17D1
            359D3BF37F5B9F50D22F6C206F29DE22CD716F244858DE5890A19D40AD01DB38
            1FF82367C73ECE808C813E20E441FE193E8FFF0002FC1921DA93328903C29730
            7F9D04E3FE73CB44D6752FCC5F274FA76917B7F02F97046D35BDBC92A0717739
            2A59148AD0834CA3FE06D9F1E3D165129007C4EA40FE18B2FF00828E9F2CFB4B
            1CA312478405806AF8E7FAC7CDF0CFF857CD1FF52DEA9FF4873FFCD19E8BF9BC
            3FCF8FCC3E6DF94CDFCC97C8BBFC2BE68FFA96F54FFA439FFE68C7F3787F9F1F
            985FCA66FE64BE45F7F7FCE03E8FABE9BE66FCC39351D2EF34F8E4D32C9637B9
            82488311348680BA8A9CF33FF825E7C79306011903EA3C883D03EADFF02AC392
            1A9CE65123D11E608EAF9D7FE7263CBBE60BAFCF5FCC6B8B5D0B50B9B797508D
            A29E2B595D187D5A1DD5954839D4FB25A9C51ECAC00CE20F0F78EF2F21EDA69B
            2CBB635044091C5DC7B83C2FFC2BE68FFA96F54FFA439FFE68CE8FF3787F9F1F
            98798FCA66FE64BE45DFE15F347FD4B7AA7FD21CFF00F3463F9BC3FCF8FCC2FE
            5337F325F22FD62FF9C13D3EFF004DFCA2F3141A8D95C584CFE6FBC9121B989A
            26286C2C0060AE01A54115CF14FF00823E48E4ED1818904784396FFC537DE7FE
            05D8E50ECCC824083E34B9EDFC107DA79E7EFA4BF9D2BBF2A79A05D5C83E5BD5
            4112BD47D4E7FE63FE467D531D660A1EB8FCC3F1D43479E3100C24081DC5FAF1
            FF003857617DA77E495B5BEA1673D8CE75AD41C43711B44FC494A1E2E01A1A67
            86FF00C1072472769DC4823823CB7EF7E85FF81AE3963EC9A9023F792E7B773E
            B5CE21F407E14FE7FF0096FCC571F9D5F9993DBE81A8CF04DAF5D3C33476B332
            3AB35432B0520823B8CFA3FD9AD5611D99A70671B108F51DCFCB7ED469731ED5
            D49E096F925D0F7BEC7FF9C02D2755D32C3F344EA5A65DE9E27B8D20406E6178
            B9F04BCE5C79815A7215A78E707FF04DCD8F24B4FC120684F91BFE6BDFFF00C0
            9B064C73D599C480462AB045D78B7F2B17EF0CD3FE739BC8979E67FCB8D03CC7
            A5585C6A1A8F94356A4B15BA99196CB504114ADC16A4FEFA3846C3615CD7FF00
            C0E7B4A3A7D6CF0CC811C91EBFCE86E3FD8993B7FF008287654B53A2C7A8844C
            A58A546BA4263735D7D5180F2BF7BF31BCA36DE70F2979AFCB5E69B5F2C6A725
            CF97354B4D4E189ACE7A3B5ACCB2853F0743C6873D7B5B2D3EAB064C32C91A9C
            4C798FE214F89E8C6A34B9F1E78E324E394660106AE244874EF0FE82637B3D56
            C12408B7561A95B86092A7C324332D68C8E3A329DC11F3CF98889629D72944FC
            88F37EB68986685F38C875EA0F917E4FFE7D7FCE1C79A3CB1AA5FF0098FF002A
            F4C9BCCBE51BA633FF0087ADB94BA8E9C58EF1244497B88813F015E4E06CE0F1
            E6DED5ECDFB79A7D4E318B59210CA36E23B427E77CA27BC1A8F773E11E07ED47
            FC0EF53A2C92CBA189C984EFC22E5921FD1AE7388FE122E55F50DB8E5E22BCD3
            EFF4FB996CF50B2B8B1BB81CA4D6B711B452230EAAC8E0107D88CF428648CE22
            512083D46E1F379C4C24632D88E60EC47BC33FF227E4F7E64FE645DC16DE51F2
            8EA1A85BCD27A6FABBC4D0D84440A9F56EA40B12D00AD3954F4009DB359DA5DB
            9A2ECF8939F2462474BB91F7446E7E4ED3B2BB0F5BDA92034D8A5304D7157A07
            BE7F48F9DF7597EBFF00FCE3C7FCE3F693F921A04E669E3D5FCE9AE247FE22D6
            D01F494254ADB5AF201844A4D4920173F13014555F0CF6A7DA7C9DB39450E1C5
            0FA63D7FAD2F3FB22361D49FA0BD90F64B1F61E126444F3CC0E29741FD185EFC
            23A9D8C8EE40A8C630AFF9CDC8F52B8FC978ACB4CB1B8D425BEF30D8C73C56D1
            BCACB1A473CBC8AA0269CA351F4E6C7FE078611ED3329902B1CB9EDBDC47E975
            7FF04F393F92E11844CB8B2C41AE838666FE600F8BF397F20FCA3E617FCE8FCB
            26B9D0B51B782DBCC365732CF25ACA88AB6F209896665A01F067AAFB49ADC23B
            33515389271C8731D457E97C7BD9AECFCB93B534C0C6400CB09723FC3212FD0F
            D68FF9C90F24DDF9FF00F267CEBA0E9966D7FAC476D1EA3A3DB4686495E7B195
            2E3842ABB979111A3503AF2A67897B27DA11D0F69E2C9335127864790A90AB3E
            40D13EE7DF7DB5ECD9EBFB27363C62E6009445191B811222206E652883115BD9
            7E44681FF38F5F9C1AC6BBA369375F975E63D2ADB53BEB7B5B9D52EF4DB98A0B
            68E59151E695D90055404B124F419EE3A9F69FB3B0E294C67C723104D09C4934
            39017CCBF3DE93D9AED2D466862FCBE68711038A58A6231B35C52262050E6777
            EEFD9D9DAE9F676BA7D940B6F65650A5BDA5B20F8638A350888078050067CDD9
            324B248CE46C9364F997EAAC58A38A021015188000EE03601FCEB4BE52F34472
            C919F2DEAA0A31523EA73F634FE4CFA9C6B3011F5C7E61F9006933F584AFDC5F
            B69FF38B8B7B1FE42FE5DC5A8DBCB697705ADD4325BCC8D1BAAC77B708955600
            8AA8073E7CF6C8C4F6B673036098F2FEAC6FED7E93F607C4FE44C032022438C6
            FB6C324B87FD8D3F1C7CF5E57F333F9DBCE2E9E5DD4DD1F5CD4191D6D2620837
            325083C33DE3B3B578469B17AE3F447A8EE0FCF5DA7A5CDF9ACBE897D72E87BC
            B16FF0AF9A3FEA5BD53FE90E7FF9A3333F3787F9F1F9870BF299BF992F9177F8
            57CD1FF52DEA9FF4873FFCD18FE6F0FF003E3F30BF94CDFCC97C8BF6ABFE7136
            D2EAC7FE71FBF2FED6F6DA5B3B989754F52DE7468E45E5AA5DB0AAB004541073
            E7EF6DA719F6BE631363D3CBFA917E91F6021287626012041F5F3FF864DF8BF7
            DE54F340BDBC07CB7AA822792A3EA73FF31FF233DFE1ACC1C23D71F987E6BC7A
            3CF188071C8103B8BF5C7FE709AC2FB4EFC95106A1653D8CE75EBF710DC46D13
            952B080DC5C034D8EF9E1FFF00042C91C9DA771208E08F2DFA97E82FF819629E
            3ECA22408BC92E62BA45F5D670CFA1BFFFD7FB4BE7AFCA0F2E79E6EDF54B9B8B
            AD3B58312C42F6060C8C1365E713D41A0FE52B9BCECCEDFCFA18F000250BE47F
            5FF6BCEF6BFB35A6ED19F8922633AAB1FA41FD14F9CBCC5FF38FDE73D27D49B4
            87B7F31DAAD481037A37141DCC521A7D0AEC73AED27B55A5CBB64B81F3DC7CC7
            E901E1F5DEC5EB306F888C83CB697C8FE825E2FA8697A969370D69AA585C69D7
            49F6ADEE62689FE7C5C039D0E2CD0CB1E28484877836F2B9F4F9304B87244C4F
            71148469247081DD9C46BC230C49E2B52682BD0549CB00039351913CFA3CD7F3
            5FFE50AD47FE335BFF00C9D5CDA7647F8C0F71FB9D4F6C7F71F10F9333B07945
            CCCF2372762EC7AB13527140000D9ED1E44FF9C79FCE0FCC4104FE5EF25DEC5A
            5CE11D35CD480B1B331BB71F52396E387AA0753E9073ED9A0ED2F69FB3BB3EC6
            5CA3887F0C7D52BEE22375FE7507A1ECBF65BB4FB4A8E0C323134788FA6144FD
            4252A120399E0E235D393ECFF22FFCE0169D07A575F991E7496FA41BC9A3E809
            E944083B56EEE10BB823A810A1FF002B381ED1FF008264CD8D262AFE94F73FE9
            627FDF1F73E8FD97FF0002802A5ADCD7FD1C7FF1721B8EF1C03DEFD08D1347D3
            FCBDA3691A069309B7D2F43B2B7D3F4DB72CCE52DEDA358A252EE4B351540A93
            53DF3CBF519E7A8CB2CB337299323EF26CFDAFAE6974D8F4D8618718A8422220
            73A11143EC4CF296F762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB1576
            2AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC
            55D8ABB15762AEC55D8ABB15762AEC55D8ABFFD0FBF98ABB154BF52D2B4CD62D
            DAD356D3EDB52B56EB05CC4B2AD7C4060687DF2DC39F261971639189F234D39F
            4F8F3C7872444877116F16F317FCE3E793755E72E8D2DCF972E5B70B11F5EDEB
            E26290F2FB9C0CE8B49ED5EAB16D90098F91F98FD4F2BAEF62F479F7C44E33E5
            BC7E47F410F96FF35FFE719FF336FB41B9D23CB76967E637BA9E1F4A586E62B6
            E2AB2062D20B968C0A015F84B6767D8DED86823944F2930A079827E5C37FA1E0
            BB77D85ED238F8704465DC72223F3E331FBCA57E44FF009C01B87315D7E64F9D
            1204EB268DE5E4E6E4115DEF2E500520EC4085878364BB4BFE0991171D262BFE
            94FF00E2627FDF0F733ECBFF00814E497AB599801FCDC7B9FF004F2140F97048
            79BECEF227E407E51FE5CFA13796FC9763FA4EDCA3A6B97EA6F6F448829EA24D
            71CCC44F7F4B88F6CE0BB4BDA7ED1ED0B19729E13FC31F4C6BB88157FE75BE8D
            D97EC8F65F66912C38626637E297AE57CAC195F0FF009BC23C9EC79A07A4762A
            EC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55
            D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8AB
            B15762AEC55D8ABB15762AEC55FFD1FBF98ABB15762AEC55D8ABB15762AEC55D
            8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB
            15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB1576
            2AEC55D8ABB15762AEC55D8ABB157FFFD2FBF98ABB15762AEC55D8ABB15762AE
            C55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D
            8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB
            15762AEC55D8ABB15762AEC55D8ABB157FFFD3FBF98ABB15762AEC55D8ABB157
            62AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AE
            C55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D
            8ABB15762AEC55D8ABB15762AEC55D8ABB157FFFD4FBF98ABB15762AEC55D8AB
            B15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB157
            62AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AE
            C55D8ABB15762AEC55D8ABB15762AEC55D8ABB157FFFD5FBF98ABB15762AEC55
            D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8AB
            B15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB157
            62AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB157FFFD6FBF98ABB15762A
            EC55D8ABB157E7CAFE6F7E7F79F3C9DF985F9EDE40D7F44D13C83E44BEBE1A17
            E5FDEE98B7126B1A6E9404B757375785D65898C75216222A415F86819BD0CF63
            F6668F3E2D06A212965C805CC4AB8252D808C791DFA9F7EFC879A8EDAED5D769
            F2F68E9671861C44F0E33107C48445994A5F50DBA031DC11B733D57F2DBF3B35
            DFCC2FCECD2746B59D2DBC8DAEFE535979CADB4431C6D2C1A8DCDF411386B8E0
            AEDC1646422BC4915A66A3B4FB131E8BB3E5322F2C739C7C5BEF1112795D6F57
            DEEEBB33B772EB7B4A3006B14F4E3270EDB48C80E757B5D773CE745FF9C88F3D
            27FCE3AFE6DFE60EA97F6F7BE71D13CDF7FE57F2594B6893F7923DA4368A2155
            0B23446767DC1E4177AE6D33FB39A6FE55D3E9E008C72C6273DCF4E2BDFA5D01
            F174FA6F6A355FC93AAD44C83931E538E1407510E1DB9131E22796E0755493F3
            E3F326D7FE716FF333CDB7DA8DB5BFE6E7E5779825F2D6BB7E2DA031FD6A2D5A
            DA12E2D8A08C0305C701F0D0904F5C87F20E925DB38714413A7CD0E388B3CB80
            9E777CE37CFAB397B45AC8F61E7CD2901A9C33F0E46857171C624D557D32AE5C
            C3D2FF00E721BF34BCE5F97DF91FE5FF003BF95EFE1B3F30DFDE68B15D5CC96F
            14C8C9789CA61E9C8A54723E036ED9AEF677B2B4FACED29E0CA2E004AB72391D
            B70ED3DAAED9D4F67F650D4E1204FD3CC02371676F360375E6EFF9C84F38FE67
            7E7DE95F97DE7CD334AB2FCA29B4DFD0BE4FBED1A0BA8B531796B2CE617BB52B
            3C6DCA020115AF2FD9A6674749D97A6D26965A8C46473895CC488E1A205F0FD2
            79FD9D5C09EB3B5B55AED5C34D984469F86A060089F1026B8BEA1F4FDBD153CC
            5FF391BE6FF33FE40FE5979B3F2FADED748FCCCFCD6D7EDBCB7A658F14B98EDA
            EE3B8963BB95639838319FABEDC812AB22D77DF069BD9CC183B4F362D4132C38
            60664F2B140C458ADF7E9566253ABF69B519FB2B066D3011CF9E62006C6A5641
            346FD2787A834242FBD2DF34FE7F79EF52FF009C6FFC99F3EF94F5BB7D0FCDFE
            79F32E99E58F30EACD6705D08A761776F7722DB4ABE9A969ADC481683E1341B1
            AE5BA4F67F4D0ED6D469F344CB1E384A711646DE9311637E52AF7B4EB7DA3D56
            5EC8D2E7C13E0C99B2471CA540D6D31222276DE51B1B72475FFE6F7E6F7E57F9
            8FCFDF961F983AEE95E6CD5D7F2F758F38FE5D79F2CAC16C6479B4FB7B8710DE
            5982D0D41B767A2D694152C1FE0863EC7D0EBF162D569E12847C68E3C9027885
            488DE32E7FC407EAADE59BB73B43B37267D2EA671C921827971E411E124C448D
            4A3F4FF093439575E2F49A7FCE2F7E6579C7F3167B3D47CD1F9E1A0F9CEE6F34
            17BDBEFCB7B2D32D6D2FF4E94CD0A09669A121888F9702388157194FB51D9BA7
            D144C7169A58C09D0C8644C65B1D803DFF00A1CAF64FB4B51AD90966D5C72130
            B38C4631944D8DC91DDCBE2F6BF317E7A7947CBBAEF9A3CBADA5798B5AD4BC94
            B6F379B068FA54D791D85B5CDBA5D25C4D227C213D36AD055CF17E2A78B534BA
            6EC1CF9F1432F14231C97C3C52113220F0D01DF7F0DC59DDDD6A3DA3D361CD93
            0F0CE52C55C7C3032110409024F2AA3EFD8D0D8A335AFCE9F28698F631E996DA
            C79CA4BCD1E0F3048BE5BB09350FABE957409B7BC9CAF10AB285628A2B23004A
            A1A643076267C9664638EA461EB908DCC7388F7753C877B6E7EDDD3E3AE012C9
            7113F444CAA07948FBFA0FA8F40DFF00CAEAF24DC7987CABE59D1DB51F31EA3E
            71D32CB5BD15F49B292E603A5DF4CD02DECD20A08A28D97F78CF4E3551F6885C
            7F90F503164CB3E180C72313C4403C5117C207527A573F723FD1069659F1E087
            14E5923198E1892382448E2279002B7BE5B7534C1BCFFE7AD6E4FCE7F277E5B5
            9DE7993CBBA1268F71AFEB9AC68B656B28B864BAB586159EE2EE29962B4883B9
            9DD541A955A8199DD9FA0C63B3F26A4884E5C423112276D89342245CCEDC23DE
            5C0ED2ED1C87B4B1692272423C26729440DFD510013206A037E3237DC335F2E7
            E75F93FCCDABE8DA5DADAEB5616DE69F5BFC1BE60D474E9AD74ED67D14695BEA
            53B8DF946AD227354E680B2721983A9EC3CF831CA64C498571C4481942F6F50F
            7EC6AE8F3761A5EDED3EA324611130277C1294488CEB7F493E5B8BAE21BC6C21
            340FCF2F2EF9B7CB9379A7CABE58F36798B49596082CE5B3D264ADDC92897D41
            6E64644716ED1324AE5822BD13916DB2CD4760E5D36518B2E4C7096E4DCB9557
            3AFE75DC473237AA6AD27B45835983C7C10C9386D5503EABBFA6EAF86AA47903
            B5DBD0BC9FE6ED1FCF1A05AF98B43370B677124F6F35ADE40F6D756D736933DB
            DCDBDC41200D1C914B1B2329EE36A8A1CD6EB747934994E3C95628D8360822C1
            0473041B0ECF41AEC7ADC232E3BA362883190312411289DC104105F24FFCE40F
            99BF3EFC97F985E46B4F28FE65E9DA5796BF347CC965E5DD0B489745B6B8934D
            69638639269669559A5065667A6D40695DB3AEF67B4BD99AAD2E539B0994F0C0
            CE47888E2AB34003B6DB3C67B4DABED4D1EAB17839C4619F246118F044F05D46
            C92093B9BFB181F9C7F357F37BCB1F9AE7F2C3CC3FF3901E5EF21C1A3F952D35
            2BDF366A3A1D9B5BDFDFC928568E389E850B23F2003528876DF361A3ECAD067D
            17E6B1E927938A640889CAE31F7FC3ED7035DDADDA1835FF0094C9AC8E211C62
            466611A94AC6D446C4837CFF008793D3EFFCFDF9C1F98BF9957DF947F961E6ED
            2BCB16BE41D134BBDF3E7E68CDA6C5A83DE5E6A16F1CD125959BB98552457E54
            63B51BE21401B550ECFD068B48357AAC7299CB290863E231E111247AA5CEC57D
            DB776D72F687686BF592D169320C6314626797844B8A52008E089B146FAF71DC
            6DC50EF37FE7DFE627E50FE79F90BC91E76F305B7987C90BE5CD31BF30B588B4
            F86D447757F713DA7E93250130C6937A5C97971E3500722333749D81A5ED2ECE
            CB9F040C3271CB807113B4403C1E648BAEB7D68381AFF69357D95DA9834F9E7C
            78BC38F887840DC931F12C7D201E1BE95600E2214EE7FE7233F3262D035FD0B4
            B934FD43F30FCCDF9CDABFE5D790AEAFA011DA69F616ED6EAB3CC90A8F54C3EB
            0156A93CB93720BC58C7D9CD21CB0C92B1861A68E598077948DEC2F95D7D942A
            EC09FB51AD8E2C98E1C32CD3D54B0E33214231F4D13C237A3203E366EA89B5EF
            E6CFE6F7E56798FF00313F2C7F303CCFA779CB584FCBAD5BCEBF975E7AB6D3A2
            B097EB1636D3B1B7BAB38F94345781D9695D9472279D1298764E87B43161D569
            E071C7C68E3C9032321522378C8EFF00C43E7E5BD993B6BB43B332E7D26A7247
            2CC609E5C7938444DC41DA5103879C65F088BBE2A8F4BB5FCEBD57CB9FF38B1A
            77E75F99234D6B5E4F2E5ADF5C46A8B0C7717D772A5B43C9630A150CB2AF2E23
            615A66B27D890CDDB27458FD30E323BEA20711E7D681AB7751EDD9E9FB123AEC
            BEA9F003DD7291111CB90B22EBA3CDED3F31BF3EBF2DB57FC9BD7FF33FCC3A3F
            9AFCA3F9C7A959E8FAA68769A6A5849E5EBDD5143DA243708C5A654A9E664AEC
            AC06FC5F3653ECDECDD6C3518F4B09432600640991978823F558E97D2BBC1EF0
            EAB1F6976AE83269B2EAE71C98F5121131111138A53FA4090E75D49BE440E852
            DB5FCDDFCD6FCD54F3379E7CBBF9ABE51FC8BFCABD1F5E9FCBFE53BED76DADAE
            27D62E2D979969E5BD748E312AD5808CF20030A3702ED6CBB1F45D9E6183260C
            9A9CF2809C84490200EDB08EE6B96FEFDAE863C7B6F5BDA427A9C7A9C5A5D3C6
            7C1032113E250BDCCF6F50DFD3B8DC6FC3C47AB7967F35F5DBBFF9C83F3DF92F
            50F3059DE7E5FF00977C8B61E61B2BA8A2844664945BBCB7427404B46E923301
            C8AD3A66AB55D938E3D978B34604659E53022CFF004AA347AEC3A5BBBD2F6C65
            976B65C12983863844C6C3FA372B1D0827AD77301FF9C62FCF9F3FFE63F9D3CC
            3A37E601892CFCCFA29F37FE5BDB25BC76ED06951EA77361244C5114CBB84E25
            8934526A6A733FDA8EC1D2E8B4F09E9F9C25E1E4DC9B9708903E5FB5D6FB27ED
            16AB5FA99C353CA71F1318A02A0266047217BF2E7605D97D23E6EFCD8F2F7943
            CC767E519F4CD735DF33EA3A6BEADA7E8BA269F25ECD2DB472FA52302A42A713
            D4BB28E82BC88079BD1F6465D4E23984A1180970932970806AFF00156F51ADED
            AC3A5CC3018CE592513211844CAC0347C87C48F9A5EFF9DDE4B9344F2CEB1A4C
            7AB798AEBCDED769A1796B4CB1964D51DF4F6E17CB25B3FA7E89B57F82532150
            AD41524AD6C1D87A8F12709F0C063AE2948810F57D3477BE2E62AD81EDED31C7
            8E70E299C97C318C4F1FA7EAB89AAE13B4B8AA8EDD4206F7F3FF00C856BA5796
            B53863D6B549FCD7777DA6695A0596993CBAA0D4B4DDAEAC26B321648A68D810
            4380050B5787C59643D9ED4CA73893188801232321C1C32FA6425C8C4F97BB9E
            CD33F69B491C78E604E5E2194444425C7C70FAA26357190F3A1D6EB766DE73F3
            F689E47B5D264D4A0BFD4352D7EEBEA5E5FF002E6976AF79A8DECE23699D2181
            3B471A33BBB154503E261515C0D1767E4D5CA422408C45CA523C3188BADCF99D
            801B9EE761AFED3C5A28C78C48CA66A318832948D13B01DC01249A88EA5E49E4
            9FCECB6B9D3FF31FCC1E617D566B5B5FCC03E59F277970E9CC9AAFA8749D3A61
            A6A5A2A2BB4AB33CECC5C9000662FE9A8236FADEC3909E1C78F86CE1E39CB8BD
            1F54871F172AAE1E5E42ADD3E87B7A32866C9938ABC6F0E11E1F5DF044F008D5
            DDF11DFA59BE116CAE6FCF6F255B68F61AADCD9EB905D5F79824F2AB7970E9B3
            36A70EB296B25E259CB6C9C8F2922405194943CD0F2E24B0C51D81A896430060
            40871F1710E030BE1E212F23CFAEC76BD9CB97B43A68E313226099F87C3C278C
            64AE2E13117CC7222E3B8375BB1FD7FF00E721F48D3BCB7A5EBFA47947CC1AB5
            C5C79BAD3CA1ADE81259BDBDF69B7934D02491CF110C0C8639D1E15525642CA0
            38AED91A7F67273CB2C73C908818CE412BB8C800791EEB0448FF000D1D9C6D4F
            B4D8F1E18E48639C89CA31CA355284891763BE8831ADA5605B298FF3AFCA0DE6
            2BCF2C4F69AC58EA1A369B1EAFE689EE6C5E3B5D1ACE5B03A82CBA8DC54A41F0
            294A1352E0A8042B118A7B0F3F84328312252E18D4B79CB8B82A039CB7DFDDBB
            97FCBFA6F18E22240C63C532624471C7878EE72E51DB6EFBF71447953F38BCAD
            E6CD6AC74286C35BD0AF35CB29352F2ABEB7A74D6116B1670F1324D62F27DBE0
            B223946E320560DC38D488EAFB17369B19C84C64226A5C32123027909775EE2C
            58B1576CB47DBBA7D4E518809C6528F1438E2622711CCC09E7560906A5441AA7
            AB66A1DCBB15762AEC55D8ABB15762AFFFD7FBF98ABB15762AEC55D8ABB157E6
            E79A7F2A3FE720BF2A3C81F98DF95BF973A2D879C7F2B7CE17D773DAEA764DEA
            6BFA669BA8D12EED56CE69604B86F4C155E0C49A96DB9513D274BDADD99DA3A9
            C3AAD4C8E3CF00051FEEE528EF13C401E1DF7DEBBBA6FE5DA9EC6ED5ECBD266D
            1E9623269E64D11BE48425B4A3C248E2DB6DAC9DCF5F4CF61FCAEFCCBF2BEABF
            95DF9A9F921A1DABBD97E5D5A792758F24F9D4369B7E2DA2613C3713AC2CEA93
            730A654E6082B415E478E04BB5347A8867D2EBA477CC7209E3F546CEC40BE9FC
            D35BDF96FB18764EB74F3D3EAF4111B6018E50CBE99D0DC135B095D710BDAABA
            EC4517FCE29F9D9BC89F957F973A9EB16B71A6B79D6F3CEDF9BDABD85CBDB4AB
            74D184B78F4F6F4C39F80B2F2A2D1806A74A641F6AF4FF0099CFA98C48978631
            E2045ED7678B7EFADBBB671E3EC76A3F2DA7D34A408F14E5CD2068F15003876F
            E6D8BDA8EF5DC175FF00F9C5AF3EE97A27FCE43F923C953C5A9794FF0033E0D0
            2F7CB177AD6A6F35E8D4B4FBC827BDFACC8E95FDEFEF5B99A93C501C960F6A74
            D9326933E7DB2613312118FA786512235EEF4EDEF6BD4FB21AAC78F59834F471
            E6F0CC78A46F8A12129F16DCE5EADFAD46D3DF3FFE5B7FCE457E6AFE53BF903C
            CBE5BF29E8B73A45F6892E833D86A333FAD1D9FA8970672EAC1485E04506F539
            4F67F69F65767EBBF318E79242425C5711B5D115F6B91DADD91DAFDA9D9B2D2E
            5863891C3C2448EF40837CFC931BDFCB4FF9C85D0BF32BF3D754FCBCB5F2BDAE
            93F9C12580B6F34EAF7B37ABA747696B240648EDA08D98C80CEC5795541515A8
            A8CAA1DA7D979749A58EA0CCCB05FA6207AAC83449E9B7BDBF2F6576B62D66AE
            7A5F0C0D470D4A44DC78411600077F51ABB1606C792013FE712F52FD21F92BE4
            B9F5B9D7F2D7F2BB45D52E2FF5ED3AEDB4FD56EB5ED5667926688440B4680842
            A799216A95EE67FE8B61C1A9CC223C6CD28811238A031C050BEF3CEFCF76B1EC
            764E3D2E1333E0608C89903C339649924D5721F4D6FCB6F330FD43FE719BF35B
            45F20EABE42F2B5BE9BAA695E5FF00CD8B6F3B79056FB51225934B48278CC170
            E63A2BA911576DCB3B666E3F69B4597531D465321296038E751FE2B06C797D5F
            20EBF27B27AEC3A53A7C222630D48CB8EE5FC02328F09DB6AF4FCE45E9773F91
            BF9A3E7CD63F303F323F332E7CBF6FE71D4FC85AAF937F2FFCA7A2C933D9D8AD
            FDBCE9EADCDD4CAACCE5E77068A45189AEC146B21DBBA3D1C3169B4C26718CB1
            C9394AAE5C246C223A6C3BB97C5DA66F6775BAE9E7D4EA8C065961962C718DF0
            C7884A8CA4473B91EFD8FC138FF9C73F227E6CFE5DC7A2796BCD9F97FE49D234
            4D27497B29FCDFA44C64D5EE9D595A313111AF20C455AA7B0CA7DA3D7E8B5BC5
            93166CB29195F04BE81EEEE72FD99ECED768447166C38A318C48E38FD67DFDFE
            687B3BDFCC7B5FCE9FF9C8F83C87E59D1FCC2DA93F966D8DCEA7A8B58AD8DC36
            8A8239E58C5B4FEBC2035595486F86801E555B270D24BB3B447513942BC43518
            F1710F10EC0D8E13DC797CB7C3C1935B1ED4ED01A6C709F11C42E5231E13E147
            723865C51F21476AEB60E3CABF963F989F935720F90B4ED2BCF506B1E54F2FE8
            1A936A77F269AD69A86816F2DB477407A371CEDA55979346A79A91F0D6B98FAB
            ED4D2769C6B512963E1C9390A8F15C721078798A90AE7C8F573747D91ABECA97
            169C472F163C7097148C2A5881025CA5E93C5B8BB1D138FCAAFC98D5FF002E3C
            D7E59BA92F2DF51D2342FCB7B6F2BDC5F8622593521A9CB7D70C9111F0C47D5F
            86A6A05076CABB5BB6F1EBB04C511296633AFE8F0088DFBF6DDB3B17D9FC9D9D
            A984AC18434F1C77D7884E533B7F377D997799FF002EF50F32FE644DAE4D2A41
            E5BD43F2EF58F295E5C46F4B94B8D4AF2D655644A7411C4E6B5EB4CC2D2F6943
            0690406F319A39077546247DE43B0D5F65CF51ADF109A81C13C67BEE7289DBE0
            0B02F2FF00E5FF00E666A31FE50794BCDDA568DA47973F26AF2CEF9BCC5A7DFB
            CF36B336976335858882D4C11FD59184BEA4C1D89A8E09507966C351DA3A381D
            466C3294A7A8047098D0809C84A572B3C476A8D7BCBADD2F656B2634B8334631
            C7A620F1465666611308D4784708A372BF70EF49ED7F29FF0031345FCA1FCA4F
            26476B6FAD8F295ECCFE7DF26DAEAF36951EAB6F28BAF4916FE14E45619A68E6
            68D805938D18EC01BE7DAFA4CBAFD467B31E3038266227C0455FA0F780620F38
            DB8D87B1359A7ECDD2E9C012F08FEF2026602637FE302E81225C2769551643F9
            49A379E3F2DEE3CBFF0097F71E5BD360B2D7F58F36798FCC1716134F7167A658
            3DCA49616F6F3C891727792E9540750C511DA9B1A6376BE6D36B84F502722631
            C708D800CA54788902F60237B6D640737B1B0EAB4071E9A58E204E596723124C
            611B061189205926400B00F0C64534FCEEFCB3F32F9FBCCFF91DAB6802D4DA79
            03CE969AEF983EB12FA6C2D2178D98C4389E6D44341B653D87DA7874787530C9
            7797198C687520F3F9B67B43D939B5D974B2C5558B34672B35E98904D79ECF2A
            FCC7FCA7FCD67FCF8D67F343CA1E49F27F9E746D57CB56BA2AE9BE699BE08A48
            E4491E558BD36A30F4F8835E8C736DD9BDAFA21D9B1D2E6CB931CA3332B80F7E
            D7DDBFD8EABB53B175A7B525ACC38F1E489C621590EDCC1BAAE7B7DA531D4FF2
            CFF3BBC9FF0098973F9C1F96369E58BED57CF7A0E9965F991F97DA94F3416B15
            FD94114424D3AE23550510465473A7ED1A3721C2AC5DA7D9DA9D28D1EA8CC471
            CE471E4001263224FAC77EFD3CB956F664ECAED3D36AFF003BA518CCB2C2232E
            3913C2251007A0803615D7CF637E9137FF0091BE69FCC6FCC0F30F987F32F4FD
            2ACF46F3A7E5445E53D72DF4DB869CDB6B3F5F4BBF52DD65404AC2C8244663F6
            80EBD7238FB77068B4B0C7A53232C79F8C58AB87098EF5DF747C939BD9DCFAFD
            64B2EA84447269BC39709BAC9C42571B1FC263609EA073794795BFE7153F3434
            BFCADB2B7B8D634987F36BC99F9912F9EBCA7A94F34B736379586D11E3BA7081
            D7D67B7E649526AA01A72246DB55ED5E8E7AC244647064C3E148000486F2E43C
            84AB9F5F274DA2F6375B8F4204A51FCC63CFE2C0926513B43EA357BCA37CBA0B
            AB353D93F25BF36BF30B58FCC4FCC7FCCC8F40D27CD7A97E5EEA9E48F20F9534
            89E496DEDCDF413A9B8BAB975EACF33014E5F0B1AD388075E3B6B43A2861D369
            78E58C668E49CA4373C246C07B80EEE5E6ECF27606BB5D3CFA9D5704724B04B1
            638C49207103BCA5EF91EFD8F920FCB3F945F9D5E63FCA0BBFC83FCC7D1BCB7A
            179362F2DAE9FA4F99F4CBD9AEAF45FD9CF0CF64F2C242A14F523AB814A8141D
            727AAED7ECFC3AE1AFD34A72C9C76624011E1208951EFA3B234DD8BDA3A8D01E
            CED54611C7C1425124CB8A244A163BAC6FDE8AD1FF0028FF003DFCEDADFE5169
            FF009B93F96B4CF287E4BDFDB6A705CE893CF7175AEDF69CAA96534892A058D4
            70ABD4293C9E8BF10E11CDDAFD9BA5C7A896904CE4D4023D40018E32FA86DCF9
            EDCF90DF6DCE0EC5ED5D5E4D3475A6031E9C895C092724A35C24D8DB96FCAEE5
            B6E38607E65FF9C6BFCDDD0BCA9E7CFCA7F2669BE4FF0039FE59F9C3589F59F2
            C5D6B6F241A9F97AE6E4042D1F28E442638C70574F88D58D17915CCFD37B4BA1
            CD9B16AF34B263CD0888CB8778E403BFAEE77A3E5CEADD76A3D94D760C197478
            238B2609CCCA1C5625889DB6BB1B476B1E676B2139D47FE71EFF003734FB8FCC
            3B9F2F9D1EE2E7CC7F94DA379074D98DDB22B5D431D95A5FB7C7102A9E8C5314
            622A4F1D81E94E3F68B43318864E2023A89E53B742652875E76637F16DC9ECC6
            BE1E2F87C078F4D0C3CF99A8467D39708957C13EF2D7FCE2EEAFF963F985F923
            E72F236A573ABA796ACEE349FCC68B58D4E5913EA93DB2C43F47C4C9F0A24924
            B208C102BC76EB98FA9F6A71EBF4BA9C39C08F1912C7C31EA0DFA8F7D088BF7B
            95A5F64B2767EB34B9F4F232E0063938A479550E115C8132970F206A833BF39D
            FF009B34DFF9C93D1AEFCA1E5EB3F345F27E59DEADDE91777FFA399A06D62DFE
            286730CCBC95F8D558005791AF2001C1D163C193B224334CC078E2888F16FC07
            98B1B55F2EB4E6F6865CF8FB6E070406497E5E5B19706DE24791A96F75CFA5F5
            A042E83F95BF98DE42D5345FCC4D26C749F3479BEFA4F333F9EBCA9F5E92CED7
            8F997528753A699752C2E01B6920443EA20F51791F84D064F51DABA4D6425A69
            994318F0F825C367F75130F5C41FE2049D8FA7CD74FD91ACD14E1A9C62393213
            938E1C4623F7D3193D1220FD0456E3D43B915E56FC9DF37E99E6EF2179C35693
            4F37CBE6FF0035F9BBCE7676B33BC366FAF69CD656D6D68CF1A198461630EC55
            6A7935321AAEDAC193065C30BAF0F1638123797872E2265BED7BD0DFA05D2F60
            EA31EA70E7918DF8B972E4009A1E240C2318EC2EBD3668752F43FCCCF2AF9A6E
            FCC9F979F981E4EB2B4D6F58F20CFA9473F966F6E8D925ED9EAD6CB04C62B9F4
            E55496268D19792F165E6390A8CD7765EAF0C70E6D3E62631CA23EA038B84C0D
            8B162C1B375E4ED7B5B459E79F06AB0012962320624F0F146628D1A3EA040AB1
            557BBC6F51FC97F3F6BDA6EB9ACEB9A4E8D71AFBFE64B79DED3CA516AB77059D
            DD85C6856FA54B62DA8411C72C73C747E32FA7C4B254A84734DCE2EDAD2E19C6
            18E5210F07C3E3E106424266625C0490627F9B77479D87499BB0F599B1CA738C
            0E4F1FC5E0E2908CA271881871800890FE770D123954B697E8DF9557909FCBDD
            474EF23D9F91A6D23CF47CC5E66D34EB336AF2CB6F1E897BA747335C4CB56939
            4D1A840480A2BCBB0C4CFDAD13E2C6594E412C5C113C021BF1C64450E9B137DF
            D1CFD3F644878328E2188C72F1C8719992382500788F5DC0AEEEAB3CD9F95FE7
            3BB9BF31B58D1ADEC6F2FEF7F30BCAFE75F2BE973DC9812F22D06D74A49ADE59
            846FE8348D6720525587D92763B3A4ED4D3C46184C90061C98E440BE1F10CE88
            17BD71046BBB27532F1A78C03239B1E58826B8BC310B04D1E1B313D0A3A7FCAA
            D7FCCF3FE7EBEB42DF408BF38BCB7A4E9762D0CDF5992CE7874B9ED6E04A5047
            CD62966DA868E2BD2B901DAD8B00D2085CBF2F3913B5583304573AB03E093D8D
            9B3CF5929D43F338E111FC5C24425137CAC032EFDF7E4A76BE5BFCDAF31F997C
            8DE64F36797B41D0E7FCAAB0D524D3E0B1D4DEE535CD5EF6C4D8C657FD163369
            6BC59D8F2E4E0951C68B5267A9D0E0C3971619CE43398DDC6BC38465C5FCE3C7
            2E43A0E7BEEC61A4ED0D466C3973C2113A712238644F899251301FC23821449E
            B2B2072167BF68B36AB71A36933EBB670E9FADCF67049AC585B4A66860BA68D4
            CD147290A5D51EA0350546F9CF67108E490C649882689D8917B123DCF4D80CE5
            8E272002440B00D806B700F5DD33CA9B5D8ABB15762AEC55D8ABFFD0FBF98ABB
            15762AEC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC552FB6FD15F
            5ED4BEA7F54FD2558BF4C7A3C3D7AF0FDCFAFC7E2FB1F67976E9B6592E3E18F1
            5F0EF5DDE75F1E74D71E0E2970D716D7DFE57F0E5698656D8EC55D8ABB15762A
            EC55D8ABB15762AEC55D8ABB15762AEC55D8ABB15762A979FD15FA556BF54FD3
            7F546E15E1F5AFAAF31CA9FB7E9F3A57B569DF2CF5F075E1BF85FDD74D7E8E3E
            9C55F1AFBEAD30CADB1D8ABB15762AEC55D8ABB15762AEC55D8ABB15762AEC55
            D8ABB157FFD9}
          HightQuality = True
          Transparent = False
          TransparentColor = clWhite
        end
        object DBText1: TfrxMemoView
          Left = 5.426776450000000000
          Top = 64.222084200000000000
          Width = 398.959627740000000000
          Height = 17.378278940000000000
          DataSet = dbColigada
          DataSetName = 'dbColigada'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'CNPJ: [dbColigada."CGC"] | I.E.: [dbColigada."INSCRICAOESTADUAL"' +
              ']')
          ParentFont = False
        end
        object Label30: TfrxMemoView
          Left = 4.134805820000000000
          Top = 30.557500050000000000
          Width = 469.965657850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[dbColigada."RUA"], [dbColigada."NUMERO"] | [dbColigada."BAIRRO"' +
              ']')
          ParentFont = False
        end
        object DBText26: TfrxMemoView
          Left = 6.001893640000000000
          Top = 4.206616889999999000
          Width = 467.724396560000000000
          Height = 24.937338940000000000
          DataField = 'NOME'
          DataSet = dbColigada
          DataSetName = 'dbColigada'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[dbColigada."NOME"]')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          Left = 7.559060000000000000
          Top = 105.826840000000000000
          Width = 69.335477850000000000
          Height = 17.858279250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Homepage:')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 75.590600000000000000
          Top = 105.826840000000000000
          Width = 126.028427850000000000
          Height = 17.858279250000000000
          Hyperlink.Value = 'www.eletromei.com.br'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'www.eletromei.com.br')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 7.559060000000000000
          Top = 162.519790000000000000
          Width = 15.118120000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            #193)
        end
        object Memo4: TfrxMemoView
          Left = 8.338590000000000000
          Top = 201.315090000000000000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Memo.UTF8W = (
            'Atte.: Sr.(a)')
        end
        object Memo5: TfrxMemoView
          Left = 387.291590000000000000
          Top = 324.039580000000000000
          Width = 54.897673250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Vlr. Unit.')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 442.984540000000000000
          Top = 324.039580000000000000
          Width = 62.456733250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'N.C.M.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 506.457020000000000000
          Top = 324.039580000000000000
          Width = 62.456733250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'ICMS')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 570.709030000000000000
          Top = 324.039580000000000000
          Width = 62.456733250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'IPI')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          Left = 634.961040000000000000
          Top = 324.260050000000000000
          Width = 111.590623250000000000
          Height = 17.778909120000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Total c/ Impostos')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Left = 558.457020000000000000
          Top = 204.094620000000000000
          Width = 59.467125020000000000
          Height = 20.738281110000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Revis'#227'o:')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Left = 6.047244090000000000
          Top = 258.346630000000000000
          Width = 72.188976380000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Tel .........:')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 6.047244090000000000
          Top = 281.023810000000000000
          Width = 72.188976380000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Email .....:')
          ParentFont = False
        end
        object Memo14: TfrxMemoView
          Left = 207.874150000000000000
          Top = 258.346630000000000000
          Width = 45.834360310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'CNPJ:')
          ParentFont = False
        end
        object Memo15: TfrxMemoView
          Left = 78.370130000000000000
          Top = 236.448980000000000000
          Width = 653.046091050000000000
          Height = 20.779855940000000000
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[dbRelMov."RUA"], [dbRelMov."NUMERO"] | [dbRelMov."CIDADE"] | [d' +
              'bRelMov."CODETD"]')
          ParentFont = False
        end
        object Memo16: TfrxMemoView
          Left = 78.149660000000000000
          Top = 256.787570000000000000
          Width = 120.132361050000000000
          Height = 20.779855940000000000
          DataField = 'TELEFONE'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."TELEFONE"]')
          ParentFont = False
        end
        object Memo17: TfrxMemoView
          Left = 256.008040000000000000
          Top = 258.346630000000000000
          Width = 184.384371050000000000
          Height = 20.779855940000000000
          DataField = 'CGCCFO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."CGCCFO"]')
          ParentFont = False
        end
        object Memo18: TfrxMemoView
          Left = 79.370130000000000000
          Top = 281.023810000000000000
          Width = 248.636381050000000000
          Height = 20.779855940000000000
          DataField = 'EMAIL'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."EMAIL"]')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 449.457020000000000000
          Top = 281.023810000000000000
          Width = 45.732266380000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Email:')
          ParentFont = False
        end
        object Memo20: TfrxMemoView
          Left = 495.370440000000000000
          Top = 281.023810000000000000
          Width = 245.669291338582700000
          Height = 20.779855940000000000
          DataField = 'EMAILUSUARIO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."EMAILUSUARIO"]')
          ParentFont = False
        end
        object Memo21: TfrxMemoView
          Left = 449.457020000000000000
          Top = 258.346630000000000000
          Width = 79.748036380000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vendedor :')
          ParentFont = False
        end
        object Memo50: TfrxMemoView
          Left = 83.149660000000000000
          Top = 200.315090000000000000
          Width = 396.038051050000000000
          Height = 20.779855940000000000
          DataField = 'CONTATO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."CONTATO"]')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 26.078705980000000000
        Top = 396.850650000000000000
        Width = 745.701269000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = dbRelItens
        DataSetName = 'dbRelItens'
        PrintIfDetailEmpty = True
        RowCount = 0
        Stretched = True
        object DBText3: TfrxMemoView
          Left = 1.511811020000000000
          Top = 3.000946820000024000
          Width = 28.724409450000000000
          Height = 16.100797800000000000
          DataField = 'NSEQITEM'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."NSEQITEM"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 30.015770000000000000
          Top = 2.779530000000022000
          Width = 40.062999450000000000
          Height = 16.100797800000000000
          DataField = 'QUANTIDADE'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."QUANTIDADE"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 70.590600000000000000
          Top = 2.779530000000022000
          Width = 71.811023620000000000
          Height = 16.251968500000000000
          DataField = 'CODIGOPRD'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            '[dbRelItens."CODIGOPRD"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 142.866141730000000000
          Top = 3.000000000000000000
          Width = 243.779527560000000000
          Height = 16.100797800000000000
          StretchMode = smMaxHeight
          DataField = 'NOMEFANTASIA'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '[dbRelItens."NOMEFANTASIA"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 387.291590000000000000
          Top = 2.779530000000022000
          Width = 51.401589450000000000
          Height = 16.100797800000000000
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelItens."VALORUNITARIO"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 442.960629920000000000
          Top = 2.779530000000022000
          Width = 62.362204724409450000
          Height = 16.100797800000000000
          DataField = 'NCM'
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelItens."NCM"]')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Left = 506.456692913385800000
          Top = 2.779530000000022000
          Width = 62.740179450000000000
          Height = 16.100797800000000000
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelItens."VALORICMS"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 570.709030000000000000
          Top = 2.779530000000022000
          Width = 62.362204720000000000
          Height = 16.100797800000000000
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelItens."VALORIPI"]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 634.961040000000000000
          Top = 2.779530000000022000
          Width = 108.094539450000000000
          Height = 16.100797800000000000
          DataSet = dbRelItens
          DataSetName = 'dbRelItens'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            
              '[<dbRelItens."VALORTOTAL">+<dbRelItens."VALORIPI">+<dbRelItens."' +
              'VALORST">]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 1356.851270000000000000
        Width = 745.701269000000000000
        object Line4: TfrxLineView
          Top = 20.401902939999900000
          Width = 747.001427320000000000
          Color = clBlack
          Frame.Typ = [ftTop]
        end
        object SystemVariable4: TfrxMemoView
          Left = 680.315400000000000000
          Top = 3.779530000000022000
          Width = 60.196574310000000000
          Height = 17.000325940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[Page#] de [TotalPages#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Height = 366.614410000000000000
        Top = 967.559680000000000000
        Width = 745.701269000000000000
        Stretched = True
        object Shape1: TfrxShapeView
          Left = 0.779530000000000000
          Top = 2.779530000000022000
          Width = 746.551663250000000000
          Height = 28.558128680000000000
          Fill.BackColor = clBtnFace
        end
        object Memo30: TfrxMemoView
          Left = 3.779530000000000000
          Top = 7.559060000000045000
          Width = 77.752491160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Vlr. L'#237'quido:')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 224.858380000000000000
          Top = 7.559060000000045000
          Width = 32.398131160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '+ IPI:')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 377.953000000000000000
          Top = 7.559060000000045000
          Width = 36.177661160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            '+ ST:')
          ParentFont = False
        end
        object Memo33: TfrxMemoView
          Left = 532.913730000000000000
          Top = 7.559060000000045000
          Width = 73.972961160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Total Geral:')
          ParentFont = False
        end
        object Memo34: TfrxMemoView
          Left = 82.708720000000000000
          Top = 8.559060000000045000
          Width = 115.653599450000000000
          Height = 19.880327800000000000
          DataSetName = 'dbRelMov'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelMov."VALORBRUTO"]')
          ParentFont = False
        end
        object Memo35: TfrxMemoView
          Left = 257.008040000000000000
          Top = 8.559060000000045000
          Width = 81.637829450000000000
          Height = 19.880327800000000000
          DataSetName = 'dbRelMov'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelMov."VALORIPI"]')
          ParentFont = False
        end
        object Memo36: TfrxMemoView
          Left = 414.748300000000000000
          Top = 7.559060000000045000
          Width = 81.637829450000000000
          Height = 19.880327800000000000
          DataSetName = 'dbRelMov'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelMov."VALORST"]')
          ParentFont = False
        end
        object Memo37: TfrxMemoView
          Left = 608.504330000000000000
          Top = 8.559060000000045000
          Width = 134.551249450000000000
          Height = 19.880327800000000000
          DataSetName = 'dbRelMov'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelMov."VALORLIQUIDO"]')
          ParentFont = False
        end
        object Memo38: TfrxMemoView
          Left = 3.779530000000000000
          Top = 38.574830000000020000
          Width = 81.532021160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Acabamento:')
          ParentFont = False
        end
        object Memo39: TfrxMemoView
          Left = 22.677180000000000000
          Top = 61.252010000000040000
          Width = 716.598869450000000000
          Height = 19.880327800000000000
          StretchMode = smActualHeight
          DataField = 'HISTORICO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."HISTORICO"]')
          ParentFont = False
        end
        object Memo40: TfrxMemoView
          Left = 22.677165350000000000
          Top = 110.622139999999800000
          Width = 716.598869450000000000
          Height = 20.031469210000000000
          StretchMode = smActualHeight
          DataField = 'OBS'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."OBS"]')
          ParentFont = False
        end
        object Memo41: TfrxMemoView
          Left = 6.047244090000000000
          Top = 139.992270000000100000
          Width = 210.036041160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Condi'#231#245'es Gerais de Fornecimento')
          ParentFont = False
        end
        object Memo42: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 6.047244090000000000
          Top = 162.669449999999700000
          Width = 144.102140310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Prazo de Fabrica'#231#227'o:')
          ParentFont = False
        end
        object Memo43: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 6.047244090000000000
          Top = 185.346629999999900000
          Width = 170.558850310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Condi'#231#227'o de Pagamento:')
          ParentFont = False
        end
        object Memo44: TfrxMemoView
          Left = 6.047244090000000000
          Top = 205.905521569999900000
          Width = 45.834360310000000000
          Height = 20.779855940000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Frete:')
          ParentFont = False
        end
        object Memo47: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 150.283550000000000000
          Top = 162.669291340000100000
          Width = 587.338946380000000000
          Height = 19.880327800000000000
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              '[dbRelMov."PRAZOENTREGA"] DIAS '#218'TEIS AP'#211'S RECEBIMENTO DE SEU PED' +
              'IDO E DEFINI'#199#213'ES T'#201'CNICAS.')
          ParentFont = False
        end
        object Memo48: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 177.637910000000000000
          Top = 185.346629999999900000
          Width = 115.653599450000000000
          Height = 19.880327800000000000
          DataField = 'PAGAMENTO'
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."PAGAMENTO"]')
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 3.779527559055120000
          Top = 91.063080000000010000
          Width = 77.752491160000000000
          Height = 18.179539300000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Observa'#231#227'o:')
          ParentFont = False
        end
        object Memo49: TfrxMemoView
          Left = 52.913420000000000000
          Top = 205.771799999999900000
          Width = 45.834360310000000000
          Height = 20.779855940000000000
          AutoWidth = True
          DataSetName = 'dbRelMov'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelMov."FRETE"] - [dbRelMov."TRANSPORTADORA"]')
          ParentFont = False
        end
        object Memo45: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 6.047244090000000000
          Top = 227.448980000000000000
          Width = 178.117910310000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Fatura M'#237'nima: R$: 300,00')
          ParentFont = False
        end
        object Memo46: TfrxMemoView
          ShiftMode = smWhenOverlapped
          Left = 6.047244090000000000
          Top = 249.448980000000000000
          Width = 223.472270310000000000
          Height = 20.787401570000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            'Validade desta Proposta: 10 Dias')
          ParentFont = False
        end
        object Memo76: TfrxMemoView
          Left = 6.047244090000000000
          Top = 270.126159999999700000
          Width = 600.945270000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            
              'Garantia: 12 meses contra defeitos de fabrica'#231#227'o, desde que inst' +
              'alado adequadamente.')
          ParentFont = False
        end
      end
      object DetailData1: TfrxDetailData
        FillType = ftBrush
        Height = 21.165344570000000000
        Top = 506.457020000000000000
        Width = 745.701269000000000000
        DataSet = dbRelPadrao
        DataSetName = 'dbRelPadrao'
        RowCount = 0
        Stretched = True
        object dbRelPadraoDESCRICAO: TfrxMemoView
          Left = 100.913385830000000000
          Top = 0.779527560000019600
          Width = 275.905511811023600000
          Height = 18.897650000000000000
          StretchMode = smMaxHeight
          DataField = 'DESCRICAO'
          DataSet = dbRelPadrao
          DataSetName = 'dbRelPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelPadrao."DESCRICAO"]')
          ParentFont = False
        end
        object dbRelPadraoqtde: TfrxMemoView
          Left = 37.795300000000000000
          Top = 0.779530000000022500
          Width = 56.692913390000000000
          Height = 18.897650000000000000
          DataField = 'qtde'
          DataSet = dbRelPadrao
          DataSetName = 'dbRelPadrao'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelPadrao."qtde"]')
          ParentFont = False
        end
        object dbRelPadraovalor: TfrxMemoView
          Left = 387.401574800000000000
          Top = 0.779530000000022500
          Width = 51.401574800000000000
          Height = 18.897650000000000000
          DataField = 'valor'
          DataSet = dbRelPadrao
          DataSetName = 'dbRelPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelPadrao."valor"]')
          ParentFont = False
        end
        object Memo51: TfrxMemoView
          Left = 464.323130000000000000
          Top = 0.779530000000022500
          Width = 75.590551180000000000
          Height = 18.897650000000000000
          DataSet = dbRelPadrao
          DataSetName = 'dbRelPadrao'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<dbRelPadrao."valor">*<dbRelPadrao."qtde">]')
          ParentFont = False
        end
      end
      object DetailData2: TfrxDetailData
        FillType = ftBrush
        Height = 17.385814570000000000
        Top = 650.079160000000000000
        Width = 745.701269000000000000
        DataSet = dbRelExtra
        DataSetName = 'dbRelExtra'
        RowCount = 0
        Stretched = True
        object Memo52: TfrxMemoView
          Left = 100.913385830000000000
          Top = 0.779530000000022500
          Width = 275.905690000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DESCRICAO'
          DataSet = dbRelExtra
          DataSetName = 'dbRelExtra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelExtra."DESCRICAO"]')
          ParentFont = False
        end
        object Memo53: TfrxMemoView
          Left = 37.795275590000000000
          Top = 0.779532440000025500
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataField = 'qtde'
          DataSet = dbRelExtra
          DataSetName = 'dbRelExtra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelExtra."qtde"]')
          ParentFont = False
        end
        object Memo54: TfrxMemoView
          Left = 387.401574800000000000
          Top = 0.779532440000025500
          Width = 51.401574800000000000
          Height = 15.118120000000000000
          DataField = 'valor'
          DataSet = dbRelExtra
          DataSetName = 'dbRelExtra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelExtra."valor"]')
          ParentFont = False
        end
        object Memo55: TfrxMemoView
          Left = 464.503937010000000000
          Top = 0.779532440000025500
          Width = 75.590600000000000000
          Height = 15.118120000000000000
          DataSet = dbRelExtra
          DataSetName = 'dbRelExtra'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<dbRelExtra."valor">*<dbRelExtra."qtde">]')
          ParentFont = False
        end
      end
      object DetailData3: TfrxDetailData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 789.921770000000000000
        Width = 745.701269000000000000
        DataSet = dbRelBarramento
        DataSetName = 'dbRelBarramento'
        RowCount = 0
        Stretched = True
        object Memo56: TfrxMemoView
          Left = 100.913385830000000000
          Top = 1.779530000000022000
          Width = 275.905690000000000000
          Height = 15.118120000000000000
          StretchMode = smMaxHeight
          DataField = 'DESCRICAO'
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelBarramento."DESCRICAO"]')
          ParentFont = False
        end
        object Memo57: TfrxMemoView
          Left = 37.795275590000000000
          Top = 1.779532440000025000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          DataField = 'qtde'
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelBarramento."qtde"]')
          ParentFont = False
        end
        object Memo58: TfrxMemoView
          Left = 387.401574800000000000
          Top = 1.779532440000025000
          Width = 51.401574800000000000
          Height = 15.118120000000000000
          DataField = 'valor'
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[dbRelBarramento."valor"]')
          ParentFont = False
        end
        object Memo59: TfrxMemoView
          Left = 464.503937010000000000
          Top = 1.779532440000025000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[<dbRelBarramento."valor">*<dbRelBarramento."qtde">]')
          ParentFont = False
        end
      end
      object Header2: TfrxHeader
        FillType = ftBrush
        Height = 36.283464570000000000
        Top = 445.984540000000000000
        Width = 745.701269000000000000
        ReprintOnNewPage = True
        object Memo60: TfrxMemoView
          Left = 3.779530000000000000
          Width = 60.472480000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Standard')
          ParentFont = False
        end
        object Memo63: TfrxMemoView
          Left = 100.795300000000000000
          Top = 18.897650000000000000
          Width = 275.905690000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
        end
        object Memo64: TfrxMemoView
          Left = 37.795300000000000000
          Top = 18.897650000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo65: TfrxMemoView
          Left = 387.401574800000000000
          Top = 18.897637799999980000
          Width = 54.803149610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Unit.')
          ParentFont = False
        end
        object Memo66: TfrxMemoView
          Left = 464.503875980000000000
          Top = 18.897637799999980000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Total')
          ParentFont = False
        end
      end
      object Header3: TfrxHeader
        FillType = ftBrush
        Height = 36.283464570000000000
        Top = 589.606680000000000000
        Width = 745.701269000000000000
        ReprintOnNewPage = True
        object Memo61: TfrxMemoView
          Left = 3.779530000000000000
          Width = 71.811070000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Acess'#243'rios')
          ParentFont = False
        end
        object Memo67: TfrxMemoView
          Left = 100.795300000000000000
          Top = 19.897650000000000000
          Width = 275.905690000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
        end
        object Memo68: TfrxMemoView
          Left = 37.795300000000000000
          Top = 19.897650000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo69: TfrxMemoView
          Left = 387.401574800000000000
          Top = 20.031496059999990000
          Width = 54.803149610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Unit.')
          ParentFont = False
        end
        object Memo70: TfrxMemoView
          Left = 464.503937010000000000
          Top = 20.031496059999990000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Total')
          ParentFont = False
        end
      end
      object Header4: TfrxHeader
        FillType = ftBrush
        Height = 37.795300000000000000
        Top = 729.449290000000000000
        Width = 745.701269000000000000
        ReprintOnNewPage = True
        object Memo62: TfrxMemoView
          Left = 3.779530000000000000
          Width = 79.370130000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Barramentos')
          ParentFont = False
        end
        object Memo71: TfrxMemoView
          Left = 100.913385830000000000
          Top = 19.897650000000000000
          Width = 275.905690000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o')
          ParentFont = False
        end
        object Memo72: TfrxMemoView
          Left = 37.795275590000000000
          Top = 19.897650000000000000
          Width = 56.692950000000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Qtde')
          ParentFont = False
        end
        object Memo73: TfrxMemoView
          Left = 387.401574800000000000
          Top = 20.031496059999990000
          Width = 54.803149610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Unit.')
          ParentFont = False
        end
        object Memo74: TfrxMemoView
          Left = 464.503937010000000000
          Top = 18.897650000000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Vlr. Total')
          ParentFont = False
        end
      end
      object DetailData4: TfrxDetailData
        FillType = ftBrush
        Height = 37.795300000000000000
        Top = 869.291900000000000000
        Width = 745.701269000000000000
        OnBeforePrint = 'DetailData4OnBeforePrint'
        DataSet = dbRelObsItem
        DataSetName = 'dbRelObsItem'
        RowCount = 0
        Stretched = True
        object DBMemo2: TfrxMemoView
          Left = 37.795275590000000000
          Top = 20.118119999999980000
          Width = 681.033510700000000000
          Height = 17.983003740000000000
          StretchMode = smActualHeight
          DataField = 'OBSDIGITADA'
          DataSet = dbRelObsItem
          DataSetName = 'dbRelObsItem'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[dbRelObsItem."OBSDIGITADA"]')
          ParentFont = False
        end
        object Memo75: TfrxMemoView
          Left = 3.779530000000000000
          Top = 1.779530000000022000
          Width = 75.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Observa'#231#227'o')
          ParentFont = False
        end
      end
      object Footer1: TfrxFooter
        FillType = ftBrush
        Height = 15.118120000000000000
        Top = 831.496600000000000000
        Width = 745.701269000000000000
        object Memo77: TfrxMemoView
          Left = 464.503937010000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            
              '[SUM(<dbRelBarramento."valor">*<dbRelBarramento."qtde">,DetailDa' +
              'ta3)]')
          ParentFont = False
        end
        object Memo78: TfrxMemoView
          Left = 317.480520000000000000
          Width = 141.732339610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do(s) Barramento(s):')
          ParentFont = False
        end
      end
      object Footer2: TfrxFooter
        FillType = ftBrush
        Height = 15.874015750000000000
        Top = 691.653990000000000000
        Width = 745.701269000000000000
        object Memo79: TfrxMemoView
          Left = 464.503937010000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dbRelExtra."valor">*<dbRelExtra."qtde">,DetailData2)]')
          ParentFont = False
        end
        object Memo80: TfrxMemoView
          Left = 317.480520000000000000
          Width = 141.732339610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do(s) Acess'#243'rio(s):')
          ParentFont = False
        end
      end
      object Footer3: TfrxFooter
        FillType = ftBrush
        Height = 15.874015750000000000
        Top = 551.811380000000000000
        Width = 745.701269000000000000
        object Memo81: TfrxMemoView
          Left = 464.503937010000000000
          Width = 75.590551180000000000
          Height = 15.118120000000000000
          DataSet = dbRelBarramento
          DataSetName = 'dbRelBarramento'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<dbRelPadrao."valor">*<dbRelPadrao."qtde">,DetailData1)]')
          ParentFont = False
        end
        object Memo82: TfrxMemoView
          Left = 317.480520000000000000
          Width = 141.732339610000000000
          Height = 15.118120000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do(s) Standard(s):')
          ParentFont = False
        end
      end
    end
  end
  object qRelPadrao: TSQLQuery
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PNSEQITEM'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'select C.DESCRICAO,'
      '       B.valor,'
      '       B.qtde'
      'from CRMESTRUVENDAPRODUTOS B'
      'left outer join TPRD C ON C.IDPRD = B.IDPRD'
      'where B.codcoligada = :PCOLIGADA'
      '  and B.idmov = :PIDMOV'
      '  and B.NSEQITMMOV = :PNSEQITEM'
      'ORDER BY B.ID')
    SQLConnection = dmPrincipal.Conn
    Left = 125
    Top = 656
    object qRelPadraoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object qRelPadraovalor: TFMTBCDField
      FieldName = 'valor'
      Required = True
      Precision = 18
      Size = 4
    end
    object qRelPadraoqtde: TFMTBCDField
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
  end
  object qRelExtra: TSQLQuery
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PNSEQITEM'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'select A.DESCRICAO,'
      '       A.valor,'
      '       A.qtde'
      'from crmPedItemAcess2 A'
      'where A.codcoligada = :PCOLIGADA'
      '  and A.idmov = :PIDMOV'
      '  and A.nseqitem = :PNSEQITEM'
      'ORDER BY A.ID')
    SQLConnection = dmPrincipal.Conn
    Left = 744
    Top = 570
    object qRelExtraDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Required = True
      Size = 200
    end
    object qRelExtravalor: TFMTBCDField
      FieldName = 'valor'
      Required = True
      Precision = 18
      Size = 4
    end
    object qRelExtraqtde: TFMTBCDField
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
  end
  object qRelBarramento: TSQLQuery
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PNSEQITEM'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'select A.DESCRICAO,'
      '       A.valor,'
      '       A.qtde'
      'from crmPedItemAcessBARRAMENTOS A'
      'where A.codcoligada = :PCOLIGADA'
      '  and A.idmov = :PIDMOV'
      '  and A.nseqitem = :PNSEQITEM  '
      'ORDER BY A.ID')
    SQLConnection = dmPrincipal.Conn
    Left = 824
    Top = 570
    object qRelBarramentoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Required = True
      Size = 200
    end
    object qRelBarramentovalor: TFMTBCDField
      FieldName = 'valor'
      Required = True
      Precision = 18
      Size = 4
    end
    object qRelBarramentoqtde: TFMTBCDField
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
  end
  object dbRelPadrao: TfrxDBDataset
    UserName = 'dbRelPadrao'
    CloseDataSource = False
    DataSource = dsRelPadrao
    BCDToCurrency = False
    Left = 248
    Top = 656
  end
  object dsRelPadrao: TDataSource
    DataSet = qRelPadrao
    Left = 184
    Top = 656
  end
  object dbRelExtra: TfrxDBDataset
    UserName = 'dbRelExtra'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DESCRICAO=DESCRICAO'
      'valor=valor'
      'qtde=qtde')
    DataSource = dsRelExtra
    BCDToCurrency = False
    Left = 744
    Top = 514
  end
  object dbRelBarramento: TfrxDBDataset
    UserName = 'dbRelBarramento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DESCRICAO=DESCRICAO'
      'valor=valor'
      'qtde=qtde')
    DataSource = dsRelBarramento
    BCDToCurrency = False
    Left = 824
    Top = 514
  end
  object dsRelExtra: TDataSource
    DataSet = qRelExtra
    Left = 744
    Top = 626
  end
  object dsRelBarramento: TDataSource
    DataSet = qRelBarramento
    Left = 824
    Top = 626
  end
  object qRelObsItem: TSQLQuery
    SchemaName = 'dbo'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'PCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PIDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'PNSEQITEM'
        ParamType = ptInput
      end>
    SQL.Strings = (
      'SELECT A.OBSDIGITADA'
      'FROM CRMITEMMOVIMENTO A'
      
        'LEFT JOIN TPRD B ON ( B.CODCOLIGADA = A.CODCOLIGADA AND B.IDPRD ' +
        '= A.IDPRD )'
      
        'INNER JOIN CRMMOVIMENTO C ON (C.CODCOLIGADA = A.CODCOLIGADA AND ' +
        'C.IDMOV = A.IDMOV )'
      'WHERE A.codcoligada = :PCOLIGADA'
      '  AND A.idmov = :PIDMOV'
      '  AND A.nseqitem = :PNSEQITEM'
      '')
    SQLConnection = dmPrincipal.Conn
    Left = 594
    Top = 520
    object qRelObsItemOBSDIGITADA: TMemoField
      FieldName = 'OBSDIGITADA'
      BlobType = ftMemo
      Size = 1
    end
  end
  object dsObsItem: TDataSource
    DataSet = qRelObsItem
    Left = 658
    Top = 520
  end
  object dbRelObsItem: TfrxDBDataset
    UserName = 'dbRelObsItem'
    CloseDataSource = False
    FieldAliases.Strings = (
      'OBSDIGITADA=OBSDIGITADA')
    DataSource = dsObsItem
    BCDToCurrency = False
    Left = 522
    Top = 520
  end
  object sqlExtra: TSQLDataSet
    CommandText = 
      'SELECT Z.*, TPRD.NOMEFANTASIA'#13#10'FROM crmPedItemAcess2 Z (NOLOCK)'#13 +
      #10#9'LEFT JOIN TPRD (NOLOCK) ON TPRD.CODCOLIGADA = Z.CODCOLIGADA AN' +
      'D TPRD.IDPRD = Z.IDPRD'#13#10'WHERE Z.CODCOLIGADA = :CODCOLIGADA AND Z' +
      '.IDMOV = :IDMOV'#13#10'ORDER BY Z.ID'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
        Value = 0
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 352
    object sqlExtraid: TIntegerField
      FieldName = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlExtracodcoligada: TSmallintField
      FieldName = 'codcoligada'
      Required = True
    end
    object sqlExtraidmov: TIntegerField
      FieldName = 'idmov'
      Required = True
    end
    object sqlExtranseqitem: TIntegerField
      FieldName = 'nseqitem'
      Required = True
    end
    object sqlExtradescricao: TStringField
      FieldName = 'descricao'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 200
    end
    object sqlExtravalor: TFMTBCDField
      FieldName = 'valor'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlExtraqtde: TFMTBCDField
      FieldName = 'qtde'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlExtraVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 18
      Size = 4
    end
    object sqlExtraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlExtraINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object sqlExtraNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 120
    end
  end
  object dspExtra: TDataSetProvider
    DataSet = sqlExtra
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 352
  end
  object cdsExtra: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptUnknown
        Value = 0
      end>
    ProviderName = 'dspExtra'
    BeforePost = cdsExtraBeforePost
    AfterPost = cdsExtraAfterPost
    AfterDelete = cdsExtraAfterDelete
    OnCalcFields = cdsExtraCalcFields
    OnNewRecord = cdsExtraNewRecord
    Left = 200
    Top = 352
    object cdsExtraid: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsExtracodcoligada: TSmallintField
      DisplayLabel = 'Coligada'
      FieldName = 'codcoligada'
      Required = True
    end
    object cdsExtraidmov: TIntegerField
      DisplayLabel = 'Pedido'
      FieldName = 'idmov'
      Required = True
    end
    object cdsExtranseqitem: TIntegerField
      DisplayLabel = 'Item'
      FieldName = 'nseqitem'
      Required = True
    end
    object cdsExtradescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Required = True
      Size = 200
    end
    object cdsExtravalor: TFMTBCDField
      DisplayLabel = 'Valor unit'#225'rio'
      FieldName = 'valor'
      Required = True
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsExtraqtde: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
    object cdsExtraVALORORIGINAL: TFMTBCDField
      DisplayLabel = 'Valor Original'
      FieldName = 'VALORORIGINAL'
      OnChange = cdsExtraVALORORIGINALChange
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsExtraSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsExtraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsExtraINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object cdsExtraTOTALITEM: TFMTBCDField
      DisplayLabel = 'Total'
      FieldKind = fkCalculated
      FieldName = 'TOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object cdsExtraNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 120
    end
    object cdsExtraTOTALGERAL: TAggregateField
      Alignment = taRightJustify
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      DisplayFormat = '###,###,##0.00'
      Expression = 'SUM(qtde*valor)'
    end
  end
  object frxXLSExport1: TfrxXLSExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    ExportEMF = True
    AsText = False
    Background = True
    FastExport = True
    PageBreaks = True
    EmptyLines = True
    SuppressPageHeadersFooters = False
    Left = 504
    Top = 608
  end
  object ImageList2: TImageList
    Left = 408
    Top = 32
    Bitmap = {
      494C01010F001300680510001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000004000000001002000000000000040
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E1E1E1FFAFAFAFFF929292FF9A9A9AFFC1C1C1FFF5F5F5FF0000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C8C8
      C8FF737373FFC7C5C3FFF2EFEBFFEBEEF3FFEFEEEDFFCBC8C5FF686868FF7F7F
      7FFFF9F9F9FF0000000000000000000000003A81AC003980AB003A81AC00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000888888FFDEDC
      DAFFB4CAF6FF0E56E8FF196EF1FF2583F8FF2B8AFEFF248BFFFFBCE1FFFFE7E3
      E1FF515151FFEDEDEDFF0000000000000000387FAB006BB2D400397FAB00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000008F8F8FFFFAF9F6FF0655
      ECFF0860E7FF126DECFF1C7AF2FF2688F8FF3095FDFF2FA1FFFF2AABFFFF1EA3
      FFFFFBFAFAFF515151FFFAFAFAFF00000000387FAA0069B0D200387EAA00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000E6E6E6FFD7D6D3FF045FF8FF0469
      F0FF0760E7FF106BEBFF1A78F1FF2485F6FF2D91FCFF319DFFFF2DA5FFFF29AC
      FFFF209BFFFFE6E3E0FF7E7E7EFF00000000387FAA0069B0D2003A7DA700FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0F0F000CDCDCD00000000000000
      000000000000DEDEDE00F5F5F500FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005F92C500A0C4EA003366
      990000000000000000000000000000000000000000009A9A9A00727272005454
      5400373B3700485A48006F716F009A9B9A007E7E7EFFB2D2FFFF0174FBFF046B
      F2FF0662E9FF0D67E9FF1673EFFF1F7FF4FF288BF9FF3095FDFF319DFFFF2EA2
      FFFF2EA4FFFFBDDCFFFF686868FFF6F6F6FF387EAA006BAECF003E79A000DFDF
      DF00F2F2F200FFFFFF00FFFFFF00FFFFFF0095C5DB000DB3FE0007B2FF0002B0
      FF0001B0FF0048BAED00A3C6D600E0E0E0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006F8AA50098B0C9003366
      990000000000000000000000000000000000000000003F3F3F004A4A4A006262
      62007F7F7F00747774005C5D5C003D3D3D00BDBDBDFF5AA6FFFF0077FDFF036F
      F5FF0566EDFF0961E7FF126DECFF1A78F1FF2282F5FF298BF9FF2E93FCFF3297
      FEFF3299FFFF267EFEFFCAC8C5FFC2C2C2FF387EA90066AED00002B3FF0051BE
      EC0098C5D90000000000000000000000000008B2FF0007B2FF0005B1FF0087E7
      FF0076DEFF004ECBFF0022BAFF0055BDEB000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000046484700616663003948
      4900C0C3C000D1D2D100DADBDA00C7CDC7008C958C003F413F006B6C6B007174
      71007E817E008B8E8B009395930043454300E6E3E0FF53A8FFFF49A1FFFF0273
      F9FF046AF1FF0662E9FF0C65E9FF136FEDFF1A78F1FF2080F4FF2586F7FF288A
      F9FF298BF9FF237CF7FFEAE7E8FF979797FF387EA9006DABCA0000B4FF0027BA
      FF0015B7FF0001B0FF0001B0FF0001B0FF0000AFFF0016B6FF0000ADFF0080E5
      FF006DDBFF0057CEFF008BD8FF0001B0FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004B544B00797C79005053
      5000494C490041444100414441004D504D0061646100797C79006A6D6A007174
      71007E817E008B8E8B009396930054575400ECE9E7FF66B7FFFF45A2FFFF489D
      FEFF2684F7FF0568EFFF0661E8FF0C65E9FF126EECFF1775EFFF1B7AF2FF1E7D
      F3FF1E7EF3FF1C77F3FFE8E7F2FF909090FF387EA9006DAACA0000B2FF0085D5
      FF004FC7FF0060D2FF0060D4FF005CD5FF0072DFFF0095DDFF0000ABFF007EE4
      FF006BDAFF0052CCFF0098DDFF0000AFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000006A6C6A00949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F00939693005B5E5B007174
      71007E817E008B8E8B0093959300666A6600E6E2DFFF7BC1FFFF41A4FFFF439F
      FFFF469BFCFF4997F8FF3283F1FF0B65E9FF0A62E8FF0E68EAFF126DECFF1470
      EDFF1470EEFF347AEEFFEFECEBFFADADADFF387EA9006CAACA0000B1FF0092DA
      FF0048C5FF0058CFFF0068D7FF0075E0FF0072DFFF009FE0FF0000AAFF007DE4
      FF006BDAFF0051CCFF00A9E3FF0000AFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000078787800949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093969300505350007174
      71007E817E008B8E8B009395930071717100BBBABAFF76BDFFFF3CA7FFFF3FA2
      FFFF419DFFFF4499FCFF4797F8FF4B93F5FF4E92F1FF5191EFFF5492EEFF5794
      EFFF5A96EFFF76A0F1FFC5C4C3FFE6E6E6FF387EA9006CAACA0000B1FF00A4E0
      FF0046C5FF0056CFFF0066D6FF0072DFFF006EDDFF00ADE6FF0000AAFF007BE3
      FF0068D9FF004ECBFF00B9E7FF0000AEFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000007A7A7A00949494006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093969300414441007174
      71007E817E008B8E8B009395930059635900808080FFC7E3FCFF95D1FFFF3AA5
      FFFF3DA1FFFF3F9DFFFF429AFDFF4597FAFF4895F7FF4B94F5FF4E94F3FF5094
      F2FF7CAFF5FFC7DAFBFF737373FF00000000387EA9006CAACA0000B1FF00B5E6
      FF0043C4FF0056CEFF0065D6FF0071DFFF006DDDFF00BCEAFF0000A9FF00A5ED
      FF0062D8FF0048C9FF00C8EDFF0000AEFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000647D6400939693006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093959300363636005E60
      5E005062500061656100797C79003B513B00E3E3E3FFCFCECDFF389EFFFF93D0
      FFFF39A5FFFF3BA1FFFF3D9EFFFF3F9BFFFF4299FDFF4598FBFF4898FAFF7CB4
      FAFF4D8EF8FFDEDBD9FFC6C6C6FF00000000387EA9006CAACA0000B0FF00C5EC
      FF003EC2FF0051CDFF0061D5FF006EDEFF0069DCFF00CBEFFF0000A9FF00D7F3
      FF00E0F6FF00DFF5FF00E9F7FF0000AEFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005D715D00939693006A6D
      6A006E716E00797C79007E817E00878A87008F928F0093959300393939009192
      910000000000BBBCBB009FA09F007D897D0000000000939393FFF6F5F4FF2F9A
      FFFFA5D8FFFF6EBEFFFF3EA5FFFF3BA0FFFF409FFFFF65B0FFFFA3CFFFFF3E8E
      FFFFF8F6F5FF7D7C7CFF0000000000000000387EA9006CABCA0000B1FF00F4FB
      FF00A3E2FF0091E0FF007BDCFF0086E4FF0083E2FF00EBF9FF0000ACFF0006B2
      FF0030BEFF003BC2FF00C4ECFF0000AFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005A645A006A6C6A006466
      64006A6C6A00797B79007E807E007E817E00797C79006B6C6B005D615D000000
      0000000000000000000000000000000000000000000000000000939393FFCECE
      CDFFC7E4FCFF5EB2FFFF98CFFFFFA1D3FFFF98CDFFFF69B1FFFFC4E0FFFFD6D5
      D2FF939393FF000000000000000000000000397FAA006EADCD0000B5FF0044C6
      FF007FD7FF00B7EAFF00E2F9FF00E5FCFF00E7FBFF00ABE5FF0000AEFF00FFFF
      FF00CFF0FF00A8E4FF0043C5FF0006B1FF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C1C5C100A4A4A4008890
      8800737F730066666600606660006A7D6A007D8D7D0095989500AEAFAE000000
      000000000000000000000000000000000000000000000000000000000000E3E2
      E2FF818181FFBBBABAFFE6E2E0FFEEEAE9FFE7E3E0FFBDBCBAFF7D7E7EFFE9E9
      E9FF0000000000000000000000000000000077A7C5003C7DA70077B5D60099E1
      FF0032BFFF0000AEFF0000ADFF0000ADFF0000ADFF0007B1FF007AD5FF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000732DE000732DE000000000000000000000000000000
      000000000000000000001094CE001094CE001094CE001094CE001094CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF000000FF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FAF2EF00EED5BE00F1D6B300F5DFBF00F5DFBF00F1D6B300F5DFBF00FAF2
      EF0000000000000000000000000000000000000000000732DE000732DE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000732DE000732DE00000000000000000000000000000000000000
      000042ADBD0042ADBD0042CEEF005ADEFF005ADEFF005ADEFF0042CEEF001094
      CE001094CE000000000000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF0000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EDCC
      AC00E3A76700F0C99100F9E5BD00FDF2D900FDF2D900F9E5BD00F0CA9300E3A7
      6700EDCCAC00000000000000000000000000000000000732DE000732DE000732
      DE00000000000000000000000000000000000000000000000000000000000000
      00000732DE000732DE00000000000000000000000000000000000000000042AD
      BD0042CEEF009CE7FF009CE7FF009CE7FF00000000005ADEFF005ADEFF005ADE
      FF0042CEEF001094CE0000000000000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF0000000000000000000000
      0000000000000000000000000000000000000000000000000000EBC49F00E2A3
      5A00F1C57D00F7D68E00FBE1A300FDEDC300FDEDC300FBE3AB00F7D68E00F1C5
      7D00E2A35A00EBC49F000000000000000000000000000732DE000732DD000732
      DE000732DE000000000000000000000000000000000000000000000000000732
      DE000732DE00000000000000000000000000000000000000000042ADBD0042CE
      EF009CE7FF009CE7FF009CE7FF009CE7FF00000000009CE7FF009CE7FF005ADE
      FF005ADEFF0042CEEF001094CE00000000000000000000000000000000000000
      0000000000000000FF000000FF000000FF000000FF000000FF00000000000000
      00000000000000000000000000000000000000000000F5E2D000E2A95F00EAB9
      6C00EDB95E00F1C36A00F5D9A400F8D99400FADE9F00F7D68E00F2C77400EDB9
      5E00EAB96C00E2A95F00F5E2D0000000000000000000000000000534ED000732
      DF000732DE000732DE00000000000000000000000000000000000732DE000732
      DE0000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF009CE7FF009CE7FF009CE7FF009CE7FF00000000009CE7FF009CE7FF009CE7
      FF005ADEFF005ADEFF001094CE00000000000000000000000000000000000000
      0000000000000000FF00000000000000FF000000FF000000FF000000FF000000
      00000000000000000000000000000000000000000000E9BC8C00E2A95F00E3A7
      5200E6AD5300F4E0C50000000000F5DDB400F1C36A00F1C36A00EEBB6400E9B4
      6000E3A75200E2A95F00E9BC8C00000000000000000000000000000000000000
      00000732DE000732DE000732DD00000000000732DD000732DE000732DE000000
      000000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF00ADF7FF009CE7FF009CE7FF000000000000000000000000009CE7FF009CE7
      FF009CE7FF005ADEFF001094CE00000000000000000000800000008000000000
      0000000000000000000000000000000000000000FF000000FF000000FF000000
      FF0000000000000000000000000000000000FAEFE500DFA66800D6914400DD9D
      4900F4E0C500000000000000000000000000F3D7AD00E9B15700E9B46000E5AC
      5900DFA25200DE944A00DFA66800FAEFE5000000000000000000000000000000
      0000000000000732DD000633E6000633E6000633E9000732DC00000000000000
      000000000000000000000000000000000000000000000000000042ADBD00ADF7
      FF00ADF7FF00ADF7FF009CE7FF008484840000000000848484009CE7FF009CE7
      FF009CE7FF005ADEFF001094CE00000000000000000000800000008000000080
      000000000000000000000000000000000000000000000000FF000000FF000000
      FF000000FF00000000000000000000000000F4E0C500D4904900D6914400F5E2
      D0000000000000000000F7E7D0000000000000000000F1D6B300E2A95F00E3AC
      6300E2A35A00D6914400D6934C00F4E0C5000000000000000000000000000000
      000000000000000000000633E3000732E3000534EF0000000000000000000000
      000000000000000000000000000000000000000000000000000042ADBD0042CE
      EF00ADF7FF00ADF7FF00ADF7FF00ADF7FF009CE7FF009CE7FF009CE7FF009CE7
      FF009CE7FF0042CEEF001094CE00000000000000000000800000008000000080
      00000080000000000000000000000000000000000000000000000000FF000000
      FF000000FF000000FF000000000000000000EED5BE00D18B4500D99B5B00FAEF
      E50000000000EAC49600DFA25200F1D6B3000000000000000000EED5BE00DC9D
      5400DB9F5C00D4935400D18B4500EED5BE000000000000000000000000000000
      0000000000000732DD000534ED000533E9000434EF000434F500000000000000
      00000000000000000000000000000000000000000000000000000000000042AD
      BD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042ADBD0042AD
      BD0042ADBD0042ADBD0000000000000000000000000000000000008000000080
      0000008000000080000000000000000000000000000000000000000000000000
      FF000000FF000000FF000000FF0000000000EED5BE00D08C4C00D08C4C00D99B
      5B00E2B48100DC9D5400DEA46200DC9D5400EDCCAC000000000000000000EED5
      BE00D4904900D4904900D08C4C00EED5BE000000000000000000000000000000
      00000434F4000534EF000533EB0000000000000000000434F4000335F8000000
      0000000000000000000000000000000000000000000000000000000000000000
      000042ADBD009CE7FF001094CE0000000000000000000000000042ADBD009CE7
      FF001094CE000000000000000000000000000000000000000000000000000080
      0000008000000080000000800000000000000000000000000000000000000000
      00000000FF000000FF000000FF0000000000FBF6F100D1905300D08C4C00D08C
      4C00D08C4C00D99B5B00D99B5B00D99B5B00D6934C00E9C5A000000000000000
      0000EED5BE00D08C4C00D18E5100FBF6F1000000000000000000000000000335
      FC000534EF000434F800000000000000000000000000000000000335FC000335
      FB00000000000000000000000000000000000000000000000000000000000000
      000042ADBD009CE7FF001094CE0000000000000000000000000042ADBD009CE7
      FF001094CE000000000000000000000000000000000000000000000000000000
      0000008000000080000000800000008000000000000000000000008000000000
      00000000000000000000000000000000000000000000DFB28900CD834100D08C
      4C00D08C4C00D1905300D4935400D4935400D4935400D18B4500E4BB94000000
      000000000000D1905300DEAE85000000000000000000000000000335FB000335
      FB000335FC000000000000000000000000000000000000000000000000000335
      FB000335FB000000000000000000000000000000000000000000000000000000
      000042ADBD0042CEEF0042CEEF001094CE001094CE001094CE0042CEEF0042CE
      EF001094CE000000000000000000000000000000000000000000000000000000
      0000000000000080000000800000008000000080000000800000008000000000
      00000000000000000000000000000000000000000000FAF4F000CA7D3B00CD84
      4700CD844700D08C4C00D08C4C00D08C4C00D08C4C00D08C4C00CC803B00DFB2
      8900D79D6900C7783200FAF4F00000000000000000000335FB000335FB000335
      FB00000000000000000000000000000000000000000000000000000000000000
      0000000000000335FB0000000000000000000000000000000000000000000000
      00000000000042ADBD0042CEEF009CE7FF009CE7FF009CE7FF0042CEEF001094
      CE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000800000008000000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000F3E2D500CA7D
      3B00CA7D3B00CD844700CD844700CD844700CD844700CD844700CD844700C778
      3200C97B3900F3E3D60000000000000000000335FB000335FB000335FB000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000042ADBD0042ADBD0042ADBD0042ADBD001094CE000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000008000000080000000800000008000000000
      000000000000000000000000000000000000000000000000000000000000FAF2
      EF00DBA77C00CD844700C97B3900C97B3900C97B3900C97B3900CD844700DBA7
      7C00FAF2EF000000000000000000000000000335FB000335FB00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000800000008000000080000000800000008000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000F4E4E000DBA77C00CD844700CD844700DBA77C00F4E4E0000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000658CB20033669900658C
      B200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DDDDDD00959595005959590033333300333333005959590095959500DDDD
      DD000000000000000000000000000000000000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000386B9E00CCE5FF003366
      9900000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E9E9F800B4B4E800A5A5E800ACACEC00ACACEC00A5A5E800B4B4E800E9E9
      F80000000000000000000000000000000000000000000000000000000000AFAF
      AF004A4A4A004A4A4A00595959006666660066666600595959004A4A4A004A4A
      4A00AFAFAF00000000000000000000000000000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004174A700C3DFFB003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000A3A3
      DF004C4CCB007373E100A5A5F100C8C8F900C8C8F900A5A5F1007373E1004C4C
      CB00A3A3DF000000000000000000000000000000000000000000AFAFAF004141
      4100595959006666660066666600666666006666660066666600666666005959
      590041414100AFAFAF000000000000000000000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004C7FB100B8D7F6003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009393DB004242
      C9005151DB005A5AE2008D8DF000ADADF600ADADF6008D8DF0005B5BE4005151
      DB004242C9009393DB00000000000000000000000000DDDDDD00505050005959
      5900595959005959590059595900595959005959590059595900595959005959
      59005959590050505000DDDDDD0000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005689BC00ABCEEF003366
      9900000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCCCED004242C9003333
      CC004646D5009C9CE9005A5AE2007A7AEC007A7AEC005B5BE4009C9CE9004646
      D5003333CC004242C900CCCCED00000000000000000099999900595959005959
      5900505050004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A004A4A4A005050
      500059595900595959009999990000000000000000005F92C500A0C4EA003366
      99000000000000000000000000000000000000000000ABB6EE006276E0002844
      D4000021CC002844D4006276E000ABB6EE00000000005F92C500A0C4EA003366
      99000000000000000000000000000000000000000000B1D2B1006CAB6C00368B
      360011761100368B36006CAB6C00B1D2B100000000007979D6002E2EC1004242
      C900E9E9F80000000000BCBCEF003D3DDA003D3DDA00BCBCEF0000000000E9E9
      F8004242C9002E2EC1007979D60000000000000000006A6A6A006A6A6A004A4A
      4A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A3A003A3A
      3A004A4A4A006A6A6A006A6A6A0000000000000000006699CC0098BEE6003366
      990000000000000000000000000000000000000000000021CC00193BE6003254
      F2005E7BFF005779F2003759E2000021CC00000000006699CC0098BEE6003366
      99000000000000000000000000000000000000000000137913002A902A0049AF
      49006CD36C0060C7600041A7410013791300DFDFF5004848C3001313B200DFDF
      F500000000000000000000000000BCBCEF00BCBCEF0000000000000000000000
      0000DFDFF5001313B2004848C300DFDFF500000000004A4A4A00595959003A3A
      3A00333333003333330033333300333333003333330033333300333333003333
      33003A3A3A00595959004A4A4A0000000000000000002248D2005175DD002654
      AA00DCE1F900F6F8FD00F6F8FD00DCE1F9008495E9000A2BD4003254FF004365
      FF005E7BFF007698FF0087A9FF001436DB00000000002D854800589E7F002A6C
      7200DEEDDE00F7FAF700F7FAF700DEEDDE008BBE8B00187E180054BA54005CC2
      5C006CD36C007DE47D0087EE870021872100BDBDE5002A2AB1001414AE005555
      C900EFEFF600000000000000000000000000000000000000000000000000EFEF
      F6005555C9001414AE002A2AB100BDBDE5000000000050505000595959004A4A
      4A00595959006A6A6A00747474007B7B7B007B7B7B00747474006A6A6A005959
      59004A4A4A00595959005050500000000000000000002345DF006385F3001F41
      E9001A3CE1001436DB001436DB002345DF004365E6006385F3003254FF004365
      FF005E7BFF007698FF0087A9FF002F51DE00000000003096300066CC66003399
      33002A902A0021872100218721003096300049AF490066CC660054BA54005CC2
      5C006CD36C007DE47D0087EE8700389E3800AFAFDF002A2AAC003737B2002E2E
      B7004848C300DFDFF50000000000000000000000000000000000DFDFF5004848
      C3002E2EB7003737B2002A2AAC00AFAFDF0000000000747474007B7B7B008585
      8500858585008585850085858500858585008585850085858500858585008585
      8500858585007B7B7B007474740000000000000000004365E60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF002547F2004365
      FF005E7BFF007698FF0087A9FF004365E6000000000049AF490087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE870041A741005CC2
      5C006CD36C007DE47D0087EE87004CB24C00B7B7E1003737AE003737AE002A2A
      B1004141BC00DFDFF50000000000000000000000000000000000DFDFF5004141
      BC002A2AB1003737B2003737AE00B7B7E10000000000AFAFAF006A6A6A008C8C
      8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C8C008C8C
      8C008C8C8C006A6A6A00AFAFAF0000000000000000005476F20087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF00193BE6004365
      FF005E7BFF007698FF0087A9FF004365E6000000000059BF590087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700339933005CC2
      5C006CD36C007DE47D0087EE87004CB24C00EFEFF6004343AF003030AB005656
      BE00E9E9F800000000000000000000000000000000000000000000000000E9E9
      F8005656BE003030AB004343AF00EFEFF60000000000E6E6E6006A6A6A008585
      8500959595009595950095959500959595009595950095959500959595009595
      9500858585006A6A6A00E6E6E6000000000000000000587AF60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000D2ED9004365
      FF005E7BFF007698FF0087A9FF002F51DE00000000005CC25C0087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700218721005CC2
      5C006CD36C007DE47D0087EE8700389E3800000000008282C8002929A700BDBD
      E500000000000000000000000000AFAFDF00AFAFDF0000000000000000000000
      0000BDBDE5002929A7008282C800000000000000000000000000C0C0C0006A6A
      6A00858585009595950095959500959595009595950095959500959595008585
      85006A6A6A00C0C0C0000000000000000000000000004F71F70087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000021CC003658
      F6003658F6004466F6006284FE001436DB000000000053B9530087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE87001176110041A7
      4100389E380049AF490066CC66002187210000000000EFEFF6003131A5003131
      A500B7B7E10000000000A3A3DF002929A7002929A700A3A3DF0000000000B7B7
      E1003131A5003131A500EFEFF60000000000000000000000000000000000C0C0
      C000747474007B7B7B008C8C8C0099999900999999008C8C8C007B7B7B007474
      7400C0C0C000000000000000000000000000000000004466F60087A9FF003254
      FF003D5FFE004B6DFF005E7BFF006E90FF007D9FFF0087A9FF000021CC009CAD
      FB0000000000E0E5FE00B3C0FC007A91FA000000000049AF490087EE870054BA
      540059BF590066CC66006CD36C0078DF780081E8810087EE8700117611009DD0
      9D0000000000DEEDDE00B4DBB4007CC07C000000000000000000D5D5EB003131
      A5003131A5006B6BBE003131A5003A3AA5003A3AA5003131A5006B6BBE003131
      A5003131A500D5D5EB0000000000000000000000000000000000000000000000
      0000E6E6E600AFAFAF0085858500666666006666660085858500AFAFAF00E6E6
      E60000000000000000000000000000000000000000003D5FFE005577FD00385A
      FE003D5FFE004B6DFF005E7BFF006284FE006284FE005577FD003D5FFE000000
      0000000000000000000000000000000000000000000041A7410054BA54004CB2
      4C0054BA540066CC66006CD36C006CD36C0066CC660054BA540041A741000000
      000000000000000000000000000000000000000000000000000000000000EFEF
      F6007D7DC3003A3AA5003A3AA5003A3AA5003A3AA5003A3AA5003A3AA5007D7D
      C300EFEFF6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CDD6FF00A1B2FF007B93
      FF005E7BFF004365FF004365FF005E7BFF007B93FF00A1B2FF00CDD6FF000000
      00000000000000000000000000000000000000000000CDE8CD00A1D4A1007BC3
      7B005EB55E0041A7410041A741005EB55E007BC37B00A1D4A100CDE8CD000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000E0E0ED007D7DC3004747AA004747AA007D7DC300E0E0ED000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D8E8D80086B986003F903F0011761100117611003F903F0086B98600D8E8
      D800000000000000000000000000000000000000000000000000000000000000
      0000EEE6DD00CAB09600AC8359009966330099663300AC835900CAB09600EEE6
      DD00000000000000000000000000000000000000000000000000000000000000
      0000D7DCF8007D8EE500314CD6000021CC000021CC00314CD6007D8EE500D7DC
      F800000000000000000000000000000000000000000000000000000000000000
      0000D5E8F1007DB9D3003190BA000076A9000076A9003190BA007DB9D300D5E8
      F10000000000000000000000000000000000000000000000000000000000A3CB
      A3002C922C002F952F0044AA440054BA540054BA540044AA44002F952F002C92
      2C00A3CBA300000000000000000000000000000000000000000000000000D7C3
      AF00A6784A00B17E4B00BF8C5900CC996600CC996600BF8C5900B17E4B00A678
      4A00D7C3AF000000000000000000000000000000000000000000000000009BA8
      EC001D3BD5001739E4002749F3003254FF003254FF002749F3001739E4001D3B
      D5009BA8EC000000000000000000000000000000000000000000000000009ACB
      DF00188AB800009CD00000B7EB0000CCFF0000CCFF0000B7EB00009CD000188A
      B8009ACBDF000000000000000000000000000000000000000000A3CBA3002288
      220044AA440054BA540054BA540054BA540054BA540054BA540054BA540044AA
      440022882200A3CBA30000000000000000000000000000000000D7C3AF00A774
      4100C3905D00CC996600CA966300CA966300CA966300CA966300CA966300C390
      5D00A7744100D7C3AF00000000000000000000000000000000009DAAED001031
      DA00284AF1003557FE003557FE003557FE003557FE003557FE003557FE00284A
      F1001031DA009DAAED00000000000000000000000000000000009ACBDF00028B
      BE0009B8EA000CCCFC000CCCFC000CCCFC000CCCFC000CCCFC000CCCFC0009B8
      EA00028BBE009ACBDF00000000000000000000000000D8E8D8002F952F0049AF
      490051B751004CB24C004CB24C004CB24C004CB24C004CB24C004CB24C0051B7
      510049AF49002F952F00D8E8D8000000000000000000EEE6DD00AD7E5000C390
      5D00CA966300C3905D00C3905D00C3905D00C3905D00C3905D00C3905D00CA96
      6300CA966300AD7E5000EEE6DD000000000000000000D7DCF8002644DC003254
      F600395BF9003254F6003254F6003254F6003254F6003254F6003254F600395B
      F9003254F6002644DC00D7DCF8000000000000000000D5E8F1001A90BE0013BA
      EA0016CAF70013C5F40013C3F20013C3F20013C3F20013C3F20013C3F20016CA
      F70013BAEA001A90BE00D5E8F10000000000000000008CC08C003BA13B0051B7
      510049AF490044AA440044AA440044AA440044AA440044AA440044AA440044AA
      440051B751003BA13B008CC08C000000000000000000D2B89E00BC895600CA96
      6300BF8C5900BA875400BA875400BA875400BA875400BA875400BA875400BF8C
      5900CA966300BC895600D2B89E0000000000000000008697EC00284AEA00395B
      F9003254F6003254F6003254F6003254F6003254F6003254F6003254F6003254
      F600395BF900284AEA008697EC0000000000000000007DC0DA0015A8D70020C9
      F40016BEED0013BAEA0013BAEA0013BAEA0013BAEA0013BAEA0013BAEA0016BE
      ED0020C9F40015A8D7007DC0DA0000000000000000004C9F4C0054BA540044AA
      44003BA13B003BA13B003BA13B003BA13B003BA13B003BA13B003BA13B003BA1
      3B0044AA440054BA54004C9F4C000000000000000000BA916800D09C6900BC89
      5600B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E4B00B17E
      4B00BC895600D09C6900BA9168000000000000000000445FE4004163F7003254
      F600284AF100284AF100284AF100284AF100284AF100284AF100284AF100284A
      F1003254F6004163F700445FE4000000000000000000319FC80037CAEF001BBD
      EA000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1E2000BB1
      E2001BBDEA0037CAEF00319FC8000000000000000000278D27004CB24C00389E
      3800339933003399330033993300339933003399330033993300339933003399
      3300389E38004CB24C00278D27000000000000000000AF7C4900C3905D00AF7C
      4900A7744100A7744100A7744100A7744100A7744100A7744100A7744100A774
      4100AF7C4900C3905D00AF7C490000000000000000001E40E300395BF900284A
      F1002143EE002143EE002143EE002143EE002143EE002143EE002143EE002143
      EE00284AF100395BF9001E40E3000000000000000000028BBE0030C5EE000BAF
      E10000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9DD0000A9
      DD000BAFE10030C5EE00028BBE0000000000000000002C922C0051B7510044AA
      440051B751005DC35D0066CC66006DD46D006DD46D0066CC66005DC35D0051B7
      510044AA440051B751002C922C000000000000000000B4814E00CA966300BC89
      5600C8946100D5A16E00E1AD7A00E6B27F00E6B27F00E1AD7A00D5A16E00C894
      6100BC895600CA966300B4814E0000000000000000002446E8004163F7003254
      F6004163F7004E70F700587AFD005E80FE005E80FE00587AFD004E70F7004163
      F7003254F6004163F7002446E80000000000000000000092C5003BC8EE0028BD
      E8003BC8EE0054D5F40068DFFA0075E6FE0075E6FE0068DFFA0054D5F4003BC8
      EE0028BDE8003BC8EE000092C500000000000000000059AB590066CC660074DB
      740074DB740074DB740074DB740074DB740074DB740074DB740074DB740074DB
      740074DB740066CC660059AB59000000000000000000C69D7400E1AD7A00ECB8
      8500EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA8700EEBA
      8700EEBA8700E1AD7A00C69D74000000000000000000546FF0005E80FE006B8D
      FF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8DFF006B8D
      FF006B8DFF005E80FE00546FF000000000000000000031ABD50071DAF3008FEC
      FE0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EEFF0093EE
      FF0093EEFF0071DAF30031ABD500000000000000000099CC990054BA54007BE2
      7B007BE27B007BE27B007BE27B007BE27B007BE27B007BE27B007BE27B007BE2
      7B007BE27B0054BA540099CC99000000000000000000DDC3A900D5A16E00F3BF
      8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF8C00F3BF
      8C00F3BF8C00D5A16E00DDC3A900000000000000000096A7F8004E70F7007496
      FF007496FF007496FF007496FF007496FF007496FF007496FF007496FF007496
      FF007496FF004E70F70096A7F80000000000000000007DCCE7004AC1E400AAF3
      FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3FF00AAF3
      FF00AAF3FF004AC1E4007DCCE7000000000000000000DFEFDF0051AD51006DD4
      6D0080E7800080E7800080E7800080E7800080E7800080E7800080E7800080E7
      80006DD46D0051AD5100DFEFDF000000000000000000F7EEE600D09C6900EAB6
      8300F8C49100F8C49100F8C49100F8C49100F8C49100F8C49100F8C49100F8C4
      9100EAB68300D09C6900F7EEE6000000000000000000E0E6FF004E70F7006B8D
      FF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9EFF007C9E
      FF006B8DFF004E70F700E0E6FF000000000000000000D5EFF80024AEDB008AE0
      F300BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8FF00BEF8
      FF008AE0F30024AEDB00D5EFF800000000000000000000000000B4DCB40049AF
      490071D8710084EB840084EB840084EB840084EB840084EB840084EB840071D8
      710049AF4900B4DCB40000000000000000000000000000000000E8D4C000D09C
      6900EEBA8700FCC99500FCC99500FCC99500FCC99500FCC99500FCC99500EEBA
      8700D09C6900E8D4C00000000000000000000000000000000000B2BFFD00496B
      FA006B94FF0082A4FF0082A4FF0082A4FF0082A4FF0082A4FF0082A4FF006B94
      FF00496BFA00B2BFFD00000000000000000000000000000000009ADCF10026B4
      DF0097E4F400CCFFFF00CCFFFF00CCFFFF00CCFFFF00CCFFFF00CCFFFF0097E4
      F40026B4DF009ADCF1000000000000000000000000000000000000000000B4DC
      B40057B4570060C7600074DB740084EB840084EB840074DB740060C7600057B4
      5700B4DCB400000000000000000000000000000000000000000000000000E8D4
      C000D3A47500E1AD7A00F3BF8C00FFCC9900FFCC9900F3BF8C00E1AD7A00D3A4
      7500E8D4C000000000000000000000000000000000000000000000000000B2BF
      FD005775FD005F81FE007496FF0084ADFF0084ADFF007496FF005F81FE005775
      FD00B2BFFD000000000000000000000000000000000000000000000000009ADC
      F10026B4DF0060CEEB00A8EBF700DDFFFF00DDFFFF00A8EBF70060CEEB0026B4
      DF009ADCF1000000000000000000000000000000000000000000000000000000
      0000DFEFDF009FD39F0067BA670044AA440044AA440067BA67009FD39F00DFEF
      DF00000000000000000000000000000000000000000000000000000000000000
      0000F7EEE600E5CAB000D6AC8300CC996600CC996600D6AC8300E5CAB000F7EE
      E600000000000000000000000000000000000000000000000000000000000000
      0000E0E6FF009FB0FF006783FF004365FF004365FF006783FF009FB0FF00E0E6
      FF00000000000000000000000000000000000000000000000000000000000000
      0000D5EFF8007DD3EE0031BAE40000A9DD0000A9DD0031BAE4007DD3EE00D5EF
      F800000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000400000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF008FFFF81FE00000008FFFE00700000000
      8FFFC003000000008FFF8001000000008FFF0001003800008F80000000000000
      8F80000007000000800000000000000080000000000000008000000000000000
      8000000000000000800000010000000080000001000000008008800300000000
      801FC00700000000801FE00F00000000FFFFFFFCFC1FF83FF00F9FF9F007F87F
      E0078FF3E003F87FC00387E7C001F83F8001C3CFC001FA1F8201F11FC0019F0F
      0700F83FC0018F870D80FC7FC00187C308C0F83FE003C3E10060F19FF1C7E1F1
      0030E3CFF1C7F0DF8019C7E7F007F81F80018FFBF80FFC1FC0031FFFFC1FFE1F
      E0073FFFFFFFFC1FF81FFFFFFFFFFFFFFFFF8FFF8FFFFFFFF00F8FFF8FFFF00F
      E0078FFF8FFFE007C0038FFF8FFFC00380018FFF8FFF800180018F808F808421
      80018F808F800E7080018000800007E080018000800003C080018000800003C0
      80018000800007E08001800080008E71C003800080008421E00780088008C003
      F00F801F801FE007FFFF801F801FF81FFFFFFFFFFFFFFFFFF00FF00FF00FF00F
      E007E007E007E007C003C003C003C00380018001800180018001800180018001
      8001800180018001800180018001800180018001800180018001800180018001
      80018001800180018001800180018001C003C003C003C003E007E007E007E007
      F00FF00FF00FF00FFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object cdsExtraParcial: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'descricao'
    Params = <>
    ProviderName = 'dspExtraParcial'
    Left = 728
    Top = 440
    object cdsExtraParcialSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsExtraParcialid: TIntegerField
      FieldName = 'id'
      Required = True
    end
    object cdsExtraParcialcodcoligada: TSmallintField
      FieldName = 'codcoligada'
      Required = True
    end
    object cdsExtraParcialidmov: TIntegerField
      FieldName = 'idmov'
      Required = True
    end
    object cdsExtraParcialnseqitem: TIntegerField
      FieldName = 'nseqitem'
      Required = True
    end
    object cdsExtraParcialdescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'descricao'
      Required = True
      Size = 200
    end
    object cdsExtraParcialvalor: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'valor'
      Required = True
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsExtraParcialqtde: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
    object cdsExtraParcialVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Precision = 18
      Size = 4
    end
    object cdsExtraParcialTOTAL: TFMTBCDField
      FieldName = 'TOTAL'
      Precision = 32
    end
    object cdsExtraParcialIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsExtraParcialENVIADO: TIntegerField
      DisplayLabel = ' '
      FieldName = 'ENVIADO'
    end
    object cdsExtraParcialIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object cdsExtraParcialIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object cdsExtraParcialEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
    object cdsExtraParcialINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object cdsExtraParcialALTERADO: TStringField
      FieldName = 'ALTERADO'
      Size = 1
    end
    object cdsExtraParcialIDPEDIDOALTERADO: TIntegerField
      FieldName = 'IDPEDIDOALTERADO'
    end
  end
  object dsPadraoParcial: TDataSource
    DataSet = cdsPadraoParcial
    Left = 728
    Top = 384
  end
  object dsExtraParcial: TDataSource
    DataSet = cdsExtraParcial
    Left = 784
    Top = 427
  end
  object dspExtraParcial: TDataSetProvider
    DataSet = sqlExtraParcial
    UpdateMode = upWhereKeyOnly
    Left = 672
    Top = 427
  end
  object sqlExtraParcial: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *, (valor * qtde) as TOTAL '#13#10#9#9',CASE WHEN (crmPedItemAces' +
      's2.INCLUSAOPC = 0)'#13#10#9#9#9'THEN '#13#10#13#10#13#10#9#9#9'CASE WHEN crmPedItemAcess2.' +
      'IDPRD > 0 THEN'#13#10#9#9#9'('#13#10#13#10#9#9#9#9'CASE WHEN EXISTS('#13#10#13#10'              S' +
      'ELECT 1 FROM CRMITMFICHATECNICA I                               ' +
      '                                                          '#13#10'    ' +
      '          INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.I' +
      'DFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA             '#13#10'  ' +
      '            LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA ' +
      '= I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA       '#13#10 +
      '              AND D.IDMOV = (SELECT IDMOV FROM CRMMOVIMENTO (NOL' +
      'OCK) WHERE NUMEROMOV = SUBSTRING((SELECT NUMEROMOV FROM CRMMOVIM' +
      'ENTO WHERE CODCOLIGADA = :CODCOLIGADA AND IDMOV = crmPedItemAces' +
      's2.IDMOV), 1, 6) AND CODCOLIGADA = :CODCOLIGADA AND STATUS = '#39'Pe' +
      'dido de Venda'#39') '#13#10#9#9#9'  AND D.TIPO = '#39'E'#39' AND D.IDITEM = crmPedIte' +
      'mAcess2.IDPEDIDO                                                ' +
      '     '#13#10'              WHERE I.CODCOLIGADA = :CODCOLIGADA'#13#10#9#9#9'  AN' +
      'D ((IDPRD = crmPedItemAcess2.IDPRD) OR (IDEXTRA = crmPedItemAces' +
      's2.IDPEDIDO )) AND (((F.UTILIZAITEMEXTRA = :CODCOLIGADA OR I.INC' +
      'LUSAOMANUAL = :CODCOLIGADA)))'#13#10#13#10#13#10#9#9#9#9') THEN 1 ELSE 0 END '#13#10#13#10#9 +
      #9#9')'#13#10#9#9#9'ELSE'#13#10#9#9#9'('#13#10#9#9#9#9'CASE WHEN EXISTS('#13#10#13#10'              SELEC' +
      'T 1 FROM CRMITMFICHATECNICA I                                   ' +
      '                                                      '#13#10'        ' +
      '      INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFIC' +
      'HATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA             '#13#10'      ' +
      '        LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA = I.' +
      'CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA       '#13#10'    ' +
      '          AND D.IDMOV = (SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK)' +
      ' WHERE NUMEROMOV = SUBSTRING((SELECT NUMEROMOV FROM CRMMOVIMENTO' +
      ' WHERE CODCOLIGADA = :CODCOLIGADA AND IDMOV = crmPedItemAcess2.I' +
      'DMOV), 1, 6) AND CODCOLIGADA = :CODCOLIGADA AND STATUS = '#39'Pedido' +
      ' de Venda'#39') '#13#10#9#9#9'  AND D.TIPO = '#39'E'#39' AND D.IDITEM = crmPedItemAce' +
      'ss2.IDPEDIDO                                                    ' +
      ' '#13#10'              WHERE I.CODCOLIGADA = :CODCOLIGADA'#13#10#9#9#9'  AND I.' +
      'IDMOV = (SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV' +
      ' = SUBSTRING((SELECT NUMEROMOV FROM CRMMOVIMENTO WHERE CODCOLIGA' +
      'DA = :CODCOLIGADA AND IDMOV = crmPedItemAcess2.IDMOV), 1, 6) AND' +
      ' CODCOLIGADA = :CODCOLIGADA AND STATUS = '#39'Pedido de Venda'#39')'#9#9#9'  ' +
      #13#10#9#9#9'  AND IDEXTRA =  crmPedItemAcess2.IDPEDIDO AND (((F.UTILIZA' +
      'ITEMEXTRA = :CODCOLIGADA OR I.INCLUSAOMANUAL = :CODCOLIGADA)))'#13#10 +
      #13#10#13#10#9#9#9#9') THEN 1 ELSE 0 END '#13#10#13#10#9#9#9') END'#13#10#13#10#13#10#13#10'                ' +
      '      WHEN (crmPedItemAcess2.INCLUSAOPC = :CODCOLIGADA)'#13#10#9#9#9'THEN' +
      ' '#13#10#13#10#13#10#13#10#9#9#9'CASE WHEN crmPedItemAcess2.IDPRD > 0 THEN'#13#10#9#9#9'('#13#10#13#10#9 +
      #9#9#9'CASE WHEN EXISTS('#13#10#13#10'              SELECT 1 FROM CRMITMFICHAT' +
      'ECNICA I                                                        ' +
      '                                 '#13#10'              INNER JOIN CRMF' +
      'ICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCO' +
      'LIGADA = I.CODCOLIGADA             '#13#10'              LEFT JOIN CRM' +
      'ITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDF' +
      'ICHATECNICA = I.IDFICHATECNICA       '#13#10'              AND D.IDMOV' +
      ' = (SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = SU' +
      'BSTRING((SELECT NUMEROMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' +
      ':CODCOLIGADA AND IDMOV = crmPedItemAcess2.IDMOV), 1, 6) AND CODC' +
      'OLIGADA = :CODCOLIGADA AND STATUS = '#39'Pedido de Venda'#39') '#13#10#9#9#9'  AN' +
      'D D.TIPO = '#39'E'#39' AND D.IDITEM = crmPedItemAcess2.IDPEDIDO         ' +
      '                                            '#13#10'              WHER' +
      'E I.CODCOLIGADA = :CODCOLIGADA'#13#10#9#9#9'  AND ((IDPRD = crmPedItemAce' +
      'ss2.IDPRD) OR (IDEXTRA = crmPedItemAcess2.IDPEDIDO )) AND ((D.ID' +
      'ITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT' +
      ' NULL)) '#13#10#13#10#13#10#9#9#9#9') THEN 1 ELSE 0 END '#13#10#13#10#9#9#9')'#13#10#9#9#9'ELSE'#13#10#9#9#9'('#13#10#9 +
      #9#9#9'CASE WHEN EXISTS('#13#10#13#10'              SELECT 1 FROM CRMITMFICHAT' +
      'ECNICA I                                                        ' +
      '                                 '#13#10'              INNER JOIN CRMF' +
      'ICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCO' +
      'LIGADA = I.CODCOLIGADA             '#13#10'              LEFT JOIN CRM' +
      'ITMFICHATECNICADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDF' +
      'ICHATECNICA = I.IDFICHATECNICA       '#13#10'              AND D.IDMOV' +
      ' = (SELECT IDMOV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = SU' +
      'BSTRING((SELECT NUMEROMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = ' +
      ':CODCOLIGADA AND IDMOV = crmPedItemAcess2.IDMOV), 1, 6) AND CODC' +
      'OLIGADA = :CODCOLIGADA AND STATUS = '#39'Pedido de Venda'#39') '#13#10#9#9#9'  AN' +
      'D D.TIPO = '#39'E'#39' AND D.IDITEM = crmPedItemAcess2.IDPEDIDO         ' +
      '                                            '#13#10'              WHER' +
      'E I.CODCOLIGADA = :CODCOLIGADA'#13#10#9#9#9'  AND I.IDMOV = (SELECT IDMOV' +
      ' FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = SUBSTRING((SELECT ' +
      'NUMEROMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = :CODCOLIGADA AND' +
      ' IDMOV = crmPedItemAcess2.IDMOV), 1, 6) AND CODCOLIGADA = :CODCO' +
      'LIGADA AND STATUS = '#39'Pedido de Venda'#39')'#13#10#9#9#9'  AND IDEXTRA = crmPe' +
      'dItemAcess2.IDPEDIDO AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSE' +
      'Q IS NULL AND INCLUSAOPC IS NOT NULL))'#13#10#13#10#13#10#9#9#9#9') THEN 1 ELSE 0 ' +
      'END '#13#10#13#10#9#9#9') END'#13#10#13#10#9#9#9'ELSE'#13#10#13#10#13#10#9#9#9'CASE WHEN crmPedItemAcess2.I' +
      'DPRD > 0 THEN'#13#10#9#9#9'('#13#10#13#10#9#9#9#9'CASE WHEN EXISTS('#13#10#13#10'              SE' +
      'LECT 1 FROM CRMITMFICHATECNICA I                                ' +
      '                                                         '#13#10'     ' +
      '         INNER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.ID' +
      'FICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA             '#13#10'   ' +
      '           LEFT JOIN CRMITMFICHATECNICADESC D ON D.CODCOLIGADA =' +
      ' I.CODCOLIGADA AND D.IDFICHATECNICA = I.IDFICHATECNICA       '#13#10' ' +
      '             AND D.IDMOV = (SELECT IDMOV FROM CRMMOVIMENTO (NOLO' +
      'CK) WHERE NUMEROMOV = SUBSTRING((SELECT NUMEROMOV FROM CRMMOVIME' +
      'NTO WHERE CODCOLIGADA = :CODCOLIGADA AND IDMOV = crmPedItemAcess' +
      '2.IDMOV), 1, 6) AND CODCOLIGADA = :CODCOLIGADA AND STATUS = '#39'Ped' +
      'ido de Venda'#39') '#13#10#9#9#9'  AND D.TIPO = '#39'E'#39' AND D.IDITEM = crmPedItem' +
      'Acess2.IDPEDIDO                                                 ' +
      '    '#13#10'              WHERE I.CODCOLIGADA = :CODCOLIGADA'#13#10#9#9#9'  AND' +
      ' ((IDEXTRA = crmPedItemAcess2.IDPEDIDO)) AND ((D.IDITMSEQ IS NOT' +
      ' NULL) OR (D.IDITMSEQ IS NULL AND INCLUSAOPC IS NOT NULL))'#13#10#13#10#13#10 +
      #9#9#9#9') THEN 1 ELSE 0 END '#13#10#13#10#9#9#9')'#13#10#9#9#9'ELSE'#13#10#9#9#9'('#13#10#9#9#9#9'CASE WHEN E' +
      'XISTS('#13#10#13#10'              SELECT 1 FROM CRMITMFICHATECNICA I      ' +
      '                                                                ' +
      '                   '#13#10'              INNER JOIN CRMFICHATECNICA F ' +
      'ON F.IDFICHATECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.COD' +
      'COLIGADA             '#13#10'              LEFT JOIN CRMITMFICHATECNIC' +
      'ADESC D ON D.CODCOLIGADA = I.CODCOLIGADA AND D.IDFICHATECNICA = ' +
      'I.IDFICHATECNICA       '#13#10'              AND D.IDMOV = (SELECT IDM' +
      'OV FROM CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = SUBSTRING((SELEC' +
      'T NUMEROMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = :CODCOLIGADA A' +
      'ND IDMOV = crmPedItemAcess2.IDMOV), 1, 6) AND CODCOLIGADA = :COD' +
      'COLIGADA AND STATUS = '#39'Pedido de Venda'#39') '#13#10#9#9#9'  AND D.TIPO = '#39'E'#39 +
      ' AND D.IDITEM = crmPedItemAcess2.IDPEDIDO                       ' +
      '                              '#13#10'              WHERE I.CODCOLIGAD' +
      'A = :CODCOLIGADA'#13#10'              AND I.IDMOV = (SELECT IDMOV FROM' +
      ' CRMMOVIMENTO (NOLOCK) WHERE NUMEROMOV = SUBSTRING((SELECT NUMER' +
      'OMOV FROM CRMMOVIMENTO WHERE CODCOLIGADA = :CODCOLIGADA AND IDMO' +
      'V = crmPedItemAcess2.IDMOV), 1, 6) AND CODCOLIGADA = :CODCOLIGAD' +
      'A AND STATUS = '#39'Pedido de Venda'#39')'#13#10#9#9#9'  AND IDEXTRA = crmPedItem' +
      'Acess2.IDPEDIDO AND ((D.IDITMSEQ IS NOT NULL) OR (D.IDITMSEQ IS ' +
      'NULL AND INCLUSAOPC IS NOT NULL)) '#13#10#13#10#9#9#9#9') THEN 1 ELSE 0 END '#13#10 +
      #13#10#9#9#9') END'#13#10#13#10#9#9'END AS EXISTEFICHA '#13#10#13#10'FROM '#13#10'crmPedItemAcess2 (' +
      'NOLOCK)'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'  AND IDMOV = :IDMOV'#13 +
      #10'ORDER BY ID'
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
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 440
    object IntegerField1: TIntegerField
      FieldName = 'id'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object SmallintField1: TSmallintField
      FieldName = 'codcoligada'
      Required = True
    end
    object IntegerField2: TIntegerField
      FieldName = 'idmov'
      Required = True
    end
    object IntegerField3: TIntegerField
      FieldName = 'nseqitem'
      Required = True
    end
    object StringField1: TStringField
      FieldName = 'descricao'
      ProviderFlags = [pfInUpdate]
      Required = True
      Size = 200
    end
    object FMTBCDField1: TFMTBCDField
      FieldName = 'valor'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object FMTBCDField2: TFMTBCDField
      FieldName = 'qtde'
      ProviderFlags = [pfInUpdate]
      Required = True
      Precision = 18
      Size = 4
    end
    object FMTBCDField4: TFMTBCDField
      FieldName = 'TOTAL'
      ProviderFlags = []
      Precision = 32
    end
    object IntegerField4: TIntegerField
      FieldName = 'IDPRD'
    end
    object FMTBCDField3: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 18
      Size = 4
    end
    object sqlExtraParcialENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object sqlExtraParcialIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object sqlExtraParcialIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object sqlExtraParcialEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
    object sqlExtraParcialINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
    object sqlExtraParcialALTERADO: TStringField
      FieldName = 'ALTERADO'
      Size = 1
    end
    object sqlExtraParcialIDPEDIDOALTERADO: TIntegerField
      FieldName = 'IDPEDIDOALTERADO'
    end
  end
  object dspPadraoParcial: TDataSetProvider
    DataSet = sqlPadraoParcial
    UpdateMode = upWhereKeyOnly
    Left = 608
    Top = 384
  end
  object sqlPadraoParcial: TSQLDataSet
    CommandText = 
      'SELECT I.IDMOV,ID_CRMESTRUVENDA,TPRD.DESCRICAO,I.ID,I.QTDE,I.IDO' +
      'RIGEM,I.IDPEDIDO,'#13#10'I.VALOR,I.VALORORIGINAL,NSEQITEM,E.IDPRD  '#13#10#13 +
      #10#9', CASE WHEN EXISTS(SELECT 1 FROM CRMITMFICHATECNICA I         ' +
      '                                                                ' +
      '                 '#13#10#9#9#9#9'INNER JOIN CRMFICHATECNICA F ON F.IDFICHA' +
      'TECNICA = I.IDFICHATECNICA AND F.CODCOLIGADA = I.CODCOLIGADA    ' +
      '                                                           '#13#10#9#9#9 +
      #9'WHERE I.CODCOLIGADA = E.CODCOLIGADA'#13#10#9#9#9#9'  AND IDPRD = E.IDPRD)' +
      ' THEN 1 ELSE 0 '#13#10#9'END AS EXISTEFICHA '#13#10#13#10'FROM CRMPEDITEMACESS I'#13 +
      #10'LEFT JOIN CRMESTRUVENDAPRODUTOS E ON E.ID = I.id_crmEstruVenda ' +
      #13#10'AND E.CODCOLIGADA = I.CODCOLIGADA '#13#10'LEFT JOIN TPRD ON TPRD.IDP' +
      'RD = E.IDPRD AND TPRD.CODCOLIGADA = I.CODCOLIGADA'#13#10'WHERE I.CODCO' +
      'LIGADA =:CODCOLIGADA'#13#10'AND I.IDMOV = :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 552
    Top = 368
    object sqlPadraoParcialIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlPadraoParcialID_CRMESTRUVENDA: TIntegerField
      FieldName = 'ID_CRMESTRUVENDA'
      Required = True
    end
    object sqlPadraoParcialID: TIntegerField
      FieldName = 'ID'
      Required = True
    end
    object sqlPadraoParcialQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlPadraoParcialVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Required = True
      Precision = 18
      Size = 4
    end
    object sqlPadraoParcialVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Precision = 18
      Size = 4
    end
    object sqlPadraoParcialNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      Required = True
    end
    object sqlPadraoParcialDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlPadraoParcialIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlPadraoParcialIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object sqlPadraoParcialIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object sqlPadraoParcialEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
  end
  object cdsPadraoParcial: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'descricao'
    Params = <>
    ProviderName = 'dspPadraoParcial'
    OnCalcFields = cdsPadraoParcialCalcFields
    Left = 667
    Top = 368
    object cdsPadraoParcialSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsPadraoParcialIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsPadraoParcialID_CRMESTRUVENDA: TIntegerField
      FieldName = 'ID_CRMESTRUVENDA'
    end
    object cdsPadraoParcialID: TIntegerField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsPadraoParcialQTDE: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'QTDE'
      Precision = 18
      Size = 4
    end
    object cdsPadraoParcialVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsPadraoParcialVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Precision = 18
      Size = 4
    end
    object cdsPadraoParcialNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
    end
    object cdsPadraoParcialDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsPadraoParcialIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsPadraoParcialENVIADO: TIntegerField
      DisplayLabel = ' '
      FieldName = 'ENVIADO'
    end
    object cdsPadraoParcialIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object cdsPadraoParcialIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object cdsPadraoParcialEXISTEFICHA: TIntegerField
      FieldName = 'EXISTEFICHA'
      ProviderFlags = []
    end
  end
  object dbRelMov: TfrxDBDataset
    UserName = 'dbRelMov'
    CloseDataSource = False
    FieldAliases.Strings = (
      'DATAEMISSAO=DATAEMISSAO'
      'DATAENTREGA=DATAENTREGA'
      'PRAZOENTREGA=PRAZOENTREGA'
      'CODCFO=CODCFO'
      'CLIENTE=CLIENTE'
      'RUA=RUA'
      'NUMERO=NUMERO'
      'CIDADE=CIDADE'
      'CODETD=CODETD'
      'CGCCFO=CGCCFO'
      'INSCRESTADUAL=INSCRESTADUAL'
      'CONTATO=CONTATO'
      'TELEFONE=TELEFONE'
      'CODCPG=CODCPG'
      'PAGAMENTO=PAGAMENTO'
      'CODTRA=CODTRA'
      'TRANSPORTADORA=TRANSPORTADORA'
      'VALORBRUTO=VALORBRUTO'
      'VALORLIQUIDO=VALORLIQUIDO'
      'VALORST=VALORST'
      'VALORIPI=VALORIPI'
      'HISTORICO=HISTORICO'
      'FRETE=FRETE'
      'IDMOV=IDMOV'
      'NUMPEDIDO=NUMPEDIDO'
      'IDREVISAOORCAMENTO=IDREVISAOORCAMENTO'
      'REVISAO=REVISAO'
      'OBS=OBS'
      'EMAIL=EMAIL'
      'USUARIO=USUARIO'
      'EMAILUSUARIO=EMAILUSUARIO'
      'NUMEROMOV=NUMEROMOV')
    DataSource = dsRelMov
    BCDToCurrency = False
    Left = 144
    Top = 518
  end
  object cdsItmSolCompra: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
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
    AfterPost = cdsItmSolCompraAfterPost
    OnNewRecord = cdsItmSolCompraNewRecord
    Left = 560
    Top = 24
    object cdsItmSolCompraCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
    end
    object cdsItmSolCompraIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
    end
    object cdsItmSolCompraNSEQITEM: TIntegerField
      Tag = 1
      DisplayLabel = 'Seq.'
      FieldName = 'NSEQITEM'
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
      DisplayLabel = 'Descri'#231#227'o'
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
    object cdsItmSolCompraOBSERVACAO: TStringField
      FieldName = 'OBSERVACAO'
      Size = 250
    end
    object cdsItmSolCompraTOTALGERAL: TAggregateField
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      Expression = 'SUM(VALORTOTAL)'
    end
  end
  object dsItmSolCompra: TDataSource
    DataSet = cdsItmSolCompra
    Left = 656
    Top = 24
  end
  object DdeClientConv1: TDdeClientConv
    Left = 312
    Top = 696
  end
  object sqlSolCompra: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TMOV.RECCREATEDBY, TMOV.RECCREATEDON, TMOV.RECMODIFIEDBY,' +
      ' TMOV.RECMODIFIEDON, I.CODCOLIGADA,I.IDMOV,I.NSEQITMMOV,NUMEROSE' +
      'QUENCIAL,I.IDPRD,TPRD.CODIGOPRD,TPRD.NOMEFANTASIA,I.QUANTIDADE,C' +
      'ODUND,'#13#10'TPRD.CODIGOAUXILIAR,I.DATAENTREGA,PRECOUNITARIO,VALORTOT' +
      'ALITEM,TPRD.DESCRICAO,I.CODTB2FAT,I.CODTB3FAT,'#13#10'I.CODFILIAL,I.DA' +
      'TAEMISSAO,  H.HISTORICOLONGO HISTORICO,I.QUANTIDADEORIGINAL,I.QU' +
      'ANTIDADEARECEBER,TMOV.STATUS'#13#10' FROM TITMMOV I'#13#10'INNER JOIN TPRD O' +
      'N TPRD.IDPRD = I.IDPRD AND TPRD.CODCOLIGADA = I.CODCOLIGADA'#13#10'LEF' +
      'T JOIN TITMMOVHISTORICO H ON H.IDMOV = I.IDMOV AND H.CODCOLIGADA' +
      ' = I.CODCOLIGADA '#13#10'AND H.NSEQITMMOV = I.NSEQITMMOV'#13#10'INNER JOIN T' +
      'MOV ON TMOV.IDMOV = I.IDMOV AND TMOV.CODCOLIGADA = I.CODCOLIGADA' +
      #13#10'WHERE I.CODCOLIGADA = :CODCOLIGADA'#13#10'AND I.IDMOV = :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 76
    object sqlSolCompraCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlSolCompraIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlSolCompraNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlSolCompraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlSolCompraCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object sqlSolCompraNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = [pfInWhere]
      Size = 100
    end
    object sqlSolCompraQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object sqlSolCompraPRECOUNITARIO: TFMTBCDField
      FieldName = 'PRECOUNITARIO'
      Precision = 21
      Size = 10
    end
    object sqlSolCompraVALORTOTALITEM: TFMTBCDField
      DisplayLabel = 'Total'
      FieldName = 'VALORTOTALITEM'
      Precision = 21
      Size = 10
    end
    object sqlSolCompraCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlSolCompraCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = [pfInWhere]
    end
    object sqlSolCompraDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlSolCompraDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInWhere]
      Size = 240
    end
    object sqlSolCompraCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object sqlSolCompraCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object sqlSolCompraCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object sqlSolCompraDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlSolCompraNUMEROSEQUENCIAL: TSmallintField
      FieldName = 'NUMEROSEQUENCIAL'
      Required = True
    end
    object sqlSolCompraHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInWhere]
      BlobType = ftMemo
      Size = 1
    end
    object sqlSolCompraQUANTIDADEORIGINAL: TFMTBCDField
      FieldName = 'QUANTIDADEORIGINAL'
      Precision = 15
      Size = 4
    end
    object sqlSolCompraSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object sqlSolCompraQUANTIDADEARECEBER: TFMTBCDField
      FieldName = 'QUANTIDADEARECEBER'
      Precision = 15
      Size = 4
    end
    object sqlSolCompraRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlSolCompraRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlSolCompraRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlSolCompraRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
  end
  object dspSolCompra: TDataSetProvider
    DataSet = sqlSolCompra
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspSolCompraGetTableName
    Left = 694
    Top = 76
  end
  object cdsSolCompra: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspSolCompra'
    AfterScroll = cdsSolCompraAfterScroll
    OnNewRecord = cdsSolCompraNewRecord
    OnReconcileError = cdsSolCompraReconcileError
    Left = 768
    Top = 76
    object cdsSolCompraIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsSolCompraNSEQITMMOV: TIntegerField
      DisplayLabel = 'Seq'
      FieldName = 'NSEQITMMOV'
      Required = True
    end
    object cdsSolCompraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsSolCompraCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsSolCompraNOMEFANTASIA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsSolCompraQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object cdsSolCompraPRECOUNITARIO: TFMTBCDField
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'PRECOUNITARIO'
      DisplayFormat = '###,###,##0.00'
      Precision = 21
      Size = 10
    end
    object cdsSolCompraVALORTOTALITEM: TFMTBCDField
      DisplayLabel = 'Total'
      FieldName = 'VALORTOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Precision = 21
      Size = 10
    end
    object cdsSolCompraCODUND: TStringField
      DisplayLabel = 'Und'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsSolCompraCODIGOAUXILIAR: TStringField
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsSolCompraDATAENTREGA: TSQLTimeStampField
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsSolCompraCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsSolCompraDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsSolCompraCODTB2FAT: TStringField
      FieldName = 'CODTB2FAT'
      Size = 10
    end
    object cdsSolCompraCODTB3FAT: TStringField
      FieldName = 'CODTB3FAT'
      Size = 10
    end
    object cdsSolCompraCODFILIAL: TSmallintField
      FieldName = 'CODFILIAL'
    end
    object cdsSolCompraDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object cdsSolCompraNUMEROSEQUENCIAL: TSmallintField
      FieldName = 'NUMEROSEQUENCIAL'
      Required = True
    end
    object cdsSolCompraHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInWhere]
      BlobType = ftMemo
      Size = 1
    end
    object cdsSolCompraQUANTIDADEORIGINAL: TFMTBCDField
      DisplayLabel = 'Qtde Original'
      FieldName = 'QUANTIDADEORIGINAL'
      Precision = 15
      Size = 4
    end
    object cdsSolCompraQUANTIDADEARECEBER: TFMTBCDField
      FieldName = 'QUANTIDADEARECEBER'
      Precision = 15
      Size = 4
    end
    object cdsSolCompraSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 1
    end
    object cdsSolCompraRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsSolCompraRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object cdsSolCompraRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsSolCompraRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object cdsSolCompraMAXNSEQ: TAggregateField
      FieldName = 'MAXNSEQ'
      Active = True
      DisplayName = ''
      Expression = 'MAX(NSEQITMMOV)'
    end
    object cdsSolCompraTOTALGERAL: TAggregateField
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      Expression = 'SUM(VALORTOTALITEM)'
    end
  end
  object dsSolCompra: TDataSource
    DataSet = cdsSolCompra
    OnStateChange = dtsPedidoStateChange
    Left = 840
    Top = 76
  end
  object sdsUsuProjetista: TSimpleDataSet
    Aggregates = <>
    DataSet.CommandText = 
      'SELECT DISTINCT(U.CODUSUARIO) FROM CRMUSUARIO U'#13#10'INNER JOIN CRMA' +
      'CESSO A ON A.CODUSUARIO = U.CODUSUARIO'#13#10'INNER JOIN CRMPERFIL P O' +
      'N P.CODPERFIL = A.CODPERFIL AND (MENUS LIKE ('#39'%A060411%'#39')'#13#10'OR ME' +
      'NUS LIKE ('#39'%A060414%'#39'))'#13#10'WHERE U.ATIVO = 1'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 752
    Top = 24
    object sdsUsuProjetistaCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Required = True
      Size = 30
    end
  end
  object dsUsuProjetista: TDataSource
    DataSet = sdsUsuProjetista
    Left = 840
    Top = 24
  end
  object sqlMaquinas: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDMOVMAQUINA,CODCOLIGADA,IDMOV,MAQUINA,HORA,'#13#10' STATUS FRO' +
      'M CRMMOVMAQUINA WHERE '#13#10' CODCOLIGADA = :CODCOLIGADA'#13#10' AND IDMOV ' +
      '= :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 132
    object sqlMaquinasIDMOVMAQUINA: TIntegerField
      FieldName = 'IDMOVMAQUINA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlMaquinasCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object sqlMaquinasIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object sqlMaquinasMAQUINA: TStringField
      FieldName = 'MAQUINA'
    end
    object sqlMaquinasHORA2: TTimeField
      FieldName = 'HORA'
    end
    object sqlMaquinasSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 10
    end
  end
  object dspMaquinas: TDataSetProvider
    DataSet = sqlMaquinas
    UpdateMode = upWhereKeyOnly
    Left = 694
    Top = 132
  end
  object cdsMaquinas: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspMaquinas'
    BeforePost = cdsMaquinasBeforePost
    AfterPost = cdsMaquinasAfterPost
    OnNewRecord = cdsMaquinasNewRecord
    OnReconcileError = cdsSolCompraReconcileError
    Left = 768
    Top = 132
    object cdsMaquinasIDMOVMAQUINA: TIntegerField
      FieldName = 'IDMOVMAQUINA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsMaquinasCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object cdsMaquinasIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsMaquinasMAQUINA: TStringField
      DisplayLabel = 'M'#225'quina'
      FieldName = 'MAQUINA'
    end
    object cdsMaquinasHORA: TTimeField
      DisplayLabel = 'Hora'
      FieldName = 'HORA'
    end
    object cdsMaquinasSTATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 10
    end
  end
  object dsMaquinas: TDataSource
    DataSet = cdsMaquinas
    OnStateChange = dtsPedidoStateChange
    Left = 840
    Top = 132
  end
  object sqlChapas: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDMOVCHAPA,C.CODCOLIGADA,IDMOV,C.IDPRD,TPRD.CODIGOPRD,'#13#10' ' +
      'TPRD.NOMEFANTASIA DESCRICAO,QTDE'#13#10' FROM CRMMOVCHAPA C'#13#10' INNER JO' +
      'IN TPRD (NOLOCK) ON TPRD.IDPRD = C.IDPRD AND TPRD.CODCOLIGADA = ' +
      'C.CODCOLIGADA'#13#10' WHERE '#13#10' C.CODCOLIGADA = :CODCOLIGADA'#13#10' AND C.ID' +
      'MOV = :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 196
    object sqlChapasIDMOVCHAPA: TIntegerField
      FieldName = 'IDMOVCHAPA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlChapasCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object sqlChapasIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object sqlChapasIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlChapasCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object sqlChapasDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInWhere]
      Size = 100
    end
    object sqlChapasQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
  end
  object dspChapas: TDataSetProvider
    DataSet = sqlChapas
    UpdateMode = upWhereKeyOnly
    Left = 694
    Top = 196
  end
  object cdsChapas: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspChapas'
    BeforePost = cdsChapasBeforePost
    OnNewRecord = cdsChapasNewRecord
    OnReconcileError = cdsSolCompraReconcileError
    Left = 768
    Top = 196
    object cdsChapasIDMOVCHAPA: TIntegerField
      FieldName = 'IDMOVCHAPA'
      Required = True
    end
    object cdsChapasCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object cdsChapasIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsChapasIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsChapasCODIGOPRD: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CODIGOPRD'
      Size = 30
    end
    object cdsChapasDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object cdsChapasQTDE: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
  end
  object dsChapas: TDataSource
    DataSet = cdsChapas
    OnStateChange = dtsPedidoStateChange
    Left = 840
    Top = 196
  end
  object frxPDFExport1: TfrxPDFExport
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    Left = 232
    Top = 520
  end
  object sqlMovSol: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT TMOV.RECCREATEDBY, TMOV.RECCREATEDON, TMOV.RECMODIFIEDBY,' +
      ' TMOV.RECMODIFIEDON, TMOV.IDMOV,NUMEROMOV,FCFO.NOMEFANTASIA FORN' +
      'ECEDOR,DATAEMISSAO,VALORLIQUIDO,'#13#10'       S.DATAALTERACAO, S.USUA' +
      'RIOALTERACAO'#13#10'FROM TMOV'#13#10'LEFT JOIN FCFO ON FCFO.CODCFO = TMOV.CO' +
      'DCFO AND FCFO.CODCOLIGADA = TMOV.CODCOLCFO '#13#10'INNER JOIN CRMMOVSO' +
      'LICITACAO S ON S.IDMOVSOL = TMOV.IDMOV AND S.CODCOLIGADA = TMOV.' +
      'CODCOLIGADA'#13#10'WHERE S.IDMOV = :IDMOV'#13#10'AND S.CODCOLIGADA = :CODCOL' +
      'IGADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 260
    object sqlMovSolIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlMovSolNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlMovSolFORNECEDOR: TStringField
      FieldName = 'FORNECEDOR'
      Size = 100
    end
    object sqlMovSolDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlMovSolVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlMovSolRECCREATEDBY: TStringField
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object sqlMovSolRECCREATEDON: TSQLTimeStampField
      FieldName = 'RECCREATEDON'
    end
    object sqlMovSolRECMODIFIEDBY: TStringField
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object sqlMovSolRECMODIFIEDON: TSQLTimeStampField
      FieldName = 'RECMODIFIEDON'
    end
    object sqlMovSolDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlMovSolUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
  end
  object dspMovSol: TDataSetProvider
    DataSet = sqlMovSol
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspSolCompraGetTableName
    Left = 694
    Top = 260
  end
  object cdsMovSol: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspMovSol'
    OnNewRecord = cdsSolCompraNewRecord
    OnReconcileError = cdsSolCompraReconcileError
    Left = 768
    Top = 260
    object cdsMovSolIDMOV: TIntegerField
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsMovSolNUMEROMOV: TStringField
      DisplayLabel = 'Numero Mov.'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsMovSolFORNECEDOR: TStringField
      DisplayLabel = 'Fornecedor'
      FieldName = 'FORNECEDOR'
      Size = 100
    end
    object cdsMovSolDATAEMISSAO: TSQLTimeStampField
      DisplayLabel = 'Data Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsMovSolVALORLIQUIDO: TFMTBCDField
      DisplayLabel = 'Vlr. L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsMovSolRECCREATEDBY: TStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'RECCREATEDBY'
      Size = 50
    end
    object cdsMovSolRECCREATEDON: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'RECCREATEDON'
      DisplayFormat = 'DD/MM/YYYY HH:NN:SS'
    end
    object cdsMovSolRECMODIFIEDBY: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'RECMODIFIEDBY'
      Size = 50
    end
    object cdsMovSolRECMODIFIEDON: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'RECMODIFIEDON'
      DisplayFormat = 'DD/MM/YYYY HH:NN:SS'
    end
    object cdsMovSolUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
    object cdsMovSolDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
      DisplayFormat = 'DD/MM/YYYY HH:NN:SS'
    end
  end
  object dsMovSol: TDataSource
    DataSet = cdsMovSol
    OnStateChange = dtsPedidoStateChange
    Left = 840
    Top = 260
  end
  object cdsItemFicha: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItemFicha'
    BeforePost = cdsItemFichaBeforePost
    AfterPost = cdsItemFichaAfterPost
    OnNewRecord = cdsItemFichaNewRecord
    Left = 184
    Top = 800
    object cdsItemFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItemFichaIDITEM: TIntegerField
      FieldName = 'IDITEM'
      Required = True
    end
    object cdsItemFichaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsItemFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
    end
    object cdsItemFichaFICHA2: TStringField
      DisplayLabel = 'Ficha'
      FieldName = 'FICHA'
      Size = 200
    end
    object cdsItemFichaQTDE: TIntegerField
      DisplayLabel = 'Fabricar'
      FieldName = 'QTDE'
    end
    object cdsItemFichaDESENHO: TStringField
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 60
    end
    object cdsItemFichaCHAPA: TFMTBCDField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      Precision = 15
      Size = 5
    end
    object cdsItemFichaESTOQUEMINIMO: TIntegerField
      DisplayLabel = 'Estoque M'#237'n.'
      FieldName = 'ESTOQUEMINIMO'
    end
    object cdsItemFichaESTOQUE: TIntegerField
      DisplayLabel = 'Estoque Atual'
      FieldName = 'ESTOQUE'
    end
    object cdsItemFichaACABAMENTO: TStringField
      DisplayLabel = 'Acabamento'
      FieldName = 'ACABAMENTO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object cdsItemFichaDIMENSAO: TStringField
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DIMENSAO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object cdsItemFichaQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
    object cdsItemFichaPONTOPEDIDO: TIntegerField
      DisplayLabel = 'Ponto Pedido'
      FieldName = 'PONTOPEDIDO'
    end
    object cdsItemFichaESTOQUEANTERIOR: TIntegerField
      DisplayLabel = 'Estoque Rep.'
      FieldName = 'ESTOQUEANTERIOR'
    end
  end
  object dspItemFicha: TDataSetProvider
    DataSet = sqlItemFicha
    UpdateMode = upWhereKeyOnly
    Left = 104
    Top = 800
  end
  object sqlItemFicha: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO' +
      ' FICHA,QTDE,QTDEBAIXADA,'#13#10'F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMEN' +
      'SAO,F.ESTOQUEMINIMO,F.ESTOQUE  FROM CRMITEMFICHAMOVIMENTO I'#13#10'INN' +
      'ER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA' +
      ' AND F.CODCOLIGADA = I.CODCOLIGADA'#13#10'WHERE I.CODCOLIGADA = :CODCO' +
      'LIGADA'#13#10'AND IDMOV = :IDMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 800
    object sqlItemFichaCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemFichaIDITEM: TIntegerField
      FieldName = 'IDITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemFichaIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object sqlItemFichaIDFICHATECNICA: TIntegerField
      FieldName = 'IDFICHATECNICA'
    end
    object SQLDataSet1FICHA: TStringField
      FieldName = 'FICHA'
      ProviderFlags = [pfInWhere]
      Size = 200
    end
    object sqlItemFichaQTDE: TIntegerField
      FieldName = 'QTDE'
    end
    object sqlItemFichaDESENHO: TStringField
      FieldName = 'DESENHO'
      ProviderFlags = [pfInWhere]
      Size = 60
    end
    object sqlItemFichaCHAPA: TFMTBCDField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 5
    end
    object sqlItemFichaESTOQUEMINIMO: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
      ProviderFlags = [pfInWhere]
    end
    object sqlItemFichaESTOQUE: TIntegerField
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object sqlItemFichaACABAMENTO: TStringField
      FieldName = 'ACABAMENTO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object sqlItemFichaDIMENSAO: TStringField
      FieldName = 'DIMENSAO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object sqlItemFichaQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
    object sqlItemFichaPONTOPEDIDO: TIntegerField
      FieldName = 'PONTOPEDIDO'
    end
    object sqlItemFichaESTOQUEANTERIOR: TIntegerField
      FieldName = 'ESTOQUEANTERIOR'
    end
  end
  object dsItemFicha: TDataSource
    DataSet = cdsItemFicha
    Left = 272
    Top = 800
  end
  object dsItensRM: TDataSource
    DataSet = cdsItensRM
    Left = 496
    Top = 856
  end
  object cdsItensRM: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItensRM'
    OnCalcFields = cdsItensRMCalcFields
    Left = 424
    Top = 808
    object cdsItensRMCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItensRMIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItensRMNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      Required = True
    end
    object cdsItensRMIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsItensRMCODUND: TStringField
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItensRMDESCRICAO: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItensRMQUANTIDADE: TFMTBCDField
      DisplayLabel = 'Qtde Total'
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object cdsItensRMSELECAOPRECO: TStringField
      FieldName = 'SELECAOPRECO'
      Size = 10
    end
    object cdsItensRMVALORUNITARIO: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALORUNITARIO'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Precision = 15
      Size = 4
    end
    object cdsItensRMDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object cdsItensRMPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      Precision = 15
      Size = 4
    end
    object cdsItensRMDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 240
    end
    object cdsItensRMHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItensRMBASEICMS: TFMTBCDField
      FieldName = 'BASEICMS'
      Precision = 15
      Size = 4
    end
    object cdsItensRMALIQUOTAICMS: TFMTBCDField
      FieldName = 'ALIQUOTAICMS'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORICMS: TFMTBCDField
      FieldName = 'VALORICMS'
      Precision = 15
      Size = 4
    end
    object cdsItensRMBASEIPI: TFMTBCDField
      FieldName = 'BASEIPI'
      Precision = 15
      Size = 4
    end
    object cdsItensRMALIQUOTAIPI: TFMTBCDField
      FieldName = 'ALIQUOTAIPI'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object cdsItensRMBASEST: TFMTBCDField
      FieldName = 'BASEST'
      Precision = 15
      Size = 4
    end
    object cdsItensRMALIQUOTAST: TFMTBCDField
      FieldName = 'ALIQUOTAST'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object cdsItensRMCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object cdsItensRMCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object cdsItensRMVALORQUILO: TFMTBCDField
      FieldName = 'VALORQUILO'
      Precision = 15
      Size = 4
    end
    object cdsItensRMVALORUNITORIGINAL: TFMTBCDField
      FieldName = 'VALORUNITORIGINAL'
      Precision = 15
      Size = 4
    end
    object cdsItensRMMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      Size = 255
    end
    object cdsItensRMvalormanual: TStringField
      FieldName = 'valormanual'
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsItensRMobsOPC: TMemoField
      FieldName = 'obsOPC'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItensRMobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItensRMPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsItensRMENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object cdsItensRMVOLUME: TStringField
      FieldName = 'VOLUME'
      Size = 15
    end
    object cdsItensRMIDPRD2: TIntegerField
      FieldName = 'IDPRD2'
    end
    object cdsItensRMCODUNDCONTROLE2: TStringField
      FieldName = 'CODUNDCONTROLE2'
      Size = 5
    end
    object cdsItensRMQTDEBAIXAR: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldKind = fkInternalCalc
      FieldName = 'QTDEBAIXAR'
      OnChange = cdsItensRMQTDEBAIXARChange
      Size = 0
    end
    object cdsItensRMQTDETOTAL: TFMTBCDField
      DisplayLabel = 'Qtde Total'
      FieldKind = fkInternalCalc
      FieldName = 'QTDETOTAL'
    end
    object cdsItensRMQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
  end
  object dspItensRM: TDataSetProvider
    DataSet = sqlItensRM
    UpdateMode = upWhereKeyOnly
    Left = 344
    Top = 832
  end
  object sqlItensRM: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT A.*,CASE WHEN A.IDPRD IN (SELECT IDPRDOLD FROM TPRD_1140 ' +
      'WHERE CODCOLIGADA = A.CODCOLIGADA) THEN                    '#13#10'(SE' +
      'LECT PR.IDPRD FROM TPRD_1140 PR WHERE PR.CODCOLIGADA = A.CODCOLI' +
      'GADA AND PR.IDPRDOLD = A.IDPRD)                       '#13#10' ELSE A.' +
      'IDPRD END IDPRD2,CASE WHEN A.IDPRD  IN (SELECT IDPRDOLD FROM TPR' +
      'D_1140 WHERE CODCOLIGADA = A.CODCOLIGADA) THEN    '#13#10' (SELECT PR.' +
      'CODUNDCONTROLE FROM TPRD_1140 PR WHERE PR.CODCOLIGADA = A.CODCOL' +
      'IGADA AND PR.IDPRDOLD = A.IDPRD)               '#13#10' ELSE (SELECT B' +
      '.CODUNDCONTROLE FROM TPRD B WHERE B.CODCOLIGADA = A.CODCOLIGADA ' +
      'AND B.IDPRD = A.IDPRD) END CODUNDCONTROLE2 '#13#10' FROM CRMITEMMOVIME' +
      'NTO A , CRMMOVIMENTO C                                          ' +
      '                                         '#13#10' WHERE A.CODCOLIGADA ' +
      '= :CODCOLIGADA AND A.ENVIADO IN (1,4)'#13#10' AND A.IDMOV = :IDMOV'#13#10' A' +
      'ND A.CODCOLIGADA = C.CODCOLIGADA AND A.IDMOV = C.IDMOV          ' +
      '                                                       '#13#10' ORDER ' +
      'BY A.NSEQITEM'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 264
    Top = 856
    object sqlItensRMCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlItensRMIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlItensRMNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      Required = True
    end
    object sqlItensRMIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlItensRMCODUND: TStringField
      FieldName = 'CODUND'
      Size = 5
    end
    object sqlItensRMDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object sqlItensRMQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      Precision = 15
      Size = 4
    end
    object sqlItensRMSELECAOPRECO: TStringField
      FieldName = 'SELECAOPRECO'
      Size = 10
    end
    object sqlItensRMVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      Precision = 15
      Size = 4
    end
    object sqlItensRMDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlItensRMPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      Precision = 15
      Size = 4
    end
    object sqlItensRMDESENHO: TStringField
      FieldName = 'DESENHO'
      Size = 240
    end
    object sqlItensRMHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlItensRMBASEICMS: TFMTBCDField
      FieldName = 'BASEICMS'
      Precision = 15
      Size = 4
    end
    object sqlItensRMALIQUOTAICMS: TFMTBCDField
      FieldName = 'ALIQUOTAICMS'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORICMS: TFMTBCDField
      FieldName = 'VALORICMS'
      Precision = 15
      Size = 4
    end
    object sqlItensRMBASEIPI: TFMTBCDField
      FieldName = 'BASEIPI'
      Precision = 15
      Size = 4
    end
    object sqlItensRMALIQUOTAIPI: TFMTBCDField
      FieldName = 'ALIQUOTAIPI'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object sqlItensRMBASEST: TFMTBCDField
      FieldName = 'BASEST'
      Precision = 15
      Size = 4
    end
    object sqlItensRMALIQUOTAST: TFMTBCDField
      FieldName = 'ALIQUOTAST'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object sqlItensRMCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object sqlItensRMCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object sqlItensRMVALORQUILO: TFMTBCDField
      FieldName = 'VALORQUILO'
      Precision = 15
      Size = 4
    end
    object sqlItensRMVALORUNITORIGINAL: TFMTBCDField
      FieldName = 'VALORUNITORIGINAL'
      Precision = 15
      Size = 4
    end
    object sqlItensRMMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      Size = 255
    end
    object sqlItensRMvalormanual: TStringField
      FieldName = 'valormanual'
      Required = True
      FixedChar = True
      Size = 1
    end
    object sqlItensRMobsOPC: TMemoField
      FieldName = 'obsOPC'
      BlobType = ftMemo
      Size = 1
    end
    object sqlItensRMobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      BlobType = ftMemo
      Size = 1
    end
    object sqlItensRMPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlItensRMENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object sqlItensRMVOLUME: TStringField
      FieldName = 'VOLUME'
      Size = 15
    end
    object sqlItensRMIDPRD2: TIntegerField
      FieldName = 'IDPRD2'
    end
    object sqlItensRMCODUNDCONTROLE2: TStringField
      FieldName = 'CODUNDCONTROLE2'
      Size = 5
    end
    object sqlItensRMQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
  end
  object sqlCRMESTRUVENDAPRODUTOS: TSQLDataSet
    CommandText = 
      'SELECT Z.*, TPRD.CODIGOAUXILIAR, TPRD.NOMEFANTASIA FROM CRMESTRU' +
      'VENDAPRODUTOS Z (NOLOCK)'#13#10'INNER JOIN TPRD ON TPRD.CODCOLIGADA = ' +
      'Z.CODCOLIGADA AND TPRD.IDPRD = Z.IDPRD'#13#10'WHERE Z.CODCOLIGADA = :C' +
      'ODCOLIGADA AND Z.IDMOV = :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 288
    object sqlCRMESTRUVENDAPRODUTOSCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlCRMESTRUVENDAPRODUTOSIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlCRMESTRUVENDAPRODUTOSNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlCRMESTRUVENDAPRODUTOSID: TIntegerField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlCRMESTRUVENDAPRODUTOSCODCOLPRD: TIntegerField
      FieldName = 'CODCOLPRD'
    end
    object sqlCRMESTRUVENDAPRODUTOSIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlCRMESTRUVENDAPRODUTOSVALOR: TFMTBCDField
      FieldName = 'VALOR'
      Precision = 15
      Size = 4
    end
    object sqlCRMESTRUVENDAPRODUTOSQTDE: TFMTBCDField
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object sqlCRMESTRUVENDAPRODUTOSVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      Precision = 18
      Size = 4
    end
    object sqlCRMESTRUVENDAPRODUTOSIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object sqlCRMESTRUVENDAPRODUTOSIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object sqlCRMESTRUVENDAPRODUTOSCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
    end
    object sqlCRMESTRUVENDAPRODUTOSNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 120
    end
  end
  object dspCRMESTRUVENDAPRODUTOS: TDataSetProvider
    DataSet = sqlCRMESTRUVENDAPRODUTOS
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 288
  end
  object cdsCRMESTRUVENDAPRODUTOS: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptUnknown
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptUnknown
        Value = 0
      end>
    ProviderName = 'dspCRMESTRUVENDAPRODUTOS'
    AfterPost = cdsCRMESTRUVENDAPRODUTOSAfterPost
    AfterDelete = cdsCRMESTRUVENDAPRODUTOSAfterDelete
    OnCalcFields = cdsCRMESTRUVENDAPRODUTOSCalcFields
    OnNewRecord = cdsCRMESTRUVENDAPRODUTOSNewRecord
    Left = 200
    Top = 288
    object cdsCRMESTRUVENDAPRODUTOSCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsCRMESTRUVENDAPRODUTOSIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsCRMESTRUVENDAPRODUTOSNSEQITMMOV: TIntegerField
      FieldName = 'NSEQITMMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsCRMESTRUVENDAPRODUTOSID: TIntegerField
      FieldName = 'ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsCRMESTRUVENDAPRODUTOSCODCOLPRD: TIntegerField
      FieldName = 'CODCOLPRD'
    end
    object cdsCRMESTRUVENDAPRODUTOSIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object cdsCRMESTRUVENDAPRODUTOSVALOR: TFMTBCDField
      DisplayLabel = 'Valor'
      FieldName = 'VALOR'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsCRMESTRUVENDAPRODUTOSQTDE: TFMTBCDField
      DisplayLabel = 'Qtde.'
      FieldName = 'QTDE'
      Precision = 15
      Size = 4
    end
    object cdsCRMESTRUVENDAPRODUTOSVALORORIGINAL: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      OnChange = cdsCRMESTRUVENDAPRODUTOSVALORORIGINALChange
      Precision = 18
      Size = 4
    end
    object cdsCRMESTRUVENDAPRODUTOSIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object cdsCRMESTRUVENDAPRODUTOSIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
    object cdsCRMESTRUVENDAPRODUTOSCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
    end
    object cdsCRMESTRUVENDAPRODUTOSNOMEFANTASIA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 120
    end
    object cdsCRMESTRUVENDAPRODUTOSTOTALITEM: TFMTBCDField
      DisplayLabel = 'Total'
      FieldKind = fkInternalCalc
      FieldName = 'TOTALITEM'
      DisplayFormat = '###,###,##0.00'
      Precision = 18
    end
    object cdsCRMESTRUVENDAPRODUTOSTOTALGERAL: TAggregateField
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      DisplayFormat = '###,###,##0.00'
      Expression = 'SUM(VALOR*QTDE)'
    end
  end
  object dtsCRMESTRUVENDAPRODUTOS: TDataSource
    DataSet = cdsCRMESTRUVENDAPRODUTOS
    Left = 288
    Top = 288
  end
  object qryPrdAcessorios: TSQLQuery
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
        Value = 0
      end
      item
        DataType = ftInteger
        Name = 'IDPRD'
        ParamType = ptInput
        Value = 0
      end>
    SQL.Strings = (
      
        'SELECT A.ID, B.NOMEFANTASIA DESCRICAO, A.valor, A.qtde, A.IDPRDV' +
        'INCULADO IDPRD, A.CODCOLPRD'
      '  FROM CRMESTRUVENDA A (NOLOCK)'
      
        ' INNER JOIN TPRODUTO B (NOLOCK) ON A.CODCOLPRD = B.CODCOLPRD AND' +
        ' A.IDPRDVINCULADO = B.IDPRD'
      'WHERE A.CODCOLIGADA = :CODCOLIGADA'
      '  AND A.IDPRD = :IDPRD'
      'ORDER BY A.ID ')
    SQLConnection = dmPrincipal.Conn
    Left = 408
    Top = 112
    object qryPrdAcessoriosID: TIntegerField
      FieldName = 'ID'
      Required = True
    end
    object qryPrdAcessoriosDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 100
    end
    object qryPrdAcessoriosvalor: TFMTBCDField
      FieldName = 'valor'
      Required = True
      Precision = 18
      Size = 4
    end
    object qryPrdAcessoriosqtde: TFMTBCDField
      FieldName = 'qtde'
      Required = True
      Precision = 18
      Size = 4
    end
    object qryPrdAcessoriosIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object qryPrdAcessoriosCODCOLPRD: TIntegerField
      FieldName = 'CODCOLPRD'
    end
  end
  object sqlRevisao: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT CRMMOVIMENTOREVISAO.* , CRMREVISAOORCAMENTO.DESCRICAO DES' +
      'CRICAOREVISAO'#13#10'FROM CRMMOVIMENTOREVISAO (NOLOCK) INNER JOIN CRMR' +
      'EVISAOORCAMENTO (NOLOCK) ON CRMMOVIMENTOREVISAO.CODCOLIGADA = CR' +
      'MREVISAOORCAMENTO.CODCOLIGADA AND CRMMOVIMENTOREVISAO.REVISAO = ' +
      'CRMREVISAOORCAMENTO.IDREVISAOORCAMENTO'#13#10'WHERE CRMMOVIMENTOREVISA' +
      'O.IDMOV = :IDMOV'#13#10'AND CRMMOVIMENTOREVISAO.CODCOLIGADA = :CODCOLI' +
      'GADA'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 616
    Top = 316
    object sqlRevisaoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRevisaoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRevisaoREVISAO: TIntegerField
      FieldName = 'REVISAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRevisaoDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlRevisaoDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlRevisaoUSUARIO: TStringField
      FieldName = 'USUARIO'
      Size = 40
    end
    object sqlRevisaoDESCRICAOREVISAO: TStringField
      FieldName = 'DESCRICAOREVISAO'
      ProviderFlags = []
      Size = 200
    end
    object sqlRevisaoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlRevisaoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
  end
  object dspRevisao: TDataSetProvider
    DataSet = sqlRevisao
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspRevisaoGetTableName
    Left = 694
    Top = 316
  end
  object dtsRevisao: TDataSource
    DataSet = cdsRevisao
    Left = 840
    Top = 316
  end
  object cdsRevisao: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspRevisao'
    Left = 768
    Top = 316
    object cdsRevisaoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsRevisaoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsRevisaoREVISAO: TIntegerField
      DisplayLabel = 'Revis'#227'o'
      FieldName = 'REVISAO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object cdsRevisaoDESCRICAO: TMemoField
      FieldName = 'DESCRICAO'
      BlobType = ftMemo
    end
    object cdsRevisaoUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIO'
      Size = 40
    end
    object cdsRevisaoDATA: TSQLTimeStampField
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATA'
    end
    object cdsRevisaoDESCRICAOREVISAO: TStringField
      DisplayLabel = 'Revis'#227'o'
      FieldName = 'DESCRICAOREVISAO'
      ProviderFlags = []
      Size = 200
    end
    object cdsRevisaoDATAALTERACAO: TSQLTimeStampField
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsRevisaoUSUARIOALTERACAO: TStringField
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 40
    end
  end
  object sqlMovimentoStatus: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMMOVIMENTOSTATUS'#13#10'WHERE CODCOLIGADA = :CODCOLIGA' +
      'DA'#13#10'  AND IDMOV = :IDMOV'
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 472
    object sqlMovimentoStatusCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object sqlMovimentoStatusIDMOV: TIntegerField
      FieldName = 'IDMOV'
      Required = True
    end
    object sqlMovimentoStatusIDCRMMOVIMENTOSTATUS: TIntegerField
      FieldName = 'IDCRMMOVIMENTOSTATUS'
      Required = True
    end
    object sqlMovimentoStatusSTATUSANTIGO: TStringField
      FieldName = 'STATUSANTIGO'
    end
    object sqlMovimentoStatusSTATUSNOVO: TStringField
      FieldName = 'STATUSNOVO'
    end
    object sqlMovimentoStatusMOTIVO: TMemoField
      FieldName = 'MOTIVO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlMovimentoStatusDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlMovimentoStatusUSUARIO: TStringField
      FieldName = 'USUARIO'
      Size = 40
    end
  end
  object dspMovimentoStatus: TDataSetProvider
    DataSet = sqlMovimentoStatus
    UpdateMode = upWhereKeyOnly
    Left = 120
    Top = 472
  end
  object cdsMovimentoStatus: TClientDataSet
    Aggregates = <>
    AggregatesActive = True
    Params = <>
    ProviderName = 'dspMovimentoStatus'
    Left = 200
    Top = 472
    object cdsMovimentoStatusCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
    end
    object cdsMovimentoStatusIDMOV: TIntegerField
      FieldName = 'IDMOV'
    end
    object cdsMovimentoStatusIDCRMMOVIMENTOSTATUS: TIntegerField
      FieldName = 'IDCRMMOVIMENTOSTATUS'
    end
    object cdsMovimentoStatusSTATUSANTIGO: TStringField
      DisplayLabel = 'Status Antigo'
      FieldName = 'STATUSANTIGO'
    end
    object cdsMovimentoStatusSTATUSNOVO: TStringField
      DisplayLabel = 'Status Novo'
      FieldName = 'STATUSNOVO'
    end
    object cdsMovimentoStatusMOTIVO: TMemoField
      DisplayLabel = 'Motivo'
      FieldName = 'MOTIVO'
      BlobType = ftMemo
    end
    object cdsMovimentoStatusDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsMovimentoStatusUSUARIO: TStringField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'USUARIO'
      Size = 40
    end
  end
  object dsMovimentoStatus: TDataSource
    DataSet = cdsMovimentoStatus
    Left = 288
    Top = 472
  end
  object sqlAux1: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 408
    Top = 168
  end
  object sqlAux2: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 408
    Top = 216
  end
  object sqlItemFichaLote: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT I.IDMOV,I.CODCOLIGADA,IDITEM,I.IDFICHATECNICA,F.DESCRICAO' +
      ' FICHA,QTDE,QTDEBAIXADA,'#13#10'F.DESENHO,F.CHAPA,F.ACABAMENTO,F.DIMEN' +
      'SAO,F.ESTOQUEMINIMO,F.ESTOQUE  FROM CRMITEMFICHAMOVIMENTO I'#13#10'INN' +
      'ER JOIN CRMFICHATECNICA F ON F.IDFICHATECNICA = I.IDFICHATECNICA' +
      ' AND F.CODCOLIGADA = I.CODCOLIGADA'#13#10'WHERE I.CODCOLIGADA = :CODCO' +
      'LIGADA'#13#10'AND IDMOV = :IDMOV'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDMOV'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 640
    Top = 808
    object SmallintField2: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField5: TIntegerField
      FieldName = 'IDITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField6: TIntegerField
      FieldName = 'IDMOV'
    end
    object IntegerField7: TIntegerField
      FieldName = 'IDFICHATECNICA'
    end
    object StringField2: TStringField
      FieldName = 'FICHA'
      ProviderFlags = [pfInWhere]
      Size = 200
    end
    object IntegerField8: TIntegerField
      FieldName = 'QTDE'
    end
    object StringField3: TStringField
      FieldName = 'DESENHO'
      ProviderFlags = [pfInWhere]
      Size = 60
    end
    object FMTBCDField5: TFMTBCDField
      FieldName = 'CHAPA'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 5
    end
    object IntegerField9: TIntegerField
      FieldName = 'ESTOQUEMINIMO'
      ProviderFlags = [pfInWhere]
    end
    object IntegerField10: TIntegerField
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object StringField4: TStringField
      FieldName = 'ACABAMENTO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object StringField5: TStringField
      FieldName = 'DIMENSAO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object FMTBCDField6: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
    object sqlItemFichaLotePONTOPEDIDO: TIntegerField
      FieldName = 'PONTOPEDIDO'
    end
    object sqlItemFichaLoteESTOQUEANTERIOR: TIntegerField
      FieldName = 'ESTOQUEANTERIOR'
    end
  end
  object dspItemFichaLote: TDataSetProvider
    DataSet = sqlItemFichaLote
    UpdateMode = upWhereKeyOnly
    Left = 712
    Top = 808
  end
  object cdsItemFichaLote: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspItemFichaLote'
    BeforePost = cdsItemFichaBeforePost
    AfterPost = cdsItemFichaLoteAfterPost
    OnCalcFields = cdsItemFichaLoteCalcFields
    OnNewRecord = cdsItemFichaNewRecord
    Left = 792
    Top = 760
    object SmallintField3: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object IntegerField11: TIntegerField
      FieldName = 'IDITEM'
      ProviderFlags = [pfInWhere]
      Required = True
    end
    object IntegerField12: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInWhere]
    end
    object IntegerField13: TIntegerField
      FieldName = 'IDFICHATECNICA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object StringField6: TStringField
      DisplayLabel = 'Ficha'
      FieldName = 'FICHA'
      ProviderFlags = [pfInWhere]
      Size = 200
    end
    object IntegerField14: TIntegerField
      DisplayLabel = 'Fabricar'
      FieldName = 'QTDE'
      ProviderFlags = [pfInWhere]
    end
    object StringField7: TStringField
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      ProviderFlags = [pfInWhere]
      Size = 60
    end
    object FMTBCDField7: TFMTBCDField
      DisplayLabel = 'Chapa'
      FieldName = 'CHAPA'
      ProviderFlags = [pfInWhere]
      Precision = 15
      Size = 5
    end
    object IntegerField15: TIntegerField
      DisplayLabel = 'Estoque M'#237'n.'
      FieldName = 'ESTOQUEMINIMO'
    end
    object IntegerField16: TIntegerField
      DisplayLabel = 'Estoque Atual'
      FieldName = 'ESTOQUE'
      ProviderFlags = [pfInWhere]
    end
    object StringField8: TStringField
      DisplayLabel = 'Acabamento'
      FieldName = 'ACABAMENTO'
      ProviderFlags = [pfInWhere]
      Size = 10
    end
    object StringField9: TStringField
      DisplayLabel = 'Dimens'#227'o'
      FieldName = 'DIMENSAO'
      ProviderFlags = [pfInWhere]
      Size = 30
    end
    object FMTBCDField8: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      ProviderFlags = [pfInWhere]
      Precision = 18
      Size = 4
    end
    object cdsItemFichaLotePONTOPEDIDO: TIntegerField
      DisplayLabel = 'Ponto Pedido'
      FieldName = 'PONTOPEDIDO'
      ProviderFlags = [pfInWhere]
    end
    object cdsItemFichaLoteESTOQUEANTERIOR: TIntegerField
      DisplayLabel = 'Estoque'
      FieldName = 'ESTOQUEANTERIOR'
      ProviderFlags = [pfInWhere]
    end
  end
  object dsItemFichaLote: TDataSource
    DataSet = cdsItemFichaLote
    Left = 880
    Top = 808
  end
end
