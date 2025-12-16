unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls,
  SQLite3Conn, SQLDB;

type

  { TForm1 }

  TForm1 = class(TForm)
    BtnSalvar: TButton;
    BtnConsultar: TButton;
    BtnEditar: TButton;
    EditDesc: TEdit;
    EditPeso: TEdit;
    EditCepRem: TEdit;
    EditCepDest: TEdit;
    EditStatus: TEdit;
    EditID: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    SQLite3Connection1: TSQLite3Connection;
    SQLQuery1: TSQLQuery;
    SQLTransaction1: TSQLTransaction;
    procedure BtnSalvarClick(Sender: TObject);
    procedure BtnConsultarClick(Sender: TObject);
    procedure BtnEditarClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

procedure TForm1.FormCreate(Sender: TObject);
begin
  SQLite3Connection1.DatabaseName := 'entregas.db';
  SQLite3Connection1.Connected := True;
  SQLTransaction1.Active := True;

  SQLQuery1.SQL.Text :=
    'CREATE TABLE IF NOT EXISTS pedido ('+
    'id INTEGER PRIMARY KEY AUTOINCREMENT,'+
    'descricao TEXT, peso REAL, cep_rem TEXT, cep_dest TEXT, status TEXT)';
  SQLQuery1.ExecSQL;
  SQLTransaction1.Commit;
end;

procedure TForm1.BtnSalvarClick(Sender: TObject);
begin
  SQLQuery1.SQL.Text :=
    'INSERT INTO pedido (descricao,peso,cep_rem,cep_dest,status) VALUES ('+
    ':d,:p,:cr,:cd,:s)';
  SQLQuery1.Params.ParamByName('d').AsString := EditDesc.Text;
  SQLQuery1.Params.ParamByName('p').AsFloat := StrToFloat(EditPeso.Text);
  SQLQuery1.Params.ParamByName('cr').AsString := EditCepRem.Text;
  SQLQuery1.Params.ParamByName('cd').AsString := EditCepDest.Text;
  SQLQuery1.Params.ParamByName('s').AsString := EditStatus.Text;
  SQLQuery1.ExecSQL;
  SQLTransaction1.Commit;
  ShowMessage('Pedido salvo');
end;

procedure TForm1.BtnConsultarClick(Sender: TObject);
begin
  SQLQuery1.SQL.Text := 'SELECT * FROM pedido WHERE id=:i';
  SQLQuery1.Params.ParamByName('i').AsInteger := StrToInt(EditID.Text);
  SQLQuery1.Open;
  if not SQLQuery1.EOF then
  begin
    EditDesc.Text := SQLQuery1.FieldByName('descricao').AsString;
    EditPeso.Text := SQLQuery1.FieldByName('peso').AsString;
    EditCepRem.Text := SQLQuery1.FieldByName('cep_rem').AsString;
    EditCepDest.Text := SQLQuery1.FieldByName('cep_dest').AsString;
    EditStatus.Text := SQLQuery1.FieldByName('status').AsString;
  end;
  SQLQuery1.Close;
end;

procedure TForm1.BtnEditarClick(Sender: TObject);
begin
  SQLQuery1.SQL.Text :=
    'UPDATE pedido SET descricao=:d,peso=:p,cep_rem=:cr,cep_dest=:cd,status=:s WHERE id=:i';
  SQLQuery1.Params.ParamByName('i').AsInteger := StrToInt(EditID.Text);
  SQLQuery1.Params.ParamByName('d').AsString := EditDesc.Text;
  SQLQuery1.Params.ParamByName('p').AsFloat := StrToFloat(EditPeso.Text);
  SQLQuery1.Params.ParamByName('cr').AsString := EditCepRem.Text;
  SQLQuery1.Params.ParamByName('cd').AsString := EditCepDest.Text;
  SQLQuery1.Params.ParamByName('s').AsString := EditStatus.Text;
  SQLQuery1.ExecSQL;
  SQLTransaction1.Commit;
  ShowMessage('Pedido atualizado');
end;

end.
