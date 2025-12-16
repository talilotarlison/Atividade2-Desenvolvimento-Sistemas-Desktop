unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  PairSplitter, SQLite3Conn, SQLDB;

type

  { TForm1 }

  TForm1 = class(TForm)
    BtnSalvar: TButton;
    BtnConsultar: TButton;
    BtnEditar: TButton;
    BtnListar: TButton;
    BtnDeletar: TButton;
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
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    MemoLista: TMemo;
    SQLite3Connection1: TSQLite3Connection;
    SQLQuery1: TSQLQuery;
    SQLTransaction1: TSQLTransaction;
    procedure BtnSalvarClick(Sender: TObject);
    procedure BtnConsultarClick(Sender: TObject);
    procedure BtnEditarClick(Sender: TObject);
    procedure BtnListarClick(Sender: TObject);
    procedure BtnDeletarClick(Sender: TObject);
    procedure EditIDChange(Sender: TObject);
    procedure EditPesoChange(Sender: TObject);
    procedure EditStatusChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure Label3Click(Sender: TObject);
    procedure Label4Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure Label7Click(Sender: TObject);
    procedure Label8Click(Sender: TObject);
    procedure LabeledEdit1Change(Sender: TObject);
    procedure MemoListaChange(Sender: TObject);
    procedure PaintBox1Click(Sender: TObject);
    procedure RadioButton1Change(Sender: TObject);
    procedure Splitter1CanOffset(Sender: TObject; var NewOffset: Integer;
      var Accept: Boolean);
    procedure Splitter3CanOffset(Sender: TObject; var NewOffset: Integer;
      var Accept: Boolean);
  private
    procedure LimparCampos;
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

procedure TForm1.Label1Click(Sender: TObject);
begin

end;

procedure TForm1.Label3Click(Sender: TObject);
begin

end;

procedure TForm1.Label4Click(Sender: TObject);
begin

end;

procedure TForm1.Label5Click(Sender: TObject);
begin

end;

procedure TForm1.Label6Click(Sender: TObject);
begin

end;

procedure TForm1.Label7Click(Sender: TObject);
begin

end;

procedure TForm1.Label8Click(Sender: TObject);
begin

end;

procedure TForm1.LabeledEdit1Change(Sender: TObject);
begin

end;

procedure TForm1.MemoListaChange(Sender: TObject);
begin

end;

procedure TForm1.PaintBox1Click(Sender: TObject);
begin

end;

procedure TForm1.RadioButton1Change(Sender: TObject);
begin

end;

procedure TForm1.Splitter1CanOffset(Sender: TObject; var NewOffset: Integer;
  var Accept: Boolean);
begin

end;

procedure TForm1.Splitter3CanOffset(Sender: TObject; var NewOffset: Integer;
  var Accept: Boolean);
begin

end;

procedure TForm1.LimparCampos;
begin
  EditID.Clear;
  EditDesc.Clear;
  EditPeso.Clear;
  EditCepRem.Clear;
  EditCepDest.Clear;
  EditStatus.Clear;

  EditDesc.SetFocus;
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

  ShowMessage('Pedido salvo com sucesso');

  LimparCampos; // limpa após salvar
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
  end
  else
    ShowMessage('Pedido não encontrado');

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

  ShowMessage('Pedido atualizado com sucesso');

  LimparCampos; // limpa após editar
end;

procedure TForm1.BtnListarClick(Sender: TObject);
begin
  MemoLista.Clear;

  SQLQuery1.Close; // IMPORTANTE
  SQLQuery1.SQL.Text := 'SELECT * FROM pedido';
  SQLQuery1.Open;

  while not SQLQuery1.EOF do
  begin
    MemoLista.Lines.Add(
      'ID: ' + SQLQuery1.FieldByName('id').AsString +
      ' | Descrição: ' + SQLQuery1.FieldByName('descricao').AsString +
      ' | Peso: ' + SQLQuery1.FieldByName('peso').AsString
    );
    MemoLista.Lines.Add(
      'CEP Rem: ' + SQLQuery1.FieldByName('cep_rem').AsString +
      ' | CEP Dest: ' + SQLQuery1.FieldByName('cep_dest').AsString +
      ' | Status: ' + SQLQuery1.FieldByName('status').AsString
    );
    MemoLista.Lines.Add('-------------------------------------------------------');

    SQLQuery1.Next;
  end;

  SQLQuery1.Close;
end;

procedure TForm1.BtnDeletarClick(Sender: TObject);
begin
  if EditID.Text = '' then
  begin
    ShowMessage('Informe o ID para deletar');
    Exit;
  end;

  SQLQuery1.Close;
  SQLQuery1.SQL.Text := 'DELETE FROM pedido WHERE id = :i';
  SQLQuery1.Params.ParamByName('i').AsInteger := StrToInt(EditID.Text);
  SQLQuery1.ExecSQL;
  SQLTransaction1.Commit;

  ShowMessage('Pedido deletado com sucesso');

  LimparCampos;
end;

procedure TForm1.EditIDChange(Sender: TObject);
begin

end;

procedure TForm1.EditPesoChange(Sender: TObject);
begin

end;

procedure TForm1.EditStatusChange(Sender: TObject);
begin

end;


end.

