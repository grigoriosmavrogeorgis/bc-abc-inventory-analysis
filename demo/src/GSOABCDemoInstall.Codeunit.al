namespace GMSoft.ABCInventoryAnalysis.Demo;

using System.Environment;

/// <summary>
/// Schedules the demo data for evaluation companies (such as CRONUS) only when the demo app is installed.
/// Other companies are never touched automatically, because the demo writes counting codes to items and SKUs.
/// The work runs as a background task after the install has committed, so a failure in one company (for example a
/// company without items) cannot stop the installation. Codeunit.Run is not allowed here because
/// the install trigger already holds a write transaction.
/// </summary>
codeunit 60011 "GSO ABC Demo Install"
{
    Subtype = Install;
    Access = Internal;

    trigger OnInstallAppPerCompany()
    var
        Company: Record Company;
    begin
        if not Company.Get(CompanyName()) then
            exit;
        if not Company."Evaluation Company" then
            exit;
        TaskScheduler.CreateTask(Codeunit::"GSO ABC Demo Data", 0, true, CompanyName(), CurrentDateTime());
    end;
}
