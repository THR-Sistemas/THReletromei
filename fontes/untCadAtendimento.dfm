inherited frmCadAtendimento: TfrmCadAtendimento
  Caption = 'CRM - Cadastro de Atendimentos'
  ClientHeight = 537
  ClientWidth = 932
  OnActivate = FormActivate
  ExplicitWidth = 938
  ExplicitHeight = 566
  PixelsPerInch = 96
  TextHeight = 13
  inherited StatusBar1: TStatusBar
    Top = 518
    Width = 932
    ExplicitTop = 518
    ExplicitWidth = 932
  end
  inherited pnlBotoes: TPanel
    Height = 518
    ExplicitHeight = 518
    inherited PageControl1: TPageControl
      Height = 489
      ExplicitHeight = 489
      inherited tbs1: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 461
        inherited Panel1: TPanel
          Height = 461
          ExplicitHeight = 461
          object Label14: TLabel [1]
            Left = 3
            Top = 431
            Width = 102
            Height = 13
            Caption = 'Visualizar Contato'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label15: TLabel [2]
            Left = 38
            Top = 445
            Width = 23
            Height = 13
            Caption = '(F2)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Tahoma'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btFinalizar: TJvXPButton
            Left = 6
            Top = 229
            Width = 94
            Height = 39
            Hint = 'CRMi|FINALIZAR|0'
            CustomHint = dmPrincipal.BalloonHint1
            Caption = 'Finalizar'
            TabOrder = 5
            Glyph.Data = {
              0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000020
              000000200806000000737A7AF40000000467414D410000B19E614C41F7000000
              206348524D0000870A00008C190000E787000085FC00008BCD0000DAE2000040
              82000027A26E6BC09600000A9B694343504943432050726F66696C65000048C7
              ADD7093854EB1F07F0770C631F93442342C86429FB92CA965DD6C85661ACC5D8
              B7C87265973D21B25644919D4B590B294B68919B294B212EB2CBDC33B468BBF7
              FF7FEE7DE799E77CE79DB3CDF99CDFBCE705800E983B39D99300001C706E2EBA
              CAF2EC8646C6ECE4CF003560845EE240C21CEBEA24A7ADAD017ED916FA018CB8
              7C2240DCD77C7C45AFA0B5743BEA61A529BA609A1AFC7DA375810E08008C1DCA
              0C369B5994982D36B30A317BBA39B941D99498B1B6E69650768232BFCB715D05
              28A7411969B3990B89D96233D712B307D686B86D0700087A9CA51D0E00F22128
              1FB1B472C5425F138FEB85757281D641264359D6C1C111DA3FF2199431C46BB1
              799AA79801107707804AF26B9FF37100EE3802807EFBB58FC716809DE2001491
              7DED9BD3DEB83E30C6BBAED622C21B5D301A3900C8060984390C743EF1007C8C
              251056B309848F3900C00700A8F7C2BABB787CBA4630121100FEE9F3E6EFFCD4
              E0D00189A8063045123449109C85548C0C43568E50478C91FB52ECA774A1B2A0
              A6A02EA631A125A72D4336A238504FB685D32BD0AF6DAF62C0334A302E33D5EC
              F4432B322377C5B15C65B5DB2DC146CAD6C59EC9D1C8A9C8B5936B9CBB7EEF65
              1E1CC68A17CDBBC2D7C77F47207ABFFD015B211E615AE169911ED172B114713F
              8958298D8322D2CC87480F4D1D7E7EA459A64876593E52C1FBA8ADA2A192AAB2
              940ABF2AAB1A4AFDAEC6CAB169CD61AD01ED1E9D36DD46BDDFF57718149F2830
              BC6E946D9C6172C534E564F2A9A4D3496649E649168F2C53ADD2AC336CB26DAF
              DBDD3C5374B6CCBEDAA11ED7EAD8E9F4D4F995CB5BD719B7550F324F94178B37
              E69CA88F9CAFE67953BF33FEDE016181C9BFE505555D680B1E08791FDA14A611
              CE152111A91E6576D12D3A222633B622AE23FE4DC2CA25FA24DECB0AC9A629EE
              A93157F2D39AD35F5D5DC964CC12C9D6CAB1CF0DBF76E37ACB8D37F9F09B7B0A
              E40ACD6F05DECE2E6A2A1E294194EE2B532FC755C4579657ADD6106A39EB54EE
              3ADC4BA8AF6E78D584681668D1BF7FFEC1B5D6C76D0B0FD93A541FA33BD3BB5A
              BBE79EB0F6227B73FB32FB3B9E2E3FDFFB426F20F065D1E0E02B9A2169BCDDEB
              94376DC3D323A1A34663116F6BDF4D4D904D5C9D0C7A5F31F56E3AF84FAD9983
              33BDB39373E11F8ECFCBCCBF58985F8C5DE25F7AB0FC78C57F75D76AE59ADEDA
              F4C7A875CC7A0BC18240F8E42F079724A5234DF81FFCE57FE16FBBC5FFE827FF
              241E078CD23E76DED62FFEEA827C42344253228EA26562C9903F56525D4AF820
              5A1A2E3D79E8E9E1261976D934B908792F05EBA327145594249579555854E9D4
              E06A8BEA931AAF35ADB5BAB55B75EA756BF4CA8EDFD6CF33C83D916198669462
              DC6B9A74F2D2A9C4D397CC12A13BE03236C532DD2AC33AC7E6866DA15DC999CA
              B377ED5B1C1EE17A1D079D469DA75D96DCE0EE480F664F6E2F61EF23E7347C8C
              7D6DCF7BFA85F85F0AB81E58FEDBFDA067172A83654390A11C61A2E1AA112723
              5DA2C22EA64797C6B4C7E2E39612508998C4F14B1E49CE972393AFA5D4A70E5C
              594CA7BF7A20433DD3362B243B27A73177E81AE1C6EEBCC3F9276FFA156414D6
              DFC217C18BB9EFA8949C2D8D2E2B29EFAF58A962AB56A8B1FB3DBAB6AC6EE09E
              52036FA34E937773564BFBFDD9D65D6D8AEDB887C98F6A1F4F77A1BB157B9C9F
              A4F7B6F52D3CE57CA6FDDCEF45E1C0C020E51F92AF6C8692F0F75F2F0CF38CB0
              8E548C568F4DBC6319D79A109BE89C1C9D824FA54F07FC593E633FCB3AB767AE
              F643DDBCEB02669177B165A963F9FCCAC155B1D59E35DC47E6759EF566823961
              1DF2D7FF54FF48783C290F6919991AD908C2879C9FC299D28C0A4155446D4C43
              46534A6B8DDC8DECA20B41C9A256B655D0BB6E17D93ECF50B1E31CA31C131553
              F7CE143496598899B0EB214B2AABFDEE236CF46CC3ECD51CB17B6C3865B8D05C
              B3DC8FF6E6F384602CF729F072F291F28DF2B70A14EC8F39E02E682C242F8C11
              41892C8B468812C4AAC473256225FDA5EC0F9A48AB1F3A7498FF70C1116E1912
              9905D971B957F27D0A1D479B146B94CE292D28E7AA5C554D514B548FD5B8782C
              5C33542B44DB567B4C27483748EFC2F160FD5083C813170DE38C2E19A79AF898
              7C342D385972AAFA7483599B798FC50076C472DAEA96B5880DCA96D58EF78CC4
              59457B3D070B9CB3638053AC73880BD2A5D1B5D76DD47DC993C68BCD5BE49C8A
              8FA9AFCB797F3F2ABF52FFF6007CE072D0B60BFB82E5434C42DDC362C26F46B4
              449644C95E648A168DD189C5C545C5DF4C684D1C4B425CE64E564CB14A0DBD92
              97D6963E9E419379204B37DB232725B7EE1AFE06228F2F5FBB40BD30ED56D3ED
              77C5A83B922566A56165C5E5CF2B4F54F3D718FC1E507BB3AEEF9E46037FA361
              D385E6E296F556EA36C976EB87091D8D8F7777B1776BF5F83DB9DDFB47BFDE33
              D9E7CE2F7206FA0611D05D71166FFBBA7B986C446AD4612CEB6DFF38D584CCA4
              FBFB8229FC9FEAB39A73C11F6AE73F2CF22D6197D3567AD7683F2AAD4BAEF711
              6601D81CEF880D018D49097BA13F0423E8CD07404C0434BC41FD8C790068D302
              705C0A9008E60012160C80958A7C193F60000E3D09A0A027016E20018E012360
              050241066800236009460D138399C362610DB017B079123E124B920C9297246B
              7016F869780E7C9C5494D49FF43AE92332563227B266C42E841B220BD1492E40
              1E453E45A14B51453141C94E1941B9406549D547AD4C5D4BBD48234C5340BB97
              361BC981CCA2E3A2CBA79B441D40556D53D8D6497F927E6A7B00C30E860286C5
              1D0A3B0619BD9998982A761AEE5C436731AB30A733CFEC4A6351655962CDDB6D
              C246C7D6C27E9E438263764F31A72367279720D71C77E55E3F1E250C0AF3725F
              3EAF379F1A3F0BFF8CC083FD9907BC05F5854484E985E744FA44ABC532C54325
              9C254DA5540F4A4A630E311F461E811F5995F9203B25372EFFF6E83BC549A519
              E54515821AA53A8306C731414D592D5D6D6B1D1FDD78BD82E32DFA780382E16E
              231963739360E8BEEC39B56AC66DAE6BE18F2DB21CB2A6B751B6F5B52B3BF3DE
              1EE36089CB76C43BEF71B172CD779BF610F7F4F76A3BB7C307EB5B72DED80FEE
              AF1F901F480832B8501442196A15D618C1111918F5265A39A6308E3EDE2761F8
              927652ED65D764BE942B5768D2FCD33F649CC936CEE9BBA673BD334F33FF7181
              4E61EF6DE3A2A13B7625B3657E15D49529D5FB6A6AEAF0F73C1B908D379AE55A
              06DBD0ED351D268F08DD6A3D33FD8A4F6706345F12862C5FA347C2DEAE8D574F
              89CF54CFCB2F75AD596D8C1F447FC4C6B3E07FE3DF8958FFEAFF495FE0B3FF77
              FAD674F93FEA7FB1B7DEA2FFADFD99ADFAFF8DBDC23FD8FF7BF91FDDC39D7F26
              4F744FD5FB2C9F89FF67FBDA6375F8CFF60F7CDAD044FBCE9C9E99DE2BFD8ACF
              330634FFB83364F9A6EBB3FEF4E29CEF22C537FE3FD5DF62FF45FE1BF76FD47F
              30FF5E7CA3DAB76A7F63BD21FD833351F9A7C63F13FE95EF6665FFE8FB7795FD
              AF74497E55D789A99F7D3775AFDEDEEA7B23FA3B6181EF8C99B6D638D1B9BDE6
              61C4A635B1D289DA4F6788DE2F0944F1D7E8375DC3852361637244F7490FA2FC
              4CF59CEFBC3C517F25755D88E8BF3947DA6854AA58479CBCBD23F6ECE7390615
              500558E00870401ED8434B2C38FBF315FFFFE666E5B53197517074F276B1B3B1
              75639783669656ECAA38EC7E7E76614141C9BFDF7E730EB731EEA100489321A6
              DA389AEFD602E02F2CE6F2AE5DE0A4C500000534494441545847D5976B4C9B55
              18C76B575E4A4BC740C53970598C0EB689135836982071918C28B7E846500A6C
              C0C80628830DF7010771CBD6641192C51865C30421592224040CE19308210B7E
              2001D110D0D086FBAD37AEA5B494E3FF81B703CA4BB9CC2F3EC92FEFCB39CFED
              3CE739A72FA2FF9530C64E825BA01134032DE807BF821A700DF8F2EAFF9DC069
              02F81D50C09DF03338C69BEF5D666767BD9797976B81762FD86CB63BD5D5D5FB
              7877BB93C5C5C56370D2E9E8740FD44F4D4D79F26E77260B0B0B87917D2FA055
              3C374B4B4B8DDDDDDD1CEFDEB9E8F5FAFD56ABB5154664B867E047E730F62D1F
              C2B920F8570E86BBC26C366B552AD57C7A7ABAD9710EBE23F930C2323F3FFF2A
              94860029EF9AE9E9695D7272F2A2BF9F1F2B2E2E5E10D06976DA9468BC7B168B
              45BB177062B48989899653C1C1ECFD8808565656362FA4870A7DC487DB2C98EC
              A512EE85A2A222D399D3A7596C7434FB3431913D7EF4C824A4077EE0C36D144C
              F83928EE98FAFAFAE9A0C0C095E01969692C272B8BA9EEDFB708E9827FF8901B
              05FB1F8FE3A7DD2DBDBDBD86D09090E5F39191EC726A2ABB71FD3A2BC8CF673F
              55549884F409EA353EEC9A984CA61CA07546474787A1B3B3D3B07E2C59A95C7C
              2F3C7CA5EC5FE4E4B0072AD592BAAFCFB85EC791B9B9B9937CD835C1442E32A3
              EC36313131A12B2C2C349D387E9CA1CB2DF6F1C6C6C669AC9EC5C7C5B1CC8C0C
              76EFEE5DEBF8F8B87EBDAD108875860FBB2698C8446694DD06AAAAAA66828282
              6C6F0704B0F0B030F6C1B973ACADAD6D6A6666468B552FD1BEA72895ECEBE262
              EBD8D8985EC8872338316FF161D70467388A8E9223BF353519132E5EB49C0D0D
              65713131EC3394BAE8F66D4B6343C36C6242024B4D496137F2F26CC3C3C37A21
              7B21047F1B7075FAD2AAB6E2C7F2F2B9840B1758DAA54B2CFBEA5576333F7F99
              9E9F6767B3AEAE2EA3908D1048A0930FB959A0D0EA68B09EA7ADAD53E8F495C0
              F9E8F6BCDC5C860A614A587F0B1EF0E1360BB62157C06003EDEDED464A829AEE
              E1C38766211D67188DC6CD27C02EE86039F6E74F2442F7FA96B434374F252725
              D9060707F542F35B01DF4FF8505B0B32BC0C4552760A9A4E2734EE84719D4EB7
              B3CF34245121E0E079C9E4DD6F2B2F545656CA712A9A0C06838EC0FB33A1BF91
              20EDE526787D5E735597D06AB5DF90DF55F7CE8594E8F75A5A505070107B5C0F
              63C3E4E4A411B7E1342E9AD9919191F9A1A121133DED8C8E8ECE11340F664897
              6CC856AD56ABE04F0624400C9C0A29D0B79BDCDDDDDDDBC7C7E7684B4BCB7708
              A2A5000303036638B4F5F5F53147341AB5ADBFBF7F91924333CF4057535B5B9B
              EDE6E6E6037F078014D0E29C56C29E80BB5C2E7F45A150F849249277434242AE
              D4D5D53DEDE9E9994502568D5ABD4489ACC3AAD1682C48C08C8FCF095CDF4F8E
              1CF18DE2382E00BEE81F15BAF9DCC0B69FE89400954A860ABC2C954A5F97C964
              C1AEAEAE1FE2FD0ADEEF2895CA5F4A4B4BFF785C5EFE774343C3504D4D8DA6A2
              A2E2AF929292D6D8D8D8EF5D5C5CAEEDE3B878247E167EFCC12140157005DB26
              F0AC07C001043CA4E014FE2863089288E2A45C1202644BC4E29B62B1F816CF97
              12B1241FE359528E53422F5A22710B13ADAEFE307809B80317B06D0F90901229
              CB3C3C3C3C690FE1F44D0408C4AAC2C179641883F98FC127F4C4DFB1285B1488
              806130C668E5AF010AAE00F6D5EFEA245012522F2FAFFDE8057244CDF40627E2
              4EE049D76910380528E03B80C68F025AB537A0B2CB01F5146DEB8E82DB8594A9
              12843D1999A7C8D3432152BC88770A409F559414EDF14140497A002A376D2105
              255B27651789FE05DEC54F281D1BDB5F0000000049454E44AE426082}
            ParentShowHint = False
            ShowHint = True
            OnClick = btFinalizarClick
          end
        end
      end
      inherited tbs2: TTabSheet
        ExplicitLeft = 4
        ExplicitTop = 24
        ExplicitWidth = 108
        ExplicitHeight = 461
        inherited Panel2: TPanel
          Height = 461
          ExplicitHeight = 461
          inherited btnConfirmar: TJvXPButton
            Width = 93
            ExplicitWidth = 93
          end
        end
      end
    end
    inherited pnlMovimento: TPanel
      Top = 489
      ExplicitTop = 489
    end
  end
  inherited pnlTrabalho: TPanel
    Width = 816
    Height = 518
    ExplicitWidth = 816
    ExplicitHeight = 518
    object PgPrincipal: TPageControl
      Left = 0
      Top = 0
      Width = 816
      Height = 518
      ActivePage = TabAtendimento
      Align = alClient
      TabOrder = 0
      object TabAtendimento: TTabSheet
        Caption = 'Atendimento'
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 808
          Height = 96
          Align = alTop
          TabOrder = 0
          object Label3: TLabel
            Left = 2
            Top = 5
            Width = 93
            Height = 13
            Caption = 'Data Agendamento'
          end
          object Label4: TLabel
            Left = 135
            Top = 5
            Width = 46
            Height = 13
            Caption = 'Operador'
          end
          object Label5: TLabel
            Left = 359
            Top = 5
            Width = 62
            Height = 13
            Caption = 'Tipo de A'#231#227'o'
          end
          object Label6: TLabel
            Left = 2
            Top = 49
            Width = 25
            Height = 13
            Caption = 'In'#237'cio'
          end
          object Label7: TLabel
            Left = 126
            Top = 49
            Width = 16
            Height = 13
            Caption = 'Fim'
          end
          object Label8: TLabel
            Left = 247
            Top = 50
            Width = 90
            Height = 13
            Caption = 'Retorno do Cliente'
          end
          object Label9: TLabel
            Left = 509
            Top = 50
            Width = 131
            Height = 13
            Caption = 'Motivo da Falta de Contato'
          end
          object DBEdtOperador: TDBEdit
            Left = 135
            Top = 23
            Width = 218
            Height = 21
            Color = clBtnFace
            DataField = 'OPERADOR'
            DataSource = dmProspect.DSAtendimento
            ReadOnly = True
            TabOrder = 0
          end
          object DBEdtInicio: TDBEdit
            Left = 2
            Top = 65
            Width = 115
            Height = 21
            Color = clBtnFace
            DataField = 'DATAHORAINI'
            DataSource = dmProspect.DSAtendimento
            ReadOnly = True
            TabOrder = 1
          end
          object DBEdtFim: TDBEdit
            Left = 126
            Top = 65
            Width = 115
            Height = 21
            Color = clBtnFace
            DataField = 'DATAHORAFIN'
            DataSource = dmProspect.DSAtendimento
            ReadOnly = True
            TabOrder = 2
          end
          object cbxSemContCli: TDBCheckBox
            Left = 614
            Top = 25
            Width = 147
            Height = 17
            Caption = 'Sem Contato com o Cliente'
            DataField = 'UTICONTATOCLI'
            DataSource = dmProspect.DSAtendimento
            TabOrder = 3
            ValueChecked = '1'
            ValueUnchecked = '0'
            OnClick = cbxSemContCliClick
          end
          object DataAgenda: TJvDBDateEdit
            Left = 2
            Top = 22
            Width = 118
            Height = 21
            DataField = 'DATAAGENDAMENTO'
            DataSource = dmProspect.DSAtendimento
            Color = clInfoBk
            ShowNullDate = False
            TabOrder = 4
            OnExit = DataAgendaExit
          end
          object LcbTipoAcao: TcxDBLookupComboBox
            Left = 359
            Top = 22
            DataBinding.DataField = 'IDTIPOACAO'
            DataBinding.DataSource = dmProspect.DSAtendimento
            ParentFont = False
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'IDTIPOACAO'
            Properties.ListColumns = <
              item
                Caption = 'ID'
                FieldName = 'IDTIPOACAO'
              end
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListFieldIndex = 1
            Properties.ListSource = dmProspect.DsTipoAcao
            Properties.OnCloseUp = LcbTipoAcaoPropertiesCloseUp
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 5
            Width = 221
          end
          object LcbRetornoCli: TcxDBLookupComboBox
            Left = 247
            Top = 65
            DataBinding.DataField = 'RETORNOCLI'
            DataBinding.DataSource = dmProspect.DSAtendimento
            ParentFont = False
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'NSEQ'
            Properties.ListColumns = <
              item
                Caption = 'Descri'#231#227'o'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListSource = dmProspect.DsRetornoCli
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 6
            OnEnter = LcbRetornoCliEnter
            Width = 242
          end
          object DbLcbMotFaltCont: TcxDBLookupComboBox
            Left = 509
            Top = 65
            DataBinding.DataField = 'IDMOTIVO'
            DataBinding.DataSource = dmProspect.DSAtendimento
            Enabled = False
            ParentFont = False
            Properties.DropDownAutoSize = True
            Properties.KeyFieldNames = 'IDMOTIVO'
            Properties.ListColumns = <
              item
                Caption = 'ID'
                FieldName = 'IDMOTIVO'
              end
              item
                Caption = 'Motivo'
                FieldName = 'DESCRICAO'
              end>
            Properties.ListFieldIndex = 1
            Properties.ListSource = dmProspect.DsMotivoAtend
            Style.Font.Charset = ANSI_CHARSET
            Style.Font.Color = clWindowText
            Style.Font.Height = -11
            Style.Font.Name = 'Tahoma'
            Style.Font.Style = []
            Style.IsFontAssigned = True
            TabOrder = 7
            Width = 213
          end
        end
        object Panel4: TPanel
          Left = 0
          Top = 96
          Width = 808
          Height = 394
          Align = alClient
          TabOrder = 1
          object JvNetscapeSplitter2: TJvNetscapeSplitter
            Left = 1
            Top = 200
            Width = 806
            Height = 9
            Cursor = crVSplit
            Align = alBottom
            MinSize = 2
            Maximized = False
            Minimized = False
            ButtonCursor = crVSplit
            WindowsButtons = [wbMin, wbClose]
            ButtonWidth = 80
            ExplicitTop = 242
            ExplicitWidth = 770
          end
          object Panel5: TPanel
            Left = 1
            Top = 1
            Width = 806
            Height = 199
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object JvNetscapeSplitter1: TJvNetscapeSplitter
              Left = 506
              Top = 0
              Width = 9
              Height = 199
              Align = alRight
              MinSize = 2
              Maximized = False
              Minimized = False
              ButtonCursor = crHSplit
              ButtonWidth = 80
              ExplicitLeft = 470
              ExplicitHeight = 241
            end
            object Panel7: TPanel
              Left = 0
              Top = 0
              Width = 506
              Height = 199
              Align = alClient
              TabOrder = 0
              object GroupBox1: TGroupBox
                Left = 1
                Top = 1
                Width = 504
                Height = 197
                Align = alClient
                Caption = 'Discuss'#227'o'
                TabOrder = 0
                object DBRichDiscussao: TJvDBRichEdit
                  Left = 2
                  Top = 15
                  Width = 500
                  Height = 180
                  TabStop = False
                  DataField = 'DISCUSSAO'
                  DataSource = dmProspect.DSAtendimento
                  Align = alClient
                  Color = clBtnFace
                  Font.Charset = ANSI_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  ParentFont = False
                  TabOrder = 0
                  OnChange = DBRichDiscussaoChange
                  OnEnter = DBRichDiscussaoEnter
                end
              end
            end
            object Panel6: TPanel
              Left = 515
              Top = 0
              Width = 291
              Height = 199
              Align = alRight
              Caption = 'Panel6'
              TabOrder = 1
              object GroupBox2: TGroupBox
                Left = 1
                Top = 1
                Width = 289
                Height = 197
                Align = alClient
                Caption = 'Script de Telemarketing'
                TabOrder = 0
                object DBMemoScriptTM: TDBMemo
                  Left = 2
                  Top = 15
                  Width = 285
                  Height = 180
                  Align = alClient
                  Color = clBtnFace
                  DataField = 'SCRIPTTM'
                  DataSource = dmProspect.DSAtendimento
                  ReadOnly = True
                  TabOrder = 0
                end
                object Panel8: TPanel
                  Left = 264
                  Top = 264
                  Width = 185
                  Height = 41
                  Caption = 'Panel8'
                  TabOrder = 1
                end
              end
            end
          end
          object PnlStatus: TPanel
            Left = 1
            Top = 376
            Width = 806
            Height = 17
            Align = alBottom
            Color = clWhite
            TabOrder = 1
            object DBSituacao: TDBText
              Left = 339
              Top = 0
              Width = 76
              Height = 14
              Alignment = taCenter
              AutoSize = True
              DataField = 'SITUACAO'
              DataSource = dmProspect.DSAtendimento
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Verdana'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object Panel9: TPanel
            Left = 1
            Top = 259
            Width = 806
            Height = 117
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 2
            object GroupBox3: TGroupBox
              Left = 0
              Top = 0
              Width = 806
              Height = 117
              Align = alClient
              Caption = 'Conversa'
              TabOrder = 0
              object MemoConversa: TMemo
                Left = 2
                Top = 15
                Width = 802
                Height = 100
                Align = alClient
                Color = clBtnFace
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                ReadOnly = True
                TabOrder = 0
              end
            end
          end
          object Panel10: TPanel
            Left = 1
            Top = 209
            Width = 806
            Height = 50
            Align = alBottom
            Color = clSkyBlue
            ParentBackground = False
            TabOrder = 3
            object BtIniciar: TJvXPButton
              Left = 324
              Top = 5
              Width = 94
              Height = 39
              Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Iniciar'
              TabOrder = 0
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                000000180806000000E0773DF80000000467414D410000B19E614C41F7000000
                206348524D00007A25000080830000F9FF000080E8000052080001155800003A
                970000176FD75A1F90000000097048597300000B0C00000B0C013F4022C80000
                067549444154484B9D540B50945518BDBB0BA1D02E8B0A2BBBFFAE5980468FE9
                85A135856639636A58968F04E98D32A5494466E5AB46B0A23431D3B4441E268E
                96664E26989AA11285A1862696282CFBE267DFFBEFE33F7DFFEE563A35D5F4CD
                9CD9DD3B7BCFF9EEF9CEBD4C91984FC82314B058C3A72C56FB3E8B1DBC942952
                D732D980C5B2D841459C2AB3263F6342E7A6AC472F36DE32ADEB4BC3E81F2AE2
                8656DE27573EA462FF567F1558CDD88045B2F8F4FA7B47CC68FBBAA8D2EA7D6B
                AF1F7B3A02F8D614C2A1EE20EADB827865AB07D316775AF4A336AC57F4CF4C8F
                D2FDB5FE10503FC662F4DB9962F0074943461FAC29AC7462DB89209A7B459CF4
                8A680F026744E07408382588F8D129E2905144E50160FC8B66F79543E6144729
                2F2F45E2ACB0885C95279D206DD8E45F4E2DAAF7E28BB3021ABA02D86F0EE29B
                3E11473D225A04A0D9077C4BE407AC21ECA3D3345CF0A3FE780033DF0A41357C
                C53AA2944798A3A5504D650AE5834C96383BC530EEA7130BEBDCA8F9C18BDA53
                02EA3A68F3453F76DB44343881FD6EA0C125622F09EEB688D87121882D3F0750
                F3A30F9B8E78F1E0123F62AF2ADF10A58E945C3989C9E227B07ED7EEAA7EB4DC
                8577F6B95071D88BD5C7FD68ECF6A38D17B0F3A20BB53D0276F4019FD9816D36
                A0D6047CD429621D79F75E8B1F15073C28DBE942D6934E3065EE13517A12E89F
                C398FAB99CCC6956CCFF9847E9672EBC7A50C0B2161F3A5D4190EDB00B21B458
                5CA8FAC58E359D023E3402EBBB8055BF02E5ED22963607B0F02B2F4AEB1D786A
                A50BEADB9B7E654C991211489CCDE2320FEC1C5B6243FE5A1E8FD7BB31A73180
                E78F0938DD170069C04EF0D0708D6E3F596241718B0D85AD3E949C024ADA8079
                C74414EE115050E544FE2A1B6E2A7080A926178505986AF6C0E49CD396B10B2C
                1857C1E3811A0FA6EC1531B1C187EF2D7E38899CF703A415FE4E73C6599EEC68
                316152038F7B1A83C8A5244DF93C80091FBA30BECC863BE73A7045C6E643C42E
                63B281256374138DC82A36E1B6E57D18B1C1871BB703B7EFF2A2C52CFC29E017
                4984409FD2A93C2111072F3850B4DF8CF43A0786570791BDC683ECA53664CFB3
                423DB2D9C258BC8129B42B4A5273AD482FEAC1354BECD0AF1630F413E0B61D1E
                349B2202BD12F925E009D29A9B6CE37D216C6BB763649519DC0A0786BDD28BE1
                85260CC869F73385269B2ED7CAB51A1230CCEE01B7C80E6DA51F863AE086AD6E
                1CA5E438C89A5EBA5812A9FD12011BAD597C22CCDE886D67AC1E5CBDEC1CB4A5
                3C863CD183A43167C162B871848AF23F045EB34347027A12C8DCE2C611A3003B
                09486412E9EF9004AD446E2566BA16303A052CDE7512A9AFFE0C8E040C24A01E
                7D8604B4F73245CA4B79C9F75B6078AA1BDC421EBA953E70D5C0B03A0F9ABA49
                80FC973A95442E859B88AD9E006A8F9EC3C85547A05C7E0EBA3227F42FD8A09F
                D503D5A8E31E264F1AC164FD6E1DA61E7DDEAF2FE8869EA2CA95BBA1DD286268
                8D1787BB04B2046443C40EA96B17F9EE0A86B0E7C405E4AE6F02F7EE4FD07CE4
                816E5D08DC3207F4CF99A19B6E41FF1BBFEAA4147184D898F89BBE39A99B6682
                FE5913381AB476B51FBA8FBD384402749161229F79B28A9E21347598F074CD31
                64AC6A455AB51D69F500572582ABF0825B40F63C6D84269747CCE079B5E1984A
                15A3995B9A3CB18FBCEB02F7A28D8EEA46EA1A170ED35321A548B2A3DDE4C482
                4F5B717DC5515CB3D188EBB68B11F26A91E626805B4ADDCF33439FD78DC4BB3B
                C1E2864F0F93874B3E2825E1D6EFCEEBA6D229A461BFCC43F33A8FDA5607CEF3
                5E94ED6D47E6DBC7A059D385B4AD21A46F03866C019D92C829D6DC1B4E7092F7
                D4A026D78E58C3F246625547C8A325578D9FAA1E431DCCA059CCE981EEA55E5C
                F5DA79642C6E45E2B20E68D613D166EA7813916E0C41F7BE1FDCDB9E48E7343B
                2924DA2936C4DFD2C433F9C07BA2B497972279CEA2A4B1BDE0A6F7C0F08C11BA
                F956A42EECA30E5D347C227B338A32FABDC411F65C3FD74CD67623F5E15E2464
                B5B858DC75CF44E9FEBEE449338A957774F8521FA2CDB3BA6028348649F4C5D6
                70A761CCA7585320C2D19E6944CA243BA5669F995D91964F1491C1FE53C9E2AE
                BD2B2E63F311F5184AC4E4BE70ECB83C129A150137B307DAA936244FB44339AA
                3D10A37D793793258C8A6EFFCFD54F169FFD488CAEB4AAFFF5BBCF5D997D4250
                DE7926A4BCE3742821EB7B775CC6A636C5A08275F4D63C40FF4D886CF9DFA518
                4849BB99DE951C16A3CB6132E5CDB43888F02F7630F61B6AE2DA10461E6D6B00
                00000049454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = BtIniciarClick
            end
            object BtParar: TJvXPButton
              Left = 424
              Top = 5
              Width = 94
              Height = 39
              Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
              CustomHint = dmPrincipal.BalloonHint1
              Caption = 'Parar'
              Enabled = False
              TabOrder = 1
              Glyph.Data = {
                0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000018
                000000180806000000E0773DF80000000467414D410000B19E614C41F7000000
                206348524D00007A25000080830000F9FF000080E8000052080001155800003A
                970000176FD75A1F90000000097048597300000B0C00000B0C013F4022C80000
                057149444154484BB5967B4C53571CC76F96259AFD31F9C36C33D36D66CBD88C
                99A0212882AFF8A01A11B291F8C8206C51D4B94DA7131C4E50FF702EFA1FD12D
                D1C4B7C625088A54070816A585420B6DE9833E6E7B4B6F29A5C5168AB4A8DFFD
                CE0D4526C66C59D6E49BDE9E7BCEE7777EAF73CA15ED2F7A9516928A0F141FA8
                3A5872D055F253C91326F6CCC6D8BBB1392F5B2BE9A583A48CE2A2E2DF8FFF72
                5C94D7C861D01BD0D7D787582C26893DB331F68ECD6173D99A171892260D9076
                96959675A8542A0C0F0F23D6D585C8993308EDFE1E81AC2CF467676360EF5E0C
                9D3F8FA8D92CCD6173D91AB6F605D6240307AE5DBDE6653B8C7668112E2D857F
                C912F4A6A4404C4D857BD122088B17C3999E0E3E2303AECC4C047F3D8E11DA04
                5BC3D632C644E644F84E3661747414912B5710D8B0013E027BC7C0AEB43409EC
                20B07DE952D8962D836DC50AD856AE84909787F0CD9B606BC78C8C7B12876730
                17D92E18DC4F30EFFCF910E6CE059F94047B7232AC0B16C04206CD64D04C06CD
                E489990C9AC9C3EE55AB605BBF1EA1EA5B922763E192722219604962718C7676
                229893032FC1C48202F8AE5F87870CBA2F5F86EBD22538498E8B176127D92E5C
                8095BEBBE9DB909F0F8B4C06D7B6420C535E186B2CF1928185AC1258B2068F1C
                818F762FCC9B07F1EC590400F486C3F0048310FC7EF05E2F6C1E0F2C8200A3C3
                01BDCD063D3DB71E3D0CD3BA35B0E7E62070BA5C4A3C6332363350CCCA2D6A34
                C24FF11429C63C79E03C750A4E72D746108BC50293C9842E4AA64EA78356AB85
                5AAD9676DADAD109D5B123B06ECA86F0F526F4EC28C088C32E95306373AC6158
                4D47CE9D432FC5D34D0974509C6DE5E530F23C0C06033A29740CA85028505B5B
                8B9A9A1ADCBE5D0DB9BC060DCA66DCFD6A0BF49FCD069F990AE7E6751894574A
                7DC2D81CEB4A969850D17E78962F878B2AC34E09B4908176F2AAA9A989407254
                5656A2A2A202555595A89157A3B6EE2E1A1AEBA0ECD4A03A5706CD340E967739
                98DF7B0DBDBBBE9492CDD81C6B7DD69D818D1B215088F8D5AB612723BA932750
                5D5F8F1B372A70F35615E4776A5077AF16F79B1AD0AC6C426B9B129A8E56189D
                56FC999F05FD2C0EF64F39D8123908E98952C733F6B881FE2D5BA4C6E1D7AE85
                7EE64C34EFDC813B0F15A86FA885E241239A554D50B72BA1D5A961306A61EED6
                C3EA30C2D52FE2DED66C183F26F07C0ECE240EE2EA0906E2211A283D0467A60C
                861933D0C27168FD76175A8C3AB46954E8D0B7C160EA80D9AA878D37C1295821
                781C10BD02FA8642B8BF2B17D6E4D7A940A6A127ED0D0476E73C0F513CC9A1AB
                57D1357D3ADA09AE2269F6EE814974C0623310D42C41DD1E1E62AF009F5F447F
                D0878147010C3D19C5C31FF2C1A7BF853ED987E85D350BE10B279F27395EA643
                DA0E742524480694245DD13EB8C37EB8452741DD04F512B40F8F083A48BB1E7E
                1C413416C553EA1555F17608B23908E6A6E0D1A645786CD13D2F53D60CF146F3
                1416A28DE0CD2453D921846871281A4164348A91674F304ABF19F0C54FCBE11F
                217E918E70810C8F7F3B36A9D1C68F8A9052096362A214A2F60D59E09B14E015
                8D705192DDCDF7D1A352C0D3AA80D8F610DE7615BC5A353CED2D50EFD98681AD
                B98895ED41D46A9A7454308D1F763EEA60CD94299217755339D42770687C87C3
                830F28745482ADC953A1499F01DD9A39E8CA498365B30C7DDFE4E3E9CFFB1055
                DC7BF96137A6F1E3BA978C304F746F52A8DEE6607D9F03FF09077732076F4602
                FCB28F30909B8AC182B518F92E0FCF4E1C458C3AFA55C7755CE3174EA8A5053D
                DB0BD13D3B011632C09AC84575EEA152F451B5043F4F41645B3662E74F23E674
                FCA30B27AEBF5D99433A2DFACB8FC1BB3507E29A44F8721231509287A13FCE20
                C677FFEB2B33AEFFF5D29FA8FFF8B7A588FB0BE1ADD97000EE64AA0000000049
                454E44AE426082}
              ParentShowHint = False
              ShowHint = True
              OnClick = BtPararClick
            end
          end
        end
      end
      object TabComp: TTabSheet
        Caption = 'Dados Complementares'
        ImageIndex = 1
        ExplicitLeft = 0
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object gbCadastro: TGroupBox
          Left = 1
          Top = 154
          Width = 768
          Height = 77
          Caption = 'Hist'#243'rico'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label10: TLabel
            Left = 13
            Top = 21
            Width = 77
            Height = 14
            Caption = 'Data de Cria'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = False
            Transparent = True
          end
          object Label11: TLabel
            Left = 127
            Top = 20
            Width = 92
            Height = 14
            Caption = 'Usu'#225'rio de Cria'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = False
            Transparent = True
          end
          object Label12: TLabel
            Left = 291
            Top = 20
            Width = 86
            Height = 14
            Caption = 'Data de Altera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = False
            Transparent = True
          end
          object Label13: TLabel
            Left = 404
            Top = 20
            Width = 101
            Height = 14
            Caption = 'Usu'#225'rio de Altera'#231#227'o'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            ParentShowHint = False
            ShowHint = False
            Transparent = True
          end
          object dbDataCriacao: TDBEdit
            Left = 13
            Top = 36
            Width = 106
            Height = 22
            Color = clBtnFace
            DataField = 'DATACRIACAO'
            DataSource = dmProspect.DSAtendimento
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object dbUsuarioCriacao: TDBEdit
            Left = 127
            Top = 35
            Width = 158
            Height = 22
            Color = clBtnFace
            DataField = 'USUARIOCRIACAO'
            DataSource = dmProspect.DSAtendimento
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object dbDataAlteracao: TDBEdit
            Left = 291
            Top = 35
            Width = 106
            Height = 22
            Color = clBtnFace
            DataField = 'DATAALTERACAO'
            DataSource = dmProspect.DSAtendimento
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object dbUsuarioAlteracao: TDBEdit
            Left = 404
            Top = 35
            Width = 158
            Height = 22
            Color = clBtnFace
            DataField = 'USUARIOALTERACAO'
            DataSource = dmProspect.DSAtendimento
            Enabled = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'Arial'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
        end
        object GroupBox4: TGroupBox
          Left = 0
          Top = 8
          Width = 769
          Height = 137
          Caption = 'Coment'#225'rios'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
          object DBMemo1: TDBMemo
            Left = 8
            Top = 16
            Width = 753
            Height = 113
            DataField = 'COMENTARIOS'
            DataSource = dmProspect.DSAtendimento
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
        end
      end
    end
  end
  object PnlContatos: TJvCaptionPanel
    Left = 322
    Top = 126
    Width = 398
    Height = 293
    Buttons = []
    Caption = 'CONTATOS'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 3
    Visible = False
    object Panel11: TPanel
      Left = 1
      Top = 240
      Width = 382
      Height = 38
      Align = alBottom
      TabOrder = 0
      object btnSairContatos: TJvXPButton
        Left = 307
        Top = 4
        Height = 30
        Hint = 'CRMi|Cancelar Opera'#231#227'o|0'
        CustomHint = dmPrincipal.BalloonHint1
        Caption = 'Sair'
        TabOrder = 0
        Glyph.Data = {
          0B546478504E47496D61676589504E470D0A1A0A0000000D4948445200000010
          0000001008060000001FF3FF610000000467414D410000B18F0BFC6105000001
          FD49444154384FA592DD4B53611CC71F08C16EBCE8FDC2B4394B96BAD9329D29
          2669BB9095A306F38DCD6CAD987A9C3A77105F1843C5C81B4104416A82687813
          D64089E5A603990B7520062148DD75957FC2B7DFB3897AE61104BFF0390FFC9E
          E7FBE1709EC3CE9D1FA21667E5A0220DDFD81A3520E47DB2977281E93934D611
          6A229BB8415C3C551075DF43C8751F7FBF88087FE8089E26308C5E029B642725
          EFDD762C3B35F835F208FF82EF30D1AC09D2582A186733F1B29C20E22A404050
          E3A757873FBE97785374851F3A120CB2765E1C8E0D2604C9AC756AF0AD351FDB
          9E62FCF6D9A4825E26F243DE2D0F5CD10E3823ADE8DB10E18D0D40587F0BD645
          82B0331F8B8E5CC4FA0BB13BD9281550D9B33900FDD26394FA8B50B5540E4340
          0FF38A1142D49E10ACB4E5C16F5761A3478B9D3193EC1B3484CCA80954C312AE
          857DCD1A2FF7C7BA138265C75D7C7E9583884B8309773D44EB33D96FE05C6F49
          149219E9B261DE928DD5F63CCC091568AE2E910A8EDF021528FC71085BB4DDC6
          6C9D02DF1D2AAC8AA578FDE0F24901FD07554369F282AF4D4AF84C19E0A280A0
          854397748D07027E8E5649392EE0F9F83C7D7BC1A280DFA6425BC9553EE56515
          A12432082E4921E40553C6F4AC4FB599FB0B56253ACBAEF16925514E3C24EE10
          A9443CB2029EE917378DF375B7D053719D4FCDC45342C1F78E472A00FB0F8CAD
          6313AC60C0270000000049454E44AE426082}
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSairContatosClick
      end
    end
    object cxGrid1: TcxGrid
      Left = 1
      Top = 25
      Width = 382
      Height = 215
      Align = alClient
      TabOrder = 1
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        DataController.DataSource = dmProspect.DsContatoGeral
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        object cxGrid1DBTableView1NOME: TcxGridDBColumn
          DataBinding.FieldName = 'NOME'
        end
        object cxGrid1DBTableView1FONE: TcxGridDBColumn
          DataBinding.FieldName = 'FONE'
        end
        object cxGrid1DBTableView1EMAIL: TcxGridDBColumn
          DataBinding.FieldName = 'EMAIL'
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
  end
end
