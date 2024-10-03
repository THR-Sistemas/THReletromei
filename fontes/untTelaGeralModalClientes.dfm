inherited frmTelaGeralModalClientes: TfrmTelaGeralModalClientes
  Caption = 'Consulta de Clientes'
  ClientHeight = 524
  ClientWidth = 904
  OnShow = FormShow
  ExplicitWidth = 910
  ExplicitHeight = 553
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 505
    Width = 904
    ExplicitTop = 505
    ExplicitWidth = 904
  end
  inherited pnlBotoes: TPanel
    Top = 464
    Width = 904
    ExplicitTop = 464
    ExplicitWidth = 904
    inherited btOK: TJvXPButton
      OnClick = btOKClick
    end
  end
  inherited pnlPrincipal: TPanel
    Width = 904
    Height = 464
    ExplicitWidth = 904
    ExplicitHeight = 464
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 902
      Height = 34
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object sbFiltraCliente: TJvSpeedButton
        Left = 512
        Top = 5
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
        OnClick = sbFiltraClienteClick
      end
      object cbPesquisa: TComboBox
        Left = 8
        Top = 7
        Width = 145
        Height = 21
        TabOrder = 1
        TabStop = False
        Text = 'Nome/Nome Fantasia'
        Items.Strings = (
          'Nome/Nome Fantasia'
          'Cidade'
          'CNPJ/CPF'
          'U.F.'
          'C'#243'digo'
          'Telefone')
      end
      object ePesquisa: TEdit
        Left = 160
        Top = 7
        Width = 345
        Height = 21
        TabOrder = 0
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 35
      Width = 902
      Height = 428
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object cxGrid1DBTableView1: TcxGridDBTableView
        OnDblClick = cxGrid1DBTableView1DblClick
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
        DataController.DataSource = dmTelaGeralModalClientes.dtsCliente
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
        object cxGrid1DBTableView1CODCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CODCFO'
        end
        object cxGrid1DBTableView1NOME: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
        object cxGrid1DBTableView1NOMEFANTASIA: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEFANTASIA'
        end
        object cxGrid1DBTableView1CIDADE: TcxGridDBColumn
          DataBinding.FieldName = 'CIDADE'
        end
        object cxGrid1DBTableView1CODETD: TcxGridDBColumn
          DataBinding.FieldName = 'CODETD'
        end
        object cxGrid1DBTableView1CGCCFO: TcxGridDBColumn
          DataBinding.FieldName = 'CGCCFO'
        end
        object cxGrid1DBTableView1TELEFONE: TcxGridDBColumn
          DataBinding.FieldName = 'TELEFONE'
        end
        object cxGrid1DBTableView1CODRPR: TcxGridDBColumn
          DataBinding.FieldName = 'CODRPR'
        end
        object cxGrid1DBTableView1NOMEREPRESENTANTE: TcxGridDBColumn
          DataBinding.FieldName = 'NOMEREPRESENTANTE'
        end
        object cxGrid1DBTableView1ATIVO: TcxGridDBColumn
          DataBinding.FieldName = 'ATIVO'
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
end
