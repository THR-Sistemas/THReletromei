inherited frmCadRepoEstoqueFicha: TfrmCadRepoEstoqueFicha
  ActiveControl = PageControl1
  Caption = 'CRM - Reposi'#231#227'o de Estoque de Ficha T'#233'cnica'
  ClientHeight = 590
  ClientWidth = 1027
  ExplicitWidth = 1033
  ExplicitHeight = 619
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 571
    Width = 1027
    ExplicitTop = 571
    ExplicitWidth = 1027
  end
  inherited pnlBotoes: TPanel
    Height = 571
    ExplicitHeight = 571
    inherited PageControl1: TPageControl
      Height = 542
      ActivePage = tbs2
      ExplicitHeight = 542
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 514
        inherited Panel1: TPanel
          Height = 514
          ExplicitHeight = 514
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 514
        inherited Panel2: TPanel
          Height = 514
          ExplicitHeight = 514
          inherited btnConfirmar: TJvXPButton
            Top = 16
            ExplicitTop = 16
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 542
      ExplicitTop = 542
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 911
    Height = 571
    ExplicitWidth = 911
    ExplicitHeight = 571
    object PageControl2: TPageControl
      Left = 0
      Top = 0
      Width = 911
      Height = 217
      ActivePage = TabSheet1
      Align = alTop
      TabOrder = 0
      object TabSheet1: TTabSheet
        Caption = 'Identifica'#231#227'o'
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Label3: TLabel
          Left = 19
          Top = 19
          Width = 70
          Height = 13
          Caption = '&1. Identificador'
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
        object Label4: TLabel
          Left = 138
          Top = 19
          Width = 92
          Height = 13
          Caption = '&2. Data de Emiss'#227'o'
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
        object Label10: TLabel
          Left = 279
          Top = 16
          Width = 42
          Height = 13
          Caption = '&3. Status'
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
        object dbIdentificador: TDBEdit
          Left = 19
          Top = 35
          Width = 97
          Height = 21
          Hint = 'Identificador'
          TabStop = False
          Color = clBtnFace
          DataField = 'IDMOV'
          DataSource = dmPedido.dtsPedido
          ReadOnly = True
          TabOrder = 0
        end
        object dbDataEmissao: TJvDBDateEdit
          Left = 138
          Top = 35
          Width = 121
          Height = 21
          DataField = 'DATAEMISSAO'
          DataSource = dmPedido.dtsPedido
          Color = clInfoBk
          ShowNullDate = False
          TabOrder = 1
        end
        object GroupBox1: TGroupBox
          Left = 16
          Top = 84
          Width = 625
          Height = 54
          TabOrder = 2
          object Label23: TLabel
            Left = 16
            Top = 11
            Width = 91
            Height = 13
            Caption = 'Usu'#225'rio Cria'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText1: TDBText
            Left = 17
            Top = 29
            Width = 164
            Height = 17
            DataField = 'USUARIOCRIACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label26: TLabel
            Left = 168
            Top = 11
            Width = 75
            Height = 13
            Caption = 'Data Cria'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText2: TDBText
            Left = 169
            Top = 29
            Width = 164
            Height = 17
            DataField = 'DATACRIACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label27: TLabel
            Left = 320
            Top = 11
            Width = 102
            Height = 13
            Caption = 'Usu'#225'rio Altera'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText3: TDBText
            Left = 320
            Top = 30
            Width = 164
            Height = 17
            DataField = 'USUARIOALTERACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label28: TLabel
            Left = 480
            Top = 11
            Width = 86
            Height = 13
            Caption = 'Data Altera'#231#227'o'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBText4: TDBText
            Left = 481
            Top = 30
            Width = 164
            Height = 17
            DataField = 'DATAALTERACAO'
            DataSource = dmPedido.dtsPedido
            Enabled = False
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
        end
        object cbstatuseng: TJvDBComboBox
          Left = 279
          Top = 35
          Width = 143
          Height = 21
          Color = clInfoBk
          DataField = 'STATUSENG'
          DataSource = dmPedido.dtsPedido
          Items.Strings = (
            'Aguardando'
            'Conclu'#237'do')
          TabOrder = 3
          UpdateFieldImmediatelly = True
          Values.Strings = (
            'Aguardando'
            'Conclu'#237'do')
          ListSettings.OutfilteredValueFont.Charset = DEFAULT_CHARSET
          ListSettings.OutfilteredValueFont.Color = clRed
          ListSettings.OutfilteredValueFont.Height = -11
          ListSettings.OutfilteredValueFont.Name = 'MS Sans Serif'
          ListSettings.OutfilteredValueFont.Style = []
          OnChange = cbstatusengChange
        end
      end
      object TabHoraMaquina: TTabSheet
        Caption = 'Hora M'#225'quina'
        ImageIndex = 1
        OnShow = TabHoraMaquinaShow
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object cxGrid7: TcxGrid
          Left = 0
          Top = 59
          Width = 903
          Height = 130
          Align = alClient
          TabOrder = 0
          object cxGrid7DBTableView1: TcxGridDBTableView
            Navigator.Buttons.CustomButtons = <>
            DataController.DataSource = dmPedido.dsMaquinas
            DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoImmediatePost]
            DataController.Summary.DefaultGroupSummaryItems = <>
            DataController.Summary.FooterSummaryItems = <>
            DataController.Summary.SummaryGroups = <>
            OptionsView.GroupByBox = False
            object cxGrid7DBTableView1MAQUINA: TcxGridDBColumn
              DataBinding.FieldName = 'MAQUINA'
              Options.Editing = False
            end
            object cxGrid7DBTableView1HORA: TcxGridDBColumn
              DataBinding.FieldName = 'HORA'
              Options.Editing = False
              Width = 92
            end
            object cxGrid7DBTableView1STATUS: TcxGridDBColumn
              DataBinding.FieldName = 'STATUS'
              PropertiesClassName = 'TcxComboBoxProperties'
              Properties.Items.Strings = (
                'Corte'
                'Dobra')
              Width = 71
            end
          end
          object cxGrid7Level1: TcxGridLevel
            GridView = cxGrid7DBTableView1
          end
        end
        object pnlEditaMaquina: TPanel
          Left = 0
          Top = 27
          Width = 903
          Height = 32
          Align = alTop
          TabOrder = 1
          Visible = False
          object Label58: TLabel
            Left = 7
            Top = 8
            Width = 44
            Height = 13
            Caption = 'M'#225'quina:'
          end
          object lblhora: TLabel
            Left = 230
            Top = 8
            Width = 27
            Height = 13
            Caption = 'Hora:'
          end
          object db_maquina: TDBComboBox
            Left = 56
            Top = 5
            Width = 145
            Height = 21
            Color = clInfoBk
            DataField = 'MAQUINA'
            DataSource = dmPedido.dsMaquinas
            Items.Strings = (
              'T200'
              'T3000'
              'Laser')
            TabOrder = 0
          end
          object db_HoraMaquina: TcxDBTimeEdit
            Left = 263
            Top = 5
            DataBinding.DataField = 'HORA'
            DataBinding.DataSource = dmPedido.dsMaquinas
            Properties.TimeFormat = tfHourMin
            Style.Color = clInfoBk
            TabOrder = 1
            Width = 103
          end
          object btSalvaMaquina: TJvXPButton
            Left = 379
            Top = 3
            Width = 72
            Height = 24
            Hint = 'CRMi|Salvar Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Salvar'
            TabOrder = 2
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
              1974455874536F6674776172650041646F626520496D616765526561647971C9
              653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
              523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
              14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
              9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
              F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
              2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
              6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
              D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
              2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
              2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
              C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
              1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
              69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
              B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
              2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
              9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
              EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
              B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
              9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
              68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
              748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
              F64310C30000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btSalvaMaquinaClick
          end
          object btCancelaMaquina: TJvXPButton
            Left = 457
            Top = 3
            Width = 74
            Height = 24
            Hint = 'CRMi|Cancelar Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Cancelar'
            TabOrder = 3
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000002
              9849444154384F6D535B4B1B6110CD937774BD26D9241B34C11BA85150A3C10B
              225E10343F40744151F441577CF1C187FE937D6D359A68D55A9A74D5C4D894B6
              D2586F20D6B6D0A79685FE81D399755B48DA0303DF86393367CE4C2CD9D8B15A
              050A85221CB1D93433F8AD846D36C14CFB3F9878585FAFA7676771B5BA8A6B0E
              45C1A7C5459CCB325E3434E861BB5D31D3334164F5747818B76B6B484D4C2039
              3888E39E1E1C050248F4F6E294DEE9E96968F4BD6DB7AB26ED11DC99C917D4E9
              8C885A6727762449DD75BB95E7D5D54A84DE874D4D88D3EF89AE2E44DC6E6C8B
              E2A312220B2CFB92A43239D9DF8F84DF8FA824C946820922F85E0502FA5B6A14
              ADAB434814F52D5114B880FC617212A9F171BC6E6B33C8DC254EEF98D3995164
              CBE1F0A5A6A6906A6F47C4E5027DCBC6ECE98505636696CD9D4F5A5A70E4F120
              5A5E8E6841414691838E0EF56330883D4140C8E1502DBCA6AB95159C90746D68
              E88991949323BFCCCB43B4B0105A7131E2A5A57F8B84BD5EE5767919B1B23284
              9C4ECD2870B9B46418A78D8C18051844964D32DE5456E29DDD6E14E102F7EBEB
              4858ADD8340BA8BCE37D4ACC5E0F7766F27B51449A9CBFF678E43DBF5F7D989F
              C72979B0E9721923C8C9D151EC1715215251C1EBF1997C03DC99C9375E2FEE1B
              1B7147DBFA323080982461C3E592B98070505BAB9FF87CD8CBCFC7AEC773CE6E
              9B7C03DC99C9DF5B5BF1736C0CDF9A9BB12549FA86243D9E369FA7D6DD8D4332
              46ABA9419C92D86D322948730659F60DC9FE4146FFA24B8C919A67929479D23C
              7FA8AA0ABBB9B9382683D2B4AA0B3ADDABB9397C9E99C1435F1FBED23532F9A9
              DB9D79CA7FC0E7B969B5EAA192121C5068A42869B3E18C0C3BA299B749F63F9D
              B3C1E7491E28742461DE33AF8ADC0E93610A45D6DFD962F90D33B767CF090609
              A40000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btCancelaMaquinaClick
          end
        end
        object pnlIncluiMaquina: TPanel
          Left = 0
          Top = 0
          Width = 903
          Height = 27
          Align = alTop
          TabOrder = 2
          object btnovamaquina: TJvXPButton
            Left = 1
            Top = 2
            Width = 60
            Height = 20
            Hint = 'CRMi|Novo Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Novo'
            TabOrder = 0
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
              0970485973000001BA000001BA01E8AB01060000001974455874536F66747761
              7265007777772E696E6B73636170652E6F72679BEE3C1A000001D44944415438
              4F85933D4B235114860FCA22A65A2C8514C12A96EB26A08DFF43DB45FD038258
              88928DD8592C538928082282B8A82C16828221DB0453D9B96C580B9DC9C7E4FB
              7BE6F59CEBCC3889AE1E78192E779EE7DC738721AECF9CA90FB3481BE183F0C3
              ECF56C6BFC70FC1FEDD00200DEE24DC330F0A8EB30B259E4F279E40B05144C13
              66B18862A984CDF426A297512CDD2E31032CF3337215B1689BE695E0517F5F10
              DA0F21F82B88E9B3B012CC5C84317111046DD19D12647339480476C11283E572
              19954A05C3DAB002FB8B7E505D09A463DE81A5A302AB55D46A35D4EB7584CE42
              18DC257CE5487DFB49F8724CA003E704027A3077AC322C60A3D140B3D984F647
              C3C0D10046F79E0551160C1E91452734A704027AB0D355C056AB8576BBADA2FD
              D530961843E038003AA57B3AA73976094F53726489DB596017EC743A2ADD6ED7
              8B30027B029957E287FB41CBB2BCBC124867B93099D9DFD90FDAB6EDE5B5C099
              DB9DD90FBB90AC65CF348B3633911E41CDB9F1FFC1994C06C9641237E934BEAF
              6FFC66E6538FA07F76BF40D6894442AD57E3F15B7E3FE0C22F02E77BBF2590FB
              49A5525889C5041EF1C3AE609205B6CC2FB05F20A5EB86BDB2B626C7EEE9EC46
              6A48249CB77F63BE308E37736F404F182DDD4CE12F8C260000000049454E44AE
              426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btnovamaquinaClick
          end
          object btexcluirmaquina: TJvXPButton
            Left = 67
            Top = 2
            Width = 62
            Height = 20
            Hint = 'CRMi|Excluir Item|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Excluir'
            TabOrder = 1
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
              000000110806000000D4AF2CC40000000467414D410000B18E7CFB5193000000
              206348524D0000870F00008C0F0000FD520000814000007D790000E98B00003C
              E5000019CC733C857700000A396943435050686F746F73686F70204943432070
              726F66696C65000048C79D96775454D71687CFBD777AA1CD30025286DEBBC000
              D27B935E456198196028030E3334B121A2021145449A224850C480D150245644
              B1101454B007240828311845542C6F46D68BAEACBCF7F2F2FBE3AC6FEDB3F7B9
              FBECBDCF5A170092A72F9797064B0190CA13F0833C9CE911915174EC0080011E
              608029004C5646BA5FB07B0810C9CBCD859E2172025F0401F07A58BC0270D3D0
              33804E07FF9FA459E97C81E89800119BB339192C11178838254B902EB6CF8A98
              1A972C66182566BE284111CB893961910D3EFB2CB2A398D9A93CB688C539A7B3
              53D962EE15F1B64C2147C488AF880B33B99C2C11DF12B1468A30952BE237E2D8
              540E33030014496C1770588922361131891F12E422E2E500E048095F71DC572C
              E0640BC49772494BCFE173131205741D962EDDD4DA9A41F7E464A5700402C300
              262B99C967D35DD252D399BC1C0016EFFC5932E2DAD24545B634B5B6B4343433
              32FDAA50FF75F36F4ADCDB457A19F8B96710ADFF8BEDAFFCD21A0060CC896AB3
              F38B2DAE0A80CE2D00C8DDFB62D3380080A4A86F1DD7BFBA0F4D3C2F890241BA
              8DB1715656961197C3321217F40FFD4F87BFA1AFBE67243EEE8FF2D05D39F14C
              618A802EAE1B2B2D254DC8A767A433591CBAE19F87F81F07FE751E06419C780E
              9FC313458489A68CCB4B10B59BC7E60AB8693C3A97F79F9AF80FC3FEA4C5B916
              89D2F81150638C80D4752A407EED07280A1120D1FBC55DFFA36FBEF830207E79
              E12A938B73FFEF37FD67C1A5E225839BF039CE252884CE12F23317F7C4CF12A0
              010148022A9007CA401DE800436006AC802D70046EC01BF88310100956031648
              04A9800FB2401ED8040A4131D809F6806A50071A41336805C741273805CE834B
              E01AB8016E83FB60144C80676016BC060B10046121324481E421154813D287CC
              2006640FB941BE50101409C54209100F124279D066A8182A83AAA17AA819FA1E
              3A099D87AE4083D05D680C9A867E87DEC1084C82A9B012AC051BC30CD809F681
              43E0557002BC06CE850BE01D7025DC001F853BE0F3F035F8363C0A3F83E71080
              10111AA28A18220CC405F147A29078848FAC478A900AA4016945BA913EE42632
              8ACC206F51181405454719A26C519EA850140BB506B51E5582AA461D4675A07A
              51375163A859D4473419AD88D647DBA0BDD011E8047416BA105D816E42B7A32F
              A26FA327D0AF31180C0DA38DB1C2786222314998B59812CC3E4C1BE61C661033
              8E99C362B1F2587DAC1DD61FCBC40AB085D82AEC51EC59EC107602FB0647C4A9
              E0CC70EEB8281C0F978FABC01DC19DC10DE126710B7829BC26DE06EF8F67E373
              F0A5F8467C37FE3A7E02BF4090266813EC08218424C2264225A1957091F080F0
              924824AA11AD8981442E7123B192788C789938467C4B9221E9915C48D1242169
              07E910E91CE92EE925994CD6223B92A3C802F20E7233F902F911F98D0445C248
              C24B822DB141A246A2436248E2B9245E5253D24972B564AE6485E409C9EB9233
              5278292D291729A6D47AA91AA99352235273D2146953697FE954E912E923D257
              A4A764B0325A326E326C99029983321764C62908459DE242615136531A291729
              13540C559BEA454DA21653BFA30E506765656497C986C966CBD6C89E961DA521
              342D9A172D85564A3B4E1BA6BD5BA2B4C4690967C9F625AD4B8696CCCB2D9573
              94E3C815C9B5C9DD967B274F9777934F96DF25DF29FF5001A5A0A710A890A5B0
              5FE1A2C2CC52EA52DBA5ACA5454B8F2FBDA7082BEA290629AE553CA8D8AF38A7
              A4ACE4A194AE54A57441694699A6ECA89CA45CAE7C46795A85A262AFC2552957
              39ABF2942E4B77A2A7D02BE9BDF4595545554F55A16ABDEA80EA829AB65AA85A
              BE5A9BDA4375823A433D5EBD5CBD477D564345C34F234FA345E39E265E93A199
              A8B957B34F735E4B5B2B5C6BAB56A7D694B69CB69776AE768BF6031DB28E83CE
              1A9D069D5BBA185D866EB2EE3EDD1B7AB09E855EA25E8DDE757D58DF529FABBF
              4F7FD0006D606DC0336830183124193A19661AB6188E19D18C7C8DF28D3A8D9E
              1B6B184719EF32EE33FE6862619262D26872DF54C6D4DB34DFB4DBF477333D33
              96598DD92D73B2B9BBF906F32EF317CBF4977196ED5F76C78262E167B1D5A2C7
              E283A59525DFB2D572DA4AC32AD6AAD66A84416504304A1897ADD1D6CED61BAC
              4F59BFB5B1B411D81CB7F9CDD6D036D9F688EDD472EDE59CE58DCBC7EDD4EC98
              76F576A3F674FB58FB03F6A30EAA0E4C870687C78EEA8E6CC726C749275DA724
              A7A34ECF9D4D9CF9CEEDCEF32E362EEB5CCEB922AE1EAE45AE036E326EA16ED5
              6E8FDCD5DC13DC5BDC673D2C3CD67A9CF3447BFA78EEF21CF152F26279357BCD
              7A5B79AFF3EEF521F904FB54FB3CF6D5F3E5FB76FBC17EDE7EBBFD1EACD05CC1
              5BD1E90FFCBDFC77FB3F0CD00E5813F06320263020B026F0499069505E505F30
              253826F848F0EB10E790D290FBA13AA1C2D09E30C9B0E8B0E6B0F970D7F0B2F0
              D108E3887511D7221522B9915D51D8A8B0A8A6A8B9956E2BF7AC9C88B6882E8C
              1E5EA5BD2A7BD595D50AAB53569F8E918C61C69C8845C786C71E897DCFF46736
              30E7E2BCE26AE366592EACBDAC676C4776397B9A63C729E34CC6DBC597C54F25
              D825EC4E984E7448AC489CE1BA70ABB92F923C93EA92E693FD930F257F4A094F
              694BC5A5C6A69EE4C9F09279BD69CA69D96983E9FAE985E9A36B6CD6EC5933CB
              F7E137654019AB32BA0454D1CF54BF5047B8453896699F5993F9262B2CEB44B6
              74362FBB3F472F677BCE64AE7BEEB76B516B596B7BF254F336E58DAD735A57BF
              1E5A1FB7BE6783FA86820D131B3D361EDE44D894BCE9A77C93FCB2FC579BC337
              771728156C2C18DFE2B1A5A550A2905F38B2D5766BDD36D436EEB681EDE6DBAB
              B67F2C62175D2D3629AE287E5FC22AB9FA8DE93795DF7CDA11BF63A0D4B274FF
              4ECC4EDECEE15D0EBB0E974997E5968DEFF6DBDD514E2F2F2A7FB52766CF958A
              6515757B097B857B472B7D2BBBAA34AA7656BDAF4EACBE5DE35CD356AB58BBBD
              767E1F7BDFD07EC7FDAD754A75C575EF0E700FDCA9F7A8EF68D06AA838883998
              79F049635863DFB78C6F9B9B149A8A9B3E1CE21D1A3D1C74B8B7D9AAB9F988E2
              91D216B845D8327D34FAE88DEF5CBFEB6A356CAD6FA3B5151F03C784C79E7E1F
              FBFDF0719FE33D2718275A7FD0FCA1B69DD25ED40175E474CC7626768E764576
              0D9EF43ED9D36DDBDDFEA3D18F874EA99EAA392D7BBAF40CE14CC1994F6773CF
              CE9D4B3F37733EE1FC784F4CCFFD0B11176EF506F60E5CF4B978F992FBA50B7D
              4E7D672FDB5D3E75C5E6CAC9AB8CAB9DD72CAF75F45BF4B7FF64F153FB80E540
              C775ABEB5D37AC6F740F2E1F3C33E43074FEA6EBCD4BB7BC6E5DBBBDE2F6E070
              E8F09D91E891D13BEC3B537753EEBEB897796FE1FEC607E807450FA51E563C52
              7CD4F0B3EECF6DA396A3A7C75CC7FA1F073FBE3FCE1A7FF64BC62FEF270A9E90
              9F544CAA4C364F994D9D9A769FBEF174E5D38967E9CF16660A7F95FEB5F6B9CE
              F31F7E73FCAD7F366276E205FFC5A7DF4B5ECABF3CF46AD9AB9EB980B947AF53
              5F2FCC17BD917F73F82DE36DDFBBF077930B59EFB1EF2B3FE87EE8FEE8F3F1C1
              A7D44F9FFE050398F3FCBAC4E8D3000000097048597300000B0C00000B0C013F
              4022C80000034349444154384F75926B48536118C74F50561F024B85AE946549
              5149544441D20DAA0FDDA88408FA1244949561657D286A9B5BDACC72E5A69B33
              6F339D6DD3CDD636DB229D6EBAD46DA633CDD28A6E9A9A79E942FF9EF7945141
              077E9CF3BEEFF3FFBDB7C39D525770F6A6AE20623B914E78880102FF3044B031
              15B18B086259169E5AE1EF44616533D24C1E088BAA90906347BCD282930A13E2
              6E1AF8F7992C2B3F76DD58070DD5B20C651731C1A50C4B03C8F617FF0A58FBCF
              7159B9870964FC0AACDEE750D9BC106B9D3897EBF8AFE02CAD2C916A94B64658
              1A9FC1E86A59C99FC11595FE9BB2DC0D7D4D0BAC34405218DC4FA077B5425713
              E0DFACCF4613195C01A8EED642AAD2B389385E7039A364409C638620CF0AD16D
              07927555C8AEF04157DD0693AB032555AD909BEB91A47342A4B1439C6B0165BE
              F00232731245711B75409A6BC6B53B0F71C3E8829A0425CE3694D574A0B8EA09
              B2E89C64062752F2EFB130240AED2B96FD2990172709945A08B20C4856972159
              A9C3658516526AA7104914A06D429A6D449AC60241A616627951E66F01151F4D
              54DD191216D82033D522CFEE87C9DD8E070DCFD0F7AE1BED5DEF681B0114387C
              18EAE9C17B6F039B208117D007639B5859D227D458E99EDD38AEB4F182FEF73D
              18D46BE1DBB01C9EF86318EEEDC3C75B2AD44586C1353F648065470551920C6D
              9F8804A9A535382237F38240FB2BD4AF98876EC945F8A39722B0650D6AE705E3
              5376261A56460C548772EB4705A1C4B0A89009AA49709717E456F861DF1F83C6
              E573D19F9A84F63D9B31A84C87373A0A9511A1792C3B2A607C156AEEE1AADE89
              A3E9265E50E8788C91DE5E746E5D0DFFAA05E83F7782A72E62325A0FC63CFD2D
              A0670C5DE56B617E39A4748DB1E9465ED01CE8444F811AAEE94178B36D2D1AA3
              66A169D91CBCDDB10EBE25333EBBA78D2B65E1B144B04096DF2C2E28C7B55227
              64656E5E607DF41C4D870FC0BF20049EF92130EDDD09E3BEDD70CF9EF4BD7EE6
              847E67D81839134C2422E32EA458C48AE291349DE37B8EDD8BD2471DB0FA5EE0
              7ED34B546E898695C269DAFB5F69A59F05B1A7DD6553B8BC5F596E3C3187D818
              B97859DCA1F84BE6F329EAA7F4730D8D22BA59F8214122F7EF3F145F141EB130
              966A3711E11CC78DFF01B600CD5CCD3AD0060000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btexcluirmaquinaClick
          end
        end
      end
    end
    object Panel3: TPanel
      Left = 0
      Top = 217
      Width = 911
      Height = 354
      Align = alClient
      Caption = 'Panel3'
      Color = clWindow
      ParentBackground = False
      TabOrder = 1
      object Label11: TLabel
        Left = 1
        Top = 46
        Width = 29
        Height = 13
        CustomHint = dmPrincipal.BalloonHint1
        Align = alTop
        Caption = 'Itens'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
      object Label12: TLabel
        Left = 1
        Top = 185
        Width = 32
        Height = 13
        CustomHint = dmPrincipal.BalloonHint1
        Align = alBottom
        Caption = 'Lotes'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Transparent = False
      end
      object pSpBotoes: TPanel
        Left = 1
        Top = 1
        Width = 909
        Height = 45
        Align = alTop
        TabOrder = 0
        object btEditarItem: TJvXPButton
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
          OnClick = btEditarItemClick
        end
        object btExcluirItem: TJvXPButton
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
          OnClick = btExcluirItemClick
        end
        object btInserirItem: TJvXPButton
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
          OnClick = btInserirItemClick
        end
      end
      object cxGrid1: TcxGrid
        Left = 1
        Top = 59
        Width = 909
        Height = 126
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
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGrid1DBTableView1FICHA: TcxGridDBColumn
            DataBinding.FieldName = 'FICHA'
            Width = 283
          end
          object cxGrid1DBTableView1DESENHO: TcxGridDBColumn
            DataBinding.FieldName = 'DESENHO'
            Width = 125
          end
          object cxGrid1DBTableView1ACABAMENTO: TcxGridDBColumn
            DataBinding.FieldName = 'ACABAMENTO'
            Width = 95
          end
          object cxGrid1DBTableView1ESTOQUEMINIMO: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUEMINIMO'
            Width = 76
          end
          object cxGrid1DBTableView1Column1: TcxGridDBColumn
            DataBinding.FieldName = 'PONTOPEDIDO'
            Width = 71
          end
          object cxGrid1DBTableView1Column2: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUEANTERIOR'
            Width = 72
          end
          object cxGrid1DBTableView1ESTOQUE: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUE'
            Width = 86
          end
          object cxGrid1DBTableView1QTDE: TcxGridDBColumn
            DataBinding.FieldName = 'QTDE'
            Width = 79
          end
        end
        object cxGrid1Level1: TcxGridLevel
          GridView = cxGrid1DBTableView1
        end
      end
      object cxGrid2: TcxGrid
        Left = 1
        Top = 198
        Width = 909
        Height = 155
        Align = alBottom
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        object cxGridDBTableView1: TcxGridDBTableView
          OnDblClick = cxGridDBTableView1DblClick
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
          DataController.DataSource = dmPedido.dsItemFichaLote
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
          OptionsView.GroupByBox = False
          OptionsView.Indicator = True
          object cxGridDBColumn1: TcxGridDBColumn
            DataBinding.FieldName = 'FICHA'
            Width = 285
          end
          object cxGridDBColumn2: TcxGridDBColumn
            DataBinding.FieldName = 'DESENHO'
            Width = 125
          end
          object cxGridDBColumn3: TcxGridDBColumn
            DataBinding.FieldName = 'ACABAMENTO'
            Width = 95
          end
          object cxGridDBColumn4: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUEMINIMO'
            Width = 76
          end
          object cxGridDBTableView1Column1: TcxGridDBColumn
            DataBinding.FieldName = 'PONTOPEDIDO'
            Width = 71
          end
          object cxGridDBTableView1Column2: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUEANTERIOR'
            Visible = False
            Width = 72
          end
          object cxGridDBColumn5: TcxGridDBColumn
            DataBinding.FieldName = 'ESTOQUE'
            Width = 85
          end
          object cxGridDBColumn6: TcxGridDBColumn
            DataBinding.FieldName = 'QTDE'
            Width = 79
          end
        end
        object cxGridLevel1: TcxGridLevel
          GridView = cxGridDBTableView1
        end
      end
    end
  end
  object pnlNovoItem: TJvCaptionPanel
    Left = 521
    Top = 37
    Width = 452
    Height = 249
    Buttons = []
    Caption = 'CRM - Incluir Novo Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 3
    Visible = False
    object Panel5: TPanel
      Left = 1
      Top = 193
      Width = 436
      Height = 41
      Align = alBottom
      ParentBackground = False
      TabOrder = 0
      object btnSalvar: TJvXPButton
        Left = 253
        Top = 6
        Width = 83
        Height = 26
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Salvar'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
          523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
          14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
          9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
          F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
          2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
          6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
          D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
          2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
          2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
          C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
          1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
          69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
          B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
          2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
          9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
          EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
          B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
          9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
          68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
          748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
          F64310C30000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSalvarClick
      end
      object JvXPButton5: TJvXPButton
        Left = 342
        Top = 6
        Width = 83
        Height = 26
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Cancelar'
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C0000022A49444154384F7D526D4B1461149DDFE00F082CD2D2D92C226C77
          DD2D5D6B135288756A73C995925236C4F70814EC8B449014F4024114411044DF
          EB8B63B37DAD5F91258833EEAE8CCEBA76BAE7D9997549E8C0E53EF79C73CF33
          33BB5A3DAC0E3DF3EDDC49FC302EE07B7FB7544275CEE4A9FB560500FE492062
          3A1F6B83F3F61976BE7CC2F66729BF73264F9D3E7F653F80A4153F01FBDD736C
          3E9CC5CFE821AC9E3F82D5CEA3AA73264F9DBE20440558B150262FA4F3FE258A
          8FEEC19EC8C09E1EC2AF44137E5FD255E74C9E3A7DF4734F057C3D7B0C858F6F
          B0F574016BF146E1AAB0276F604D6E670F409D3EFAB927D034B3BD49111B974F
          613DD9AA8C019CD1947FAA623DA92B1FFD667B3329063463F7C32B384604762A
          8C8D6E957C00E4A93B4614E5D74B306B4F103E8EDD178B280C74A170BD0B9B7D
          67501CE7EBED833379EA854C02DE937998E1164A1210694179710AA56C0F4A03
          09B80B636AE95F90A74E5FF9C118CC887A5D0988B6A2327B13EE702FB6E4867A
          942EEAFEA90AEAEE701F2A33599851A569DA4A2C84E29D14CA3903DB433DCA48
          B857E3700793AA07A04E5FF1F615704FA0694BA1C37396FC4D4B23062A77D3F0
          E4869D5BBDF046FAE1E5AEA9AE66DE2C3A7DF4734F05081A1E871AEF5BF136B8
          B934309DC51FF9EDF72607B13725259D3379EAF4D1CFBD208050217911BD892C
          303F0ACCD595CCE4A907CB5CAA0F201AF8582B1D3A96E5C32ECB57AE95CCE4A9
          D357B51F0C20289EFE4FD5960900DA5FC2A656049BD5B5940000000049454E44
          AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelarClick
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 26
      Width = 436
      Height = 167
      Align = alClient
      Color = clBtnHighlight
      ParentBackground = False
      TabOrder = 1
      object Label5: TLabel
        Left = 7
        Top = 9
        Width = 64
        Height = 13
        Caption = 'Ficha T'#233'cnica'
      end
      object Label7: TLabel
        Left = 7
        Top = 55
        Width = 42
        Height = 13
        Caption = 'Desenho'
      end
      object Label8: TLabel
        Left = 320
        Top = 55
        Width = 60
        Height = 13
        Caption = 'Acabamento'
      end
      object lblQtde: TLabel
        Left = 98
        Top = 108
        Width = 67
        Height = 13
        Caption = 'Estoque Atual'
      end
      object Label6: TLabel
        Left = 7
        Top = 108
        Width = 74
        Height = 13
        Caption = 'Estoque M'#237'nimo'
      end
      object Label9: TLabel
        Left = 186
        Top = 108
        Width = 39
        Height = 13
        Caption = 'Fabricar'
      end
      object dbFicha_Idfichatecnica: TDBEdit
        Left = 7
        Top = 26
        Width = 64
        Height = 21
        Color = clWhite
        DataField = 'IDFICHATECNICA'
        DataSource = dmPedido.dsItemFicha
        TabOrder = 0
        OnExit = dbFicha_IdfichatecnicaExit
      end
      object dbAcabamento: TDBEdit
        Left = 320
        Top = 72
        Width = 97
        Height = 21
        Color = clBtnFace
        DataField = 'ACABAMENTO'
        DataSource = dmPedido.dsItemFicha
        ReadOnly = True
        TabOrder = 1
      end
      object dbDesenho: TDBEdit
        Left = 7
        Top = 72
        Width = 307
        Height = 21
        Color = clBtnFace
        DataField = 'DESENHO'
        DataSource = dmPedido.dsItemFicha
        ReadOnly = True
        TabOrder = 2
        Visible = False
      end
      object DBEdit1: TDBEdit
        Left = 98
        Top = 124
        Width = 75
        Height = 21
        Color = clBtnFace
        DataField = 'ESTOQUE'
        DataSource = dmPedido.dsItemFicha
        ReadOnly = True
        TabOrder = 3
      end
      object dbficha_Descricao: TDBEdit
        Left = 77
        Top = 26
        Width = 340
        Height = 21
        Color = clWhite
        DataField = 'FICHA'
        DataSource = dmPedido.dsItemFicha
        TabOrder = 4
        OnExit = dbFicha_IdfichatecnicaExit
      end
      object DBEdit2: TDBEdit
        Left = 7
        Top = 124
        Width = 75
        Height = 21
        Color = clBtnFace
        DataField = 'ESTOQUEMINIMO'
        DataSource = dmPedido.dsItemFicha
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit3: TDBEdit
        Left = 186
        Top = 124
        Width = 75
        Height = 21
        Color = clInfoBk
        DataField = 'QTDE'
        DataSource = dmPedido.dsItemFicha
        TabOrder = 6
      end
      object dbFicha2_Idfichatecnica: TDBEdit
        Left = 7
        Top = 71
        Width = 64
        Height = 21
        TabStop = False
        Color = clWhite
        DataField = 'IDFICHATECNICA'
        DataSource = dmPedido.dsItemFicha
        TabOrder = 8
        Visible = False
        OnExit = dbFicha2_IdfichatecnicaExit
      end
      object dbficha_Desenho: TDBEdit
        Left = 7
        Top = 72
        Width = 307
        Height = 21
        Color = clWhite
        DataField = 'DESENHO'
        DataSource = dmPedido.dsItemFicha
        TabOrder = 7
        OnExit = dbFicha2_IdfichatecnicaExit
      end
    end
  end
  object pnlNovoItemLote: TJvCaptionPanel
    Left = 168
    Top = 292
    Width = 452
    Height = 249
    Buttons = []
    Caption = 'CRM - Incluir Novo Item Lote'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 4
    Visible = False
    object Panel6: TPanel
      Left = 1
      Top = 193
      Width = 436
      Height = 41
      Align = alBottom
      ParentBackground = False
      TabOrder = 0
      object JvXPButton1: TJvXPButton
        Left = 253
        Top = 8
        Width = 83
        Height = 26
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Salvar'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000AFC837058AE9000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C0000029649444154384F8D925B4F13411886FB97802E9E127F85D7865381
          523080889C349A78A1469068344211B41028208A6201BB80064528542C184C39
          14DA2294023D4377D9B6FBFACD54B922848B27936EE77DBE777746936D18AB20
          9A093B1124946C83A812C82E4973A1740C97AE8DE3629988F3063174B95C9C13
          F4C357006898C0B8E08E63C12D414EA89088F8510AE1C32476C30A02D104FF2D
          2929EC4512D8F0CBEAB8633F71F5816D5FD05BF299C0B9B011C79D3E3FE20A85
          6963C1A319046309EC52201A4F72718456EFFE11567D32AC8E2048026A223341
          D84182DBE61DBE89C104FE8882E041824F660D76A88D6B47C6EAB684BA4E0FBE
          2E8520E847542650ECAE4312F8F8264661A30D7E5A63720A32B50A1D24A93A9B
          2E61794B428DC98DDE491F84E2619040546D6B07B8D5E383872A32360347343D
          C9A7C7A414B602CA71D8B915C7CD57EBE89AF8036DD1472EC0F43209BAB77975
          1D4D2F6AB2A1F4C91CCA087DF32C74F49CFDF79FAAB61574583DD0160E91808E
          69CA19457DD726BD1B416B7D9717F59D0C0F6A4D1E9AB881EA8E7554B5BB50D9
          B68AAA976B68B5B8A0D5BD4F0B2697A2E930910E122461E19AD76E5EF9463B09
          2878DDB8422CE3D9E00AB20ADEA505138B610A7BFFE1399ECEC334B9BAC3C5C3
          9514AC6871A2BCE5379AFA9790953FC00456888E10EA4C5E7EDE67A1ECF92F3C
          EC5944665E3F347435313A1FE275253AB2FB5FF24E85DD8992A73F71AF731E99
          B97D242815316C0F5283B46072EDF3A9304171F30FDC6DB793C00CCD3983551D
          9A0D90C07DE606BAC65934186DC8C8E951354289757DE0FB1E06A6764F7CDF93
          68689D41ED8B692608B08FF858D07FB208FAD1A0503C42D7D3C26F98B6F003B2
          748374546F9199FF863E581F55EEA590994FCEC8E98E64E49ABFFD059BCC14ED
          F64310C30000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = JvXPButton1Click
      end
      object JvXPButton2: TJvXPButton
        Left = 342
        Top = 8
        Width = 83
        Height = 26
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Cancelar'
        TabOrder = 1
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000000
          1974455874536F6674776172650041646F626520496D616765526561647971C9
          653C0000022A49444154384F7D526D4B1461149DDFE00F082CD2D2D92C226C77
          DD2D5D6B135288756A73C995925236C4F70814EC8B449014F4024114411044DF
          EB8B63B37DAD5F91258833EEAE8CCEBA76BAE7D9997549E8C0E53EF79C73CF33
          33BB5A3DAC0E3DF3EDDC49FC302EE07B7FB7544275CEE4A9FB560500FE492062
          3A1F6B83F3F61976BE7CC2F66729BF73264F9D3E7F653F80A4153F01FBDD736C
          3E9CC5CFE821AC9E3F82D5CEA3AA73264F9DBE20440558B150262FA4F3FE258A
          8FEEC19EC8C09E1EC2AF44137E5FD255E74C9E3A7DF4734F057C3D7B0C858F6F
          B0F574016BF146E1AAB0276F604D6E670F409D3EFAB927D034B3BD49111B974F
          613DD9AA8C019CD1947FAA623DA92B1FFD667B3329063463F7C32B384604762A
          8C8D6E957C00E4A93B4614E5D74B306B4F103E8EDD178B280C74A170BD0B9B7D
          67501CE7EBED833379EA854C02DE937998E1164A1210694179710AA56C0F4A03
          09B80B636AE95F90A74E5FF9C118CC887A5D0988B6A2327B13EE702FB6E4867A
          942EEAFEA90AEAEE701F2A33599851A569DA4A2C84E29D14CA3903DB433DCA48
          B857E3700793AA07A04E5FF1F615704FA0694BA1C37396FC4D4B23062A77D3F0
          E4869D5BBDF046FAE1E5AEA9AE66DE2C3A7DF4734F05081A1E871AEF5BF136B8
          B934309DC51FF9EDF72607B13725259D3379EAF4D1CFBD208050217911BD892C
          303F0ACCD595CCE4A907CB5CAA0F201AF8582B1D3A96E5C32ECB57AE95CCE4A9
          D357B51F0C20289EFE4FD5960900DA5FC2A656049BD5B5940000000049454E44
          AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = JvXPButton2Click
      end
    end
    object Panel7: TPanel
      Left = 1
      Top = 26
      Width = 436
      Height = 167
      Align = alClient
      Color = clBtnHighlight
      ParentBackground = False
      TabOrder = 1
      object Label13: TLabel
        Left = 7
        Top = 9
        Width = 64
        Height = 13
        Caption = 'Ficha T'#233'cnica'
      end
      object Label14: TLabel
        Left = 7
        Top = 55
        Width = 42
        Height = 13
        Caption = 'Desenho'
      end
      object Label15: TLabel
        Left = 320
        Top = 55
        Width = 60
        Height = 13
        Caption = 'Acabamento'
      end
      object Label16: TLabel
        Left = 98
        Top = 108
        Width = 67
        Height = 13
        Caption = 'Estoque Atual'
      end
      object Label17: TLabel
        Left = 7
        Top = 108
        Width = 74
        Height = 13
        Caption = 'Estoque M'#237'nimo'
      end
      object Label18: TLabel
        Left = 186
        Top = 108
        Width = 39
        Height = 13
        Caption = 'Fabricar'
      end
      object DBEdit4: TDBEdit
        Left = 7
        Top = 26
        Width = 64
        Height = 21
        Color = clWhite
        DataField = 'IDFICHATECNICA'
        DataSource = dmPedido.dsItemFichaLote
        TabOrder = 0
        OnExit = dbFicha_IdfichatecnicaExit
      end
      object DBEdit5: TDBEdit
        Left = 320
        Top = 72
        Width = 97
        Height = 21
        Color = clBtnFace
        DataField = 'ACABAMENTO'
        DataSource = dmPedido.dsItemFichaLote
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit6: TDBEdit
        Left = 7
        Top = 72
        Width = 307
        Height = 21
        Color = clBtnFace
        DataField = 'DESENHO'
        DataSource = dmPedido.dsItemFicha
        ReadOnly = True
        TabOrder = 2
        Visible = False
      end
      object DBEdit7: TDBEdit
        Left = 98
        Top = 124
        Width = 75
        Height = 21
        Color = clBtnFace
        DataField = 'ESTOQUE'
        DataSource = dmPedido.dsItemFichaLote
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit8: TDBEdit
        Left = 77
        Top = 26
        Width = 340
        Height = 21
        Color = clWhite
        DataField = 'FICHA'
        DataSource = dmPedido.dsItemFichaLote
        TabOrder = 4
        OnExit = dbFicha_IdfichatecnicaExit
      end
      object DBEdit9: TDBEdit
        Left = 7
        Top = 124
        Width = 75
        Height = 21
        Color = clBtnFace
        DataField = 'ESTOQUEMINIMO'
        DataSource = dmPedido.dsItemFichaLote
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit10: TDBEdit
        Left = 186
        Top = 124
        Width = 75
        Height = 21
        Color = clInfoBk
        DataField = 'QTDE'
        DataSource = dmPedido.dsItemFichaLote
        TabOrder = 6
      end
      object DBEdit11: TDBEdit
        Left = 7
        Top = 71
        Width = 64
        Height = 21
        TabStop = False
        Color = clWhite
        DataField = 'IDFICHATECNICA'
        DataSource = dmPedido.dsItemFichaLote
        TabOrder = 8
        Visible = False
        OnExit = dbFicha2_IdfichatecnicaExit
      end
      object DBEdit12: TDBEdit
        Left = 7
        Top = 72
        Width = 307
        Height = 21
        Color = clWhite
        DataField = 'DESENHO'
        DataSource = dmPedido.dsItemFichaLote
        TabOrder = 7
        OnExit = dbFicha2_IdfichatecnicaExit
      end
    end
  end
end
