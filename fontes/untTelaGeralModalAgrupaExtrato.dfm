inherited frmTelaGeralModalAgrupaExtrato: TfrmTelaGeralModalAgrupaExtrato
  Caption = 'Agrupamento de Extrato'
  PixelsPerInch = 96
  TextHeight = 13
  inherited pnlBotoes: TPanel
    inherited btSair: TJvXPButton
      OnClick = nil
    end
  end
  inherited pnlPrincipal: TPanel
    object Panel1: TPanel
      Left = 1
      Top = 636
      Width = 1372
      Height = 35
      Align = alBottom
      BevelInner = bvLowered
      TabOrder = 0
      ExplicitLeft = 2
      ExplicitTop = 84
      ExplicitWidth = 309
      object Label1: TLabel
        Left = 8
        Top = 12
        Width = 107
        Height = 13
        Caption = 'Valores Selecionados: '
      end
      object veValorSelecionado: TJvValidateEdit
        Left = 120
        Top = 8
        Width = 113
        Height = 21
        CriticalPoints.MaxValueIncluded = False
        CriticalPoints.MinValueIncluded = False
        DisplayFormat = dfFloat
        DecimalPlaces = 2
        TabOrder = 0
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 1
      Width = 1372
      Height = 94
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 1
      ExplicitLeft = 2
      ExplicitTop = 2
      ExplicitWidth = 309
      object Label2: TLabel
        Left = 8
        Top = 10
        Width = 53
        Height = 13
        Caption = 'Data Inicial'
      end
      object Label3: TLabel
        Left = 136
        Top = 10
        Width = 48
        Height = 13
        Caption = 'Data Final'
      end
      object sbFiltraExtrato: TJvSpeedButton
        Left = 520
        Top = 60
        Width = 25
        Height = 25
        Flat = True
        Glyph.Data = {
          42020000424D4202000000000000420000002800000010000000100000000100
          10000300000000020000120B0000120B00000000000000000000007C0000E003
          00001F000000FF7FFF7FFF7F5A6B52465A6BFF7F5A7FDE7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7F524ACF31534AFF7FF67ED57E9C7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7F185F5346113EDE7BFF7FF67E597FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7FDE77103EAE315246BD73BD7F7A7FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7F7B6F103EF8565342EF39B5529C6FFF7FFF7FFF7F
          FF7FFF7FFF7FFF7FFF7FFF7F734ED7561A5FF95AB64E5342F0399452BD73FF7F
          FF7FFF7FFF7FFF7FFF7F7B6F734A3A63F95AF95AF95AD852B64E323ECE353246
          7B6FFF7FFF7FFF7FFF7F944ED75A5B67195FD752954A113ECF35F039113A8D2D
          AE35185FFF7FFF7F7B6F734A5B67954E113E113E944ED7563A63195F195B195B
          F8563142BD77FF7F734E944E734A944EF75A7B6B9C6F7B6B195F744AEF35AF31
          313E6B29B5565A6B6B29D65ADE77FF7F7C6BF75A32428C2D0819E8182B21CF31
          CF35091DB5523246D656FF7FDE7BB5568C2D0919E8142A1DAE2D113AF0358D2D
          4B299552DE7B52465A67F75A8D2D091D4C25AE2DF035113ECF356B258D2D3142
          7B6BFF7FFF7FB5524B25AD2DCF35F039CF35AE316C296B29CE35B5527B6FFF7F
          FF7FFF7FFF7F3967081D4B256B296C29AE35324694525A67DE7BFF7FFF7FFF7F
          FF7FFF7FFF7FFF7F7B6F196339677B6FBD77FF7FFF7FFF7FFF7FFF7FFF7FFF7F
          FF7FFF7FFF7F}
      end
      object Label4: TLabel
        Left = 264
        Top = 10
        Width = 60
        Height = 13
        Caption = 'Conta/Caixa'
      end
      object Label5: TLabel
        Left = 8
        Top = 50
        Width = 20
        Height = 13
        Caption = 'Filial'
      end
      object Label6: TLabel
        Left = 392
        Top = 50
        Width = 78
        Height = 13
        Caption = 'Data do Cheque'
      end
      object deDataInicialExtrato: TJvDateEdit
        Left = 8
        Top = 24
        Width = 121
        Height = 21
        ShowNullDate = False
        TabOrder = 0
      end
      object deDataFinalExtrato: TJvDateEdit
        Left = 136
        Top = 24
        Width = 121
        Height = 21
        ShowNullDate = False
        TabOrder = 1
      end
      object lcbCodCxa: TJvDBLookupCombo
        Left = 264
        Top = 24
        Width = 105
        Height = 21
        DropDownWidth = 500
        FieldsDelimiter = '|'
        LookupField = 'CODCXA'
        LookupDisplay = 'CODCXA;DESCRICAO'
        TabOrder = 2
      end
      object lcbDescCxa: TJvDBLookupCombo
        Left = 376
        Top = 24
        Width = 265
        Height = 21
        DropDownWidth = 500
        FieldsDelimiter = '|'
        LookupField = 'CODCXA'
        LookupDisplay = 'CODCXA;DESCRICAO'
        LookupDisplayIndex = 1
        TabOrder = 3
      end
      object lcbCodFilial: TJvDBLookupCombo
        Left = 8
        Top = 64
        Width = 105
        Height = 21
        DropDownWidth = 500
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'CODFILIAL;NOME'
        TabOrder = 4
      end
      object lcbDescFilial: TJvDBLookupCombo
        Left = 120
        Top = 64
        Width = 265
        Height = 21
        DropDownWidth = 500
        FieldsDelimiter = '|'
        LookupField = 'CODFILIAL'
        LookupDisplay = 'CODFILIAL;NOME'
        LookupDisplayIndex = 1
        TabOrder = 5
      end
      object deDataCheque: TJvDateEdit
        Left = 392
        Top = 64
        Width = 121
        Height = 21
        ShowNullDate = False
        TabOrder = 6
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 95
      Width = 1372
      Height = 541
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      ExplicitLeft = 0
      ExplicitTop = 31
      ExplicitWidth = 589
      ExplicitHeight = 343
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
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
end
