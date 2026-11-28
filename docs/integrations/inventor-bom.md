# Inventor BOM import reference

For installation and a first publication, start with [Publish from Inventor](inventor/desktop-publishing.md). The sections below contain command and mapping details, including the older individual export commands.

For a complete downloadable CAD example, follow the [Lube Oil System sample](lube-oil-system-sample.md).

For a step-by-step example using existing fittings and a new part, follow the [Inventor assembly and BOM workflow](../workflows/inventor-assembly-bom.md).

MatStream imports drawings and their bills of materials straight from Autodesk Inventor: an iLogic rule exports what Inventor knows, and the [MatStreamConnect](matstream-connect.md) background application hands it to MatStream through an [Import Definition](../features/import-definitions.md). No manual data entry, no Excel round-trip by hand.

```
Inventor drawing
  → iLogic rule (manually, or on save)
      → writes the drawing's iProperties to a metadata JSON file
      → exports the drawing to PDF
      → exports the parts list to Excel
      → MatStreamConnect.exe --publish-drawing  --profile "Inventor Model Item"       … --file <pdf>
      → MatStreamConnect.exe --publish-children --profile "Inventor Parts List" … --bom  <xlsx>
          → MatStream creates or updates the BOM parent from metadata,
            publishes a separate <number>.pdf Drawing document linked under it,
            and upserts the BOM rows as the parent's children
```

For the part or assembly's 3D model, see [Inventor 3D model](inventor-3d-model.md) — a separate, simpler rule.

---

## Prerequisites

1. **MatStreamConnect extracted and started at least once** on the Inventor workstation, logged in to the workspace. The rules find the executable through the registry entry Connect writes on first start.
2. **Import Definitions configured** in MatStream — one for the BOM parent, one for its BOM children (below). A Library **Drawing** category allowing direct file attachment is required for the separate PDF document; Inventor setup provides it. Use matching updated versions of Connect and the tenant API.
3. **iLogic rules deployed** as external rules in Inventor's rule folder.

---

## Commands

MatStreamConnect accepts these publish commands from the command line. Connect need not be visible — a running instance picks the arguments up, shows its window and reports progress in the **Activity** log.

| Command | What it does |
|---|---|
| `--publish-entity` | Creates or updates one entity from the metadata; optionally attaches `--file` to it |
| `--publish-drawing` | Creates or updates the parent from metadata, then publishes `--file` as a separate Drawing document linked under it |
| `--publish-children` | Upserts the rows of an Excel BOM as children of the entity the metadata identifies |
| `--publish-model` | Attaches a GLB as an existing entity's 3D model — see [Inventor 3D model](inventor-3d-model.md) |

| Argument | Used by | Description |
|---|---|---|
| `--profile "<name>"` | entity, drawing, children | Name of the Import Definition — must match exactly |
| `--metadata <path or JSON>` | entity, drawing, children | The iProperties: a path to a JSON file (recommended — no quoting problems) or an inline JSON object |
| `--file "<path>"` | entity, drawing | Entity command: direct attachment. Drawing command: PDF for a separate linked Drawing document named after the file |
| `--bom "<path>"` | children | The Excel parts-list export |
| `--update-latest-version` | children | Update the parent's current version in place instead of creating a new one |

Example:

```
MatStreamConnect.exe --publish-drawing --profile "Inventor Model Item" --metadata "C:\Users\me\AppData\Local\Temp\D-1042_meta.json" --file "C:\Users\me\AppData\Local\Temp\D-1042.pdf"
MatStreamConnect.exe --publish-children --profile "Inventor Parts List" --metadata "C:\Users\me\AppData\Local\Temp\D-1042_meta.json" --bom "C:\Users\me\AppData\Local\Temp\D-1042_BOM.xlsx"
```

The metadata file is a flat JSON object. Its **keys are the source column names** the Import Definition's field mappings expect:

```json
{
  "Part Number": "D-1042",
  "Description": "Skid frame, welded",
  "Revision": "B",
  "Author": "P. van der Meer",
  "Title": "Skid frame",
  "Designer": "",
  "Company": "PM Software",
  "Project": "WF-2023"
}
```

---

## Import Definitions

Two definitions in **Configuration → Import Definitions**:

