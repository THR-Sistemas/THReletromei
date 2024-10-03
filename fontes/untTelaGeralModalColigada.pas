unit untTelaGeralModalColigada;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, untBaseTelaGeralModal, dxGDIPlusClasses,
  JvExControls, JvXPCore, JvXPButtons, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.StdCtrls,
  JvDBLookup;

type
  TfrmTelaGeralModalColigada = class(TfrmBaseTelaGeralModal)
    lcbNomeColigada: TJvDBLookupCombo;
    lcbCodColigada: TJvDBLookupCombo;
    Label1: TLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTelaGeralModalColigada: TfrmTelaGeralModalColigada;

implementation

{$R *.dfm}

end.
