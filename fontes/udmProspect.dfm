object dmProspect: TdmProspect
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 460
  Width = 789
  object DsProspect: TDataSource
    DataSet = cdsProspect
    OnStateChange = DsProspectStateChange
    Left = 192
    Top = 8
  end
  object cdsProspect: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'IDPROSPECT'
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    ProviderName = 'DspMaster'
    BeforePost = cdsProspectBeforePost
    AfterScroll = cdsProspectAfterScroll
    OnNewRecord = cdsProspectNewRecord
    OnReconcileError = cdsProspectReconcileError
    Left = 120
    Top = 8
    object cdsProspectIDPROSPECT: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsProspectCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsProspectDATAULTAGEND: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Agendamento'
      FieldName = 'DATAULTAGEND'
    end
    object cdsProspectTIPO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo'
      FieldName = 'TIPO'
      OnGetText = cdsProspectTIPOGetText
      FixedChar = True
      Size = 1
    end
    object cdsProspectPESSOA: TStringField
      Tag = 1
      DisplayLabel = 'Pessoa'
      FieldName = 'PESSOA'
      OnGetText = cdsProspectPESSOAGetText
      FixedChar = True
      Size = 1
    end
    object cdsProspectNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 100
    end
    object cdsProspectNOMEFANTASIA: TStringField
      Tag = 1
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object cdsProspectCPFCNPJ: TStringField
      Tag = 1
      DisplayLabel = 'CPF/CNPJ'
      FieldName = 'CPFCNPJ'
    end
    object cdsProspectINSCRESTADUAL: TStringField
      Tag = 1
      DisplayLabel = 'Insc.Estadual'
      FieldName = 'INSCRESTADUAL'
    end
    object cdsProspectFONE: TStringField
      Tag = 1
      DisplayLabel = 'Fone'
      FieldName = 'FONE'
      Size = 15
    end
    object cdsProspectFAX: TStringField
      Tag = 1
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Size = 15
    end
    object cdsProspectEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Size = 60
    end
    object cdsProspectATIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'Ativo'
      DisplayWidth = 12
      FieldName = 'ATIVO'
    end
    object cdsProspectRUA: TStringField
      Tag = 1
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      Size = 100
    end
    object cdsProspectNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Size = 8
    end
    object cdsProspectBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Size = 30
    end
    object cdsProspectCOMPLEMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Size = 30
    end
    object cdsProspectCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 100
    end
    object cdsProspectUF: TStringField
      Tag = 1
      FieldName = 'UF'
      FixedChar = True
      Size = 2
    end
    object cdsProspectCEP: TStringField
      Tag = 1
      FieldName = 'CEP'
      Size = 9
    end
    object cdsProspectIDORIGEMCONTATO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID Orig.Cont'
      FieldName = 'IDORIGEMCONTATO'
    end
    object cdsProspectORIGEMCONTATO: TStringField
      Tag = 1
      DisplayLabel = 'Origem Contato'
      FieldName = 'ORIGEMCONTATO'
      ProviderFlags = []
      Size = 60
    end
    object cdsProspectCODUSUARIO: TStringField
      Tag = 1
      DisplayLabel = 'Operador'
      FieldName = 'CODUSUARIO'
      Size = 30
    end
    object cdsProspectIDREPRESENTANTE: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Repres.'
      FieldName = 'IDREPRESENTANTE'
    end
    object cdsProspectREPRESENTANTE: TStringField
      Tag = 1
      DisplayLabel = 'Representante'
      FieldName = 'REPRESENTANTE'
      ProviderFlags = []
      Size = 60
    end
    object cdsProspectIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Motivo'
      FieldName = 'IDMOTIVO'
    end
    object cdsProspectMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Motivo'
      FieldName = 'MOTIVO'
      ProviderFlags = []
      Size = 60
    end
    object cdsProspectDESCMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Desc.Motivo'
      FieldName = 'DESCMOTIVO'
      Size = 300
    end
    object cdsProspectIDTIPOPROD: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Tipo Prod.'
      FieldName = 'IDTIPOPROD'
    end
    object cdsProspectTIPOPRODUTO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Produto'
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = []
      Size = 60
    end
    object cdsProspectSITUACAO: TStringField
      Tag = 1
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'SITUACAO'
      FixedChar = True
      Size = 1
    end
    object cdsProspectCODCFO: TStringField
      Tag = 1
      DisplayLabel = 'C'#243'd.Cliente'
      FieldName = 'CODCFO'
      Size = 25
    end
    object cdsProspectDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object cdsProspectUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsProspectDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsProspectUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsProspectNOMECONTATO: TStringField
      Tag = 1
      DisplayLabel = 'Nome Contato'
      FieldName = 'NOMECONTATO'
      Size = 60
    end
    object cdsProspectSTATUS: TStringField
      Tag = 1
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'STATUS'
      ProviderFlags = []
      Size = 1
    end
    object cdsProspectsqlReagenda: TDataSetField
      FieldName = 'sqlReagenda'
      ProviderFlags = []
    end
    object cdsProspectsqlRepasse: TDataSetField
      FieldName = 'sqlRepasse'
      ProviderFlags = []
    end
    object cdsProspectsqlContato: TDataSetField
      FieldName = 'sqlContato'
      ProviderFlags = []
    end
    object cdsProspectsqlAtendimento: TDataSetField
      FieldName = 'sqlAtendimento'
    end
  end
  object sqlProspect: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT P.CODCOLIGADA'#13#10'      ,P.IDPROSPECT'#13#10'      ,P.DATAULTAGEND' +
      ' '#13#10'      ,P.TIPO'#13#10'      ,P.PESSOA'#13#10'      ,P.NOME'#13#10'      ,P.NOMEF' +
      'ANTASIA'#13#10'      ,P.CPFCNPJ'#13#10'      ,P.INSCRESTADUAL'#13#10'      ,P.FONE' +
      #13#10'      ,P.FAX'#13#10'      ,P.EMAIL'#13#10'      ,P.ATIVO'#13#10'      ,P.RUA'#13#10'  ' +
      '    ,P.NUMERO'#13#10'      ,P.BAIRRO'#13#10'      ,P.COMPLEMENTO'#13#10'      ,P.C' +
      'IDADE'#13#10'      ,P.UF'#13#10'      ,P.CEP'#13#10'      ,P.IDORIGEMCONTATO'#13#10'    ' +
      '  ,O.DESCRICAO ORIGEMCONTATO'#13#10'      , P.CODUSUARIO'#13#10'      ,P.IDR' +
      'EPRESENTANTE'#13#10'      ,R.DESCRICAO REPRESENTANTE'#13#10'      ,P.IDMOTIV' +
      'O'#13#10'      ,M.DESCRICAO MOTIVO'#13#10'      ,DESCMOTIVO'#13#10'      ,P.IDTIPO' +
      'PROD             '#13#10'      ,T.DESCRICAO TIPOPRODUTO  '#13#10'      ,A.SI' +
      'TUACAO'#13#10'      ,P.CODCFO'#13#10'      ,P.DATACRIACAO'#13#10'      ,P.USUARIOC' +
      'RIACAO'#13#10'      ,P.DATAALTERACAO'#13#10'      ,P.USUARIOALTERACAO'#13#10'     ' +
      ' ,P.NOMECONTATO'#13#10'      ,CASE WHEN P.DATAULTAGEND < GETDATE() -1 ' +
      'AND A.SITUACAO = '#39'G'#39' THEN '#39'A'#39' WHEN P.DATAULTAGEND < GETDATE() AN' +
      'D A.SITUACAO = '#39'G'#39' THEN '#39'H'#39' ELSE '#39'N'#39' END STATUS'#13#10'  FROM CRMPROSP' +
      'ECT P'#13#10'  LEFT JOIN CRMORIGEMCONTATO O ON O.IDORIGEMCONTATO = P.I' +
      'DORIGEMCONTATO AND P.CODCOLIGADA = O.CODCOLIGADA'#13#10'  LEFT JOIN CR' +
      'MUSUARIO U ON U.ID_CRMUSUARIO = P.CODUSUARIO'#13#10'  LEFT JOIN CRMREP' +
      'RESENTANTE R ON R.IDREPRESENTANTE = P.IDREPRESENTANTE AND P.CODC' +
      'OLIGADA = R.CODCOLIGADA'#13#10'  LEFT JOIN CRMMOTIVO M ON M.IDMOTIVO =' +
      ' P.IDMOTIVO AND P.CODCOLIGADA = M.CODCOLIGADA'#13#10'  LEFT JOIN CRMTI' +
      'POPROD T ON T.IDTIPOPROD = P.IDTIPOPROD AND T.CODCOLIGADA = P.CO' +
      'DCOLIGADA '#13#10'  LEFT JOIN CRMATENDIMENTO A ON A.IDPROSPECT = P.IDP' +
      'ROSPECT AND A.CODCOLIGADA = P.CODCOLIGADA AND A.SITUACAO =  '#39'G'#39#13 +
      #10'  WHERE P.CODCOLIGADA = :P_CODCOLIGADA'
    MaxBlobSize = -1
    Params = <
      item
        DataType = ftSmallint
        Name = 'P_CODCOLIGADA'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 48
    Top = 8
    object sqlProspectIDPROSPECT: TIntegerField
      Tag = 1
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProspectCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlProspectDATAULTAGEND: TSQLTimeStampField
      FieldName = 'DATAULTAGEND'
    end
    object sqlProspectTIPO: TStringField
      FieldName = 'TIPO'
      FixedChar = True
      Size = 1
    end
    object sqlProspectPESSOA: TStringField
      FieldName = 'PESSOA'
      FixedChar = True
      Size = 1
    end
    object sqlProspectNOME: TStringField
      FieldName = 'NOME'
      Size = 100
    end
    object sqlProspectNOMEFANTASIA: TStringField
      FieldName = 'NOMEFANTASIA'
      Size = 100
    end
    object sqlProspectCPFCNPJ: TStringField
      FieldName = 'CPFCNPJ'
    end
    object sqlProspectINSCRESTADUAL: TStringField
      FieldName = 'INSCRESTADUAL'
    end
    object sqlProspectFONE: TStringField
      FieldName = 'FONE'
      Size = 15
    end
    object sqlProspectFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object sqlProspectEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 60
    end
    object sqlProspectATIVO: TIntegerField
      FieldName = 'ATIVO'
    end
    object sqlProspectRUA: TStringField
      FieldName = 'RUA'
      Size = 100
    end
    object sqlProspectNUMERO: TStringField
      FieldName = 'NUMERO'
      Size = 8
    end
    object sqlProspectBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Size = 30
    end
    object sqlProspectCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Size = 30
    end
    object sqlProspectCIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 100
    end
    object sqlProspectUF: TStringField
      FieldName = 'UF'
      FixedChar = True
      Size = 2
    end
    object sqlProspectCEP: TStringField
      FieldName = 'CEP'
      Size = 9
    end
    object sqlProspectIDORIGEMCONTATO: TIntegerField
      FieldName = 'IDORIGEMCONTATO'
    end
    object sqlProspectORIGEMCONTATO: TStringField
      FieldName = 'ORIGEMCONTATO'
      ProviderFlags = []
      Size = 60
    end
    object sqlProspectCODUSUARIO: TStringField
      FieldName = 'CODUSUARIO'
      Size = 30
    end
    object sqlProspectIDREPRESENTANTE: TIntegerField
      FieldName = 'IDREPRESENTANTE'
    end
    object sqlProspectREPRESENTANTE: TStringField
      FieldName = 'REPRESENTANTE'
      ProviderFlags = []
      Size = 60
    end
    object sqlProspectIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlProspectMOTIVO: TStringField
      FieldName = 'MOTIVO'
      ProviderFlags = []
      Size = 60
    end
    object sqlProspectDESCMOTIVO: TStringField
      FieldName = 'DESCMOTIVO'
      Size = 300
    end
    object sqlProspectIDTIPOPROD: TIntegerField
      FieldName = 'IDTIPOPROD'
    end
    object sqlProspectTIPOPRODUTO: TStringField
      FieldName = 'TIPOPRODUTO'
      ProviderFlags = []
      Size = 60
    end
    object sqlProspectSITUACAO: TStringField
      FieldName = 'SITUACAO'
      FixedChar = True
      Size = 1
    end
    object sqlProspectCODCFO: TStringField
      FieldName = 'CODCFO'
      Size = 25
    end
    object sqlProspectDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlProspectUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlProspectDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlProspectUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlProspectNOMECONTATO: TStringField
      FieldName = 'NOMECONTATO'
      Size = 60
    end
    object sqlProspectSTATUS: TStringField
      FieldName = 'STATUS'
      ProviderFlags = []
      Size = 1
    end
  end
  object sqlAtendimento: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDATENDIMENTO'#13#10'      ,IDPROSPECT'#13#10'      ,A.CODCOLIGADA'#13#10' ' +
      '     ,DATAAGENDAMENTO'#13#10'      ,OPERADOR'#13#10'      ,A.IDTIPOACAO'#13#10'   ' +
      '   ,DATAHORAINI'#13#10'      ,DATAHORAFIN'#13#10'      ,UTICONTATOCLI'#13#10'     ' +
      ' ,RETORNOCLI'#13#10'      ,A.IDMOTIVO'#13#10'      ,SCRIPTTM'#13#10'      ,DISCUSS' +
      'AO'#13#10'      ,COMENTARIOS'#13#10'      ,USUARIOCRIACAO'#13#10'      ,DATACRIACA' +
      'O'#13#10'      ,USUARIOALTERACAO'#13#10'      ,DATAALTERACAO'#13#10'      ,ABERTO'#13 +
      #10'      ,T.DESCRICAO TIPOACAO'#13#10'      ,R.DESCRICAO RESULTCLI'#13#10'    ' +
      '  ,M.DESCRICAO MOTIVO'#13#10'      ,A.SITUACAO'#13#10'       FROM CRMATENDIM' +
      'ENTO A                                                          ' +
      '     '#13#10'       LEFT JOIN CRMTIPOACAO T ON A.IDTIPOACAO = T.IDTIPO' +
      'ACAO AND T.CODCOLIGADA = A.CODCOLIGADA  '#13#10'       LEFT JOIN CRMMO' +
      'TIVO M ON M.IDMOTIVO = A.IDMOTIVO AND M.CODCOLIGADA = A.CODCOLIG' +
      'ADA  '#13#10'       LEFT JOIN CRMRESULTIPOACAO R ON R.IDTIPOACAO = T.I' +
      'DTIPOACAO AND R.CODCOLIGADA = A.CODCOLIGADA AND R.NSEQ = A.RETOR' +
      'NOCLI'#13#10'       WHERE A.CODCOLIGADA = :CODCOLIGADA '#13#10'       AND A.' +
      'IDPROSPECT = :IDPROSPECT'#13#10'       ORDER BY DATAAGENDAMENTO DESC'
    DataSource = dsMasterDetail
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPROSPECT'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 128
    object sqlAtendimentoIDATENDIMENTO: TIntegerField
      FieldName = 'IDATENDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlAtendimentoIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlAtendimentoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlAtendimentoDATAAGENDAMENTO: TSQLTimeStampField
      FieldName = 'DATAAGENDAMENTO'
    end
    object sqlAtendimentoOPERADOR: TStringField
      FieldName = 'OPERADOR'
      Size = 30
    end
    object sqlAtendimentoIDTIPOACAO: TIntegerField
      FieldName = 'IDTIPOACAO'
    end
    object sqlAtendimentoDATAHORAINI: TSQLTimeStampField
      FieldName = 'DATAHORAINI'
    end
    object sqlAtendimentoDATAHORAFIN: TSQLTimeStampField
      FieldName = 'DATAHORAFIN'
    end
    object sqlAtendimentoUTICONTATOCLI: TIntegerField
      FieldName = 'UTICONTATOCLI'
    end
    object sqlAtendimentoRETORNOCLI: TStringField
      FieldName = 'RETORNOCLI'
      Size = 30
    end
    object sqlAtendimentoIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlAtendimentoSCRIPTTM: TMemoField
      FieldName = 'SCRIPTTM'
      BlobType = ftMemo
      Size = 1
    end
    object sqlAtendimentoDISCUSSAO: TMemoField
      FieldName = 'DISCUSSAO'
      BlobType = ftMemo
      Size = 1
    end
    object sqlAtendimentoCOMENTARIOS: TStringField
      FieldName = 'COMENTARIOS'
      Size = 300
    end
    object sqlAtendimentoUSUARIOCRIACAO: TStringField
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object sqlAtendimentoDATACRIACAO: TSQLTimeStampField
      FieldName = 'DATACRIACAO'
    end
    object sqlAtendimentoUSUARIOALTERACAO: TStringField
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object sqlAtendimentoDATAALTERACAO: TSQLTimeStampField
      FieldName = 'DATAALTERACAO'
    end
    object sqlAtendimentoABERTO: TIntegerField
      FieldName = 'ABERTO'
    end
    object sqlAtendimentoTIPOACAO: TStringField
      FieldName = 'TIPOACAO'
      Size = 60
    end
    object sqlAtendimentoRESULTCLI: TStringField
      FieldName = 'RESULTCLI'
      Size = 60
    end
    object sqlAtendimentoMOTIVO: TStringField
      FieldName = 'MOTIVO'
      Size = 60
    end
    object sqlAtendimentoSITUACAO: TStringField
      FieldName = 'SITUACAO'
      FixedChar = True
      Size = 1
    end
  end
  object dsMasterDetail: TDataSource
    DataSet = sqlProspect
    Left = 80
    Top = 72
  end
  object cdsAtendimento: TClientDataSet
    Aggregates = <>
    FieldDefs = <
      item
        Name = 'IDATENDIMENTO'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'IDPROSPECT'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'CODCOLIGADA'
        Attributes = [faRequired]
        DataType = ftInteger
      end
      item
        Name = 'DATAAGENDAMENTO'
        DataType = ftTimeStamp
      end
      item
        Name = 'OPERADOR'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'IDTIPOACAO'
        DataType = ftInteger
      end
      item
        Name = 'DATAHORAINI'
        DataType = ftTimeStamp
      end
      item
        Name = 'DATAHORAFIN'
        DataType = ftTimeStamp
      end
      item
        Name = 'UTICONTATOCLI'
        DataType = ftInteger
      end
      item
        Name = 'RETORNOCLI'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'IDMOTIVO'
        DataType = ftInteger
      end
      item
        Name = 'SCRIPTTM'
        DataType = ftMemo
        Size = 1
      end
      item
        Name = 'DISCUSSAO'
        DataType = ftMemo
        Size = 1
      end
      item
        Name = 'COMENTARIOS'
        DataType = ftString
        Size = 300
      end
      item
        Name = 'USUARIOCRIACAO'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'DATACRIACAO'
        DataType = ftTimeStamp
      end
      item
        Name = 'USUARIOALTERACAO'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'DATAALTERACAO'
        DataType = ftTimeStamp
      end
      item
        Name = 'ABERTO'
        DataType = ftInteger
      end
      item
        Name = 'TIPOACAO'
        DataType = ftString
        Size = 60
      end
      item
        Name = 'RESULTCLI'
        DataType = ftString
        Size = 60
      end
      item
        Name = 'MOTIVO'
        DataType = ftString
        Size = 60
      end
      item
        Name = 'SITUACAO'
        Attributes = [faFixed]
        DataType = ftString
        Size = 1
      end>
    IndexDefs = <
      item
        Name = 'cdsAtendimentoIndex1'
        DescFields = 'DATAAGENDAMENTO'
        Fields = 'DATAAGENDAMENTO'
        Options = [ixDescending]
      end>
    IndexFieldNames = 'IDATENDIMENTO'
    FetchOnDemand = False
    Params = <>
    StoreDefs = True
    BeforeEdit = cdsAtendimentoBeforeEdit
    BeforePost = cdsAtendimentoBeforePost
    AfterScroll = cdsAtendimentoAfterScroll
    OnNewRecord = cdsAtendimentoNewRecord
    OnReconcileError = cdsAtendimentoReconcileError
    Left = 120
    Top = 128
    object cdsAtendimentoIDATENDIMENTO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDATENDIMENTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsAtendimentoIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsAtendimentoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object cdsAtendimentoDATAAGENDAMENTO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Agendamento'
      FieldName = 'DATAAGENDAMENTO'
    end
    object cdsAtendimentoOPERADOR: TStringField
      Tag = 1
      DisplayLabel = 'Operador'
      FieldName = 'OPERADOR'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Size = 30
    end
    object cdsAtendimentoIDTIPOACAO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Tipo Acao'
      FieldName = 'IDTIPOACAO'
    end
    object cdsAtendimentoDATAHORAINI: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data/Hora Inicial'
      FieldName = 'DATAHORAINI'
    end
    object cdsAtendimentoDATAHORAFIN: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data/Hora Final'
      FieldName = 'DATAHORAFIN'
    end
    object cdsAtendimentoUTICONTATOCLI: TIntegerField
      Tag = 1
      FieldName = 'UTICONTATOCLI'
    end
    object cdsAtendimentoRETORNOCLI: TStringField
      Tag = 1
      DisplayLabel = 'Retorno Cliente'
      FieldName = 'RETORNOCLI'
      Size = 30
    end
    object cdsAtendimentoIDMOTIVO: TIntegerField
      Tag = 1
      DisplayLabel = 'ID.Motivo'
      FieldName = 'IDMOTIVO'
    end
    object cdsAtendimentoSCRIPTTM: TMemoField
      Tag = 1
      DisplayLabel = 'Script TM.'
      FieldName = 'SCRIPTTM'
      BlobType = ftMemo
      Size = 1
    end
    object cdsAtendimentoDISCUSSAO: TMemoField
      Tag = 1
      DisplayLabel = 'Discuss'#227'o'
      FieldName = 'DISCUSSAO'
      BlobType = ftMemo
      Size = 1
    end
    object cdsAtendimentoCOMENTARIOS: TStringField
      Tag = 1
      DisplayLabel = 'Coment'#225'rios'
      FieldName = 'COMENTARIOS'
      Size = 300
    end
    object cdsAtendimentoUSUARIOCRIACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Cria'#231#227'o'
      FieldName = 'USUARIOCRIACAO'
      Size = 30
    end
    object cdsAtendimentoDATACRIACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Cria'#231#227'o'
      FieldName = 'DATACRIACAO'
    end
    object cdsAtendimentoUSUARIOALTERACAO: TStringField
      Tag = 1
      DisplayLabel = 'Usu'#225'rio Altera'#231#227'o'
      FieldName = 'USUARIOALTERACAO'
      Size = 30
    end
    object cdsAtendimentoDATAALTERACAO: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data Altera'#231#227'o'
      FieldName = 'DATAALTERACAO'
    end
    object cdsAtendimentoABERTO: TIntegerField
      DisplayLabel = 'Aberto'
      FieldName = 'ABERTO'
    end
    object cdsAtendimentoTIPOACAO: TStringField
      Tag = 1
      DisplayLabel = 'Tipo Acao'
      FieldName = 'TIPOACAO'
      Size = 60
    end
    object cdsAtendimentoRESULTCLI: TStringField
      Tag = 1
      DisplayLabel = 'Result.Cli'
      FieldName = 'RESULTCLI'
      Size = 60
    end
    object cdsAtendimentoMOTIVO: TStringField
      Tag = 1
      DisplayLabel = 'Motivo'
      FieldName = 'MOTIVO'
      Size = 60
    end
    object cdsAtendimentoSITUACAO: TStringField
      Tag = 1
      DisplayLabel = 'Situa'#231#227'o'
      FieldName = 'SITUACAO'
      OnGetText = cdsAtendimentoSITUACAOGetText
      Size = 1
    end
  end
  object DSAtendimento: TDataSource
    DataSet = cdsAtendimento
    OnStateChange = DSAtendimentoStateChange
    Left = 208
    Top = 128
  end
  object SdsRepresentante: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDREPRESENTANTE,DESCRICAO'#13#10'FROM CRMREPRESENTANTE (NOLOCK)' +
      #13#10'WHERE (CODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0)'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    IndexFieldNames = 'IDREPRESENTANTE'
    Params = <>
    Left = 320
    Top = 8
  end
  object SdsMotivoInt: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDMOTIVO,DESCRICAO FROM'#13#10'CRMMOTIVO (NOLOCK)'#13#10'WHERE (CODCO' +
      'LIGADA = :CODCOLIGADA OR CODCOLIGADA = 0)'#13#10'AND TIPOMOTIVO = '#39'IN'#39
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    IndexFieldNames = 'IDMOTIVO'
    Params = <>
    Left = 398
    Top = 8
  end
  object SdsOrigemContato: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDORIGEMCONTATO,DESCRICAO'#13#10'FROM CRMORIGEMCONTATO (NOLOCK)' +
      #13#10'WHERE (CODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0 )'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    IndexFieldNames = 'IDORIGEMCONTATO'
    Params = <>
    Left = 480
    Top = 8
  end
  object SdsTipoProduto: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDTIPOPROD,DESCRICAO'#13#10'FROM CRMTIPOPROD (NOLOCK)'#13#10'WHERE (C' +
      'ODCOLIGADA = :CODCOLIGADA OR CODCOLIGADA = 0)'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    IndexFieldNames = 'IDTIPOPROD'
    Params = <>
    Left = 312
    Top = 120
  end
  object DSRepresentante: TDataSource
    DataSet = SdsRepresentante
    Left = 318
    Top = 64
  end
  object DSMotivoInt: TDataSource
    DataSet = SdsMotivoInt
    Left = 395
    Top = 64
  end
  object DSOrigemContato: TDataSource
    DataSet = SdsOrigemContato
    Left = 480
    Top = 64
  end
  object DSTipoProduto: TDataSource
    DataSet = SdsTipoProduto
    Left = 312
    Top = 184
  end
  object DSCidade: TDataSource
    DataSet = SdsCidade
    Left = 392
    Top = 184
  end
  object SdsCidade: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODMUNICIPIO, UPPER(NOMEMUNICIPIO) NOMEMUNICIPIO, CODETDM' +
      'UNICIPIO'#13#10'FROM GMUNICIPIO (NOLOCK)'#13#10'WHERE CODETDMUNICIPIO =:P_ET' +
      'D'#13#10'ORDER BY NOMEMUNICIPIO'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'P_ETD'
        ParamType = ptInput
      end>
    Params = <>
    Left = 392
    Top = 120
  end
  object SdsCliente: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODCFO,CODCOLIGADA,NOME,NOMEFANTASIA,PESSOAFISOUJUR,CGCCF' +
      'O,INSCRESTADUAL,TELEFONE,FAX,EMAIL,'#13#10'RUA,NUMERO,BAIRRO,COMPLEMEN' +
      'TO,CODETD,CIDADE,CEP '#13#10'FROM FCFO (NOLOCK) WHERE ((CODCOLIGADA = ' +
      ':CODCOLIGADA) OR (CODCOLIGADA = 0))'#13#10'AND PAGREC IN (1,3)'#13#10'ORDER ' +
      'BY NOME'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    IndexFieldNames = 'CODCFO'
    Params = <>
    Left = 480
    Top = 120
  end
  object DSCliente: TDataSource
    DataSet = SdsCliente
    Left = 480
    Top = 184
  end
  object sqlContato: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT * FROM CRMCONTATOPROSPECT'#13#10'WHERE CODCOLIGADA = :CODCOLIGA' +
      'DA'#13#10'AND IDPROSPECT = :IDPROSPECT'
    DataSource = dsMasterDetail
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPROSPECT'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 184
    object sqlContatoIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlContatoNSEQ: TIntegerField
      FieldName = 'NSEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlContatoNOME: TStringField
      FieldName = 'NOME'
      Size = 30
    end
    object sqlContatoFONE: TStringField
      FieldName = 'FONE'
      Size = 15
    end
    object sqlContatoFAX: TStringField
      FieldName = 'FAX'
      Size = 15
    end
    object sqlContatoEMAIL: TStringField
      FieldName = 'EMAIL'
      Size = 60
    end
    object sqlContatoRAMAL: TStringField
      FieldName = 'RAMAL'
      Size = 15
    end
    object sqlContatoFUNCAO: TStringField
      FieldName = 'FUNCAO'
      Size = 30
    end
    object sqlContatoRUA: TStringField
      FieldName = 'RUA'
      Size = 100
    end
    object sqlContatoNUMERO: TStringField
      FieldName = 'NUMERO'
      Size = 8
    end
    object sqlContatoBAIRRO: TStringField
      FieldName = 'BAIRRO'
      Size = 30
    end
    object sqlContatoCOMPLEMENTO: TStringField
      FieldName = 'COMPLEMENTO'
      Size = 30
    end
    object sqlContatoCIDADE: TStringField
      FieldName = 'CIDADE'
      Size = 30
    end
    object sqlContatoUF: TStringField
      FieldName = 'UF'
      FixedChar = True
      Size = 2
    end
    object sqlContatoCEP: TStringField
      FieldName = 'CEP'
      Size = 9
    end
    object sqlContatoOBS: TStringField
      FieldName = 'OBS'
      Size = 200
    end
  end
  object cdsContato: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'NSEQ'
    FetchOnDemand = False
    Params = <>
    BeforeInsert = cdsContatoBeforeInsert
    OnNewRecord = cdsContatoNewRecord
    Left = 120
    Top = 184
    object cdsContatoIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsContatoNSEQ: TIntegerField
      Tag = 1
      DisplayLabel = 'SEQ'
      FieldName = 'NSEQ'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsContatoCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsContatoNOME: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 30
    end
    object cdsContatoFONE: TStringField
      Tag = 1
      DisplayLabel = 'Fone'
      FieldName = 'FONE'
      Size = 15
    end
    object cdsContatoFAX: TStringField
      Tag = 1
      DisplayLabel = 'Fax'
      FieldName = 'FAX'
      Size = 15
    end
    object cdsContatoEMAIL: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Size = 60
    end
    object cdsContatoRAMAL: TStringField
      Tag = 1
      DisplayLabel = 'Ramal'
      FieldName = 'RAMAL'
      Size = 15
    end
    object cdsContatoFUNCAO: TStringField
      Tag = 1
      DisplayLabel = 'Fun'#231#227'o'
      FieldName = 'FUNCAO'
      Size = 30
    end
    object cdsContatoRUA: TStringField
      Tag = 1
      DisplayLabel = 'Rua'
      FieldName = 'RUA'
      Size = 100
    end
    object cdsContatoNUMERO: TStringField
      Tag = 1
      DisplayLabel = 'N'#250'mero'
      FieldName = 'NUMERO'
      Size = 8
    end
    object cdsContatoBAIRRO: TStringField
      Tag = 1
      DisplayLabel = 'Bairro'
      FieldName = 'BAIRRO'
      Size = 30
    end
    object cdsContatoCOMPLEMENTO: TStringField
      Tag = 1
      DisplayLabel = 'Complemento'
      FieldName = 'COMPLEMENTO'
      Size = 30
    end
    object cdsContatoCIDADE: TStringField
      Tag = 1
      DisplayLabel = 'Cidade'
      FieldName = 'CIDADE'
      Size = 30
    end
    object cdsContatoUF: TStringField
      Tag = 1
      FieldName = 'UF'
      FixedChar = True
      Size = 2
    end
    object cdsContatoCEP: TStringField
      Tag = 1
      FieldName = 'CEP'
      Size = 9
    end
    object cdsContatoOBS: TStringField
      Tag = 1
      DisplayLabel = 'Obs'
      FieldName = 'OBS'
      Size = 200
    end
  end
  object DsContato: TDataSource
    DataSet = cdsContato
    OnStateChange = DsContatoStateChange
    Left = 208
    Top = 184
  end
  object sqlRepasse: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDREPASSE'#13#10'      ,R.CODCOLIGADA'#13#10'      ,IDPROSPECT'#13#10'     ' +
      ' ,R.IDMOTIVO'#13#10'      ,M.DESCRICAO'#13#10'      ,RESPONSAVEL'#13#10'      ,DAT' +
      'A'#13#10'      ,ORIGEM'#13#10'      ,DESTINO'#13#10'      ,COMENTARIO'#13#10'  FROM CRMR' +
      'EPASSE R'#13#10'  INNER JOIN CRMMOTIVO M ON M.IDMOTIVO = R.IDMOTIVO AN' +
      'D M.CODCOLIGADA = R.CODCOLIGADA  '#13#10'  WHERE R.CODCOLIGADA = :CODC' +
      'OLIGADA'#13#10' AND IDPROSPECT = :IDPROSPECT'
    DataSource = dsMasterDetail
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPROSPECT'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 248
    object sqlRepasseIDREPASSE: TIntegerField
      FieldName = 'IDREPASSE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRepasseCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlRepasseIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlRepasseIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlRepasseDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object sqlRepasseRESPONSAVEL: TStringField
      FieldName = 'RESPONSAVEL'
      Size = 30
    end
    object sqlRepasseDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlRepasseORIGEM: TStringField
      FieldName = 'ORIGEM'
      Size = 30
    end
    object sqlRepasseDESTINO: TStringField
      FieldName = 'DESTINO'
      Size = 30
    end
    object sqlRepasseCOMENTARIO: TStringField
      FieldName = 'COMENTARIO'
      Size = 200
    end
  end
  object cdsRepasse: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'IDREPASSE'
    FetchOnDemand = False
    Params = <>
    OnNewRecord = cdsRepasseNewRecord
    OnReconcileError = cdsRepasseReconcileError
    Left = 120
    Top = 248
    object cdsRepasseIDREPASSE: TIntegerField
      Tag = 1
      DisplayLabel = 'ID'
      FieldName = 'IDREPASSE'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsRepasseCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsRepasseIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsRepasseIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object cdsRepasseDESCRICAO: TStringField
      Tag = 1
      DisplayLabel = 'Motivo'
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 60
    end
    object cdsRepasseRESPONSAVEL: TStringField
      Tag = 1
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'RESPONSAVEL'
      Size = 30
    end
    object cdsRepasseDATA: TSQLTimeStampField
      Tag = 1
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsRepasseORIGEM: TStringField
      Tag = 1
      DisplayLabel = 'Origem'
      FieldName = 'ORIGEM'
      Size = 30
    end
    object cdsRepasseDESTINO: TStringField
      Tag = 1
      DisplayLabel = 'Destino'
      FieldName = 'DESTINO'
      Size = 30
    end
    object cdsRepasseCOMENTARIO: TStringField
      Tag = 1
      DisplayLabel = 'Coment'#225'rio'
      FieldName = 'COMENTARIO'
      Size = 200
    end
  end
  object DsRepasse: TDataSource
    DataSet = cdsRepasse
    Left = 208
    Top = 248
  end
  object sqlReagenda: TSQLDataSet
    SchemaName = 'rm'
    CommandText = 
      'SELECT IDREAGENDA'#13#10'      ,R.CODCOLIGADA'#13#10'      ,IDPROSPECT'#13#10'    ' +
      '  ,R.IDMOTIVO'#13#10'      ,M.DESCRICAO'#13#10'      ,RESPONSAVEL'#13#10'      ,DA' +
      'TA'#13#10'      ,DATAORIGEM'#13#10'      ,DATADESTINO'#13#10'      ,COMENTARIO'#13#10'  ' +
      'FROM CRMREAGENDA R'#13#10'  INNER JOIN CRMMOTIVO M ON M.IDMOTIVO = R.I' +
      'DMOTIVO AND M.CODCOLIGADA = R.CODCOLIGADA  '#13#10'  WHERE R.CODCOLIGA' +
      'DA = :CODCOLIGADA'#13#10'  AND IDPROSPECT = :IDPROSPECT'
    DataSource = dsMasterDetail
    MaxBlobSize = 1
    Params = <
      item
        DataType = ftSmallint
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftInteger
        Name = 'IDPROSPECT'
        ParamType = ptInput
      end>
    SQLConnection = dmPrincipal.Conn
    Left = 32
    Top = 312
    object sqlReagendaIDREAGENDA: TIntegerField
      FieldName = 'IDREAGENDA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlReagendaCODCOLIGADA: TIntegerField
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object sqlReagendaIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
    end
    object sqlReagendaIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object sqlReagendaDESCRICAO: TStringField
      FieldName = 'DESCRICAO'
      Size = 60
    end
    object sqlReagendaRESPONSAVEL: TStringField
      FieldName = 'RESPONSAVEL'
      Size = 30
    end
    object sqlReagendaDATA: TSQLTimeStampField
      FieldName = 'DATA'
    end
    object sqlReagendaDATAORIGEM: TSQLTimeStampField
      FieldName = 'DATAORIGEM'
    end
    object sqlReagendaDATADESTINO: TSQLTimeStampField
      FieldName = 'DATADESTINO'
    end
    object sqlReagendaCOMENTARIO: TStringField
      FieldName = 'COMENTARIO'
      Size = 200
    end
  end
  object cdsReagenda: TClientDataSet
    Aggregates = <>
    IndexFieldNames = 'IDREAGENDA'
    FetchOnDemand = False
    Params = <>
    OnNewRecord = cdsReagendaNewRecord
    OnReconcileError = cdsReagendaReconcileError
    Left = 120
    Top = 312
    object cdsReagendaIDREAGENDA: TIntegerField
      DisplayLabel = 'ID'
      FieldName = 'IDREAGENDA'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsReagendaCODCOLIGADA: TIntegerField
      DisplayLabel = 'Coligada'
      FieldName = 'CODCOLIGADA'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsReagendaIDPROSPECT: TIntegerField
      FieldName = 'IDPROSPECT'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object cdsReagendaIDMOTIVO: TIntegerField
      FieldName = 'IDMOTIVO'
    end
    object cdsReagendaDESCRICAO: TStringField
      DisplayLabel = 'Motivo'
      FieldName = 'DESCRICAO'
      ProviderFlags = []
      Size = 60
    end
    object cdsReagendaRESPONSAVEL: TStringField
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'RESPONSAVEL'
      Size = 30
    end
    object cdsReagendaDATA: TSQLTimeStampField
      DisplayLabel = 'Data'
      FieldName = 'DATA'
    end
    object cdsReagendaDATAORIGEM: TSQLTimeStampField
      DisplayLabel = 'Data Origem'
      FieldName = 'DATAORIGEM'
    end
    object cdsReagendaDATADESTINO: TSQLTimeStampField
      DisplayLabel = 'Data Destino'
      FieldName = 'DATADESTINO'
    end
    object cdsReagendaCOMENTARIO: TStringField
      DisplayLabel = 'Coment'#225'rio'
      FieldName = 'COMENTARIO'
      Size = 200
    end
  end
  object dsReagenda: TDataSource
    DataSet = cdsReagenda
    Left = 208
    Top = 312
  end
  object DsCidadeContato: TDataSource
    DataSet = SdsCidadeContato
    Left = 312
    Top = 312
  end
  object SdsCidadeContato: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT CODMUNICIPIO, UPPER(NOMEMUNICIPIO) NOMEMUNICIPIO, CODETDM' +
      'UNICIPIO'#13#10'FROM GMUNICIPIO'#13#10'WHERE CODETDMUNICIPIO =:P_ETD'#13#10'ORDER ' +
      'BY NOMEMUNICIPIO'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftString
        Name = 'P_ETD'
        ParamType = ptInput
      end>
    Params = <>
    Left = 312
    Top = 256
  end
  object SdsTipoAcao: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDTIPOACAO,T.DESCRICAO,S.DESCRICAO SCRIPT FROM CRMTIPOACA' +
      'O T'#13#10'LEFT JOIN CRMSCRIPTTM S ON S.IDSCRIPTTM = T.IDSCRIPTTM AND ' +
      'S.CODCOLIGADA = T.CODCOLIGADA '#13#10'WHERE (T.CODCOLIGADA = :CODCOLIG' +
      'ADA OR T.CODCOLIGADA = 0)'
    DataSet.MaxBlobSize = 1
    DataSet.Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 400
    Top = 256
  end
  object DsTipoAcao: TDataSource
    DataSet = SdsTipoAcao
    Left = 400
    Top = 312
  end
  object SdsMotivoAtend: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDMOTIVO,DESCRICAO FROM'#13#10'CRMMOTIVO'#13#10'WHERE (CODCOLIGADA = ' +
      ':CODCOLIGADA OR CODCOLIGADA = 0)'#13#10'AND TIPOMOTIVO = '#39'FC'#39
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftInteger
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 480
    Top = 256
  end
  object DsMotivoAtend: TDataSource
    DataSet = SdsMotivoAtend
    Left = 480
    Top = 312
  end
  object SdsRetornoCli: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT DESCRICAO,NSEQ FROM CRMRESULTIPOACAO (NOLOCK)'#13#10'WHERE IDTI' +
      'POACAO = :IDTIPOACAO'#13#10'AND (CODCOLIGADA = :CODCOLIGADA OR CODCOLI' +
      'GADA = 0)'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'IDTIPOACAO'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end>
    Params = <>
    Left = 568
    Top = 8
  end
  object DsRetornoCli: TDataSource
    DataSet = SdsRetornoCli
    Left = 568
    Top = 64
  end
  object SdsMotivo: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT IDMOTIVO,DESCRICAO FROM'#13#10'CRMMOTIVO (NOLOCK)'#13#10'WHERE (CODCO' +
      'LIGADA = :CODCOLIGADA OR CODCOLIGADA = 0)'#13#10'AND TIPOMOTIVO = :TIP' +
      'OMOTIVO'
    DataSet.MaxBlobSize = -1
    DataSet.Params = <
      item
        DataType = ftUnknown
        Name = 'CODCOLIGADA'
        ParamType = ptInput
      end
      item
        DataType = ftUnknown
        Name = 'TIPOMOTIVO'
        ParamType = ptInput
      end>
    IndexFieldNames = 'IDMOTIVO'
    Params = <>
    Left = 648
    Top = 8
  end
  object DsMotivo: TDataSource
    DataSet = SdsMotivo
    Left = 648
    Top = 64
  end
  object SdsAtendente: TSimpleDataSet
    Aggregates = <>
    Connection = dmPrincipal.Conn
    DataSet.CommandText = 
      'SELECT USERNAME,NOME FROM CRMUSUARIO'#13#10'WHERE ATENDENTE = 1'#13#10'AND A' +
      'TIVO = '#39'S'#39
    DataSet.MaxBlobSize = -1
    DataSet.Params = <>
    Params = <>
    Left = 568
    Top = 256
  end
  object DsAtendente: TDataSource
    DataSet = SdsAtendente
    Left = 568
    Top = 312
  end
  object DspMaster: TDataSetProvider
    DataSet = sqlProspect
    Options = [poFetchDetailsOnDemand, poUseQuoteChar]
    UpdateMode = upWhereKeyOnly
    BeforeApplyUpdates = DspMasterBeforeApplyUpdates
    Left = 176
    Top = 64
  end
  object imgMenu: TcxImageList
    CompressData = True
    DrawingStyle = dsTransparent
    Height = 24
    Width = 24
    FormatVersion = 1
    DesignInfo = 12059176
    ImageInfo = <
      item
        Image.Data = {
          510600005844424D020004023609850000424D36090000000000003600000028
          0000000218000000830100200000000000000900002100000000870000000800
          00000F0000001400040821000000140000000F000000080E000000008D000000
          06000000180002062C04448EBD0864CCF70C6BD3FC0F70D6FD0C6BD4FC0964CD
          F8044591C000040A3000000018000000060A000000008F000000060000001A00
          1B3D6B0865D0FB258EE9FF3CADFAFF3CADFCFF36A8FBFF3BACFCFF3CADFBFF27
          90EAFF0865D1FB001F43710000001A0000000609000000008F00000006001836
          560C6BD5FC38A7F8FF2DA1FAFF1889F4FF0C80F4FF1C87F2FF0C80F4FF1788F4
          FF2DA0FAFF39A8F8FF0C6BD5FC001B3D5E0000000609000000008F000002020A
          65CFF639A9F8FF2698F8FF1684F2FF98C0E1FFD6DDDAFFD8DEDAFFD4DBD8FF97
          BEDEFF1985F2FF2697F7FF3AA9F9FF0B67D0F800020406090000000086053D81
          9D268FEAFE30A3FBFF1886F2FFC8D5DCFFDDE3E0FF02E0E5E2FF87DEE3E0FFD9
          DFDBFFC4D2D6FF1C87F1FF2EA1FAFF2992ECFF05438BB1060000001A81000000
          0E0200000000860964CBF33CACFAFF1787F1FF97BEE0FFDFE4E1FFE6EAE8FF02
          E9ECEAFF87E5EAE7FF36342EFFD8DEDBFF98BDDBFF1687F4FF3DADFBFF0968D3
          FF0601598FFE81064167B402000000008F0C6AD3FA3AACFBFF0574EAFFD3DBDC
          FFE7EBE8FFEDF0EFFFD3D6D3FF787873FF37352FFFE6EAE7FFDEE3E0FFCCD4D2
          FF077BF2FF39AAFBFF0E6ED8FF026FB7E5FF8570B7E6FF70B8E6FF71B9E6FF72
          B9E6FF02598EFE0200000000880D6DD5FC35A5F8FF1075E3FFD9DEDBFFEAEDEC
          FFF2F4F3FF7F7F7BFF858A88FF0336342EFF85D0D5D2FF137DE9FF33A4FAFF10
          6FD8FF4F575BFF04535755FF8271B9E6FF01598FFE02000000008F0C6BD3FB3A
          ABFAFF056CDFFFD0D7D7FFEAEDECFFF2F4F3FFDADBD9FF7A7A75FFD3D5D3FFE9
          ECEAFFE0E5E3FFC9D1D0FF0772E6FF39AAFAFF0F6FD8FF04CFD7D3FF83535755
          FF72B9E6FF01598FFE02000000008F0963CBF33CACFAFF197BE1FF92B2D5FFE0
          E4E2FFEDF0EEFFF1F3F2FFF0F3F1FFECEFEDFFE5EAE7FFD9DEDBFF91B2D1FF16
          7DE6FF3CADFBFF1470D7FF02FFFFFFFF02868B89FF83626765FF71B8E5FF0159
          8FFE020000000086033B7C96268EEAFE319FF4FF1871D5FFBECAD1FFDFE3E0FF
          02E8ECEAFF8EE5E9E7FFD9DEDBFFB9C6CCFF1975D9FF2F9EF5FF2891EBFF2A67
          AEFF5F5F5FFF868686FF868B89FFEDEFEFFF535755FF71B8E5FF01598FFE0200
          00000091000002020A66CFF638A7F8FF298FEAFF146BD1FF8CACCCFFCACFCEFF
          CFD4D1FFC7CECCFF8DADCBFF166DD4FF268EEAFF39A9F8FF116ED7FFE7E9EBFF
          ECECECFF282828FF02868B89FF83636665FF72B7E4FF01598FFE030000000095
          0016333E0B6AD3FB38A6F7FF2F9AF1FF1A75D8FF0B63CFFF166ACFFF0A63CDFF
          1976D9FF2E9AF1FF38A8F7FF0F6ED7FFA8C2E0FF727272FF303030FF9B9B9BFF
          F2F2F2FFFFFFFFFF535755FF71B8E4FF01598FFE04000000008B001834410864
          CFF9238AE7FE3BABFAFF3CADFBFF38A7F7FF3CADFBFF3CACFAFF258DEAFF0E6A
          D5FFA5BFE0FF02E6E6E6FF87DBDBDBFF333333FFEEEEEEFFFFFFFFFF535755FF
          71B8E4FF01598FFE05000000009300020406033F85A00963CAF30C6BD4FA0D6D
          D6FF0E6DD7FF0C67D0FF5C99E2FFDEE0E4FFE6E6E6FF7B7B7BFF666666FF4F4F
          4FFF858585FFEAEAEAFFFFFFFFFF535755FF72B7E4FF01598FFE09000000008F
          01598FFE6DB3DFFF535755FFFFFFFFFFF7F7F7FFFEFEFEFFF7F7F7FFE6E6E6FF
          F7F7F7FFFEFEFEFFF7F7F7FFFFFFFFFF535755FF72B7E3FF01598FFE09000000
          008F01598FFE6EB3DFFF535755FFFFFFFFFFB3B7B6FF8E9391FFB3B7B6FFFFFF
          FFFFB3B7B6FF8E9391FFB3B7B6FFFFFFFFFF535755FF72B7E3FF01598FFE0900
          0000008201598FFE6EB3DFFF02535755FF87878C8AFFC6CAC9FF878C8AFF5357
          55FF878C8AFFC6CAC9FF878C8AFF02535755FF8272B7E2FF01598FFE09000000
          008F01598EFD6FB4DEFF6FB3DEFF6FB4DFFFBFC2C2FFF7F8F8FF9CA1A0FF71B5
          E0FFBFC2C2FFF7F8F8FF9CA1A0FF72B6E2FF72B7E1FF71B6E1FF01598EFE0900
          00000081044066AF0301598FFE87878C8AFFF5F6F5FF878C8AFF01598FFE878C
          8AFFF5F6F5FF878C8AFF0301598FFE81054066AF0D0000000087616563B38489
          87FB616563B400000000616563B3848987FB616563B41D00000000}
      end
      item
        Image.Data = {
          630200005844424D020004023609850000424D36090000000000003600000028
          00000002180000008301002000000000000009000039000000000E575C5C8009
          0000000081575C5C800E6D6D6DFF81575C5C800800000000826D6D6DFF777777
          FF0CA4A4A4FF82777777FF6D6D6DFF070000000082101010266D6D6DFF0ED1D1
          D1FF826D6D6DFF101010260700000000816D6D6DFF0EA6A6A6FF816D6D6DFF08
          00000000816D6D6DFF0ED5D5D5FF816D6D6DFF0800000000816D6D6DFF0EAAAA
          AAFF816D6D6DFF0800000000816D6D6DFF0EDADADAFF816D6D6DFF0800000000
          816D6D6DFF0EAEAEAEFF816D6D6DFF0800000000816D6D6DFF0EDFDFDFFF816D
          6D6DFF0800000000816D6D6DFF0EB2B2B2FF816D6D6DFF0800000000816D6D6D
          FF029F9F9FFF026D6D6DFF079F9F9FFF026D6D6DFF829F9F9FFF6D6D6DFF0900
          000000026D6D6DFF029F9F9FFF076D6D6DFF02E7E7E7FF816D6D6DFF14000000
          00816D6D6DFF02E9E9E9FF816D6D6DFF1400000000816D6D6DFF02ECECECFF81
          6D6D6DFF0C00000000037E7E7EFF0500000000816D6D6DFF02EEEEEEFF816D6D
          6DFF0B00000000817E7E7EFF02EBEBEBFF817E7E7EFF0500000000816D6D6DFF
          02F1F1F1FF816D6D6DFF0B00000000817E7E7EFF02EBEBEBFF817E7E7EFF0557
          5C5C80816D6D6DFF02F3F3F3FF816D6D6DFF0B00000000846D6D6DFFE9E9E9FF
          EBEBEBFFA5A5A5FF056D6D6DFF81A5A5A5FF02EBEBEBFF816D6D6DFF0B000000
          0082838383FFA5A5A5FF09EBEBEBFF82A6A6A6FF838383FF0C00000000828383
          83FFA5A5A5FF07E9E9E9FF82A5A5A5FF838383FF0E0000000081838383FF076D
          6D6DFF81838383FF0700000000}
      end
      item
        Image.Data = {
          3C0600005844424D020004023609850000424D36090000000000003600000028
          00000002180000008301002000000000000009000009000000008E0000000200
          000003000000060000000C01000114000000190000001C0000001E0000001B00
          000016000000100000000A000000050000000309000000009100000002000000
          060101010E010101170000002301000130000000380000003D0000003E000000
          3B00000033000000290000001D000000120000000A0000000400000001060000
          00008800000001000000050000000E0101011C0101012E000000410000005700
          000066020000006C88000000680000005C000000490000003500000024000000
          150000000A000000030600000000920000000200000008010101160000002700
          000040212121754A4A4AA87A7A7BCF949493DC9F9F9FE0909090D7717171C13E
          3E3E911818175E0000002F0000001E0000001000000005060000000093000000
          030000000900000013111111395C5C5C93B8B8B8E2DFDFDFFEDFDFE0FFDFDFDF
          FFDEDEDEFFDFDFDFFFE1E1E1FFDEDEDEFAA9A9A9D34848487909090926000000
          0E0000000600000001050000000088000000020000000113131327969696B3E2
          E2E2F3E3E3E3F6DDDDDDF6DCDCDCF802DDDDDDF889DDDDDDF7DDDDDDF6DCDCDC
          F4E5E5E5F7DBDBDBEE7E7E7E990707071500000000000000010600000000840E
          0E0E19B0B0B0BEE6E6E6F2DFDFDFEE02DDDDDDED81DDDDDDEC03DDDDDDEB87DD
          DDDDECDEDEDEEDDDDDDDEDE0E0E0EFE6E6E6F28F8F8F9F030303080600000000
          84040404098B8B8B9BE7E7E7F2DEDEDEEC03DEDEDEEB83DFDFDFEBDBDBDBEBDE
          DEDEEB02DDDDDDEB03DEDEDEEB83DEDEDEECE6E6E6F06D6D6D7A060000000083
          47474750E2E2E2EBE1E1E1EE02DEDEDEEB86DFDFDFEBE1E1E1EBC2C2C3F09999
          99F7DBDBDBECE0E0E0EB05DEDEDEEB83E3E3E3F0D5D5D5DB2222223404000000
          00830A0A0A16A8A8A8B0E6E6E6F202DFDFDFEB88E0E0E0EBE2E2E3EBC5C5C6EF
          747475FD5C5C5EFFB6B6B6F4E1E1E1EBE0E0E0EB05DFDFDFEB83EAEAEAF68181
          81880101010203000000008E34343441DADADAE5E0E0E0ECDFDFDFEBE0E0E0EB
          E2E2E2EBB7B7B8F26F6F71FD5F5F62FF6A6A6CFF77777AFEC8C8C8F0E2E2E2EB
          E0E0E0EB04DFDFDFEB83E2E2E2EEC2C2C2CC1414142803000000008E6C6C6C70
          E2E2E2EDE0E0E0EBE3E3E3EBD1D1D2ED818182F7343435FF474749FF7C7C7EFB
          A1A1A2F749494BFF7A7A7BFDD4D4D4EEE3E3E3EB05E0E0E0EB82E2E2E2EC4040
          404703000000008F8686868BE3E3E3ECE2E2E2EBE4E4E4EBD5D5D5ED9F9F9FF5
          3F3F3FFD000000FFBCBCBCF2D5D5D5ED5B5B5CFD454548FF88888AFBD4D4D4EE
          E4E4E4EB04E2E2E2EB82E4E4E4ED5C5C5C5F0300000000828888888DE4E4E4EC
          02E3E3E3EB02E5E5E5EB8AC7C7C7EFA4A4A4F4D9D9D9EDE6E6E6EBA8A8A8F41F
          1F22FF585859FF8F8F91FBD1D1D2EFE4E4E4EB03E3E3E3EB82E5E5E5ED5D5D5D
          6003000000008272727274E6E6E6ED04E5E5E5EB81E6E6E6EB02E4E4E4EB88E6
          E6E6EBDBDBDBEC7B7B7CFA3B3B3DFF636366FF757578FFB9B9BAF3E7E7E7EB02
          E5E5E5EB82E6E6E6ED4343434A03000000008339393947E4E4E4E9E6E6E6EC07
          E5E5E5EB8BE7E7E7EBCECECEEE4C4C4DFD4B4B4DFF59595BFFB0B0B0F5E8E8E8
          EBE5E5E5EBE7E7E7EECCCCCCD11515152A0300000000830D0D0D1BB7B7B7B9EC
          ECECF108E6E6E6EB8AEAEAEAEBBDBDBDF129292BFE333335FFB5B5B5F3E9E9E9
          EBE6E6E6EBEFEFEFF48F8F8F920404040704000000008351515159EDEDEDEEEA
          EAEAED08E8E8E8EB88EAEAEAEBBEBEBEF2343434FDA1A1A1F5EBEBEBEBECECEC
          EFE0E0E0E03030303C0500000000840909090EA8A8A8A8F1F1F1F3E9E9E9EC07
          E8E8E8EB88E9E9E9EBEBEBEBEBCACACAEFC5C5C5F0ECECECECF1F1F1F17E7E7E
          89000000010600000000841B1B1B21CACACACAF2F2F2F3EAEAEAEC08E9E9E9EB
          85EBEBEBEBEBEBEBECF3F3F3F3B0B0B0B00909090D08000000008420202027B8
          B8B8B8F2F2F2F2EDEDEDEE07EAEAEAEB84EFEFEFF0EFEFEFEF9B9B9B9F101010
          150A00000000840E0E0E177272727CD9D9D9D9EDEDEDED02ECECECEC81EBEBEB
          EB02ECECECEC84EEEEEEEEC9C9C9C95A5A5A620505050B0D0000000089232323
          3478787878BABABABAD4D4D4D4EAEAEAEACFCFCFCFB1B1B1B16B6B6B6B1A1A1A
          271F00000000}
      end>
  end
  object imgList: TcxImageList
    CompressData = True
    DrawingStyle = dsTransparent
    FormatVersion = 1
    DesignInfo = 7864880
    ImageInfo = <
      item
        Image.Data = {
          DD0300005844424D020004023604850000424D36040000000000003600000028
          000000021000000083010020000000000000040000040000000004FF00FF0083
          DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADBDD0006FF
          00FF0085EEEFEF00B5B8BA009B9FA300BFC2C500E1E1E40002F7F7F80085E1E2
          E400BFC3C6009C9FA300B5B8BA00EEEFEF0003FF00FF008EEEEFEF00A9ACAF00
          BDC0C400F9F9F900EFF0FC00ADB8F3004164E7004E6FEC00BCC6F900F4F5FE00
          F9F9F900BEC2C500A9ACAF00EEEFEF0002FF00FF00CEB5B8BA00BDC1C400F8F9
          FE008386E7000014D3000021D900002DDE000F3CE4002A4DEA00435DF000AFB7
          FA00FBFCFF00BEC2C400B5B8BA00FF00FF00DADBDD009B9FA300F9F9F9008383
          E6000005CC000012D200001ED700002ADD000737E2001E46E8003453EC00465E
          F000A9B4F900F9F9F9009C9FA300DADBDD00B5B7BA00BFC2C600EFEFFC000000
          CB000002CB00000DD0000019D5000024DA00012FDF000D3BE4002047E8002D4F
          EB003353EC00F2F4FE00BFC3C500B5B7BA00969A9D00E1E2E400B7B7F2000000
          CC000000CA000008CE000013D300001DD7000027DC000130E0000938E300133F
          E5001842E600B4C2F700E1E2E400969A9D0081858900F7F7F8007676E8002D2D
          D7000505CC000002CB00000BCF000015D300001ED7000025DB00002CDE000130
          DF000232E0004266E800F7F7F8000281858900CEF7F7F8007373E9004545DE00
          4343DA001B1BD0000508CC00000CCF000014D300001AD6000020D8000023DA00
          0024DA00415CE300F7F7F80081858900969A9D00E1E2E400C1C1F7004141E000
          4343DC004646DA004343D8003235D500262ED5001321D4001426D6001429D800
          253ADB00BEC4F400E1E2E400969A9D00B5B7BA00C0C3C600F3F3FE003D3DE400
          3F3FDF004141DC004444DA004646D9004849D9004B4DDA004D52DC004F56DD00
          5159DE00F4F5FD00C0C3C600B5B7BA00DADBDD009C9FA400F9F9F9009F9FF400
          3B3BE3003D3DDF003F3FDC004242DA004444DA004646D9004949D9004B4BDA00
          A8A9ED00F9F9F9009C9FA300DADBDD00FF00FF00B5B8BA00BFC2C500FAFAFE00
          9E9EF4003939E4003B3BE0003E3EDE004040DC004242DB004444DA00A6A6ED00
          FAFAFE00BFC2C500B5B8BA0002FF00FF008EEEEFEF00A9ACAF00BFC2C500F9F9
          F900F2F2FE00BFBFF7006B6BEA006E6EE900C1C1F500F3F3FD00F9F9F900BFC2
          C500A9ACAF00EEEFEF0003FF00FF0085EEEFEF00B5B8BA009CA0A400C0C3C600
          E1E2E40002F7F7F80085E1E2E400C0C3C6009C9FA400B5B8BA00EEEFEF0006FF
          00FF0083DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADB
          DD0004FF00FF00}
        MaskColor = clFuchsia
      end
      item
        Image.Data = {
          DB0300005844424D020004023604850000424D36040000000000003600000028
          000000021000000083010020000000000000040000040000000004FF00FF0083
          DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADBDD0006FF
          00FF0085EEEFEF00B5B8BA009EA0A400C1C3C500E1E2E30002F7F7F80085E1E2
          E300C1C4C5009EA0A400B5B8BA00EEEFEF0003FF00FF008EEEEFEF00A9ACAF00
          C0C3C400F9F9F900EFF6EF00ADD2AE00419D460041A54800ADDBB100F0F9F100
          F9F9F900C1C4C500A9ACAF00EEEFEF0002FF00FF0093B5B8BA00C0C3C400F9FC
          F90083B583000069010000720400007B060000850900008E0C000D9E170092D8
          9500FAFDFA00C1C4C500B5B8BA00FF00FF00DADBDD009EA0A400F9F9F90083B8
          84000200670000B9007003000079060000820800008A0B0003930F000FA01900
          8ED49200F9F9F9009EA0A400DADBDD00B5B7BA00C1C4C500EFF6EF00006D0200
          0068010000660000006C020000750500007D070000840900008B0B0001900D00
          03930F00EFF8F000C1C3C500B5B7BA00969A9D00E1E2E300B7D9B90000700300
          006A010000670000006801000070030000770500007D07000083090000860A00
          00880A00ADD8B000E1E2E300969A9D0081858900F7F7F80076B97A002D8C3100
          056F07000069010000660000006901000070030000750500007A0600007D0700
          007E0700419F4600F7F7F8000281858900CEF7F7F80073BA7700459D49004396
          45001B7B1C00056B05000066000000680100006D020000710300007404000075
          040041974400F7F7F80081858900969A9D00E1E2E300C1E2C400419F4600439A
          4700469747004392440032863300267D26001372130014741500147616002581
          2700BEDABF00E1E2E300969A9D00B5B7BA00C1C4C500F3FAF3003DA344003F9D
          4400419945004496460046944700489449004B944B004D954D004F964F005197
          5100F4F9F400C1C4C500B5B7BA00DADBDD009EA0A400F9F9F9009FD5A3003BA2
          42003D9D43003F99440042974400449546004695470049954A004B964C00A8CC
          A900F9F9F9009EA0A400DADBDD00FF00FF00B5B8BA00C1C4C500FAFDFB009ED4
          A20039A341003B9E41003E9B4200409944004297450044974700A6CDA600FBFD
          FB00C1C4C500B5B8BA0002FF00FF008EEEEFEF00A9ACAF00C1C4C500F9F9F900
          F2F9F300BFE2C2006BB971006EB77200C1DFC300F3F9F300F9F9F900C1C4C500
          A9ACAF00EEEFEF0003FF00FF0085EEEFEF00B5B8BA009EA0A400C1C4C500E1E2
          E30002F7F7F80085E1E2E300C1C4C5009EA0A400B5B8BA00EEEFEF0006FF00FF
          0083DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADBDD00
          04FF00FF00}
        MaskColor = clFuchsia
      end
      item
        Image.Data = {
          DB0300005844424D020004023604850000424D36040000000000003600000028
          000000021000000083010020000000000000040000040000000004FF00FF0083
          DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADBDD0006FF
          00FF0085EEEFEF00B5B8BA009DA0A300BFC3C500E1E2E40002F7F7F80085E1E2
          E400BFC4C5009DA0A300B5B8BA00EEEFEF0003FF00FF008EEEEFEF00A9ACAF00
          BEC2C400F9F9F900EFFCFF00ADEFFF0041E0FF0041E6FF00ADF8FF00EFFEFF00
          F9F9F900BEC3C400A9ACAF00EEEFEF0002FF00FF00CEB5B8BA00BEC2C400F8FD
          FE0083E1FF0000C7FF0000CEFF0000D4FF0000DDFF0000E7FF0000F0FF0083FC
          FF00F8FFFE00BEC3C400B5B8BA00FF00FF00DADBDD009DA0A300F9F9F90083E1
          FF0000C2FF0000C6FF0000CCFF0000D2FF0000DAFF0000E2FF0000EAFF0000F1
          FF0083FAFF00F9F9F9009DA0A300DADBDD00B5B7BA00C0C4C500EFFCFF0000C4
          FF0000C1FF0000C4FF0000CAFF0000CFFF0000D5FF0000DCFF0000E3FF0000E8
          FF0000EAFF00EFFEFF00BFC4C500B5B7BA00969A9D00E1E2E400B7F2FF0000C7
          FF0000C0FF0000C2FF0000C7FF0000CCFF0000D1FF0000D5FF0000DBFF0000DE
          FF0000E0FF00ADF5FF00E1E2E400969A9D0081858900F7F7F80076E9FF002DD4
          FF0005C4FF0000C1FF0000C4FF0000C8FF0000CCFF0000D0FF0000D3FF0000D5
          FF0000D6FF0041E0FF00F7F7F80002818589008AF7F7F80073ECFF0045DDFF00
          43D6FF001BC8FF0005C2FF0000C4FF0000C7FF0000CAFF0000CDFF000200CFFF
          00C241DBFF00F7F7F80081858900969A9D00E1E2E400C1F8FF0041E2FF0043DB
          FF0046D6FF0043D1FF0032CDFF0026CCFF0013C9FF0014CBFF0014CDFF0025D1
          FF00BEF1FF00E1E2E400969A9D00B5B7BA00C0C4C600F3FEFF003DE7FF003FE0
          FF0041DBFF0044D6FF0046D3FF0048D2FF004BD3FF004DD4FF004FD6FF0051D7
          FF00F4FCFF00C1C4C600B5B7BA00DADBDD009DA0A300F9F9F9009FF6FF003BE7
          FF003DE1FF003FDCFF0042D8FF0044D5FF0046D3FF0049D2FF004BD3FF00A8EA
          FF00F9F9F9009DA0A300DADBDD00FF00FF00B5B8BA00BFC3C500FAFEFF009EF6
          FF0039E8FF003BE3FF003EDEFF0040DBFF0042D9FF0044D7FF00A6ECFF00FAFE
          FF00C0C3C500B5B8BA0002FF00FF008EEEEFEF00A9ACAF00BFC3C500F9F9F900
          F2FEFF00BFF9FF006BEDFF006EEAFF00C1F5FF00F3FDFF00F9F9F900C0C3C500
          A9ACAF00EEEFEF0003FF00FF0085EEEFEF00B5B8BA009DA0A300C0C4C600E1E2
          E40002F7F7F80085E1E2E400C1C4C6009DA0A300B5B8BA00EEEFEF0006FF00FF
          0083DADBDD00B5B7BA00969A9D00028185890083969A9D00B5B7BA00DADBDD00
          04FF00FF00}
        MaskColor = clFuchsia
      end
      item
        Image.Data = {
          3C0300005844424D020004023604850000424D36040000000000003600000028
          00000002100000008301002000000000000004000005000000008100000E7C0C
          010113A58100000E7C0200000000820101139AF9F9E9FF0AF3F3E3FF82F9F9E9
          FF0101139A02000000008E0101138DF5F5E6FFDDDDCCFFDCDCCBFFDADAC9FFD9
          D9C8FFD7D7C6FFD4D4C3FFD2D2C1FFD0D0BFFFCFCFBEFFCDCDBCFFF5F5E6FF01
          01138D02000000008300001286F6F6E9FFDDDDCCFF02F6F6F0FF81D9D9C8FF02
          F6F6F0FF81D2D2C1FF02F6F6F0FF83CDCDBCFFF6F6E9FF000012860200000000
          8E00001282F8F8EDFFDDDDCCFFDCDCCBFFDADAC9FFDFDFD0FFD7D7C6FFD4D4C3
          FFDADACBFFD0D0BFFFCFCFBEFFCDCDBCFFF8F8EDFF0000128202000000008300
          00127FFAFAF1FFDDDDCCFF02FAFAF5FF81D9D9C8FF02FAFAF5FF81D2D2C1FF02
          FAFAF5FF83CDCDBCFFFAFAF1FF0000127F02000000008E0000127BFBFBF5FFCC
          CCBBFFCBCBBAFFC9C9B8FFC8C8B7FFC6C6B5FFC3C3B2FFC1C1B0FFBFBFAEFFBE
          BEADFFBCBCABFFFBFBF5FF0000127B02000000008E00001278FDFDF9FFBBBBAA
          FFDDDDCCFFDCDCCBFFB7B7A6FFD7D7C6FFD4D4C3FFB0B09FFFCFCFBEFFCDCDBC
          FFABAB9AFFFDFDF9FF0000127802000000008E00001275FEFEFDFFBBBBAAFFBA
          BAA9FFB8B8A7FFB7B7A6FFB5B5A4FFB2B2A1FFB0B09FFFAEAE9DFFADAD9CFFAB
          AB9AFFFEFEFDFF00001275020000000081000012720CFFFFFFFF810000127202
          000000008300009AC96363F8FF4646DEFF025050E7FF814646DEFF065A5AF0FF
          826363F8FF00009AC902000000008600009AC26D6DFBFFD7D7FBFFA1A1ECFFA8
          A8F1FFC4C4E8FF036464F5FF855C5CEFFF4E4EE4FF5C5CEFFF6D6DFBFF00009A
          C202000000008501019BB97777FDFF2F2FC1FF111188FF2F2FC1FF046E6EFBFF
          852F2FC1FF111188FF2F2FC1FF7777FDFF01019BB902000000008501019AB283
          83FFFF3D3DD5FFB1B1B1FF3D3DD5FF047E7EFFFF853D3DD5FFB1B1B1FF3D3DD5
          FF8383FFFF01019AB20200000000850101748201019AAC000077CCD6D6D6FF00
          0077CC0401019AAC85000077CCD6D6D6FF000077CC01019AAC01017482040000
          000083000000370000005F00000037040000000083000000370000005F000000
          370300000000}
      end
      item
        Image.Data = {
          5A0200005844424D020004023604850000424D36040000000000003600000028
          0000000210000000830100200000000000000400000A00000000836365646CBB
          BFBCCC6163626A0D0000000083646564C7242424CC626563C409000000008B74
          76747ED7DBD8EA6668666F00000000242524C7262626CC252525C3000000004A
          4C4B518C8F8D99484A494F05000000008B828583FC343634FF848885F1000000
          000D0E0D651B1C1BC00D0D0D60000000004B4C4B951B1B1B994A4C4A93050000
          0000831E1F1EFC202120FF252525F30500000000831B1B1B951D1D1D991C1C1C
          920500000000830E0E0E90171817FF0A0A0A7E0500000000830A0A0A4C141514
          900A0A0A480300000000837C7F7C87EAEFEBFF76797781090000000087323332
          365E605E6631323135000000007D7F7DF92D2D2DFF7D807EF509000000008732
          333264121212663132326200000000272727F9282928FF282928F40900000000
          87121212641313136613131362000000000D0D0D7E1B1C1BF00E0F0E78090000
          000083070707320E0E0E60060606300300000000837476747ED7DBD8EA666866
          6F0500000000831919191B2F302F331818181A0500000000838B8E8CFC484948
          FF8C8F8DF105000000008319191932090909331919193105000000008B2D2E2D
          FC333433FF333333F3000000007C7F7C87EAEFEBFF797C7A8400000000090909
          320A0A0A330909093105000000008B13131390232323FF1010107E0000000085
          8785F93E3F3EFF838684F5000000000303031907070730030303180900000000
          83313231F9353635FF323432F40D00000000831111117E222322F01010107807
          00000000}
      end
      item
        Image.Data = {
          8E0200005844424D020004023604850000424D36040000000000003600000028
          0000000210000000830100200000000000000400000600000000832222226F39
          3939BD4B4B4BFA044D4D4DFF834B4B4BFA393939BD2222226F05000000008134
          3434AB0A4D4D4DFF81353535AE030000000085232323754D4D4DFF5C5C5CFFC4
          C4C4FFFBFBFBFF04FFFFFFFF85FBFBFBFFC4C4C4FF5E5E5EFF4D4D4DFF232323
          75020000000083393939BD4D4D4DFFC9C9C9FF08FFFFFFFF83C9C9C9FF4D4D4D
          FF393939BD0200000000834B4B4BFA4D4D4DFFFBFBFBFF04FFFFFFFF82C3C3C3
          FFA2A2A2FF02FFFFFFFF83FBFBFBFF4D4D4DFF4B4B4BFA020000000006FFFFFF
          FF84D1D1D1FF5A5A5AFF565656FFC5C5C5FF02FFFFFFFF024D4D4DFF02000000
          0005FFFFFFFF82DBDBDBFF5C5C5CFF02565656FF83626262FFEBEBEBFFFFFFFF
          FF024D4D4DFF0200000000024D4D4DFF02FFFFFFFF84E7E7E7FF646464FF5C5C
          5CFF8A8A8AFF02565656FF827C7C7CFFFBFBFBFF024D4D4DFF0200000000024D
          4D4DFF02FFFFFFFF856C6C6CFF707070FFE1E1E1FFFFFFFFFFABABABFF025656
          56FF83A4A4A4FFD3D3D3FF646464FF0200000000864A4A4AF64D4D4DFFF9F9F9
          FFFFFFFFFF989898FFF7F7F7FF03FFFFFFFF81B7B7B7FF02565656FF82CDCDCD
          FFF7F7F7FF020000000083383838BA4D4D4DFFCBCBCBFF07FFFFFFFF84C1C1C1
          FF585858FF626262FFEBEBEBFF020000000084242424784D4D4DFF606060FFC9
          C9C9FF06FFFFFFFF85FDFDFDFFC9C9C9FF5A5A5AFF7E7E7EFF02020206020000
          000081353535B1084D4D4DFF857D7D7DFFF0F0F0FFA4A4A4EC565656F92F2F2F
          8A030000000082232323753B3B3BC3064D4D4DFF853B3B3BC323232375000000
          00131313394F4F4FEA0F00000000810D0D0D271100000000}
      end
      item
        Image.Data = {
          7A0100005844424D020004023604850000424D36040000000000003600000028
          0000000210000000830100200000000000000400004800000000870006000E02
          290069034400AE034D00C7034400AE022900690006000E080000000089010700
          0E064B009A118908DF1EBF0EF622D011FD1DBE0EF6118906DF064B009A010700
          0E07000000008305380069198E0CDF27C616FF0322C511FF8322C411FF128A06
          DF053800690700000000820A6100AE39B629F60522B211FF8221A810F60A6100
          AE0700000000840C7400C752C941FD38B327FF27A616FF0322A211FF822AA819
          FD0C7400C70700000000890C6A00AE51C741F649C038FF47BE36FF40B72FFF39
          B028FF38AF27FF3EB32DF60C6A00AE0700000000830842006931A521DF60D74F
          FF0357CE46FF835ED54DFF2DA21EDF084200690700000000890109000E0C6400
          9A33AA23DF5ED44CF669E058FD5DD34BF632A921DF0C64009A0109000E080000
          0000870109000E094600690E7300AE108400C70E7300AE094600690109000E35
          00000000}
      end
      item
        Image.Data = {
          7A0100005844424D020004023604850000424D36040000000000003600000028
          0000000210000000830100200000000000000400004800000000870101010905
          0505440808087109090981080808710505054401010109080000000089020202
          080F0F0F5C4C4848ABA49797E7C1B2B2FBA39797E74C4747AB0F0F0F5C020202
          080700000000830C0C0C3C4F4D4DA7BDB3B3FD03BCB2B2FF83BBB0B0FD4B4848
          A70C0C0C3C07000000008216161661A4A2A2E505B1ABABFF82959191E5161616
          610700000000841C1C1C6CC6C6C6FAB4B4B4FFAAA8A8FF03A6A5A5FF82A9A8A8
          FA1C1C1C6C0700000000891A1A1A5DB4B4B4E4C0C0C0FFBFBFBFFFB9B9B9FFB4
          B4B4FFB2B2B2FFA3A3A3E41A1A1A5D070000000083101010375F5F5FA0D5D5D5
          FD03CECECEFF83D3D3D3FD5C5C5CA01010103707000000008902020207191919
          4F6262629FC0C0C0E3DEDEDEFABFBFBFE36161619F1919194F02020207080000
          00008702020207111111351D1D1D57212121641D1D1D57111111350202020735
          00000000}
      end>
  end
  object cdsContatoGeral: TClientDataSet
    Aggregates = <>
    FetchOnDemand = False
    Params = <>
    Left = 48
    Top = 384
    object cdsContatoGeralNome: TStringField
      Tag = 1
      DisplayLabel = 'Nome'
      FieldName = 'NOME'
      Size = 30
    end
    object cdsContatoGeralFone: TStringField
      Tag = 1
      DisplayLabel = 'Fone'
      FieldName = 'FONE'
      Size = 15
    end
    object cdsContatoGeralEmail: TStringField
      Tag = 1
      DisplayLabel = 'Email'
      FieldName = 'EMAIL'
      Size = 60
    end
  end
  object DsContatoGeral: TDataSource
    DataSet = cdsContatoGeral
    OnStateChange = DsContatoStateChange
    Left = 152
    Top = 384
  end
end
