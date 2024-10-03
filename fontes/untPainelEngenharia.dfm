inherited frmPainelEngenharia: TfrmPainelEngenharia
  Caption = 'CRM - Painel de Engenharia'
  ClientHeight = 597
  ClientWidth = 1106
  WindowState = wsMaximized
  ExplicitWidth = 1112
  ExplicitHeight = 626
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 578
    Width = 1106
    Visible = False
    ExplicitTop = 578
    ExplicitWidth = 1106
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1106
    Height = 578
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 561
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 1104
      Height = 35
      Align = alTop
      Caption = 'PROCESSOS DA ENGENHARIA'
      Color = clGray
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentBackground = False
      ParentFont = False
      TabOrder = 0
    end
    object Panel4: TPanel
      Left = 744
      Top = 83
      Width = 361
      Height = 494
      Align = alRight
      TabOrder = 1
      ExplicitHeight = 273
      object cxGrid2: TcxGrid
        Left = 1
        Top = 25
        Width = 359
        Height = 404
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 463
        ExplicitHeight = 183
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
          DataController.DataSource = dmPainelEngenharia.dsLog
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
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBTableView1STATUS: TcxGridDBColumn
            DataBinding.FieldName = 'STATUS'
            Width = 114
          end
          object cxGridDBTableView1DATA: TcxGridDBColumn
            DataBinding.FieldName = 'DATA'
            Width = 141
          end
          object cxGridDBTableView1USUARIO: TcxGridDBColumn
            DataBinding.FieldName = 'USUARIO'
            Width = 124
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
      object pnlTitulo: TPanel
        Left = 1
        Top = 1
        Width = 359
        Height = 24
        Align = alTop
        Caption = 'HIST'#211'RICO'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
        ExplicitWidth = 463
      end
      object Panel7: TPanel
        Left = 1
        Top = 429
        Width = 359
        Height = 64
        Align = alBottom
        Caption = 'Panel7'
        TabOrder = 2
        ExplicitTop = 208
        ExplicitWidth = 463
        object DBMemo1: TDBMemo
          Left = 1
          Top = 1
          Width = 357
          Height = 62
          Align = alClient
          DataField = 'MOTIVOPAUSA'
          DataSource = dmPainelEngenharia.dsLog
          TabOrder = 0
          ExplicitWidth = 461
        end
      end
    end
    object Panel5: TPanel
      Left = 1
      Top = 83
      Width = 743
      Height = 494
      Align = alClient
      TabOrder = 2
      ExplicitWidth = 720
      object cxGrid1: TcxGrid
        Left = 1
        Top = 1
        Width = 741
        Height = 492
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        ExplicitWidth = 637
        ExplicitHeight = 271
        object cxGrid1DBTableView1: TcxGridDBTableView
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
          DataController.DataSource = dmPainelEngenharia.dsMov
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
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1DATAENTREGA: TcxGridDBColumn
            DataBinding.FieldName = 'DATAENTREGA'
            Width = 85
          end
          object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
            DataBinding.FieldName = 'NOMEFANTASIA'
            Width = 281
          end
          object cxGrid1DBTableView1NUMEROMOV: TcxGridDBColumn
            DataBinding.FieldName = 'NUMEROMOV'
            Width = 92
          end
          object cxGrid1DBTableView1CODUSUPROJETISTA: TcxGridDBColumn
            DataBinding.FieldName = 'CODUSUPROJETISTA'
            Width = 126
          end
          object cxGrid1DBTableView1TEMPOPROJETO: TcxGridDBColumn
            DataBinding.FieldName = 'TEMPOPROJETO'
            Width = 94
          end
          object cxGrid1DBTableView1INICIOPROJETO: TcxGridDBColumn
            DataBinding.FieldName = 'INICIOPROJETO'
            Width = 109
          end
          object cxGrid1DBTableView1FIMPROJETO: TcxGridDBColumn
            DataBinding.FieldName = 'FIMPROJETO'
            Width = 115
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
    end
    object Panel6: TPanel
      Left = 1
      Top = 36
      Width = 1104
      Height = 47
      Align = alTop
      Color = clWhite
      ParentBackground = False
      TabOrder = 3
      object Label1: TLabel
        Left = 9
        Top = 4
        Width = 67
        Height = 13
        Caption = 'In'#237'cio Projeto:'
      end
      object Label2: TLabel
        Left = 232
        Top = 4
        Width = 58
        Height = 13
        Caption = 'Fim Projeto:'
      end
      object lblProjetista: TLabel
        Left = 458
        Top = 4
        Width = 43
        Height = 13
        Caption = 'Projetista'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Transparent = True
      end
      object Label3: TLabel
        Left = 617
        Top = 4
        Width = 30
        Height = 13
        Caption = 'Status'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Transparent = True
      end
      object dtfimprojeto: TcxDateEdit
        Left = 232
        Top = 19
        TabOrder = 0
        Width = 121
      end
      object timefimprojeto: TcxTimeEdit
        Left = 359
        Top = 19
        EditValue = 0d
        TabOrder = 1
        Width = 75
      end
      object cbProjetista: TcxLookupComboBox
        Left = 458
        Top = 19
        Properties.KeyFieldNames = 'CODUSUARIO'
        Properties.ListColumns = <
          item
            FieldName = 'CODUSUARIO'
          end>
        Properties.ListSource = dmPainelEngenharia.dsUsuProjetista
        TabOrder = 2
        Width = 145
      end
      object cbStatus: TcxComboBox
        Left = 617
        Top = 19
        Properties.Items.Strings = (
          'Aguardando'
          'Executando'
          'Ag.Aprova'#231#227'o Cliente'
          'Pausa'
          'Conclu'#237'do')
        Properties.UseNullString = True
        TabOrder = 3
        Width = 138
      end
      object btnAtualizar: TJvXPButton
        Left = 770
        Top = 4
        Width = 47
        Height = 36
        Hint = 'CRMi|Atualizar Registros|0'
        CustomHint = dmPrincipal.BalloonHint1
        TabOrder = 4
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
          000000200806000000737A7AF40000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C00000260494441545847C5D33168535114C6F1C680A6EAA25511D3940494
          EA208A155A77BB18314A862C41320429120C41BB3828227170520B3A0B76702A
          D2A10E82741047712B452854549C6C075BDBDA5EFF17EF93F36E4E92478767E0
          37DCEF7EE75C0AAF3DC698FF4A0DE3A4867152C338A961148D46A317A7710157
          3082835AB71335EC84472E620A3F613C9B780FFBDBADCDFBD45053AFD707310B
          13D11794B45D921AFA6AB5DA287EC078D6B080392CBB4CDA4213096DAFA586D2
          D8D8D83056618437C823257A099CC123FC82ECDF933B25350C54ABD503F80AE3
          ACA0AC75253AC731E766AC2D5CD2BA2D8154A9541EC3381B38AFF53474FB30EF
          66AD4FD8E9F74207A95C2E1FC61A8C7347EB75C2CC29FC163BAA7E2774904AA5
          D23518E73B22FD5BF9987B2EF6BCF6EF4307A9582C4EC138CFB44E14CC8E8A3D
          6BF8F7E15AA1B25428143EC0385D3FBC7698DD23F65839791F2A4BF97CFE1B8C
          13F9E3D330BF2C769D9377A1A2353434741913588171A6D0C42EBFDF0D33496C
          20D87552DE87CA562E974B61064658C2B0DF8D82B963628FD527EF43E540369B
          4D6106064BD8D6E316B337DD1E6BDEBF0F1DA4818181145E62DB8F33DB8B4518
          E7A1DF091DDAC964322730897DDA7D3BF49FC038EB38EA7742070D43E358754B
          66B15FEB497412B8EB6602135AB725F0F5F7F7376184CF2820D9A63F8869C899
          8FD8ABF55B025F3A9D4EE0058C67114F710BD7F100EFB009D95B4056DB6DA9A1
          8F0549DCC63AE4F26E667148DB1950C376587616AFB001EDC180FDABAF6287B6
          4752C36E8EFCFDDDC004A6F11693B88F11747D38A0867152C338A9619CD4304E
          6A181FD3F3079CE16224FD4AB57F0000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAtualizarClick
      end
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 357
    Width = 1106
    Height = 0
    TabOrder = 2
    Visible = False
    object dbGrafico: TDBChart
      Left = 1
      Top = 1
      Width = 1104
      Height = 0
      Title.Font.Height = -16
      Title.Font.Style = [fsBold]
      Title.Text.Strings = (
        'PAINEL DE ENGENHARIA')
      BottomAxis.Automatic = False
      BottomAxis.AutomaticMaximum = False
      BottomAxis.AutomaticMinimum = False
      BottomAxis.DateTimeFormat = 'dd/MM'
      BottomAxis.Increment = 1.000000000000000000
      BottomAxis.Maximum = 42673.000000000000000000
      BottomAxis.Minimum = 42648.000000000000000000
      LeftAxis.Visible = False
      Legend.Visible = False
      View3D = False
      TabOrder = 0
      DefaultCanvas = 'TGDIPlusCanvas'
      ColorPaletteIndex = 13
      object Series1: THorizBarSeries
        BarBrush.Gradient.Direction = gdLeftRight
        DataSource = dmPainelEngenharia.cdsGrafico
        XLabelsSource = 'NOME'
        Gradient.Direction = gdLeftRight
        XValues.DateTime = True
        XValues.Name = 'Bar'
        XValues.Order = loNone
        XValues.ValueSource = 'DATAFINAL'
        YValues.Name = 'Y'
        YValues.Order = loAscending
      end
      object Series2: TGanttSeries
        Active = False
        Marks.Visible = True
        Marks.Style = smsLegend
        DataSource = dmPainelEngenharia.cdsGrafico
        XLabelsSource = 'NOME'
        ClickableLine = False
        Pointer.InflateMargins = True
        Pointer.Style = psRectangle
        XValues.Name = 'Start'
        XValues.Order = loAscending
        XValues.ValueSource = 'DATAINICIAL'
        YValues.Name = 'Y'
        YValues.Order = loNone
        Callout.Style = psRightTriangle
        Callout.Arrow.Visible = False
        StartValues.Name = 'Start'
        StartValues.Order = loAscending
        StartValues.ValueSource = 'DATAINICIAL'
        EndValues.Name = 'End'
        EndValues.Order = loNone
        EndValues.ValueSource = 'DATAFINAL'
        NextTask.DateTime = True
        NextTask.Name = 'NextTask'
        NextTask.Order = loNone
        NextTask.ValueSource = 'HORAS'
      end
    end
  end
  object timeinicioprojeto: TcxTimeEdit
    Left = 135
    Top = 53
    EditValue = 0d
    TabOrder = 3
    Width = 75
  end
  object dtinicioprojeto: TcxDateEdit
    Left = 8
    Top = 53
    TabOrder = 4
    Width = 121
  end
end
