// Synthetic example. Provide an approved folder path through a Power Query parameter;
// never hard-code a corporate share, OneDrive URL, or personal path here.
let
    RequiredColumns = {"SyntheticItemKey", "SnapshotDate", "PhysicalQty", "AccountingQty"},
    SourceFolder = Folder.Contents(ApprovedFolderParameter),
    CsvFiles = Table.SelectRows(SourceFolder, each Text.Lower([Extension]) = ".csv"),
    ReadFiles = Table.AddColumn(CsvFiles, "Rows", each
        Csv.Document([Content], [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv])
    ),
    PromoteHeaders = Table.TransformColumns(ReadFiles, {"Rows", each Table.PromoteHeaders(_, [PromoteAllScalars = true])}),
    CheckSchema = Table.AddColumn(PromoteHeaders, "SchemaValid", each
        List.IsEmpty(List.Difference(RequiredColumns, Table.ColumnNames([Rows])))
    ),
    InvalidFiles = Table.SelectRows(CheckSchema, each [SchemaValid] = false),
    ValidFiles = Table.SelectRows(CheckSchema, each [SchemaValid] = true),
    Combined = if Table.RowCount(InvalidFiles) > 0 then
        error "One or more input files do not contain the required columns. Review the synthetic schema contract."
    else
        Table.Combine(ValidFiles[Rows]),
    Typed = Table.TransformColumnTypes(Combined, {
        {"SyntheticItemKey", type text},
        {"SnapshotDate", type date},
        {"PhysicalQty", Int64.Type},
        {"AccountingQty", Int64.Type}
    }, "en-US")
in
    Typed
