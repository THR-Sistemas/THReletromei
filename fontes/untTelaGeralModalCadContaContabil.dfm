inherited frmTelaGeralModalCadContaContabil: TfrmTelaGeralModalCadContaContabil
  Caption = 'Cadastro de Conta Cont'#225'bil'
  ClientHeight = 517
  ClientWidth = 844
  OnShow = FormShow
  ExplicitTop = -48
  ExplicitWidth = 850
  ExplicitHeight = 545
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 498
    Width = 844
    ExplicitTop = 498
    ExplicitWidth = 844
  end
  inherited pnlBotoes: TPanel
    Top = 457
    Width = 844
    TabOrder = 2
    ExplicitTop = 457
    ExplicitWidth = 844
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 844
    Height = 457
    TabOrder = 0
    ExplicitWidth = 844
    ExplicitHeight = 457
    object Label1: TLabel
      Left = 23
      Top = 60
      Width = 60
      Height = 13
      Caption = '&3. Descri'#231#227'o'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 23
      Top = 12
      Width = 81
      Height = 13
      Caption = '&1. Conta Cont'#225'bil'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 151
      Top = 12
      Width = 57
      Height = 13
      Caption = '&2. Reduzido'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
    end
    object lblCodCFO: TLabel
      Left = 272
      Top = 40
      Width = 3
      Height = 13
    end
    object rgClifor: TRadioGroup
      Left = 224
      Top = 296
      Width = 185
      Height = 105
      Caption = '&8. Cliente / Fornecedor'
      ItemIndex = 0
      Items.Strings = (
        'Cliente'
        'Fornecedor')
      TabOrder = 7
      OnClick = rgCliforClick
    end
    object GroupBox1: TGroupBox
      Left = 24
      Top = 232
      Width = 385
      Height = 57
      Caption = '&6. Natureza da Conta para Emiss'#227'o do SPED'
      TabOrder = 5
      object cbStatus: TJvDBComboBox
        Left = 8
        Top = 23
        Width = 369
        Height = 24
        Color = 16776176
        DataField = 'NATSPED'
        DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Items.Strings = (
          'N'#227'o Informado'
          'Contas de Ativo'
          'Contas de Passivo'
          'Patrim'#244'nio L'#237'quido'
          'Contas de Resultado'
          'Contas de Compensa'#231#227'o'
          'Outras')
        ParentFont = False
        TabOrder = 0
        Values.Strings = (
          '00'
          '01'
          '02'
          '03'
          '04'
          '05'
          '09')
        ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
        ListSettings.OutfilteredValueFont.Color = clRed
        ListSettings.OutfilteredValueFont.Height = -11
        ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
        ListSettings.OutfilteredValueFont.Style = []
      end
    end
    object dbReduzido: TDBEdit
      Left = 148
      Top = 32
      Width = 121
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'REDUZIDO'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      TabOrder = 1
    end
    object dbNatureza: TDBRadioGroup
      Left = 216
      Top = 120
      Width = 193
      Height = 105
      Caption = '&5. Natureza'
      DataField = 'NATUREZA'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      Items.Strings = (
        'Credora'
        'Devedora')
      TabOrder = 4
      Values.Strings = (
        '0'
        '1')
    end
    object dbDescricao: TDBEdit
      Left = 20
      Top = 80
      Width = 389
      Height = 21
      CharCase = ecUpperCase
      DataField = 'DESCRICAO'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      TabOrder = 2
    end
    object dbCodigo: TDBEdit
      Left = 20
      Top = 32
      Width = 121
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'CODCONTA'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      TabOrder = 0
    end
    object DBCheckBox1: TDBCheckBox
      Left = 24
      Top = 296
      Width = 97
      Height = 17
      Caption = '&7. Global'
      DataField = 'CODCOLIGADA'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      TabOrder = 6
      ValueChecked = '0'
      ValueUnchecked = '1'
    end
    object dbAnalitico: TDBRadioGroup
      Left = 24
      Top = 120
      Width = 185
      Height = 105
      Caption = '&4. Anal'#237'tica / Sint'#233'tica'
      DataField = 'ANALITICA'
      DataSource = dmTelaGeralModalCadContaContabil.dtsContaContabil
      Items.Strings = (
        'Sint'#233'tica'
        'Anal'#237'tica')
      TabOrder = 3
      Values.Strings = (
        '0'
        '1')
    end
    object Panel1: TPanel
      Left = 443
      Top = 1
      Width = 400
      Height = 455
      Align = alRight
      TabOrder = 8
      object cxGrid1: TcxGrid
        Left = 1
        Top = 1
        Width = 398
        Height = 453
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        object cxGridDBTableView1: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          Navigator.Buttons.PriorPage.Enabled = False
          Navigator.Buttons.PriorPage.Visible = False
          Navigator.Buttons.Prior.Visible = True
          Navigator.Buttons.NextPage.Enabled = False
          Navigator.Buttons.NextPage.Visible = False
          Navigator.Buttons.Insert.Enabled = False
          Navigator.Buttons.Insert.Visible = False
          Navigator.Buttons.Append.Enabled = False
          Navigator.Buttons.Delete.Enabled = False
          Navigator.Buttons.Delete.Visible = False
          Navigator.Buttons.Edit.Enabled = False
          Navigator.Buttons.Edit.Visible = False
          Navigator.Buttons.Post.Enabled = False
          Navigator.Buttons.Post.Visible = False
          Navigator.Buttons.Cancel.Enabled = False
          Navigator.Buttons.Cancel.Visible = False
          Navigator.Buttons.Refresh.Enabled = False
          Navigator.Buttons.Refresh.Visible = False
          Navigator.Buttons.SaveBookmark.Enabled = False
          Navigator.Buttons.SaveBookmark.Visible = False
          Navigator.Buttons.GotoBookmark.Enabled = False
          Navigator.Buttons.GotoBookmark.Visible = False
          Navigator.Buttons.Filter.Enabled = False
          Navigator.Buttons.Filter.Visible = False
          FilterBox.CustomizeDialog = False
          DataController.DataSource = dmTelaGeralModalCadContaContabil.dtsUltimas
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <>
          DataController.Summary.SummaryGroups = <>
          DateTimeHandling.IgnoreTimeForFiltering = True
          DateTimeHandling.DateFormat = 'DD/MM/YYYY'
          DateTimeHandling.Grouping = dtgByDate
          DateTimeHandling.HourFormat = 'HH:NN:SS'
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsData.Editing = False
          OptionsData.Inserting = False
          OptionsSelection.InvertSelect = False
          OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
          OptionsView.Indicator = True
          object cxGridDBTableView1CODCONTA: TcxGridDBColumn
            DataBinding.FieldName = 'CODCONTA'
            Width = 131
          end
          object cxGridDBTableView1REDUZIDO: TcxGridDBColumn
            DataBinding.FieldName = 'REDUZIDO'
          end
          object cxGridDBTableView1DESCRICAO: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAO'
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
end
