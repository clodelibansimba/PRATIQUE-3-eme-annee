program Proj_Simplex;

uses
  Vcl.Forms,
  Simplex_UI in 'Simplex_UI.pas' {MainFrm},
  ST_TypesVars in 'ST_TypesVars.pas',
  CalcUnit in 'CalcUnit.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TMainFrm, MainFrm);
  Application.Run;
end.
