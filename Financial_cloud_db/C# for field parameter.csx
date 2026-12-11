// List of measures to include in the parameter
var measuresToInclude = new[] { "Revenue", "Quantity" };

// Create the parameter table
var paramTable = Model.AddCalculatedTable("ParameterTable");
paramTable.Expression = @"
DATATABLE(
    ""ParameterValue"", STRING,
    {
" + string.Join(",\n", measuresToInclude.Select(m => $@"        {{""{m}""}}")) + @"
    }
)
";

// Add the selected measure
var measuresTable = Model.Tables.FirstOrDefault(t => t.Measures.Any()); // Find a table with measures
if (measuresTable != null)
{
    var selectedMeasure = measuresTable.AddMeasure("SelectedMeasure");
    selectedMeasure.Expression = @"
VAR SelectedParam = SELECTEDVALUE(ParameterTable[ParameterValue])
RETURN
SWITCH(
    SelectedParam,
" + string.Join(",\n", measuresToInclude.Select(m => $@"    ""{m}"", [{m}]")) + @",
    BLANK()
)
";
}
else
{
    throw new Exception("No table with measures found.");
}