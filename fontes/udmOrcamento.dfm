object dmOrcamento: TdmOrcamento
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 563
  Width = 1011
  object dtsOrcamento: TDataSource
    DataSet = cdsOrcamento
    OnStateChange = dtsOrcamentoStateChange
    Left = 288
    Top = 24
  end
  object cdsOrcamento: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'DATAFOLLOWUP'
    Params = <>
    ProviderName = 'dspOrcamento'
    AfterInsert = cdsOrcamentoAfterInsert
    BeforeEdit = cdsOrcamentoBeforeEdit
    BeforePost = cdsOrcamentoBeforePost
    AfterScroll = cdsOrcamentoAfterScroll
    BeforeApplyUpdates = cdsOrcamentoBeforeApplyUpdates
    AfterApplyUpdates = cdsOrcamentoAfterApplyUpdates
    Left = 208
    Top = 16
    object cdsOrcamentoCODCOLIGADA: TIntegerField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsOrcamentoIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsOrcamentoSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Status'
      FieldName = 'STATUS'
      Size = 50
    end
    object cdsOrcamentoIDTIPOPEDIDO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Tipo Pedido'
      FieldName = 'IDTIPOPEDIDO'
    end
    object cdsOrcamentoDATAEMISSAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Emiss'#227'o'
      FieldName = 'DATAEMISSAO'
    end
    object cdsOrcamentoDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsOrcamentoPRAZOENTREGA: TStringField
      Tag = 1
      DisplayLabel = 'Prazo Entrega'
      FieldName = 'PRAZOENTREGA'
      Size = 30
    end
    object cdsOrcamentoCODFILIAL: TIntegerField
      Tag = 1
      DisplayLabel = 'C'#243'd.Filial'
      FieldName = 'CODFILIAL'
    end
    object cdsOrcamentoCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Cliente'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsOrcamentoCODCOLCFO: TIntegerField
      DisplayLabel = 'C'#243'd.Coligada Cliente'
      FieldName = 'CODCOLCFO'
    end
    object cdsOrcamentoCODLOC: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Local'
      FieldName = 'CODLOC'
      Size = 15
    end
    object cdsOrcamentoIDNAT: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Natureza'
      FieldName = 'IDNAT'
    end
    object cdsOrcamentoCODCPG: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Cond.Pagto.'
      FieldName = 'CODCPG'
      Size = 5
    end
    object cdsOrcamentoNUMPEDIDO: TStringField
      Tag = 1
      DisplayLabel = 'N'#186' Pedido'
      DisplayWidth = 20
      FieldName = 'NUMPEDIDO'
    end
    object cdsOrcamentoCODRPR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Representante'
      FieldName = 'CODRPR'
      Size = 15
    end
    object cdsOrcamentoIDREVISAOORCAMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Rev. Or'#231'amento'
      FieldName = 'IDREVISAOORCAMENTO'
    end
    object cdsOrcamentoCONTATOORCAMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Contato Or'#231'amento'
      FieldName = 'CONTATOORCAMENTO'
      Size = 100
    end
    object cdsOrcamentoTIPOFRETE: TIntegerField
      Tag = 1
      DisplayLabel = 'Tipo Frete'
      FieldName = 'TIPOFRETE'
    end
    object cdsOrcamentoCODTRA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Transportadora'
      FieldName = 'CODTRA'
      Size = 5
    end
    object cdsOrcamentoHISTORICO: TMemoField
      Tag = 1
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cadastro'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsOrcamentoDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cadastro'
      FieldName = 'DATACRIACAO'
    end
    object cdsOrcamentoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsOrcamentoDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsOrcamentoVALORBRUTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Bruto'
      FieldName = 'VALORBRUTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoVALORLIQUIDO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor L'#237'quido'
      FieldName = 'VALORLIQUIDO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoVALORIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'VALORIPI'
      DisplayFormat = '###,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoVALORST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'VALORST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoCOMISSAO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Comiss'#227'o'
      FieldName = 'COMISSAO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoINTEGRADO: TStringField
      Tag = 1
      DisplayLabel = 'Integrado'
      FieldName = 'INTEGRADO'
      Size = 1
    end
    object cdsOrcamentoIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Motivo'
      FieldName = 'IDMOTIVO'
    end
    object cdsOrcamentoCODTMV: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'CODTMV'
      Size = 10
    end
    object cdsOrcamentoSERIE: TStringField
      Tag = 1
      DisplayLabel = 'S'#233'rie'
      FieldName = 'SERIE'
      Size = 3
    end
    object cdsOrcamentoSTATUSORIGINAL: TStringField
      Tag = 1
      DisplayLabel = 'Status Original'
      FieldName = 'STATUSORIGINAL'
      Size = 50
    end
    object cdsOrcamentoMOTIVOBLOQUEIO: TMemoField
      Tag = 1
      DisplayLabel = 'Motivo Bloqueio'
      FieldName = 'MOTIVOBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoMOTIVODESBLOQUEIO: TMemoField
      Tag = 1
      DisplayLabel = 'Motivo Desbloqueio'
      FieldName = 'MOTIVODESBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoUSUARIODESBLOQUEIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Desbloqueio'
      FieldName = 'USUARIODESBLOQUEIO'
      Size = 30
    end
    object cdsOrcamentoDATADESBLOQUEIO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Desbloqueio'
      FieldName = 'DATADESBLOQUEIO'
    end
    object cdsOrcamentoUSUARIOBLOQUEIO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Bloqueio'
      FieldName = 'USUARIOBLOQUEIO'
      Size = 30
    end
    object cdsOrcamentoDATABLOQUEIO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Bloqueio'
      FieldName = 'DATABLOQUEIO'
    end
    object cdsOrcamentoUSUARIOINTEGRACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Integra'#231#227'o'
      FieldName = 'USUARIOINTEGRACAO'
      Size = 30
    end
    object cdsOrcamentoDATAINTEGRACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Integra'#231#227'o'
      FieldName = 'DATAINTEGRACAO'
    end
    object cdsOrcamentoIDMOVGERADO: TIntegerField
      Tag = 1
      DisplayLabel = 'Id Mov. Gerado'
      FieldName = 'IDMOVGERADO'
    end
    object cdsOrcamentoNORDEMGERADO: TStringField
      Tag = 1
      DisplayLabel = 'N'#176' Mov. Gerado'
      FieldName = 'NORDEMGERADO'
      Size = 25
    end
    object cdsOrcamentoUSUARIOESTORNO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Estorno'
      FieldName = 'USUARIOESTORNO'
      Size = 30
    end
    object cdsOrcamentoDATAESTORNO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Estorno'
      FieldName = 'DATAESTORNO'
    end
    object cdsOrcamentoOBS: TMemoField
      Tag = 1
      DisplayLabel = 'Obs.'
      FieldName = 'OBS'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoDESCONTO: TFMTBCDField
      DisplayLabel = 'Desconto'
      FieldName = 'DESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentocomentario: TMemoField
      Tag = 1
      DisplayLabel = 'Coment'#225'rio'
      FieldName = 'comentario'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoIDFOLLOWUP: TIntegerField
      DisplayLabel = 'Id FollowUp'
      FieldName = 'IDFOLLOWUP'
    end
    object cdsOrcamentoDATAFOLLOWUP: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Pr'#243'ximo Contato'
      FieldName = 'DATAFOLLOWUP'
    end
    object cdsOrcamentoNOMECLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'Cliente'
      FieldName = 'NOMECLIENTE'
      Size = 60
    end
    object cdsOrcamentoCNPJCLIENTE: TStringField
      Tag = 1
      DisplayLabel = 'CNPJ'
      FieldName = 'CNPJCLIENTE'
    end
    object cdsOrcamentoNOMETRANSP: TStringField
      Tag = 1
      DisplayLabel = 'Transportadora'
      FieldName = 'NOMETRANSP'
      Size = 40
    end
    object cdsOrcamentoDESCRICAOTIPOPEDIDO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Pedido'
      FieldName = 'DESCRICAOTIPOPEDIDO'
      Size = 200
    end
    object cdsOrcamentoNOMEFILIAL: TStringField
      Tag = 1
      DisplayLabel = 'Filial'
      FieldName = 'NOMEFILIAL'
      Size = 100
    end
    object cdsOrcamentoNOMELOCALESTOQUE: TStringField
      Tag = 1
      DisplayLabel = 'Local Estoque'
      FieldName = 'NOMELOCALESTOQUE'
      Size = 40
    end
    object cdsOrcamentoNOMENATUREZA: TStringField
      Tag = 1
      DisplayLabel = 'Natureza'
      FieldName = 'NOMENATUREZA'
      Size = 50
    end
    object cdsOrcamentoCODNATUREZA: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Natureza'
      FieldName = 'CODNATUREZA'
    end
    object cdsOrcamentoDESCRICAOCPG: TStringField
      Tag = 1
      DisplayLabel = 'Condi'#231#227'o Pagto.'
      FieldName = 'DESCRICAOCPG'
      Size = 100
    end
    object cdsOrcamentoNOMEREPRESENTANTE: TStringField
      Tag = 1
      DisplayLabel = 'Representante'
      FieldName = 'NOMEREPRESENTANTE'
      Size = 40
    end
    object cdsOrcamentoDESCRICAOREVISAO: TStringField
      Tag = 1
      DisplayLabel = 'Revis'#227'o'
      FieldName = 'DESCRICAOREVISAO'
      Size = 200
    end
    object cdsOrcamentoDESCRICAOMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Motivo'
      FieldName = 'DESCRICAOMOTIVO'
      Size = 200
    end
    object cdsOrcamentoFRETE: TStringField
      Tag = 1
      DisplayLabel = 'Frete'
      FieldName = 'FRETE'
      Size = 9
    end
    object cdsOrcamentoNOMETIPOMOVIMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Movimento'
      FieldName = 'NOMETIPOMOVIMENTO'
      Size = 100
    end
    object cdsOrcamentoDESCRICAOSTATUS: TStringField
      DisplayLabel = 'Descri'#231#227'o Status'
      FieldName = 'DESCRICAOSTATUS'
      Size = 50
    end
    object cdsOrcamentoDESCRICAOINTEGRADO: TStringField
      DisplayLabel = 'Descri'#231#227'o Integrado'
      FieldName = 'DESCRICAOINTEGRADO'
      Size = 1
    end
    object cdsOrcamentoCIDADE: TStringField
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 32
    end
    object cdsOrcamentoCODETD: TStringField
      DisplayLabel = 'UF'
      FieldName = 'CODETD'
      Size = 2
    end
    object cdsOrcamentoDESCRICAOFOLLOWUP: TMemoField
      DisplayLabel = 'FollowUp'
      FieldName = 'DESCRICAOFOLLOWUP'
      BlobType = ftMemo
      Size = 1
    end
    object cdsOrcamentoNUMEROMOV: TStringField
      Tag = 1
      DisplayLabel = 'N'#176' Movimento'
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object cdsOrcamentoSTATUSENG: TStringField
      Tag = 1
      DisplayLabel = 'Status Processo'
      FieldName = 'STATUSENG'
      ProviderFlags = [pfInUpdate]
      Size = 30
    end
    object cdsOrcamentoEMBALAGEM: TStringField
      DisplayLabel = 'Embalagem'
      FieldName = 'EMBALAGEM'
      Size = 15
    end
    object cdsOrcamentoVOLUME: TIntegerField
      DisplayLabel = 'Volume'
      FieldName = 'VOLUME'
    end
    object cdsOrcamentoPESOLIQUIDO: TFMTBCDField
      DisplayLabel = 'Peso L'#237'quido'
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoPESOBRUTO: TFMTBCDField
      DisplayLabel = 'Peso Bruto'
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object cdsOrcamentoIDMOVSOL: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Sol.Compra'
      FieldName = 'IDMOVSOL'
    end
    object cdsOrcamentoDATAFECHAMENTO: TSQLTimeStampField
      DisplayLabel = 'Fechamento'
      FieldName = 'DATAFECHAMENTO'
    end
    object cdsOrcamentoDTPREVLIBERACAO: TSQLTimeStampField
      DisplayLabel = 'Previs'#227'o Libera'#231#227'o'
      FieldName = 'DTPREVLIBERACAO'
    end
    object cdsOrcamentoCODUSUPROJETISTA: TStringField
      Tag = 1
      DisplayLabel = 'Projetista'
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object cdsOrcamentoDTSOLICITACAO: TSQLTimeStampField
      DisplayLabel = 'Data Sol.Compra'
      FieldName = 'DTSOLICITACAO'
    end
    object cdsOrcamentoINICIOPROJETO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'In'#237'cio Projeto'
      FieldName = 'INICIOPROJETO'
    end
    object cdsOrcamentoFIMPROJETO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Fim Projeto'
      FieldName = 'FIMPROJETO'
    end
    object cdsOrcamentoTEMPOPROJETO: TTimeField
      Tag = 1
      DisplayLabel = 'Tempo Projeto'
      FieldName = 'TEMPOPROJETO'
    end
    object cdsOrcamentoTEMSOLICITACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'Tem Solicita'#231#227'o ?'
      FieldName = 'TEMSOLICITACAO'
    end
    object cdsOrcamentoMOTIVOPAUSA: TStringField
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
    object cdsOrcamentoPINTURAEXTINT: TStringField
      FieldName = 'PINTURAEXTINT'
      Size = 35
    end
    object cdsOrcamentoPLACAMONTAGEM: TStringField
      FieldName = 'PLACAMONTAGEM'
      Size = 35
    end
    object cdsOrcamentoBASESOLEIRA: TStringField
      FieldName = 'BASESOLEIRA'
      Size = 35
    end
    object cdsOrcamentoESPECIALPINTURAEXTINT: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT'
      Size = 60
    end
    object cdsOrcamentoESPECIALPLACAMONTAGEM: TStringField
      FieldName = 'ESPECIALPLACAMONTAGEM'
      Size = 60
    end
    object cdsOrcamentoESPECIALBASESOLEIRA: TStringField
      FieldName = 'ESPECIALBASESOLEIRA'
      Size = 60
    end
    object cdsOrcamentoCAMADAMEDIATEMPO: TStringField
      FieldName = 'CAMADAMEDIATEMPO'
      Size = 10
    end
    object cdsOrcamentoCAMADAMEDIAABRIGADO: TStringField
      FieldName = 'CAMADAMEDIAABRIGADO'
      Size = 10
    end
    object cdsOrcamentoESPECIALPINTURAEXTINT2: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT2'
      Size = 60
    end
    object cdsOrcamentoFUNDOPRIMER: TIntegerField
      FieldName = 'FUNDOPRIMER'
    end
    object cdsOrcamentoCAMADAMEDIA: TStringField
      FieldName = 'CAMADAMEDIA'
      Size = 10
    end
    object cdsOrcamentoCAMADAENCONTRADA1: TStringField
      FieldName = 'CAMADAENCONTRADA1'
      Size = 60
    end
    object cdsOrcamentoCAMADAENCONTRADA2: TStringField
      FieldName = 'CAMADAENCONTRADA2'
      Size = 60
    end
    object cdsOrcamentoESPECIALLOTE: TStringField
      FieldName = 'ESPECIALLOTE'
      Size = 60
    end
    object cdsOrcamentoGRAUPROTECAO: TStringField
      FieldName = 'GRAUPROTECAO'
      Size = 100
    end
    object cdsOrcamentoFORMACONSTRUTIVA: TStringField
      FieldName = 'FORMACONSTRUTIVA'
      Size = 100
    end
  end
  object dspOrcamento: TDataSetProvider
    DataSet = sqlOrcamento
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspOrcamentoGetTableName
    Left = 120
    Top = 24
  end
  object sqlOrcamento: TSQLDataSet
    SchemaName = 'dbo'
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
      'LOWUP,A.NUMEROMOV'#13#10'           ,A.STATUSENG,A.EMBALAGEM,A.VOLUME,' +
      'A.PESOLIQUIDO,A.PESOBRUTO,A.DATAFECHAMENTO,A.IDMOVSOL,A.TEMPOPRO' +
      'JETO'#13#10'           ,A.INICIOPROJETO,A.FIMPROJETO,A.DTPREVLIBERACAO' +
      ',A.CODUSUPROJETISTA,A.TEMSOLICITACAO,A.MOTIVOPAUSA'#13#10'           ,' +
      'A.PINTURAEXTINT,A.PLACAMONTAGEM,A.BASESOLEIRA,A.ESPECIALPINTURAE' +
      'XTINT, A.ESPECIALPLACAMONTAGEM,A.CAMADAMEDIA                   '#13 +
      #10'           ,A.ESPECIALBASESOLEIRA,A.CAMADAMEDIATEMPO,A.CAMADAME' +
      'DIAABRIGADO,A.ESPECIALPINTURAEXTINT2,A.FUNDOPRIMER,   '#13#10'        ' +
      '   A.CAMADAENCONTRADA1, A.CAMADAENCONTRADA2, A.ESPECIALLOTE, A.G' +
      'RAUPROTECAO, A.FORMACONSTRUTIVA,      '#13#10'       FCFO.NOME NOMECLI' +
      'ENTE,'#13#10'       FCFO.CGCCFO CNPJCLIENTE,'#13#10'       TTRA.NOME NOMETRA' +
      'NSP,'#13#10'       CRMTIPOPEDIDO.DESCRICAO DESCRICAOTIPOPEDIDO,'#13#10'     ' +
      '  GFILIAL.NOMEFANTASIA NOMEFILIAL,'#13#10'       TLOC.NOME NOMELOCALES' +
      'TOQUE,'#13#10'       DNATUREZA.NOME NOMENATUREZA,'#13#10'       DNATUREZA.CO' +
      'DNAT CODNATUREZA,'#13#10'       TCPG.NOME DESCRICAOCPG,'#13#10'       TRPR.N' +
      'OME  NOMEREPRESENTANTE,'#13#10'       CRMREVISAOORCAMENTO.DESCRICAO DE' +
      'SCRICAOREVISAO,'#13#10'       CRMMOTIVOS.DESCRICAO DESCRICAOMOTIVO,'#13#10' ' +
      '      TTMV.NOME NOMETIPOMOVIMENTO,'#13#10'       CASE WHEN A.TIPOFRETE' +
      ' = 0 THEN '#39'TERCEIROS'#39' WHEN A.TIPOFRETE = 1 THEN '#39'CIF'#39' WHEN A.TIP' +
      'OFRETE = 2  THEN '#39'FOB'#39' ELSE '#39'CIF AT'#201' SP'#39' END FRETE, '#13#10'       A.S' +
      'TATUS DESCRICAOSTATUS, '#13#10'       A.INTEGRADO DESCRICAOINTEGRADO, ' +
      #13#10'       FCFO.CIDADE, FCFO.CODETD,'#13#10'       CRMFOLLOWUP.DESCRICAO' +
      ' DESCRICAOFOLLOWUP,'#13#10'       SOL.DATAEMISSAO DTSOLICITACAO'#13#10'FROM ' +
      'CRMMOVIMENTO A (NOLOCK)'#13#10'LEFT OUTER JOIN FCFO (NOLOCK) ON A.CODC' +
      'OLCFO = FCFO.CODCOLIGADA AND A.CODCFO = FCFO.CODCFO'#13#10'LEFT OUTER ' +
      'JOIN TTRA (NOLOCK) ON A.CODCOLIGADA = TTRA.CODCOLIGADA AND A.COD' +
      'TRA = TTRA.CODTRA'#13#10'LEFT OUTER JOIN CRMTIPOPEDIDO (NOLOCK) ON A.C' +
      'ODCOLIGADA = CRMTIPOPEDIDO.CODCOLIGADA AND A.IDTIPOPEDIDO = CRMT' +
      'IPOPEDIDO.IDTIPOPEDIDO'#13#10'LEFT OUTER JOIN GFILIAL (NOLOCK) ON A.CO' +
      'DCOLIGADA = GFILIAL.CODCOLIGADA AND A.CODFILIAL = GFILIAL.CODFIL' +
      'IAL'#13#10'LEFT OUTER JOIN TLOC (NOLOCK) ON A.CODCOLIGADA = TLOC.CODCO' +
      'LIGADA AND A.CODLOC = TLOC.CODLOC  AND A.CODFILIAL = TLOC.CODFIL' +
      'IAL'#13#10'LEFT OUTER JOIN DNATUREZA (NOLOCK) ON A.CODCOLIGADA = DNATU' +
      'REZA.CODCOLIGADA AND A.IDNAT = DNATUREZA.IDNAT'#13#10'LEFT OUTER JOIN ' +
      'TCPG (NOLOCK) ON A.CODCOLIGADA = TCPG.CODCOLIGADA AND A.CODCPG =' +
      ' TCPG.CODCPG'#13#10'LEFT OUTER JOIN TRPR (NOLOCK) ON A.CODCOLIGADA = T' +
      'RPR.CODCOLIGADA AND A.CODRPR = TRPR.CODRPR'#13#10'LEFT OUTER JOIN CRMR' +
      'EVISAOORCAMENTO (NOLOCK) ON A.CODCOLIGADA = CRMREVISAOORCAMENTO.' +
      'CODCOLIGADA AND A.IDREVISAOORCAMENTO = CRMREVISAOORCAMENTO.IDREV' +
      'ISAOORCAMENTO'#13#10'LEFT OUTER JOIN CRMMOTIVOS (NOLOCK) ON A.CODCOLIG' +
      'ADA = CRMMOTIVOS.CODCOLIGADA AND A.IDMOTIVO = CRMMOTIVOS.IDMOTIV' +
      'O'#13#10'LEFT OUTER JOIN TTMV (NOLOCK) ON A.CODCOLIGADA = TTMV.CODCOLI' +
      'GADA AND A.CODTMV = TTMV.CODTMV'#13#10'LEFT OUTER JOIN CRMFOLLOWUP (NO' +
      'LOCK) ON A.CODCOLCFO = CRMFOLLOWUP.CODCOLCFO AND A.CODCFO = CRMF' +
      'OLLOWUP.CODCFO AND A.IDFOLLOWUP = CRMFOLLOWUP.IDFOLLOWUP'#13#10'LEFT O' +
      'UTER JOIN TMOV SOL (NOLOCK)  ON SOL.IDMOV = A.IDMOVSOL AND SOL.C' +
      'ODCOLIGADA = A.CODCOLIGADA'
    MaxBlobSize = 1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 24
    object sqlOrcamentoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlOrcamentoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlOrcamentoSTATUS: TStringField
      FieldName = 'STATUS'
      Size = 50
    end
    object sqlOrcamentoIDTIPOPEDIDO: TIntegerField
      FieldName = 'IDTIPOPEDIDO'
    end
    object sqlOrcamentoDATAEMISSAO: TSQLTimeStampField
      FieldName = 'DATAEMISSAO'
    end
    object sqlOrcamentoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
    end
    object sqlOrcamentoPRAZOENTREGA: TStringField
      FieldName = 'PRAZOENTREGA'
      Size = 30
    end
    object sqlOrcamentoCODFILIAL: TIntegerField
      FieldName = 'CODFILIAL'
    end
    object sqlOrcamentoCODCFO: TStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlOrcamentoCODCOLCFO: TIntegerField
      FieldName = 'CODCOLCFO'
    end
    object sqlOrcamentoCODLOC: TStringField
      FieldName = 'CODLOC'
      Size = 15
    end
    object sqlOrcamentoIDNAT: TIntegerField
      FieldName = 'IDNAT'
    end
    object sqlOrcamentoCODCPG: TStringField
      FieldName = 'CODCPG'
      Size = 5
    end
    object sqlOrcamentoNUMPEDIDO: TStringField
      FieldName = 'NUMPEDIDO'
      Size = 30
    end
    object sqlOrcamentoCODRPR: TStringField
      FieldName = 'CODRPR'
      Size = 15
    end
    object sqlOrcamentoIDREVISAOORCAMENTO: TIntegerField
      FieldName = 'IDREVISAOORCAMENTO'
    end
    object sqlOrcamentoCONTATOORCAMENTO: TStringField
      FieldName = 'CONTATOORCAMENTO'
      Size = 100
    end
    object sqlOrcamentoTIPOFRETE: TIntegerField
      FieldName = 'TIPOFRETE'
    end
    object sqlOrcamentoCODTRA: TStringField
      FieldName = 'CODTRA'
      Size = 5
    end
    object sqlOrcamentoHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlOrcamentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlOrcamentoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlOrcamentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlOrcamentoVALORBRUTO: TFMTBCDField
      FieldName = 'VALORBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoVALORLIQUIDO: TFMTBCDField
      FieldName = 'VALORLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoVALORST: TFMTBCDField
      FieldName = 'VALORST'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoCOMISSAO: TFMTBCDField
      FieldName = 'COMISSAO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoINTEGRADO: TStringField
      FieldName = 'INTEGRADO'
      Size = 1
    end
    object sqlOrcamentoIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlOrcamentoCODTMV: TStringField
      FieldName = 'CODTMV'
      Size = 10
    end
    object sqlOrcamentoSERIE: TStringField
      FieldName = 'SERIE'
      Size = 3
    end
    object sqlOrcamentoSTATUSORIGINAL: TStringField
      FieldName = 'STATUSORIGINAL'
      Size = 50
    end
    object sqlOrcamentoMOTIVOBLOQUEIO: TMemoField
      FieldName = 'MOTIVOBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoMOTIVODESBLOQUEIO: TMemoField
      FieldName = 'MOTIVODESBLOQUEIO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoUSUARIODESBLOQUEIO: TStringField
      FieldName = 'USUARIODESBLOQUEIO'
      Size = 30
    end
    object sqlOrcamentoDATADESBLOQUEIO: TSQLTimeStampField
      FieldName = 'DATADESBLOQUEIO'
    end
    object sqlOrcamentoUSUARIOBLOQUEIO: TStringField
      FieldName = 'USUARIOBLOQUEIO'
      Size = 30
    end
    object sqlOrcamentoDATABLOQUEIO: TSQLTimeStampField
      FieldName = 'DATABLOQUEIO'
    end
    object sqlOrcamentoUSUARIOINTEGRACAO: TStringField
      FieldName = 'USUARIOINTEGRACAO'
      Size = 30
    end
    object sqlOrcamentoDATAINTEGRACAO: TSQLTimeStampField
      FieldName = 'DATAINTEGRACAO'
    end
    object sqlOrcamentoIDMOVGERADO: TIntegerField
      FieldName = 'IDMOVGERADO'
    end
    object sqlOrcamentoNORDEMGERADO: TStringField
      FieldName = 'NORDEMGERADO'
      Size = 25
    end
    object sqlOrcamentoUSUARIOESTORNO: TStringField
      FieldName = 'USUARIOESTORNO'
      Size = 30
    end
    object sqlOrcamentoDATAESTORNO: TSQLTimeStampField
      FieldName = 'DATAESTORNO'
    end
    object sqlOrcamentoOBS: TMemoField
      FieldName = 'OBS'
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoDESCONTO: TFMTBCDField
      FieldName = 'DESCONTO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentocomentario: TMemoField
      FieldName = 'comentario'
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoIDFOLLOWUP: TIntegerField
      FieldName = 'IDFOLLOWUP'
    end
    object sqlOrcamentoDATAFOLLOWUP: TSQLTimeStampField
      FieldName = 'DATAFOLLOWUP'
    end
    object sqlOrcamentoNUMEROMOV: TStringField
      FieldName = 'NUMEROMOV'
      Size = 35
    end
    object sqlOrcamentoSTATUSENG: TStringField
      FieldName = 'STATUSENG'
      Size = 30
    end
    object sqlOrcamentoEMBALAGEM: TStringField
      FieldName = 'EMBALAGEM'
      Size = 15
    end
    object sqlOrcamentoVOLUME: TIntegerField
      FieldName = 'VOLUME'
    end
    object sqlOrcamentoPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoPESOBRUTO: TFMTBCDField
      FieldName = 'PESOBRUTO'
      Precision = 15
      Size = 4
    end
    object sqlOrcamentoDATAFECHAMENTO: TSQLTimeStampField
      FieldName = 'DATAFECHAMENTO'
    end
    object sqlOrcamentoIDMOVSOL: TIntegerField
      FieldName = 'IDMOVSOL'
    end
    object sqlOrcamentoTEMPOPROJETO: TTimeField
      FieldName = 'TEMPOPROJETO'
    end
    object sqlOrcamentoINICIOPROJETO: TSQLTimeStampField
      FieldName = 'INICIOPROJETO'
    end
    object sqlOrcamentoFIMPROJETO: TSQLTimeStampField
      FieldName = 'FIMPROJETO'
    end
    object sqlOrcamentoDTPREVLIBERACAO: TSQLTimeStampField
      FieldName = 'DTPREVLIBERACAO'
    end
    object sqlOrcamentoCODUSUPROJETISTA: TStringField
      FieldName = 'CODUSUPROJETISTA'
      Size = 30
    end
    object sqlOrcamentoTEMSOLICITACAO: TIntegerField
      FieldName = 'TEMSOLICITACAO'
    end
    object sqlOrcamentoMOTIVOPAUSA: TStringField
      FieldName = 'MOTIVOPAUSA'
      Size = 250
    end
    object sqlOrcamentoNOMECLIENTE: TStringField
      FieldName = 'NOMECLIENTE'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrcamentoCNPJCLIENTE: TStringField
      FieldName = 'CNPJCLIENTE'
      ProviderFlags = []
    end
    object sqlOrcamentoNOMETRANSP: TStringField
      FieldName = 'NOMETRANSP'
      ProviderFlags = []
      Size = 40
    end
    object sqlOrcamentoDESCRICAOTIPOPEDIDO: TStringField
      FieldName = 'DESCRICAOTIPOPEDIDO'
      ProviderFlags = []
      Size = 200
    end
    object sqlOrcamentoNOMEFILIAL: TStringField
      FieldName = 'NOMEFILIAL'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrcamentoNOMELOCALESTOQUE: TStringField
      FieldName = 'NOMELOCALESTOQUE'
      ProviderFlags = []
      Size = 40
    end
    object sqlOrcamentoNOMENATUREZA: TStringField
      FieldName = 'NOMENATUREZA'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrcamentoCODNATUREZA: TStringField
      FieldName = 'CODNATUREZA'
      ProviderFlags = []
    end
    object sqlOrcamentoDESCRICAOCPG: TStringField
      FieldName = 'DESCRICAOCPG'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrcamentoNOMEREPRESENTANTE: TStringField
      FieldName = 'NOMEREPRESENTANTE'
      ProviderFlags = []
      Size = 40
    end
    object sqlOrcamentoDESCRICAOREVISAO: TStringField
      FieldName = 'DESCRICAOREVISAO'
      ProviderFlags = []
      Size = 200
    end
    object sqlOrcamentoDESCRICAOMOTIVO: TStringField
      FieldName = 'DESCRICAOMOTIVO'
      ProviderFlags = []
      Size = 200
    end
    object sqlOrcamentoNOMETIPOMOVIMENTO: TStringField
      FieldName = 'NOMETIPOMOVIMENTO'
      ProviderFlags = []
      Size = 100
    end
    object sqlOrcamentoFRETE: TStringField
      FieldName = 'FRETE'
      ProviderFlags = []
      Size = 10
    end
    object sqlOrcamentoDESCRICAOSTATUS: TStringField
      FieldName = 'DESCRICAOSTATUS'
      ProviderFlags = []
      Size = 50
    end
    object sqlOrcamentoDESCRICAOINTEGRADO: TStringField
      FieldName = 'DESCRICAOINTEGRADO'
      ProviderFlags = []
      Size = 1
    end
    object sqlOrcamentoCIDADE: TStringField
      FieldName = 'CIDADE'
      ProviderFlags = []
      Size = 32
    end
    object sqlOrcamentoCODETD: TStringField
      FieldName = 'CODETD'
      ProviderFlags = []
      Size = 2
    end
    object sqlOrcamentoDESCRICAOFOLLOWUP: TMemoField
      FieldName = 'DESCRICAOFOLLOWUP'
      ProviderFlags = []
      BlobType = ftMemo
      Size = 1
    end
    object sqlOrcamentoDTSOLICITACAO: TSQLTimeStampField
      FieldName = 'DTSOLICITACAO'
      ProviderFlags = []
    end
    object sqlOrcamentoPINTURAEXTINT: TStringField
      FieldName = 'PINTURAEXTINT'
      Size = 35
    end
    object sqlOrcamentoPLACAMONTAGEM: TStringField
      FieldName = 'PLACAMONTAGEM'
      Size = 35
    end
    object sqlOrcamentoBASESOLEIRA: TStringField
      FieldName = 'BASESOLEIRA'
      Size = 35
    end
    object sqlOrcamentoESPECIALPINTURAEXTINT: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT'
      Size = 60
    end
    object sqlOrcamentoESPECIALPLACAMONTAGEM: TStringField
      FieldName = 'ESPECIALPLACAMONTAGEM'
      Size = 60
    end
    object sqlOrcamentoESPECIALBASESOLEIRA: TStringField
      FieldName = 'ESPECIALBASESOLEIRA'
      Size = 60
    end
    object sqlOrcamentoCAMADAMEDIATEMPO: TStringField
      FieldName = 'CAMADAMEDIATEMPO'
      Size = 10
    end
    object sqlOrcamentoCAMADAMEDIAABRIGADO: TStringField
      FieldName = 'CAMADAMEDIAABRIGADO'
      Size = 10
    end
    object sqlOrcamentoESPECIALPINTURAEXTINT2: TStringField
      FieldName = 'ESPECIALPINTURAEXTINT2'
      Size = 60
    end
    object sqlOrcamentoFUNDOPRIMER: TIntegerField
      FieldName = 'FUNDOPRIMER'
    end
    object sqlOrcamentoCAMADAMEDIA: TStringField
      FieldName = 'CAMADAMEDIA'
      Size = 10
    end
    object sqlOrcamentoCAMADAENCONTRADA1: TStringField
      FieldName = 'CAMADAENCONTRADA1'
      Size = 60
    end
    object sqlOrcamentoCAMADAENCONTRADA2: TStringField
      FieldName = 'CAMADAENCONTRADA2'
      Size = 60
    end
    object sqlOrcamentoESPECIALLOTE: TStringField
      FieldName = 'ESPECIALLOTE'
      Size = 60
    end
    object sqlOrcamentoGRAUPROTECAO: TStringField
      FieldName = 'GRAUPROTECAO'
      Size = 100
    end
    object sqlOrcamentoFORMACONSTRUTIVA: TStringField
      FieldName = 'FORMACONSTRUTIVA'
      Size = 100
    end
  end
  object sqlItemOrcamento: TSQLDataSet
    SchemaName = 'dbo'
    CommandText = 
      'SELECT A.* , B.NUMNOFABRIC CODIGOPRD, B.NOMEFANTASIA, B.CODIGOAU' +
      'XILIAR,(A.QUANTIDADE - A.QTDEBAIXADA)SALDO,'#13#10'(SELECT DESCRICAO F' +
      'ROM TTB2 (NOLOCK) WHERE A.CODCOLIGADA = TTB2.CODCOLIGADA AND A.C' +
      'ODGRUPO = TTB2.CODTB2FAT) DESCRICAOGRUPO,'#13#10'(SELECT DESCRICAO FRO' +
      'M TTB3 (NOLOCK) WHERE A.CODCOLIGADA = TTB3.CODCOLIGADA AND A.COD' +
      'GRUPO = TTB3.CODTB3FAT) DESCRICAOSUBGRUPO'#13#10'FROM CRMITEMMOVIMENTO' +
      ' A (NOLOCK), TPRD B (NOLOCK), CRMMOVIMENTO C  (NOLOCK)'#13#10'WHERE '#13#10 +
      'A.IDMOV =:IDMOV'#13#10'AND A.IDPRD = B.IDPRD'#13#10'AND A.CODCOLIGADA = B.CO' +
      'DCOLIGADA'#13#10'AND C.CODCOLIGADA = A.CODCOLIGADA AND C.IDMOV = A.IDM' +
      'OV'#13#10'AND A.CODCOLIGADA =:CODCOLIGADA'
    MaxBlobSize = 1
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
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 109
    object sqlItemOrcamentoCODCOLIGADA: TSmallintField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemOrcamentoIDMOV: TIntegerField
      FieldName = 'IDMOV'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemOrcamentoNSEQITEM: TIntegerField
      FieldName = 'NSEQITEM'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlItemOrcamentoIDPRD: TIntegerField
      FieldName = 'IDPRD'
      ProviderFlags = [pfInUpdate]
    end
    object sqlItemOrcamentoCODUND: TStringField
      FieldName = 'CODUND'
      ProviderFlags = [pfInUpdate]
      Size = 5
    end
    object sqlItemOrcamentoDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlItemOrcamentoQUANTIDADE: TFMTBCDField
      FieldName = 'QUANTIDADE'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoSELECAOPRECO: TStringField
      FieldName = 'SELECAOPRECO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemOrcamentoVALORUNITARIO: TFMTBCDField
      FieldName = 'VALORUNITARIO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORTOTAL: TFMTBCDField
      FieldName = 'VALORTOTAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoDATAENTREGA: TSQLTimeStampField
      FieldName = 'DATAENTREGA'
      ProviderFlags = [pfInUpdate]
    end
    object sqlItemOrcamentoPERCENTUALDESCONTO: TFMTBCDField
      FieldName = 'PERCENTUALDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORDESCONTO: TFMTBCDField
      FieldName = 'VALORDESCONTO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoDESENHO: TStringField
      FieldName = 'DESENHO'
      ProviderFlags = [pfInUpdate]
      Size = 240
    end
    object sqlItemOrcamentoHISTORICO: TMemoField
      FieldName = 'HISTORICO'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemOrcamentoBASEICMS: TFMTBCDField
      FieldName = 'BASEICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoALIQUOTAICMS: TFMTBCDField
      FieldName = 'ALIQUOTAICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORICMS: TFMTBCDField
      FieldName = 'VALORICMS'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoBASEIPI: TFMTBCDField
      FieldName = 'BASEIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoALIQUOTAIPI: TFMTBCDField
      FieldName = 'ALIQUOTAIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORIPI: TFMTBCDField
      FieldName = 'VALORIPI'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoBASEST: TFMTBCDField
      FieldName = 'BASEST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoALIQUOTAST: TFMTBCDField
      FieldName = 'ALIQUOTAST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORST: TFMTBCDField
      FieldName = 'VALORST'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoCODGRUPO: TStringField
      FieldName = 'CODGRUPO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemOrcamentoCODSUBGRUPO: TStringField
      FieldName = 'CODSUBGRUPO'
      ProviderFlags = [pfInUpdate]
      Size = 10
    end
    object sqlItemOrcamentoVALORQUILO: TFMTBCDField
      FieldName = 'VALORQUILO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoVALORUNITORIGINAL: TFMTBCDField
      FieldName = 'VALORUNITORIGINAL'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      ProviderFlags = [pfInUpdate]
      Size = 255
    end
    object sqlItemOrcamentovalormanual: TStringField
      FieldName = 'valormanual'
      ProviderFlags = [pfInUpdate]
      Required = True
      FixedChar = True
      Size = 1
    end
    object sqlItemOrcamentoobsOPC: TMemoField
      FieldName = 'obsOPC'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemOrcamentoobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      ProviderFlags = [pfInUpdate]
      BlobType = ftMemo
      Size = 1
    end
    object sqlItemOrcamentoPESOLIQUIDO: TFMTBCDField
      FieldName = 'PESOLIQUIDO'
      ProviderFlags = [pfInUpdate]
      Precision = 15
      Size = 4
    end
    object sqlItemOrcamentoCODIGOPRD: TStringField
      FieldName = 'CODIGOPRD'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemOrcamentoNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemOrcamentoCODIGOAUXILIAR: TStringField
      FieldName = 'CODIGOAUXILIAR'
      ProviderFlags = []
    end
    object sqlItemOrcamentoDESCRICAOGRUPO: TStringField
      FieldName = 'DESCRICAOGRUPO'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemOrcamentoDESCRICAOSUBGRUPO: TStringField
      FieldName = 'DESCRICAOSUBGRUPO'
      ProviderFlags = []
      Size = 100
    end
    object sqlItemOrcamentoENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object sqlItemOrcamentoVOLUME: TStringField
      FieldName = 'VOLUME'
      Size = 15
    end
    object sqlItemOrcamentoQTDEBAIXADA: TFMTBCDField
      FieldName = 'QTDEBAIXADA'
      Precision = 18
      Size = 4
    end
    object sqlItemOrcamentoSALDO: TFMTBCDField
      FieldName = 'SALDO'
      Precision = 19
      Size = 4
    end
  end
  object dspItemOrcamento: TDataSetProvider
    DataSet = sqlItemOrcamento
    UpdateMode = upWhereKeyOnly
    OnGetTableName = dspItemOrcamentoGetTableName
    Left = 128
    Top = 109
  end
  object cdsItemOrcamento: TClientDataSet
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
    ProviderName = 'dspItemOrcamento'
    BeforeInsert = cdsItemOrcamentoBeforeInsert
    AfterInsert = cdsItemOrcamentoAfterInsert
    BeforeEdit = cdsItemOrcamentoBeforeEdit
    BeforeApplyUpdates = cdsItemOrcamentoBeforeApplyUpdates
    AfterApplyUpdates = cdsItemOrcamentoAfterApplyUpdates
    Left = 232
    Top = 112
    object cdsItemOrcamentoSEL: TIntegerField
      DisplayLabel = ' '
      FieldKind = fkInternalCalc
      FieldName = 'SEL'
    end
    object cdsItemOrcamentoCODCOLIGADA: TSmallintField
      Tag = 1
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      Required = True
    end
    object cdsItemOrcamentoIDMOV: TIntegerField
      Tag = 1
      DisplayLabel = 'Identificador'
      FieldName = 'IDMOV'
      Required = True
    end
    object cdsItemOrcamentoNSEQITEM: TIntegerField
      Tag = 1
      DisplayLabel = 'Seq.'
      FieldName = 'NSEQITEM'
      Required = True
    end
    object cdsItemOrcamentoIDPRD: TIntegerField
      Tag = 1
      DisplayLabel = 'Id. Produto'
      FieldName = 'IDPRD'
      OnChange = cdsItemOrcamentoIDPRDChange
    end
    object cdsItemOrcamentoCODUND: TStringField
      Tag = 1
      DisplayLabel = 'Unidade'
      FieldName = 'CODUND'
      Size = 5
    end
    object cdsItemOrcamentoDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'DESCRICAO'
      Size = 240
    end
    object cdsItemOrcamentoQUANTIDADE: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Qtde.'
      FieldName = 'QUANTIDADE'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoSELECAOPRECO: TStringField
      Tag = 1
      DisplayLabel = 'Sele'#231#227'o Pre'#231'o'
      FieldName = 'SELECAOPRECO'
      Size = 10
    end
    object cdsItemOrcamentoVALORUNITARIO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit'#225'rio'
      FieldName = 'VALORUNITARIO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORTOTAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Total'
      FieldName = 'VALORTOTAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoDATAENTREGA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Entrega'
      FieldName = 'DATAENTREGA'
    end
    object cdsItemOrcamentoPERCENTUALDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = '% Desconto'
      FieldName = 'PERCENTUALDESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORDESCONTO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Vlr. Desconto'
      FieldName = 'VALORDESCONTO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoDESENHO: TStringField
      Tag = 1
      DisplayLabel = 'Desenho'
      FieldName = 'DESENHO'
      Size = 240
    end
    object cdsItemOrcamentoHISTORICO: TMemoField
      Tag = 1
      DisplayLabel = 'Hist'#243'rico'
      FieldName = 'HISTORICO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemOrcamentoBASEICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ICMS'
      FieldName = 'BASEICMS'
      DisplayFormat = '##,###,###0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoALIQUOTAICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ICMS'
      FieldName = 'ALIQUOTAICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORICMS: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ICMS'
      FieldName = 'VALORICMS'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoBASEIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base IPI'
      FieldName = 'BASEIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoALIQUOTAIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota IPI'
      FieldName = 'ALIQUOTAIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORIPI: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor IPI'
      FieldName = 'VALORIPI'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoBASEST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Base ST'
      FieldName = 'BASEST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoALIQUOTAST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Al'#237'quota ST'
      FieldName = 'ALIQUOTAST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORST: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor ST'
      FieldName = 'VALORST'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoCODGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Grupo'
      FieldName = 'CODGRUPO'
      Size = 10
    end
    object cdsItemOrcamentoCODSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Sub-Grupo'
      FieldName = 'CODSUBGRUPO'
      Size = 10
    end
    object cdsItemOrcamentoVALORQUILO: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Pre'#231'o por Quilo'
      FieldName = 'VALORQUILO'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoVALORUNITORIGINAL: TFMTBCDField
      Tag = 1
      DisplayLabel = 'Valor Unit. Original'
      FieldName = 'VALORUNITORIGINAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoMEDIDAS: TStringField
      FieldName = 'MEDIDAS'
      Size = 255
    end
    object cdsItemOrcamentovalormanual: TStringField
      FieldName = 'valormanual'
      Required = True
      FixedChar = True
      Size = 1
    end
    object cdsItemOrcamentoobsOPC: TMemoField
      FieldName = 'obsOPC'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemOrcamentoobsDigitada: TMemoField
      FieldName = 'obsDigitada'
      BlobType = ftMemo
      Size = 1
    end
    object cdsItemOrcamentoPESOLIQUIDO: TFMTBCDField
      DisplayLabel = 'Peso Liq.'
      FieldName = 'PESOLIQUIDO'
      Precision = 15
      Size = 4
    end
    object cdsItemOrcamentoCODIGOPRD: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Produto'
      FieldName = 'CODIGOPRD'
      Size = 100
    end
    object cdsItemOrcamentoNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Produto'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsItemOrcamentoCODIGOAUXILIAR: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd. Auxiliar'
      FieldName = 'CODIGOAUXILIAR'
    end
    object cdsItemOrcamentoDESCRICAOGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Grupo'
      FieldName = 'DESCRICAOGRUPO'
      Size = 100
    end
    object cdsItemOrcamentoDESCRICAOSUBGRUPO: TStringField
      Tag = 1
      DisplayLabel = 'Sub-Grupo'
      FieldName = 'DESCRICAOSUBGRUPO'
      Size = 100
    end
    object cdsItemOrcamentoENVIADO: TIntegerField
      DisplayLabel = ' '
      FieldName = 'ENVIADO'
    end
    object cdsItemOrcamentoVOLUME: TStringField
      DisplayLabel = 'Volume'
      FieldName = 'VOLUME'
      Size = 15
    end
    object cdsItemOrcamentoQTDEBAIXADA: TFMTBCDField
      DisplayLabel = 'Qtde Baixada'
      FieldName = 'QTDEBAIXADA'
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsItemOrcamentoSALDO: TFMTBCDField
      DisplayLabel = 'Qtde'
      FieldName = 'SALDO'
      DisplayFormat = '###,###,##0.00'
      Precision = 19
      Size = 4
    end
  end
  object dtsItemOrcamento: TDataSource
    DataSet = cdsItemOrcamento
    OnStateChange = dtsItemOrcamentoStateChange
    Left = 336
    Top = 109
  end
  object sqlBarramentos: TSQLDataSet
    CommandText = 
      'SELECT *, (valor * qtde) as TOTAL FROM crmPedItemAcessBARRAMENTO' +
      'S (NOLOCK)'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'  AND IDMOV = :IDM' +
      'OV'#13#10'  AND NSEQITEM = :NSEQITEM'#13#10'ORDER BY ID'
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
      end
      item
        DataType = ftInteger
        Name = 'NSEQITEM'
        ParamType = ptInput
        Value = 0
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 181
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
    Top = 181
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
      end
      item
        DataType = ftInteger
        Name = 'NSEQITEM'
        ParamType = ptUnknown
        Value = 0
      end>
    ProviderName = 'dspBarramentos'
    AfterInsert = cdsBarramentosAfterInsert
    BeforeEdit = cdsBarramentosBeforeEdit
    BeforeApplyUpdates = cdsBarramentosBeforeApplyUpdates
    Left = 200
    Top = 181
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
      DisplayFormat = '###,###,##0.00'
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
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsBarramentosTOTALGERAL: TAggregateField
      Alignment = taRightJustify
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      DisplayFormat = 'R$ ###,###,##0.00'
      Expression = 'SUM(qtde*valor)'
    end
    object cdsBarramentosTOTALGERALORIGINAL: TAggregateField
      Alignment = taRightJustify
      FieldName = 'TOTALGERALORIGINAL'
      Active = True
      DisplayName = ''
      DisplayFormat = '###,###,##0.00'
      Expression = 'SUM(qtde*valorOriginal)'
    end
  end
  object dtsBarramentos: TDataSource
    DataSet = cdsBarramentos
    Left = 288
    Top = 181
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
    Top = 256
  end
  object dspSerie: TDataSetProvider
    DataSet = sqlSerie
    Left = 120
    Top = 256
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
    Left = 200
    Top = 256
  end
  object dtsSerie: TDataSource
    DataSet = cdsSerie
    Left = 288
    Top = 256
  end
  object dtsExtra: TDataSource
    DataSet = cdsExtra
    OnStateChange = dtsExtraStateChange
    Left = 240
    Top = 331
  end
  object sqlExtra: TSQLDataSet
    CommandText = 
      'SELECT *, (valor * qtde) as TOTAL FROM '#13#10'crmPedItemAcess2 (NOLOC' +
      'K)'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'  AND IDMOV = :IDMOV'#13#10'  AN' +
      'D NSEQITEM = :NSEQITEM'#13#10'ORDER BY ID'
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
      end
      item
        DataType = ftInteger
        Name = 'NSEQITEM'
        ParamType = ptInput
        Value = 0
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 331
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
    object sqlExtraTOTAL: TFMTBCDField
      FieldName = 'TOTAL'
      ProviderFlags = []
      Precision = 32
    end
    object sqlExtraIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object sqlExtraINCLUSAOPC: TSmallintField
      FieldName = 'INCLUSAOPC'
    end
  end
  object dspExtra: TDataSetProvider
    DataSet = sqlExtra
    UpdateMode = upWhereKeyOnly
    Left = 104
    Top = 331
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
      end
      item
        DataType = ftInteger
        Name = 'NSEQITEM'
        ParamType = ptUnknown
        Value = 0
      end>
    ProviderName = 'dspExtra'
    AfterInsert = cdsExtraAfterInsert
    BeforeEdit = cdsExtraBeforeEdit
    AfterEdit = cdsExtraAfterEdit
    AfterPost = cdsExtraAfterPost
    BeforeApplyUpdates = cdsExtraBeforeApplyUpdates
    Left = 176
    Top = 331
    object cdsExtraid: TIntegerField
      DisplayLabel = 'Id'
      FieldName = 'id'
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
      DisplayFormat = '###,###,##0.00'
      Precision = 18
      Size = 4
    end
    object cdsExtraTOTAL: TFMTBCDField
      DisplayLabel = 'Total'
      FieldName = 'TOTAL'
      DisplayFormat = '###,###,##0.00'
      Precision = 32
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
    object AggregateField1: TAggregateField
      Alignment = taRightJustify
      FieldName = 'TOTALGERAL'
      Active = True
      DisplayName = ''
      DisplayFormat = 'R$ ###,###,##0.00'
      Expression = 'SUM(qtde*valor)'
    end
  end
  object dsPadraoParcial: TDataSource
    DataSet = cdsPadraoParcial
    Left = 520
    Top = 27
  end
  object dspPadraoParcial: TDataSetProvider
    DataSet = sqlPadraoParcial
    UpdateMode = upWhereKeyOnly
    Left = 712
    Top = 27
  end
  object sqlPadraoParcial: TSQLDataSet
    CommandText = 
      'SELECT I.IDMOV,ID_CRMESTRUVENDA,TPRD.DESCRICAO,I.ID,I.QTDE,I.IDO' +
      'RIGEM,I.IDPEDIDO,'#13#10'I.VALOR,I.VALORORIGINAL,NSEQITEM,E.IDPRD  FRO' +
      'M CRMPEDITEMACESS I'#13#10'LEFT JOIN CRMESTRUVENDAPRODUTOS E ON E.ID =' +
      ' I.id_crmEstruVenda '#13#10'AND E.CODCOLIGADA = I.CODCOLIGADA '#13#10'LEFT J' +
      'OIN TPRD ON TPRD.IDPRD = E.IDPRD AND TPRD.CODCOLIGADA = I.CODCOL' +
      'IGADA'#13#10'WHERE I.CODCOLIGADA =:CODCOLIGADA'#13#10'AND I.IDMOV = :IDMOV'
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
    Left = 608
    Top = 27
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
  end
  object cdsPadraoParcial: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspPadraoParcial'
    OnCalcFields = cdsPadraoParcialCalcFields
    Left = 432
    Top = 27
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
  end
  object sqlExtraParcial: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT *, (valor * qtde) as TOTAL FROM '#13#10'crmPedItemAcess2 (NOLOC' +
      'K)'#13#10'WHERE CODCOLIGADA = :CODCOLIGADA'#13#10'  AND IDMOV = :IDMOV'#13#10'ORDE' +
      'R BY ID'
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
    Left = 448
    Top = 123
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
    object FMTBCDField3: TFMTBCDField
      FieldName = 'VALORORIGINAL'
      ProviderFlags = [pfInUpdate]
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
    object sqlExtraParcialENVIADO: TIntegerField
      FieldName = 'ENVIADO'
    end
    object sqlExtraParcialIDORIGEM: TIntegerField
      FieldName = 'IDORIGEM'
    end
    object sqlExtraParcialIDPEDIDO: TIntegerField
      FieldName = 'IDPEDIDO'
    end
  end
  object dspExtraParcial: TDataSetProvider
    DataSet = sqlExtraParcial
    UpdateMode = upWhereKeyOnly
    Left = 544
    Top = 123
  end
  object dsExtraParcial: TDataSource
    Left = 632
    Top = 123
  end
  object cdsExtraParcial: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'descricao'
    Params = <>
    ProviderName = 'dspExtraParcial'
    Left = 720
    Top = 120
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
  end
  object tblPadrao: TJvMemoryData
    Active = True
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftInteger
      end
      item
        Name = 'Descricao'
        DataType = ftString
        Size = 200
      end
      item
        Name = 'Valor'
        DataType = ftFloat
      end
      item
        Name = 'Marcado'
        DataType = ftString
        Size = 1
      end
      item
        Name = 'id_crmEstruVenda'
        DataType = ftInteger
      end
      item
        Name = 'qtde'
        DataType = ftFloat
      end
      item
        Name = 'PRODUTOS'
        DataType = ftInteger
      end
      item
        Name = 'IDPRD'
        DataType = ftInteger
      end
      item
        Name = 'VALORORIGINAL'
        DataType = ftFloat
      end
      item
        Name = 'SEL'
        DataType = ftInteger
      end>
    DatasetClosed = True
    AfterEdit = tblPadraoAfterEdit
    AfterPost = tblPadraoAfterPost
    OnCalcFields = tblPadraoCalcFields
    Left = 448
    Top = 200
    object tblPadraoID: TIntegerField
      FieldName = 'ID'
      Visible = False
    end
    object tblPadraoDescricao: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'Descricao'
      Size = 200
    end
    object tblPadraoValor: TFloatField
      FieldName = 'Valor'
      DisplayFormat = '###,###,##0.00'
    end
    object tblPadraoMarcado: TStringField
      FieldName = 'Marcado'
      Size = 1
    end
    object tblPadraoid_crmEstruVenda: TIntegerField
      FieldName = 'id_crmEstruVenda'
      Visible = False
    end
    object tblPadraoqtde: TFloatField
      FieldName = 'qtde'
      DisplayFormat = '###,###,##0.00'
    end
    object tblPadraotot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'tot'
      DisplayFormat = '###,###,##0.00'
      Calculated = True
    end
    object tblPadraoPRODUTOS: TIntegerField
      FieldName = 'PRODUTOS'
    end
    object tblPadraoIDPRD: TIntegerField
      FieldName = 'IDPRD'
    end
    object tblPadraoVALORORIGINAL: TFloatField
      FieldName = 'VALORORIGINAL'
      DisplayFormat = '###,###,##0.00'
    end
    object tblPadraoSEL: TIntegerField
      DisplayLabel = ' '
      FieldName = 'SEL'
    end
  end
  object dtsPadrao: TDataSource
    DataSet = tblPadrao
    Left = 456
    Top = 256
  end
  object qryPrdAcessorios: TSQLQuery
    MaxBlobSize = -1
    Params = <>
    SQLConnection = dmPrincipal.Conn
    Left = 568
    Top = 200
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
end
