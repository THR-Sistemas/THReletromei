inherited frmCadFichaTecnica: TfrmCadFichaTecnica
  Caption = 'CRM - Cadastro de Ficha T'#233'cnica'
  ClientHeight = 686
  ClientWidth = 1119
  ExplicitWidth = 1125
  ExplicitHeight = 715
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 667
    Width = 1119
    ExplicitTop = 667
    ExplicitWidth = 1119
  end
  inherited pnlBotoes: TPanel
    Height = 667
    ExplicitHeight = 667
    inherited PageControl1: TPageControl
      Height = 638
      ExplicitHeight = 638
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 610
        inherited Panel1: TPanel
          Height = 610
          ExplicitHeight = 610
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 610
        inherited Panel2: TPanel
          Height = 610
          ExplicitHeight = 610
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 638
      ExplicitTop = 638
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1003
    Height = 667
    ExplicitWidth = 1003
    ExplicitHeight = 667
    object Panel3: TPanel
      Left = 0
      Top = 0
      Width = 1003
      Height = 381
      Align = alClient
      Color = clWindow
      ParentBackground = False
      TabOrder = 0
      object Label3: TLabel
        Left = 24
        Top = 23
        Width = 46
        Height = 13
        Caption = 'Descri'#231#227'o'
      end
      object Label4: TLabel
        Left = 144
        Top = 81
        Width = 42
        Height = 13
        Caption = 'Desenho'
      end
      object Label5: TLabel
        Left = 24
        Top = 81
        Width = 31
        Height = 13
        Caption = 'Chapa'
      end
      object Label6: TLabel
        Left = 24
        Top = 137
        Width = 60
        Height = 13
        Caption = 'Acabamento'
      end
      object Label7: TLabel
        Left = 112
        Top = 137
        Width = 46
        Height = 13
        Caption = 'Dimens'#227'o'
      end
      object Label12: TLabel
        Left = 319
        Top = 137
        Width = 38
        Height = 13
        Caption = 'Material'
      end
      object Label13: TLabel
        Left = 463
        Top = 137
        Width = 43
        Height = 13
        Caption = 'Processo'
      end
      object dbDescricao: TDBEdit
        Left = 24
        Top = 42
        Width = 585
        Height = 21
        Color = clInfoBk
        DataField = 'DESCRICAO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 0
      end
      object dbChapa: TDBEdit
        Left = 24
        Top = 97
        Width = 97
        Height = 21
        Color = clInfoBk
        DataField = 'CHAPA'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 1
      end
      object dbDesenho: TDBEdit
        Left = 144
        Top = 97
        Width = 465
        Height = 21
        Color = clInfoBk
        DataField = 'DESENHO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 2
      end
      object dbAcabamento: TDBEdit
        Left = 24
        Top = 153
        Width = 73
        Height = 21
        Color = clInfoBk
        DataField = 'ACABAMENTO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 3
      end
      object dbDimensao: TDBEdit
        Left = 112
        Top = 153
        Width = 201
        Height = 21
        Color = clInfoBk
        DataField = 'DIMENSAO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 4
      end
      object DBCheckBox1: TDBCheckBox
        Left = 24
        Top = 201
        Width = 162
        Height = 17
        Caption = 'Permite multiplicar quantidade'
        DataField = 'PERMITEMULTIPLO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 5
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBCheckBox2: TDBCheckBox
        Left = 207
        Top = 201
        Width = 162
        Height = 17
        Caption = 'Utilizar item como exclusivo'
        DataField = 'UTILIZAITEMEXTRA'
        DataSource = dmFichaTecnica.dsFicha
        Enabled = False
        TabOrder = 6
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object GroupBox1: TGroupBox
        Left = 24
        Top = 240
        Width = 585
        Height = 118
        Caption = 'Dados de Estoque'
        TabOrder = 7
        object Label8: TLabel
          Left = 16
          Top = 65
          Width = 74
          Height = 13
          Caption = 'Estoque M'#237'nimo'
        end
        object Label9: TLabel
          Left = 136
          Top = 65
          Width = 67
          Height = 13
          Caption = 'Estoque Atual'
        end
        object Label10: TLabel
          Left = 256
          Top = 65
          Width = 78
          Height = 13
          Caption = 'Ponto de Pedido'
        end
        object db_estqmin: TDBEdit
          Left = 16
          Top = 82
          Width = 105
          Height = 21
          DataField = 'ESTOQUEMINIMO'
          DataSource = dmFichaTecnica.dsFicha
          Enabled = False
          TabOrder = 0
        end
        object db_estqatual: TDBEdit
          Left = 136
          Top = 82
          Width = 105
          Height = 21
          DataField = 'ESTOQUE'
          DataSource = dmFichaTecnica.dsFicha
          Enabled = False
          TabOrder = 1
        end
        object cbestqRotativo: TcxDBCheckBox
          Left = 16
          Top = 27
          Caption = 'Utiliza Estoque Rotativo'
          DataBinding.DataField = 'ESTOQUEROTATIVO'
          DataBinding.DataSource = dmFichaTecnica.dsFicha
          ParentBackground = False
          Properties.DisplayChecked = 'Sim'
          Properties.DisplayUnchecked = 'N'#227'o'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 2
          OnClick = cbEstqRotativoClick
        end
        object cbestqmanual: TcxDBCheckBox
          Left = 161
          Top = 27
          Caption = 'Utiliza Estoque Manual'
          DataBinding.DataField = 'ESTOQUEMANUAL'
          DataBinding.DataSource = dmFichaTecnica.dsFicha
          ParentBackground = False
          Properties.DisplayChecked = 'Sim'
          Properties.DisplayUnchecked = 'N'#227'o'
          Properties.NullStyle = nssUnchecked
          Properties.ValueChecked = 'S'
          Properties.ValueUnchecked = 'N'
          TabOrder = 3
          OnClick = cbestqmanualClick
        end
        object db_pontopedido: TDBEdit
          Left = 256
          Top = 82
          Width = 105
          Height = 21
          DataField = 'PONTOPEDIDO'
          DataSource = dmFichaTecnica.dsFicha
          Enabled = False
          TabOrder = 4
        end
      end
      object DBCheckBox3: TDBCheckBox
        Left = 383
        Top = 201
        Width = 74
        Height = 17
        Caption = 'Item comum'
        DataField = 'ITEMCOMUM'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 8
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBCheckBox4: TDBCheckBox
        Left = 503
        Top = 201
        Width = 98
        Height = 17
        Caption = 'Inje'#231#227'o Borracha'
        DataField = 'INJECAOBORRACHA'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 9
        ValueChecked = '1'
        ValueUnchecked = '0'
      end
      object DBEdit2: TDBEdit
        Left = 463
        Top = 153
        Width = 146
        Height = 21
        DataField = 'PROCESSO'
        DataSource = dmFichaTecnica.dsFicha
        TabOrder = 10
      end
    end
    object pgMOV: TPageControl
      Left = 0
      Top = 381
      Width = 1003
      Height = 286
      ActivePage = tsProdutos
      Align = alBottom
      TabOrder = 1
      TabStop = False
      object tsProdutos: TTabSheet
        Caption = 'Lotes Vinculados'
        object pSpBotoes: TPanel
          Left = 0
          Top = 0
          Width = 995
          Height = 57
          Align = alTop
          TabOrder = 0
          object Label11: TLabel
            Left = 14
            Top = 3
            Width = 21
            Height = 13
            Caption = 'Lote'
          end
          object dbLote: TJvDBLookupCombo
            Left = 14
            Top = 22
            Width = 247
            Height = 21
            Color = clInfoBk
            LookupField = 'IDCRMFICHATECNICALOTE'
            LookupDisplay = 'NOME;DESCRICAO'
            LookupSource = dmFichaTecnicaLote.dtsFichaTecnicaLote2
            TabOrder = 0
          end
          object btInserirItem: TJvXPButton
            Left = 267
            Top = 17
            Width = 28
            Height = 28
            Hint = 'CRMi|Inserir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btInserirItemClick
          end
          object btExcluirItem: TJvXPButton
            Left = 301
            Top = 17
            Width = 28
            Height = 28
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btExcluirItemClick
          end
        end
        object cxGrid1: TcxGrid
          Left = 0
          Top = 57
          Width = 995
          Height = 201
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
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
            DataController.DataSource = dmFichaTecnica.dtsFichaTecnicaLote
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
            OptionsSelection.MultiSelect = True
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGrid1DBTableView1Column1: TcxGridDBColumn
              DataBinding.FieldName = 'NOME'
            end
            object cxGrid1DBTableView1Column2: TcxGridDBColumn
              DataBinding.FieldName = 'DESCRICAO'
              Width = 687
            end
          end
          object cxGrid1Level1: TcxGridLevel
            GridView = cxGrid1DBTableView1
          end
        end
      end
      object tabFicha: TTabSheet
        Caption = 'Ficha T'#233'cnica'
        ImageIndex = 2
        TabVisible = False
        object Panel7: TPanel
          Left = 0
          Top = 0
          Width = 995
          Height = 45
          Align = alTop
          TabOrder = 0
          object JvXPButton3: TJvXPButton
            Left = 39
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Editar Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 0
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF4000000206348524D00007A25000080830000F9
              FF000080E9000075300000EA6000003A980000176F925FC54600000009704859
              7300000B0C00000B0C013F4022C8000001A0494441545847C5D2B16A5A511CC7
              F194746F87DEBAA8E8031807A7BC426E8B8383431C2C38483088AFD03181AC3E
              400D66CBAB94DBFB14DAA943B859FCE77BC2B920F2D35C359C0A1FBC7EE5F03B
              822766F65FC918928C21C918928C21C918928CC79A4C269FF0417DB749C66330
              1C21C1B4C825643CD4783CFE82DF306F8A9D9790F150A3D1E8122BD89A29B65E
              42C67D0D87C30863FF7C8D156CCD8FCD3339198B1A0C069F112181E1C6F72BAC
              7C9BE174F36C4EC6A2FAFD7E84047F7107C3EB2578BFC22F6C1D77642CA2D7EB
              4548B044136D9877ABCE2832BEA5DBED4648B0441317C860DE0376FEF29C8CBB
              743A9D087FB0441331329837C747755691719B76BBFD15299668224606F3E628
              3CEEC8A8C4715C428A05CEE05E19CC9B63AF7147C64DAD56AB84140B34102383
              7973EC3DEEC8B8AE5EAF9790628106BE218379F728F4875364CCD56AB553A478
              4203DFF10CF3EE71F0B82363AE5AAD9EC3F0841B3CFBCFCE0C478D3B32E62A95
              CA4F9830C3D1E38E8C3946D405DE6DDC91715DB95CFEE73D6280771B77640C49
              C690640C49C690640C49C690640CC74E5E00167D0673DB624922000000004945
              4E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
          object JvXPButton4: TJvXPButton
            Left = 70
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Excluir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 1
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              D949444154384FADD3CB0AC2301085E122DE51C1D7D7A5B815EF82B7857801D1
              67D2FF40A74CD314453CF02D4C93493AA6C9BF52C5182BB434509236D618A2A2
              01CB08AFD416B1225A7C80CD1B20CB1EF64034510B2CE16259228B76DCC14FB8
              A0872ECEE99899A18E5C3A38C14FBCE31A8C69A3D23EC54EE2CD51D8398C4EF2
              40B858AFE4FB521A1578222C70C3C7027DC4161B35534D8D26D644FDFEAA89FA
              BB74443F71821AD43435CF3F2B9CE4083F41D7B5014BEC222D90C55FE50D9A08
              A3227EA3DC55D6C7A42253C4165B54441B6871EE63FA3149F206063963A70004
              1AB30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
          object JvXPButton5: TJvXPButton
            Left = 8
            Top = 9
            Width = 28
            Height = 28
            Hint = 'CRMi|Inserir Item'
            CustomHint = dmPrincipal.BalloonHint1
            TabOrder = 2
            AutoGray = False
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              5449444154384F63C003BE01F17F28F60109900A609A41381424402A18490620
              8736A9181C3BD82488C5609761932016830D700462172C18596113540C1D0B03
              314E806CC0208F465C60E00D408E1D1CA1CDC00000BC0C598CE4C3FD39000000
              0049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
          end
        end
        object cxGrid5: TcxGrid
          Left = 0
          Top = 45
          Width = 995
          Height = 213
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          object cxGridDBTableView4: TcxGridDBTableView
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
            DataController.DataSource = dmPedido.dsItemFicha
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
            OptionsSelection.MultiSelect = True
            OptionsView.NoDataToDisplayInfoText = '<Sem dados para exibi'#231#227'o>'
            OptionsView.Indicator = True
            object cxGridDBTableView4FICHA: TcxGridDBColumn
              DataBinding.FieldName = 'FICHA'
              Width = 483
            end
            object cxGridDBTableView4QTDE: TcxGridDBColumn
              DataBinding.FieldName = 'QTDE'
            end
            object cxGridDBTableView4DESENHO: TcxGridDBColumn
              DataBinding.FieldName = 'DESENHO'
              Width = 257
            end
            object cxGridDBTableView4CHAPA: TcxGridDBColumn
              DataBinding.FieldName = 'CHAPA'
              Width = 130
            end
            object cxGridDBTableView4IDITEM: TcxGridDBColumn
              DataBinding.FieldName = 'IDITEM'
              Visible = False
            end
          end
          object cxGridLevel4: TcxGridLevel
            GridView = cxGridDBTableView4
          end
        end
      end
    end
  end
  object DBEdit1: TDBEdit
    Left = 435
    Top = 153
    Width = 138
    Height = 21
    DataField = 'MATERIAL'
    DataSource = dmFichaTecnica.dsFicha
    TabOrder = 3
  end
end
