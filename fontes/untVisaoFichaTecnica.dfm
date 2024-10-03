inherited frmVisaoFichaTecnica: TfrmVisaoFichaTecnica
  Caption = 'CRM - Vis'#227'o da Ficha T'#233'cnica'
  ClientHeight = 620
  ClientWidth = 1134
  ExplicitWidth = 1150
  ExplicitHeight = 659
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 597
    Width = 1134
    ExplicitTop = 597
    ExplicitWidth = 1134
  end
  inherited pnlBotoes: TPanel
    Height = 597
    ExplicitHeight = 597
    inherited pnlMovimento: TPanel
      Top = 568
      ExplicitTop = 568
    end
    inherited Panel1: TPanel
      Top = 539
      ExplicitTop = 539
      inherited JvLabel1: TJvLabel
        Height = 27
      end
    end
    inherited PageControl1: TPageControl
      Height = 539
      ExplicitHeight = 539
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 511
        inherited Panel2: TPanel
          Height = 511
          ExplicitHeight = 511
        end
      end
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 1018
    Height = 597
    ExplicitWidth = 1018
    ExplicitHeight = 597
    inherited cxGrid1: TcxGrid
      Width = 1018
      Height = 385
      ExplicitWidth = 1018
      ExplicitHeight = 385
      inherited cxGrid1DBTableView1: TcxGridDBTableView
        DataController.DataSource = dmFichaTecnica.dsFicha
        object cxGrid1DBTableView1DESCRICAO: TcxGridDBColumn
          DataBinding.FieldName = 'DESCRICAO'
          Width = 522
        end
        object cxGrid1DBTableView1ACABAMENTO: TcxGridDBColumn
          DataBinding.FieldName = 'ACABAMENTO'
          Width = 75
        end
        object cxGrid1DBTableView1CHAPA: TcxGridDBColumn
          DataBinding.FieldName = 'CHAPA'
        end
        object cxGrid1DBTableView1DESENHO: TcxGridDBColumn
          DataBinding.FieldName = 'DESENHO'
          Width = 331
        end
        object cxGrid1DBTableView1DIMENSAO: TcxGridDBColumn
          DataBinding.FieldName = 'DIMENSAO'
          Width = 168
        end
        object cxGrid1DBTableView1ESTOQUE: TcxGridDBColumn
          DataBinding.FieldName = 'ESTOQUE'
          Width = 76
        end
        object cxGrid1DBTableView1UTILIZAITEMEXTRA: TcxGridDBColumn
          DataBinding.FieldName = 'UTILIZAITEMEXTRA'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = dmPrincipal.imgList
          Properties.Items = <
            item
              ImageIndex = 5
              Value = 1
            end
            item
              Value = 0
            end>
          Properties.ShowDescriptions = False
          Width = 75
        end
        object cxGrid1DBTableView1PERMITEMULTIPLO: TcxGridDBColumn
          DataBinding.FieldName = 'PERMITEMULTIPLO'
          PropertiesClassName = 'TcxImageComboBoxProperties'
          Properties.Images = dmPrincipal.imgList
          Properties.Items = <
            item
              Value = 0
            end
            item
              ImageIndex = 5
              Value = 1
            end>
          Properties.ShowDescriptions = False
          Width = 75
        end
      end
    end
    inherited Panel3: TPanel
      Width = 1018
      ExplicitWidth = 1018
      object CheckBox1: TCheckBox
        Left = 472
        Top = 7
        Width = 144
        Height = 17
        Caption = 'Mostrar Lotes Vinculados'
        TabOrder = 4
        OnClick = CheckBox1Click
      end
      object btIntegrar: TJvXPButton
        Left = 884
        Top = 3
        Width = 131
        Height = 26
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Cadastro de Lotes'
        TabOrder = 5
        Glyph.Data = {
          07544269746D617036040000424D360400000000000036000000280000001000
          0000100000000100200000000000000400000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00DCDCDD00AEAEAE00ACADAE00AAABAB00A9ABAB00AAAB
          AB00AAABAB00AAABAB00AAABAB00AAAAAB00A5A6A600C5C5C500FF00FF00FF00
          FF00FF00FF00FF00FF009C9C9B0097989B0095A5C900B3B3B700B8B6B400B7B6
          B400B7B6B400B7B6B400B7B6B400BAB9B800B1B0AF0089888800DADADA00FF00
          FF00FF00FF00FF00FF009F9F9D00BABCC100B6CDFF00F8F5F500FDF5F100FCF6
          F100FCF6F100FCF6F100FCF6F100FFF9F400FCF4F100A4A1A000D0CFD000FF00
          FF00FF00FF00FF00FF00A0A0A000C0C1C600B1C8FA00F1EFF300F8F4F000F8F3
          F000F8F3F000F8F3F000F8F3F000FAF5F200F6F1EF00A3A1A000D2D3D200FF00
          FF00FF00FF00FF00FF00A1A1A000B7B9BE00B0C6F900EFECEC00F5EEE900F3ED
          EA00F3EDEA00F3EDEA00F3EDEA00F6F0EC00F3ECE800A3A2A000D3D3D300FF00
          FF00FF00FF00FF00FF009F9F9F00C0C1C500B1C7FA00F1EEF200F7F2EF00F7F2
          F000F7F2F000F7F2F000F7F2F000F9F4F100F4F0ED00A2A0A000D2D2D200FF00
          FF00FF00FF00FF00FF00A2A2A100B3B5B900AFC5F800EEEAE900F3EBE600F1EA
          E700F1EAE700F1EAE700F1EAE700F5EDE900F1EAE500A5A2A200D2D2D200FF00
          FF00FF00FF00FF00FF00A0A09F00BBBDC100B0C7FB00EFEDF000F7F1EC00F5F0
          ED00F5F0ED00F5F0ED00F5F0ED00F9F4F100F4EEEC00A3A1A000D2D2D200FF00
          FF00FF00FF00FF00FF00A1A1A000BCBDC100B0C7F800EFEDED00F5EFEA00F4EF
          EB00F4EFEB00F4EFEB00F4EFEB00F6F1ED00F2EDE900A3A1A000D3D3D300FF00
          FF00FF00FF00FF00FF00A2A2A100CECBCD00B3C9FC00EFECED00F5EFEA00F4EE
          EB00F4EEEB00F4EEEB00F4EEEB00F7F1ED00F3EDE900A3A1A000D3D3D300FF00
          FF00FF00FF00FF00FF00A2A1A000CDCDD000B2CAFD00F1F1F500FAF7F300F9F6
          F300F9F6F300F9F6F300F9F6F300FAF7F500F7F3F000A09F9F00D2D2D200FF00
          FF00FF00FF00FF00FF00A6A5A500D5D7DB00B2CBFF00F7FBFF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF009E9E9E00D0D0D000FF00
          FF00FF00FF00FF00FF009B9B9A00ADAEB100A8BBE200CACDD200D1D0CF00D0D0
          D000D0D0D000D0D0D000D0D0D000D2D2D200C9C9C9008B8B8B00D7D7D700FF00
          FF00FF00FF00FF00FF00D9D9D8009E9E9E009B9B9C009B9B9B009B9A9A009A9A
          9A009A9A9A009A9A9A009A9A9A009A9A9A0095959500BCBCBC00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00}
        Anchors = [akTop, akRight]
        ParentShowHint = False
        ShowHint = True
        OnClick = btIntegrarClick
      end
    end
    object pnlItem: TPanel
      Left = 0
      Top = 416
      Width = 1018
      Height = 181
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      Visible = False
      object Panel4: TPanel
        Left = 0
        Top = 152
        Width = 1018
        Height = 29
        Align = alBottom
        ParentBackground = False
        ParentColor = True
        TabOrder = 0
        object JvLabel3: TJvLabel
          Left = 1
          Top = 1
          Width = 13
          Height = 27
          Align = alLeft
          Caption = 'GRID'
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -8
          Font.Name = 'Verdana'
          Font.Style = [fsBold, fsUnderline]
          ParentFont = False
          Transparent = True
          Angle = 90
          HotTrackFont.Charset = ANSI_CHARSET
          HotTrackFont.Color = clWindowText
          HotTrackFont.Height = -8
          HotTrackFont.Name = 'Verdana'
          HotTrackFont.Style = []
          ExplicitHeight = 24
        end
        object JvXPButton2: TJvXPButton
          Left = 42
          Top = 3
          Width = 20
          Hint = 'CRMi|Salvar configura'#231#227'o atual do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 0
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
            206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
            980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
            014649444154384FD5D3BD4AC3500086E1DE41EC62965E80603B7414A786166D
            9A16743093E0E4EC24E8A0A0223AB54108E2208837D082166909A1050B36C125
            1EF24312A283823790F13327A06049A8E8E4F066FACEC321703200FE54FC999B
            DFDF8C42188653A33BBA9F0420D494C40393D11DDDA702AAAAA6F623605AFFE0
            06D34A051616AFB1BED1C1D1F1084D49434BD2D16CE93839D5A21E209D699065
            3D1D585E5251A9DC41107A1045056B621F8D4617D5EA0D565695E8601F1C770B
            9E5793019E1FA2546AC3F7DFE1796F204F1E8861C236091CCBC4FD700C96DD43
            B178990E705C1BAEFB0A7676278E1804CFBE85C0A3C0080CB3857C5E4E066A11
            502E7760DB2F5F8063D91160C3B50D0C9401B2D96D140AE7C940BD3E8EFE4137
            BEFA2710042E7CC784491EA1F414303314B84804E2C7443B3CB84A2D97DB8D37
            74FF0DF87DC87C009109E1A4CC0C074A0000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
        end
        object JvXPButton3: TJvXPButton
          Left = 66
          Top = 3
          Width = 20
          Hint = 'CRMi|Carregar configura'#231#227'o salva do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 1
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
            BC49444154384F8D924F6F125114C59FAB622B60EA9F2E544C0CA94697FD1426
            EADE8549E51B688D2616D19A94EE6DC5B6EE9584046146D0A049F503405CF0C7
            BA01752434A550CB024D498EF74C87612C5239995F66DEBD774EDE3B79CA134A
            6B138FDFE2E4DC9BFFC239CE9F5D78A7BA28169F7F6A603957C7EA01B0CF39CE
            FBC20E83638FD2887FDE817F318F0B4F0BB814E9E7A230B9544072BD85E3B293
            33E14CCFC01B4AE1C3D75FB816FD86EB7103D3C92A029AA0F7B829EB1B892A72
            B58E69707A3EA3BABB50A3C114BA0AC4B23812D4E07DA0C31BD271D4826B4F50
            875B187F98C209471ECA35FBDAFC79A3FC05EAAE8648B68E67D94D2C0B2B3907
            5C9BB5BFF3B00DDA5B3531482256FC89734FF272E63CCEFF03D6D9676ECC4FB9
            EEEF19E0770B6A2681F7E5362EBFA8E0CACB0AAE46FB619DFDB54A5B8E99823A
            6CED8052B7E2D6D770627EBC48D6520C6EBF32DFA56211C5526920EC533CBE72
            DF897EF48AC998B81DBAA7990DC330F0DDF83110F629D340E417A6C88895C776
            B38146B33910F629E667DFA8537239EC3C3ABBF2087CEF47EAEC539CB70D78BB
            9C790C23CEDB063E8179B048671E6710EC738EF3CCC0293B8FE150FE3F21E4B4
            833D51EDD80000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
        end
        object JvXPButton4: TJvXPButton
          Left = 90
          Top = 3
          Width = 20
          Hint = 'CRMi|Carregar configura'#231#227'o padr'#227'o do grid|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 2
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18E7CFB5193000000
            206348524D00007A25000080830000F9FF000080E9000075300000EA6000003A
            980000176F925FC546000000097048597300000B0C00000B0C013F4022C80000
            023C49444154384F6D93E14B1A611CC7FD13FC13F6B61791BD880A842446311A
            380846395F88364BD791EC86A5E1A64E0A9CB06A5039186DAC318C8D2C74494C
            84231848DC21DBD81CB281C2608A182A080A7EF73CA79E5EF5851FC7DDF37C3E
            BFDF03F72800287A3334A457AAD5F3879393CE045D23EF20552275A3BD459E5E
            410B360B4EC717783CBF118F032BCBFFC0305FA944D3DE26CF25C19E6BF50C81
            404E12783DC0C2BC00B57A894EE16E6FEDA623A0B0DD1EC5EE6E5E126C6EFE05
            CB66313B13C5F0B0098383D374128194528468DAE7DC73B962D8DFBF900996ED
            3F61349C6264C444402DB45A23FAFBA7A8E40F299524D0E9FC08876B5704566B
            02A3A32D98E7BFA1D96CC2EBDD405FDF4D2AA147D2888281016D8961DEC904AE
            D5EF049E93C18D4603E57299343B814A758BACE9200A9EFAD630363683890916
            7EFF0FACAFFFC2F8387B05AE542AC8E7F3C866B3482438C2DC162441A9740187
            E39968D56816C5313B702E57C0CB5731385CAFC19DF148A7D348A552B8A7D777
            27E8241C3E85CFB7459E31A93385A7EEB8C53A8E70229C4C26AF17F486C2D56A
            153BC1A824F870F85984398E930B789E6F51EDD0EE142E140A78B17D2409DE87
            3E89709CFC659280E689DB83F3F3AE84762F168BE4FC396C6C7D94046FDE1EE1
            2416433018940B68A8E438121105F57A5D8433990C02CF0FA09D7E8CBBB32B60
            1F3971DF6C168CA63983C16854CA043454120A1DA056AB411004327208F4DB22
            C30816EB03DB82C522BF9597053414E894ED216B5BB2D9AEBFCA0A85E23FF3A9
            43CDCF71BE430000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
        end
        object JvXPButton5: TJvXPButton
          Left = 18
          Top = 3
          Width = 20
          Hint = 'CRMi|Configurar Colunas|0'
          CustomHint = dmPrincipal.BalloonHint1
          TabOrder = 3
          Glyph.Data = {
            0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
            0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
            E449444154384FCD923F0AC23018C5BF511DD4C13F17E80D1CD4833955947A0B
            059D9D455B570F20B8B551BC408D4A05E7CFEFA5DAB12D997CF04802EF1792BC
            5073EA6FBAB33DB7BD805B9E2F63BED34CC060C0524726ABD393E7476DBC28F0
            2F07062C4EC0FEF5CDFDE58507E261819141160C58AA8D776C2BB05475D30DCE
            51C82A8A5829956FC9200B81CD4EF0D2374EB4E6E45E60C9200B9913E01EB632
            6F803A6C6B84090BDB1AC1FE418D15776B162A0C39928ACA1859086CF60F1E71
            CCBAA49185CC3FA84FEC6B044B8DD1FA804955EE831DCD98E76F060C581239E2
            9E9DC9F900D899FECFC51A3EA30000000049454E44AE426082}
          Layout = blGlyphTop
          ParentShowHint = False
          ShowHint = True
        end
        object Panel5: TPanel
          Left = 452
          Top = 1
          Width = 565
          Height = 27
          Align = alRight
          Alignment = taRightJustify
          BevelOuter = bvNone
          TabOrder = 4
          object Panel6: TPanel
            Left = 440
            Top = 0
            Width = 125
            Height = 27
            Align = alRight
            Alignment = taRightJustify
            BevelOuter = bvNone
            TabOrder = 0
          end
        end
      end
      object cxGrid2: TcxGrid
        Left = 0
        Top = 0
        Width = 1018
        Height = 152
        Align = alClient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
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
          object cxGridDBTableView1Column1: TcxGridDBColumn
            AlternateCaption = 'nom'
            DataBinding.FieldName = 'NOME'
          end
          object cxGridDBTableView1Column2: TcxGridDBColumn
            DataBinding.FieldName = 'DESCRICAO'
            Width = 713
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
end