When **Engineering Project Configuration** is installed before **Inventor Integration** (or both are selected in the same Setup Wizard run), new profiles automatically target **Weld Assembly**, use metadata `Part Number` → system **Name** as the parent search key, and use `STOCK NR` for the Excel child key and Part Number field. Sample data is optional. Standalone Inventor setup retains its Drawing target, Part Number property keys, and `Part Number` Excel heading. Existing profiles are preserved on setup reruns; see the [engineering sample settings](../workflows/inventor-assembly-bom.md#settings-verified-with-the-engineering-sample) to update older profiles.

**Main item / BOM parent** (used by `--publish-drawing`)

| Setting | Value |
|---|---|
| Name | Must match `--profile` exactly, e.g. `Inventor Model Item` |
| Configuration | `MainItem` — the parent created or updated from metadata; existing `File` profiles remain supported |
| Target category | The parent category, e.g. *Weld Assembly* for the engineering sample |
| Field mappings | metadata key → property; one mapping is the **key field** that finds the existing parent on re-publish |

For the engineering sample, map metadata `Part Number` to system **Name** as the parent search key. The BOM stays on `023.713.101`; the PDF is stored on a separate Drawing named `023.713.101.pdf`, linked in the parent's Uses. Re-publishing reuses that document by filename within the Drawing category. A matching PDF left directly on the parent by the old publisher is removed after the separate document is safely published and linked. Other direct attachments are preserved.

**BOM children** (used by `--publish-children`)

| Setting | Value |
|---|---|
| Name | e.g. `Inventor Parts List` |
| Configuration | `ChildrenFromExcel` — locate the parent from the metadata key, then upsert the Excel rows as its children |
| Default child category | *Part* — required unless category assignment rules cover every row; a row that matches neither fails |
| Field mappings | Excel column → property (`Part Number`, `Description`, `QTY`, `Material`, …). Do **not** map `ITEM` (the balloon number) to a part property: it describes the BOM line, and on the part it changes — and creates a new version — whenever the part sits at another position in another drawing |
| Category assignment rules | optional — route rows to different categories by a column value |

!!! note "Configuration names"
    Older documentation and profiles call these `DocumentWithBOM` and `ItemList`. The current names are `File` (or `MainItem` for an entity without a file) and `ChildrenFromExcel`; existing profiles keep working.

---

## The iLogic rules

[Download the complete rules ZIP and follow setup instructions](inventor-downloads.md).

Four external rules in Inventor's rules folder. One does the work per step; `MatStream_PublishDrawing` just runs them in order. They are written for Inventor 2027 and run on older versions too — see [Writing iLogic rules for Inventor 2027](inventor-3d-model.md#writing-ilogic-rules-for-inventor-2027) for the two habits they follow.

| Rule | Does |
|---|---|
| `MatStream_WriteMetadata` | iProperties → `%TEMP%\<drawing>_meta.json` |
| `MatStream_PublishDrawingAsPdf` | metadata → PDF export → `--publish-drawing --profile "Inventor Model Item"` |
| `MatStream_PublishDrawingPartsList` | metadata → parts-list Excel export → `--publish-children --profile "Inventor Parts List"` |
| `MatStream_PublishDrawing` | runs the two above; attach it to **After Save Document** to publish on every save |

The shared helper `FindMatStreamConnectExe` (registry lookup through `WScript.Shell`) is shown on the [MatStreamConnect](matstream-connect-reference.md#calling-connect-from-ilogic) page and repeated in each rule so every rule stands on its own.

### `MatStream_WriteMetadata.iLogicVb`

```vb
Sub Main()
    Dim path As String = WriteMetadata()
End Sub

Function WriteMetadata() As String
    Dim drawingName As String = System.IO.Path.GetFileNameWithoutExtension(ThisDoc.Document.FullFileName)
    Dim tempFolder  As String = System.IO.Path.GetTempPath()
    Return WriteMetadataFile(tempFolder, drawingName)
End Function

Function WriteMetadataFile(tempFolder As String, drawingName As String) As String
    Dim entries As New System.Text.StringBuilder()
    AppendEntry(entries, "Part Number", SafeProperty("Project", "Part Number"))
    AppendEntry(entries, "Description", SafeProperty("Project", "Description"))
    AppendEntry(entries, "Revision",    SafeProperty("Project", "Revision Number"))
    AppendEntry(entries, "Author",      SafeProperty("Summary", "Author"))
    AppendEntry(entries, "Title",       SafeProperty("Summary", "Title"))
    AppendEntry(entries, "Designer",    SafeProperty("Summary", "Manager"))
    AppendEntry(entries, "Company",     SafeProperty("Summary", "Company"))
    AppendEntry(entries, "Project",     SafeProperty("Project", "Project"))

    Dim json As String = "{" & vbCrLf & entries.ToString() & vbCrLf & "}"
    Dim metaPath As String = System.IO.Path.Combine(tempFolder, drawingName & "_meta.json")
    System.IO.File.WriteAllText(metaPath, json, New System.Text.UTF8Encoding(False))
    Return metaPath
End Function

Sub AppendEntry(sb As System.Text.StringBuilder, key As String, value As String)
    If sb.Length > 0 Then sb.Append(",").Append(vbCrLf)
    sb.Append("  """).Append(JsonEscape(key)).Append(""": """).Append(JsonEscape(value)).Append("""")
End Sub

Function SafeProperty(category As String, propName As String) As String
    Try
        Dim raw As Object = iProperties.Value(category, propName)
        Return If(raw Is Nothing, "", raw.ToString())
    Catch
        Return ""
    End Try
End Function

' Backslash, quote and control characters — a multi-line Description would otherwise break the JSON.
Function JsonEscape(s As String) As String
    Return s.Replace("\", "\\").Replace("""", "\""").Replace(vbCr, "").Replace(vbLf, "\n").Replace(vbTab, "\t")
End Function
```

### `MatStream_PublishDrawingAsPdf.iLogicVb`

```vb
Sub Main()
    Dim connectPath As String = FindMatStreamConnectExe()
    If String.IsNullOrWhiteSpace(connectPath) Then Return

    iLogicVb.RunExternalRule("MatStream_WriteMetadata.iLogicVb")

    Dim profileName As String = "Inventor Model Item"
    Dim drawingName As String = System.IO.Path.GetFileNameWithoutExtension(ThisDoc.Document.FullFileName)
    Dim tempFolder  As String = System.IO.Path.GetTempPath()
    Dim metaPath    As String = System.IO.Path.Combine(tempFolder, drawingName & "_meta.json")
    Dim pdfPath     As String = ExportDrawingToPdf(tempFolder, drawingName)

    Dim args As String = "--publish-drawing" &
                         " --profile """ & profileName & """" &
                         " --metadata """ & metaPath & """" &
                         " --file """ & pdfPath & """"

    Shell("""" & connectPath & """ " & args)
End Sub

Function ExportDrawingToPdf(tempFolder As String, drawingName As String) As String
    Dim pdfPath As String = System.IO.Path.Combine(tempFolder, drawingName & ".pdf")
    ThisDoc.Document.SaveAs(pdfPath, True)
    Return pdfPath
End Function

Function FindMatStreamConnectExe() As String
    Dim shellObj As Object = CreateObject("WScript.Shell")
    Dim keys As String() = {"HKCU\Software\MatStream\MatStreamConnect\ExecutablePath", "HKCU\Software\Microsoft\Windows\CurrentVersion\Run\MatStreamConnect"}
    For Each key As String In keys
        Try
            Dim exePath As String = shellObj.RegRead(key).ToString().Trim(""""c)
            If System.IO.File.Exists(exePath) Then Return exePath
        Catch
        End Try
    Next
    MsgBox("Extract and launch MatStreamConnect first.", vbExclamation, "MatStream")
    Return ""
End Function
```

### `MatStream_PublishDrawingPartsList.iLogicVb`

```vb
Sub Main()
    Dim profileName As String = "Inventor Parts List"
    Dim updateLatestVersion As Boolean = False   ' True = update the parent in place, no version bump

    Dim connectPath As String = FindMatStreamConnectExe()
    If String.IsNullOrWhiteSpace(connectPath) Then Return
    If Not DrawingHasPartsList() Then Return

    iLogicVb.RunExternalRule("MatStream_WriteMetadata.iLogicVb")

    Dim drawingName As String = System.IO.Path.GetFileNameWithoutExtension(ThisDoc.Document.FullFileName)
    Dim tempFolder  As String = System.IO.Path.GetTempPath()
    Dim metaPath    As String = System.IO.Path.Combine(tempFolder, drawingName & "_meta.json")
    Dim bomPath     As String = ExportBomToExcel(tempFolder, drawingName)
    If String.IsNullOrWhiteSpace(bomPath) Then Return

    Dim args As String = "--publish-children" &
                         " --profile """ & profileName & """" &
                         " --metadata """ & metaPath & """" &
                         " --bom """ & bomPath & """"
    If updateLatestVersion Then args = args & " --update-latest-version"

    Shell("""" & connectPath & """ " & args)
End Sub

Function DrawingHasPartsList() As Boolean
    For Each sheet As Sheet In ThisDoc.Document.Sheets
        If sheet.PartsLists.Count > 0 Then Return True
    Next
    MsgBox("No parts list found in this drawing. Add a parts list first.", vbExclamation, "MatStream")
    Return False
End Function

Function ExportBomToExcel(tempFolder As String, drawingName As String) As String
    Dim bomPath As String = System.IO.Path.Combine(tempFolder, drawingName & "_BOM.xlsx")
    Dim partsList As PartsList = Nothing
    For Each sheet As Sheet In ThisDoc.Document.Sheets
        If sheet.PartsLists.Count > 0 Then
            partsList = sheet.PartsLists(1)
            Exit For
        End If
    Next
    If partsList Is Nothing Then Return ""

    If System.IO.File.Exists(bomPath) Then System.IO.File.Delete(bomPath)
    partsList.Export(bomPath, PartsListFileFormatEnum.kMicrosoftExcel)
    Return bomPath
End Function

Function FindMatStreamConnectExe() As String
    Dim shellObj As Object = CreateObject("WScript.Shell")
    Dim keys As String() = {"HKCU\Software\MatStream\MatStreamConnect\ExecutablePath", "HKCU\Software\Microsoft\Windows\CurrentVersion\Run\MatStreamConnect"}
    For Each key As String In keys
        Try
            Dim exePath As String = shellObj.RegRead(key).ToString().Trim(""""c)
            If System.IO.File.Exists(exePath) Then Return exePath
        Catch
        End Try
    Next
    MsgBox("Extract and launch MatStreamConnect first.", vbExclamation, "MatStream")
    Return ""
End Function
```

### `MatStream_PublishDrawing.iLogicVb`

```vb
' Canonical drawing rule for desktop Inventor and Vault Inventor Server.
' Test this file on the laptop, then copy the same file to the worker's configured rule path.
Sub Main()
    If ThisDoc.Document.DocumentType <> DocumentTypeEnum.kDrawingDocumentObject Then
        Throw New System.InvalidOperationException("Open a saved Inventor drawing first.")
    End If
    If String.IsNullOrWhiteSpace(ThisDoc.Document.FullFileName) Then
        Throw New System.InvalidOperationException("Save the drawing before publishing.")
    End If
    Dim folder As String = Argument("MatStream.OutputDirectory", System.IO.Path.Combine(System.IO.Path.GetTempPath(), "MatStream", "iLogic", System.Guid.NewGuid().ToString("N")))
    System.IO.Directory.CreateDirectory(folder)
    Dim correlation As String = Argument("MatStream.CorrelationId", System.Guid.NewGuid().ToString("D"))
    Dim action As String = Argument("MatStream.Action", "ExportAndPublish")
    If action <> "Export" AndAlso action <> "Publish" AndAlso action <> "ExportAndPublish" Then
        Throw New System.InvalidOperationException("Unknown MatStream rule action.")
    End If
    If action <> "Publish" AndAlso System.IO.File.Exists(System.IO.Path.Combine(folder,"rule-skip.json")) Then System.IO.File.Delete(System.IO.Path.Combine(folder,"rule-skip.json"))
    If action <> "Publish" Then ExportBundle(folder, correlation)
    If action <> "Publish" AndAlso System.IO.File.Exists(System.IO.Path.Combine(folder,"rule-skip.json")) Then Return
    If action <> "Export" Then PublishBundle(folder, correlation)
End Sub

Function Argument(name As String, fallback As String) As String
    If RuleArguments.Exists(name) Then Return System.Convert.ToString(RuleArguments(name))
    Return fallback
End Function

Function PropertyText(setName As String, name As String) As String
    Return DocumentProperty(ThisDoc.Document, setName, name)
End Function

Function DocumentProperty(document As Document, setName As String, name As String) As String
    Try
        Return System.Convert.ToString(document.PropertySets.Item(setName).Item(name).Value)
    Catch
        Return ""
    End Try
End Function

Function JsonString(value As String) As String
    Dim s As String = If(value, "")
    s = s.Replace("\", "\\").Replace("""", "\""").Replace(vbCr, "\r").Replace(vbLf, "\n").Replace(vbTab, "\t")
    Return """" & s & """"
End Function

Function JsonObject(values As System.Collections.Generic.Dictionary(Of String, String)) As String
    Dim entries As New System.Collections.Generic.List(Of String)
    For Each entry In values
        entries.Add(JsonString(entry.Key) & ":" & JsonString(entry.Value))
    Next
    Return "{" & String.Join(",", entries) & "}"
End Function

Function ComponentMetadata(row As PartsListRow) As System.Collections.Generic.Dictionary(Of String, String)
    Dim result As New System.Collections.Generic.Dictionary(Of String, String)(System.StringComparer.OrdinalIgnoreCase)
    Dim paths As New System.Collections.Generic.HashSet(Of String)(System.StringComparer.OrdinalIgnoreCase)
    Try
        For Each reference As DrawingBOMRow In row.ReferencedRows
            If reference.Custom OrElse reference.Virtual Then Throw New System.InvalidOperationException("No concrete model")
            For Each definition As Object In reference.BOMRow.ComponentDefinitions
                Dim document As Document = definition.Document
                Dim kind As String = If(document.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject, "Assembly", "Part")
                If document.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso document.DocumentType <> DocumentTypeEnum.kPartDocumentObject Then Throw New System.InvalidOperationException("Unsupported component")
                Dim modelType As String = kind
                If document.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject AndAlso System.Convert.ToInt32(definition.Type) = CInt(ObjectTypeEnum.kWeldmentComponentDefinitionObject) Then modelType = "Weld Assembly"
                Dim current As New System.Collections.Generic.Dictionary(Of String, String) From {
                    {"Model Document Type", kind}, {"Model Type", modelType}, {"Model Subtype", document.SubType},
                    {"Model BOM Structure", CType(System.Convert.ToInt32(reference.BOMRow.BOMStructure), BOMStructureEnum).ToString()}}
                For Each entry In current
                    If result.ContainsKey(entry.Key) AndAlso result(entry.Key) <> entry.Value Then Throw New System.InvalidOperationException("Conflicting merged models")
                    result(entry.Key) = entry.Value
                Next
                If result("Model BOM Structure") = "kVariesBOMStructure" Then Throw New System.InvalidOperationException("Conflicting BOM structures")
                paths.Add(document.FullFileName)
            Next
        Next
        If paths.Count = 0 Then Throw New System.InvalidOperationException("No component model")
        Dim quoted As New System.Collections.Generic.List(Of String)
        For Each path In paths
            quoted.Add(JsonString(path))
        Next
        result("Component Model Paths") = "[" & String.Join(",", quoted) & "]"
        result("Component Metadata Status") = "Valid"
    Catch
        result.Clear()
        result("Component Metadata Status") = "Unavailable or ambiguous"
    End Try
    Return result
End Function

Sub ExportBundle(folder As String, correlation As String)
    Dim drawing As DrawingDocument = ThisDoc.Document
    Dim host As Object = drawing.Parent
    If RuleArguments.Exists("MatStream.Inventor") Then host = RuleArguments("MatStream.Inventor")
    Dim stem As String = System.IO.Path.GetFileNameWithoutExtension(drawing.FullFileName)
    Dim pdf As String = System.IO.Path.Combine(folder, stem & ".pdf")
    Dim bom As String = System.IO.Path.Combine(folder, stem & "_BOM.xlsx")
    Dim meta As String = System.IO.Path.Combine(folder, stem & "_meta.json")
    Dim rowPath As String = System.IO.Path.Combine(folder, "parts-list.json")
    Dim metadata As New System.Collections.Generic.Dictionary(Of String, String)
    metadata.Add("Part Number", PropertyText("Design Tracking Properties", "Part Number"))
    metadata.Add("Description", PropertyText("Design Tracking Properties", "Description"))
    metadata.Add("Revision", PropertyText("Inventor Summary Information", "Revision Number"))
    metadata.Add("Author", PropertyText("Inventor Summary Information", "Author"))
    metadata.Add("Title", PropertyText("Inventor Summary Information", "Title"))
    metadata.Add("Company", PropertyText("Inventor Document Summary Information", "Company"))
    metadata.Add("Project", PropertyText("Design Tracking Properties", "Project"))

    Dim parts As PartsList = Nothing
    For Each sheet As Sheet In drawing.Sheets
        For Each candidate As PartsList In sheet.PartsLists
            If parts IsNot Nothing Then Throw New System.InvalidOperationException("Select a drawing with one populated parts list.")
            parts = candidate
        Next
    Next
    If parts Is Nothing OrElse parts.PartsListRows.Count = 0 Then Throw New System.InvalidOperationException("The drawing has no populated parts list.")
    Dim model As Document = parts.ReferencedDocumentDescriptor.ReferencedDocument
    If model Is Nothing OrElse (model.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso model.DocumentType <> DocumentTypeEnum.kPartDocumentObject) Then
        Throw New System.InvalidOperationException("The parts list must identify one saved part or assembly model.")
    End If
    For Each sheet As Sheet In drawing.Sheets
        For Each view As DrawingView In sheet.DrawingViews
            If view.ReferencedDocumentDescriptor IsNot Nothing AndAlso Not String.Equals(view.ReferencedDocumentDescriptor.ReferencedDocument.FullFileName, model.FullFileName, System.StringComparison.OrdinalIgnoreCase) Then
                Throw New System.InvalidOperationException("Drawings referencing multiple root models need an explicit publishing policy.")
            End If
        Next
    Next
    If SkipUnidentifiedModel(model, folder, correlation, "Drawing") Then Return
    If String.IsNullOrWhiteSpace(metadata("Part Number")) Then Throw New System.InvalidOperationException("The drawing's Part Number is missing.")
    metadata.Add("Drawing Part Number", metadata("Part Number"))
    metadata.Add("Drawing Revision", metadata("Revision"))
    metadata.Add("Model File Path", model.FullFileName)
    metadata.Add("Model Part Number", DocumentProperty(model, "Design Tracking Properties", "Part Number"))
    metadata.Add("Model Revision", DocumentProperty(model, "Inventor Summary Information", "Revision Number"))
    metadata.Add("Model Document Type", If(model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject, "Assembly", "Part"))
    Dim modelType As String = metadata("Model Document Type")
    If model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject AndAlso System.Convert.ToInt32(CType(model, Object).ComponentDefinition.Type) = CInt(ObjectTypeEnum.kWeldmentComponentDefinitionObject) Then modelType = "Weld Assembly"
    metadata.Add("Model Type", modelType)
    metadata.Add("Model Subtype", model.SubType)
    metadata.Add("Model BOM Structure", CType(System.Convert.ToInt32(CType(model, Object).ComponentDefinition.BOMStructure), BOMStructureEnum).ToString())
    If String.IsNullOrWhiteSpace(metadata("Model Part Number")) Then Throw New System.InvalidOperationException("The referenced model's Part Number is missing.")
    metadata("Part Number") = metadata("Model Part Number")
    metadata("Stock Number") = DocumentProperty(model, "Design Tracking Properties", "Stock Number")
    metadata("Description") = DocumentProperty(model, "Design Tracking Properties", "Description")
    metadata("Company") = DocumentProperty(model, "Inventor Document Summary Information", "Company")
    Dim titles As New System.Collections.Generic.HashSet(Of String)(System.StringComparer.OrdinalIgnoreCase)
    For Each column As PartsListColumn In parts.PartsListColumns
        If Not titles.Add(column.Title) Then Throw New System.InvalidOperationException("Parts-list column headings must be unique.")
    Next
    Dim rows As New System.Collections.Generic.List(Of String)
    For Each row As PartsListRow In parts.PartsListRows
        Dim values As New System.Collections.Generic.Dictionary(Of String, String)
        For index As Integer = 1 To parts.PartsListColumns.Count
            values.Add(parts.PartsListColumns.Item(index).Title, System.Convert.ToString(row.Item(index).Value))
        Next
        For Each entry In ComponentMetadata(row)
            values(entry.Key) = entry.Value
        Next
        rows.Add(JsonObject(values))
    Next
    Dim translator As TranslatorAddIn = host.ApplicationAddIns.ItemById("{0AC6FD96-2F4D-42CE-8BE0-8AEA580399E4}")
    If Not translator.Activated Then translator.Activate()
    Dim context As TranslationContext = host.TransientObjects.CreateTranslationContext()
    context.Type = IOMechanismEnum.kFileBrowseIOMechanism
    Dim options As NameValueMap = host.TransientObjects.CreateNameValueMap()
    If translator.HasSaveCopyAsOptions(drawing, context, options) Then options.Value("Sheet_Range") = PrintRangeEnum.kPrintAllSheets
    Dim medium As DataMedium = host.TransientObjects.CreateDataMedium()
    medium.FileName = pdf
    translator.SaveCopyAs(drawing, context, options, medium)
    If System.IO.File.Exists(bom) Then System.IO.File.Delete(bom)
    parts.Export(bom, PartsListFileFormatEnum.kMicrosoftExcel)
    System.IO.File.WriteAllText(meta, JsonObject(metadata), New System.Text.UTF8Encoding(False))
    System.IO.File.WriteAllText(rowPath, "[" & String.Join(",", rows) & "]", New System.Text.UTF8Encoding(False))

    Dim bundle As New System.Collections.Generic.Dictionary(Of String, String)
    bundle.Add("CorrelationId", correlation)
    bundle.Add("MetadataPath", meta)
    bundle.Add("PdfPath", pdf)
    bundle.Add("BomPath", bom)
    bundle.Add("PartsListPath", rowPath)
    bundle.Add("MetadataProfile", ModelImportProfileName())
    bundle.Add("BomProfile", BomImportProfileName())
    bundle.Add("ExecutingUserEmail", Argument("MatStream.ExecutingUserEmail", ""))
    bundle.Add("VaultContextPath", Argument("MatStream.VaultContextPath", ""))
    Dim validationOnly As Boolean = False
    Dim json As String = JsonObject(bundle)
    json = json.Substring(0, json.Length - 1) & ",""SchemaVersion"":1,""ValidateOnly"":" & validationOnly.ToString().ToLowerInvariant() & "}"
    System.IO.File.WriteAllText(System.IO.Path.Combine(folder, "rule-bundle.json"), json, New System.Text.UTF8Encoding(False))
End Sub

Function Quote(value As String) As String
    If value.Contains("""") OrElse value.Contains(vbCr) OrElse value.Contains(vbLf) Then Throw New System.InvalidOperationException("Invalid command argument.")
    Return """" & value & """"
End Function

Function ConnectExecutable() As String
    Dim configured As String = Argument("MatStream.ConnectExecutable", "")
    If Not String.IsNullOrWhiteSpace(configured) Then Return configured
    ' iLogic 2025 does not automatically reference Microsoft.Win32.Registry.
    ' Resolve the runtime type so the same rule also works without extra AddReference paths.
    Dim registryType As System.Type = System.Type.GetType("Microsoft.Win32.Registry, Microsoft.Win32.Registry", False)
    If registryType Is Nothing Then registryType = System.Type.GetType("Microsoft.Win32.Registry, mscorlib", True)
    Dim path As Object = registryType.GetMethod("GetValue", New System.Type() {GetType(String), GetType(String), GetType(Object)}).Invoke(Nothing,
        New Object() {"HKEY_CURRENT_USER\Software\MatStream\MatStreamConnect", "ExecutablePath", Nothing})
    If path Is Nothing Then Throw New System.InvalidOperationException("Launch MatStream Connect first, or configure its executable path.")
    Return path.ToString().Trim(""""c)
End Function

Sub PublishBundle(folder As String, correlation As String)
    Dim bundle As String = System.IO.Path.Combine(folder, "rule-bundle.json")
    Dim result As String = System.IO.Path.Combine(folder, "rule-result.json")
    If System.IO.File.Exists(result) Then System.IO.File.Delete(result)
    Dim unattended As Boolean = False
    Boolean.TryParse(Argument("MatStream.Unattended", "False"), unattended)
    Dim command As String = If(unattended, "--headless-bundle ", "--publish-bundle ") & Quote(bundle) & " --result " & Quote(result)
    Dim start As New System.Diagnostics.ProcessStartInfo(ConnectExecutable(), command)
    start.UseShellExecute = False
    start.CreateNoWindow = True
    start.WindowStyle = System.Diagnostics.ProcessWindowStyle.Hidden
    Using process As System.Diagnostics.Process = System.Diagnostics.Process.Start(start)
        If unattended AndAlso Not process.WaitForExit(330000) Then
            process.Kill()
            Throw New System.TimeoutException("MatStream Connect publishing timed out.")
        End If
        If unattended AndAlso process.ExitCode <> 0 Then Throw New System.InvalidOperationException("MatStream Connect rejected the rule bundle. Inspect rule-result.json and the worker log.")
        Dim watch As System.Diagnostics.Stopwatch = System.Diagnostics.Stopwatch.StartNew()
        While Not System.IO.File.Exists(result)
            If watch.Elapsed.TotalMinutes > 6 Then Throw New System.TimeoutException("MatStream Connect did not return a completed result.")
            System.Threading.Thread.Sleep(100)
        End While
    End Using
    Dim response As String = System.IO.File.ReadAllText(result)
    If Not System.Text.RegularExpressions.Regex.IsMatch(response, """CorrelationId""\s*:\s*""" & System.Text.RegularExpressions.Regex.Escape(correlation) & """") OrElse
        Not System.Text.RegularExpressions.Regex.IsMatch(response, """Success""\s*:\s*true") Then
        Throw New System.InvalidOperationException("MatStream Connect returned a failed or mismatched publication result.")
    End If
End Sub

' Strict reads: an inaccessible property is an error, not an intentional empty identity.
Function SkipUnidentifiedModel(model As Document, folder As String, correlation As String, operation As String) As Boolean
    Dim partNumber As String = System.Convert.ToString(model.PropertySets.Item("Design Tracking Properties").Item("Part Number").Value)
    Dim stockNumber As String = System.Convert.ToString(model.PropertySets.Item("Design Tracking Properties").Item("Stock Number").Value)
    Return WriteSkipResult(folder, correlation, operation, partNumber, stockNumber)
End Function

Function WriteSkipResult(folder As String, correlation As String, operation As String, partNumber As String, stockNumber As String) As Boolean
    If Not String.IsNullOrWhiteSpace(partNumber) OrElse Not String.IsNullOrWhiteSpace(stockNumber) Then Return False
    Dim validationOnly As Boolean = False
    Dim values As New System.Collections.Generic.Dictionary(Of String,String) From {
        {"CorrelationId",correlation},{"Operation",operation},{"PartNumber",""},{"StockNumber",""},
        {"Message","Skipped: both Part Number and Stock Number are empty."}}
    Dim json As String = JsonObject(values)
    json = json.Substring(0,json.Length-1) & ",""SchemaVersion"":1,""ValidationOnly"":" & validationOnly.ToString().ToLowerInvariant() & "}"
    System.IO.File.WriteAllText(System.IO.Path.Combine(folder,"rule-skip.json"),json,New System.Text.UTF8Encoding(False))
    System.Diagnostics.Trace.WriteLine("Skipped: both Part Number and Stock Number are empty.")
    Return True
End Function

' Import Profile selection belongs to this tested rule (desktop and Job Processor).
Function ModelImportProfileName() As String
    Return "Inventor Model Item"
End Function

Function BomImportProfileName() As String
    Return "Inventor Parts List"
End Function
```

### `MatStream_Publish3DModel.iLogicVb`

Run on a part or assembly; documented in [Inventor 3D model](inventor-3d-model.md).

---

## Reading the result

Everything Connect does appears in its **Activity** log:

```
[publish-drawing] Profile: Inventor Model Item
[publish-drawing] Profile resolved (id: 12)
[publish-drawing] Update: Drawing D-1042 updated
[publish-drawing] Publishing drawing document: D-1042.pdf
[publish-drawing] ✔ Drawing document 501 linked to parent 500
[publish-children] Profile: Inventor Parts List
[publish-children] BOM: D-1042_BOM.xlsx
[publish-children] ✔ 3 inserted, 9 updated, 0 errors
```

Warnings (`⚠`) list rows the category rules could not place or values that did not map; row errors (`❌ Row 7 (…)`) name the offending Excel row and key.

---

## Troubleshooting

| Symptom | Cause / fix |
|---|---|
| Rule: *MatStreamConnect is not installed or has not been started at least once* | The registry `Run` entry is missing. Start Connect once; it registers itself. |
| Rule compile error: *'Path' is ambiguous* / *'Registry' is not a member of 'Microsoft.Win32'* | Inventor 2027 iLogic — see [Writing iLogic rules for Inventor 2027](inventor-3d-model.md#writing-ilogic-rules-for-inventor-2027). |
| Log: *Import profile 'X' not found* | `--profile` does not match an Import Definition name (case-insensitive, but exact). |
| Log: *401* or *Session expired* | Open Connect's window and log in again. |
| Children published but the parent was not found | The metadata key the BOM profile uses to locate the parent does not match the drawing's key field — check both profiles' field mappings. |
| Nothing inserted, no error | The parts list export was empty; check the drawing has a parts list with rows. |
| Row error: *Could not determine Library Definition category* | The BOM profile has no **Default child category** and no category assignment rule matched the row. Set the default (e.g. *Part*). |
| Row error: *Not linked to the parent: …* | The part was created or updated in the Library, but the drawing's lifecycle state does not allow its BOM to change. Move the drawing to an editable state and publish again. |
| Warning: *rows missing from this BOM were NOT unlinked* | At least one row failed, so MatStream did not remove old BOM lines this time — a failed row would otherwise look removed. Fix the row errors and publish again. |

---

## Related

- [MatStreamConnect](matstream-connect.md) — installation, configuration, all commands
- [Import Definitions](../features/import-definitions.md) — field mappings and category rules
- [Inventor 3D model](inventor-3d-model.md) — the 3D model rule
