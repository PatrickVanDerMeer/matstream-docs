# Inventor BOM import reference

For installation and a first publication, start with [Publish from Inventor](inventor/desktop-publishing.md). The sections below contain command and mapping details, including the older individual export commands.

For a complete downloadable CAD example, follow the [Inventor CAD sample](inventor-cad-sample.md).

For parent/component classification, updating existing categories and converting an assembly to a weldment, see [Model and BOM classification](inventor/classification.md), including the data-flow infographic and the verified Header example.

For a step-by-step example using existing fittings and a new part, follow the [Inventor assembly and BOM workflow](../workflows/inventor-assembly-bom.md).

MatStream imports drawings and their bills of materials straight from Autodesk Inventor: an iLogic rule exports what Inventor knows, and the [MatStreamConnect](matstream-connect.md) background application hands it to MatStream through an [Import Definition](../features/import-definitions.md). No manual data entry, no Excel round-trip by hand.

`MatStream_PublishDrawing` always exports a PDF and metadata, then uses **Inventor Drawing** to find or create the PDF document by its full filename across Library and Explorer.

When a parts list exists, the rule also exports XLSX and row metadata. **Inventor Parts List** finds or creates the referenced model parent and upserts its BOM. Connect links the already matched PDF document to that parent. You do not need to create the model manually or run `MatStream_PublishModel` first.

One populated parts list identifying one saved model is required for BOM publishing. Empty or multiple parts lists report an error. Without a parts list, only the PDF document is published and no model is required. Manage seeds both profiles and preserves administrator customizations on setup reruns.

For the part or assembly's 3D model, see [Inventor 3D model](inventor-3d-model.md) — a separate, simpler rule.

---

## Prerequisites

1. **MatStreamConnect extracted and started at least once** on the Inventor workstation, logged in to the workspace. The rules find the executable through the registry entry Connect writes on first start.
2. **Import Definitions configured** in MatStream — Inventor Drawing for the PDF, Inventor Parts List for its model parent and BOM (below). A Library **Drawing** category allowing direct file attachment is required for the separate PDF document; Inventor setup provides it. Use matching updated versions of Connect and the tenant API.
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
MatStreamConnect.exe --publish-entity --profile "Inventor Drawing" --metadata "C:\Users\me\AppData\Local\Temp\D-1042_meta.json" --file "C:\Users\me\AppData\Local\Temp\D-1042.pdf"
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

**Inventor Drawing** uses Main Item (metadata), the Drawing category, and `PDF File Name` → **Name**. Lookup searches Library and Explorer for the full unique filename. Its mappings use drawing-specific metadata: `Drawing Part Number`, `Title Description`, and `Drawing Revision`.

**Inventor Parts List** uses Parts List (children of a parent). Lookup searches Library and Explorer by model `Part Number` → **Name**. This exact match keeps a model such as `ITM-00001` separate from its drawing `ITM-00001.pdf`. Vault Copy Design updates Part Number automatically. No match creates the parent using the selected category and classification automations. Unresolved multiple matches fail.

Parent mappings use `Part Number` → Name, `Part Number` → Reference Name, `Model Description` → Description, `Model Company` → Manufacturer and `Model Revision` → Revision Number. New parent category defaults to the installed model category (Weld Assembly when available, otherwise Assembly). Classification automations can select Part, Assembly or Weld Assembly from the model metadata. Existing categories remain unchanged by default.

BOM children match `STOCK NR` → Name. Defaults map `DESCRIPTION`, `MATERIAL`, `QTY` and `POS` to Description, Material, quantity and the parent-specific BOM position. New children default to Part. Administrators can change these settings in Lookup, Mappings and Automations.

Successful BOM imports synchronize the rows previously imported by that profile. Missing owned rows are unlinked; unrelated supporting documents and other Uses links are preserved. Failed rows prevent cleanup. Repeated imports reuse the matched parent, components and drawing document.

---

## The iLogic rules

[Download the complete rules ZIP and follow setup instructions](inventor-downloads.md).

The download contains four external rules; MatStream_PublishDrawing handles drawing publishing automatically. PDF-only publishing needs no parts list; the BOM route requires one populated parts list identifying one saved model. Both profiles are seeded by Manage and remain configurable in Import Profiles. Use `MatStream_PublishModel` for models and `MatStream_PublishDrawing` for the shared drawing workflow. To prepare an import-profile metadata template without publishing, run `MatStream_WriteMetadata`.

| Rule | Does |
|---|---|
| `MatStream_WriteMetadata` | Same model/drawing JSON as the publishing rules; JSON Save As dialog starts in `%TEMP%` and suggests `<document name>_meta.json` |
| `MatStream_PublishModel` | Creates/updates model metadata, then publishes thumbnail and GLB using their dedicated profiles |
| `MatStream_PublishGLBModel` | Publishes only a GLB to an item already created manually or by `MatStream_PublishModel` |
| `MatStream_PublishDrawing` | Automatically detects the parts list: no list means PDF + drawing metadata; an existing list adds the model/PDF/BOM workflow |

The metadata builder is embedded in the model, drawing and metadata-only rules so they produce the same fields without requiring a separate helper file at runtime. Each rule's opening comments describe its prerequisites.

### `MatStream_WriteMetadata.iLogicVb`

```vb
' ============================================================================
' iLogic rule: MatStream_WriteMetadata
'
' Purpose: save source metadata JSON for upload into a MatStream import profile.
' Uses the SAME metadata builders as MatStream_PublishModel / MatStream_PublishDrawing.
' Requires a saved Inventor part, assembly or drawing. Drawing metadata is detected automatically:
' Inventor Drawing uses drawing metadata with the full PDF filename; no parts list required.
' Inventor Parts List requires one populated parts list identifying one saved model.
' The same parts-list detection is used by publishing. Empty/multiple parts lists report an error.
' Run directly: a JSON Save As dialog starts in the user's temp folder with
' <document name>_meta.json selected. Choose any writable folder; Cancel writes nothing.
' Upload the saved JSON under Profile > Source metadata in the relevant import profile.
' Legacy callers pass MatStream.MetadataPrompt=False to retain their automatic temp export.
' MatStream.MetadataPath optionally supplies an explicit full JSON output path.
' Connect and an existing MatStream item are not required. This rule exports JSON only:
' no PDF/BOM/thumbnail/GLB export, model save, Vault checkout or publication.
' ============================================================================

Sub Main()
    Dim path As String = WriteMetadata()
End Sub

Function WriteMetadata(Optional promptDialog As Object = Nothing) As String
    Dim document As Object = ThisDoc.Document
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = MetadataForDocument(document)
    If metadata Is Nothing Then Return ""
    Dim stem As String = System.IO.Path.GetFileNameWithoutExtension(document.FullFileName)
    Dim prompt As Boolean = True
    If RuleArguments.Exists("MatStream.MetadataPrompt") Then prompt = System.Convert.ToBoolean(RuleArguments("MatStream.MetadataPrompt"))
    Dim path As String = ""
    If RuleArguments.Exists("MatStream.MetadataPath") Then path = System.Convert.ToString(RuleArguments("MatStream.MetadataPath"))
    If String.IsNullOrWhiteSpace(path) Then
        path = System.IO.Path.Combine(System.IO.Path.GetTempPath(), stem & "_meta.json")
        If prompt Then path = ChooseMetadataJsonPath(path, promptDialog)
    End If
    If String.IsNullOrWhiteSpace(path) Then Return ""
    SaveSourceMetadataJson(path, SourceMetadataJson(metadata))
    If prompt Then MsgBox("Source metadata saved to:" & vbCrLf & path & vbCrLf & vbCrLf & "Upload this JSON under Profile > Source metadata in the import profile.", vbInformation, "MatStream source metadata")
    Return path
End Function

Function MetadataForDocument(document As Object) As System.Collections.Generic.Dictionary(Of String, String)
    If document Is Nothing OrElse String.IsNullOrWhiteSpace(document.FullFileName) Then Throw New System.InvalidOperationException("Open a saved Inventor part, assembly or drawing first.")
    If document.DocumentType = DocumentTypeEnum.kDrawingDocumentObject Then
        Return AutoDrawingSourceMetadata(document)
    End If
    If document.DocumentType <> DocumentTypeEnum.kPartDocumentObject AndAlso document.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject Then Throw New System.InvalidOperationException("Source metadata supports Inventor parts, assemblies and drawings.")
    Dim vaultState As String = ""
    If RuleArguments.Exists("MatStream.VaultState") Then vaultState = System.Convert.ToString(RuleArguments("MatStream.VaultState"))
    Return ModelSourceMetadata(document, vaultState)
End Function

Function ChooseMetadataJsonPath(defaultPath As String, Optional dialog As Object = Nothing) As String
    ' Load the desktop dialog at runtime: no additional Inventor AddReference paths are needed.
    If dialog Is Nothing Then dialog = System.Activator.CreateInstance(System.Type.GetType("System.Windows.Forms.SaveFileDialog, System.Windows.Forms", True))
    Try
        dialog.Title = "Save source metadata JSON for MatStream"
        dialog.Filter = "JSON metadata (*.json)|*.json"
        dialog.DefaultExt = "json"
        dialog.AddExtension = True
        dialog.OverwritePrompt = True
        dialog.CheckPathExists = True
        dialog.RestoreDirectory = True
        dialog.InitialDirectory = System.IO.Path.GetDirectoryName(defaultPath)
        dialog.FileName = System.IO.Path.GetFileName(defaultPath)
        If CInt(dialog.ShowDialog()) <> 1 Then Return ""
        Return System.Convert.ToString(dialog.FileName)
    Finally
        CType(dialog, System.IDisposable).Dispose()
    End Try
End Function

Function WriteMetadataFile(tempFolder As String, drawingName As String) As String
    Dim path As String = System.IO.Path.Combine(tempFolder, drawingName & "_meta.json")
    SaveSourceMetadataJson(path, SourceMetadataJson(MetadataForDocument(ThisDoc.Document)))
    Return path
End Function

Sub SaveSourceMetadataJson(path As String, json As String)
    If Not System.IO.Path.IsPathRooted(path) OrElse Not String.Equals(System.IO.Path.GetExtension(path), ".json", System.StringComparison.OrdinalIgnoreCase) Then Throw New System.InvalidOperationException("Choose a full output path ending in .json.")
    System.IO.File.WriteAllText(path, json, New System.Text.UTF8Encoding(False))
End Sub

' BEGIN shared source metadata (embedded to keep each external rule self-contained).
Function SourceProperty(document As Object, setName As String, name As String) As String
    Try
        Return System.Convert.ToString(document.PropertySets.Item(setName).Item(name).Value)
    Catch
        Return ""
    End Try
End Function

Function CommonSourceMetadata(document As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Return New System.Collections.Generic.Dictionary(Of String, String) From {
        {"Part Number", SourceProperty(document, "Design Tracking Properties", "Part Number")},
        {"Description", SourceProperty(document, "Design Tracking Properties", "Description")},
        {"Revision", SourceProperty(document, "Inventor Summary Information", "Revision Number")},
        {"Author", SourceProperty(document, "Inventor Summary Information", "Author")},
        {"Title", SourceProperty(document, "Inventor Summary Information", "Title")},
        {"Company", SourceProperty(document, "Inventor Document Summary Information", "Company")},
        {"Project", SourceProperty(document, "Design Tracking Properties", "Project")}}
End Function

Sub AddModelSourceMetadata(metadata As System.Collections.Generic.Dictionary(Of String, String), model As Object)
    If model Is Nothing OrElse (model.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso model.DocumentType <> DocumentTypeEnum.kPartDocumentObject) OrElse String.IsNullOrWhiteSpace(model.FullFileName) Then
        Throw New System.InvalidOperationException("Select a saved Inventor part or assembly model.")
    End If
    metadata.Add("Model File Path", model.FullFileName)
    metadata.Add("Model Part Number", SourceProperty(model, "Design Tracking Properties", "Part Number"))
    metadata.Add("Model Revision", SourceProperty(model, "Inventor Summary Information", "Revision Number"))
    Dim kind As String = If(model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject, "Assembly", "Part")
    metadata.Add("Model Document Type", kind)
    If model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject AndAlso System.Convert.ToInt32(model.ComponentDefinition.Type) = CInt(ObjectTypeEnum.kWeldmentComponentDefinitionObject) Then kind = "Weld Assembly"
    metadata.Add("Model Type", kind)
    metadata.Add("Model Subtype", model.SubType)
    metadata.Add("Model BOM Structure", CType(System.Convert.ToInt32(model.ComponentDefinition.BOMStructure), BOMStructureEnum).ToString())
End Sub

Function ModelSourceMetadata(model As Object, vaultState As String) As System.Collections.Generic.Dictionary(Of String, String)
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = CommonSourceMetadata(model)
    metadata.Add("Stock Number", SourceProperty(model, "Design Tracking Properties", "Stock Number"))
    AddModelSourceMetadata(metadata, model)
    metadata.Add("Vault State", vaultState)
    Return metadata
End Function

Function FindDrawingPartsList(drawing As Object) As Object
    Dim parts As Object = Nothing
    For Each sheet As Object In drawing.Sheets
        For Each candidate As Object In sheet.PartsLists
            If parts IsNot Nothing Then Throw New System.InvalidOperationException("Select a drawing with one populated parts list.")
            parts = candidate
        Next
    Next
    If parts IsNot Nothing AndAlso parts.PartsListRows.Count = 0 Then Throw New System.InvalidOperationException("The drawing has an empty parts list. Fill it before publishing.")
    Return parts
End Function

Function MetadataPartsList(drawing As Object) As Object
    Dim parts As Object = FindDrawingPartsList(drawing)
    If parts Is Nothing Then Throw New System.InvalidOperationException("The drawing has no populated parts list.")
    Return parts
End Function

Function DrawingProfileForDocument(drawing As Object) As String
    FindDrawingPartsList(drawing) ' Validate the optional parts list before export.
    Return "Inventor Drawing"
End Function

Function AutoDrawingSourceMetadata(drawing As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Dim parts As Object = FindDrawingPartsList(drawing)
    If parts Is Nothing Then Return DrawingPdfSourceMetadata(drawing)
    Return DrawingSourceMetadata(drawing, MetadataDrawingModel(drawing, parts))
End Function

Function MetadataDrawingModel(drawing As Object, parts As Object) As Object
    Dim model As Object = parts.ReferencedDocumentDescriptor.ReferencedDocument
    If model Is Nothing OrElse (model.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso model.DocumentType <> DocumentTypeEnum.kPartDocumentObject) Then
        Throw New System.InvalidOperationException("The parts list must identify one saved part or assembly model.")
    End If
    For Each sheet As Object In drawing.Sheets
        For Each view As Object In sheet.DrawingViews
            If view.ReferencedDocumentDescriptor IsNot Nothing AndAlso Not String.Equals(view.ReferencedDocumentDescriptor.ReferencedDocument.FullFileName, model.FullFileName, System.StringComparison.OrdinalIgnoreCase) Then
                Throw New System.InvalidOperationException("Drawings referencing multiple root models need an explicit publishing policy.")
            End If
        Next
    Next
    Return model
End Function

Function DrawingPdfSourceMetadata(drawing As Object) As System.Collections.Generic.Dictionary(Of String, String)
    If drawing Is Nothing OrElse String.IsNullOrWhiteSpace(drawing.FullFileName) Then Throw New System.InvalidOperationException("Open a saved Inventor drawing first.")
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = CommonSourceMetadata(drawing)
    metadata("PDF File Name") = System.IO.Path.GetFileNameWithoutExtension(drawing.FullFileName) & ".pdf"
    metadata("Drawing Part Number") = metadata("Part Number")
    metadata("Drawing Revision") = metadata("Revision")
    Return metadata
End Function

Function DrawingSourceMetadata(drawing As Object, model As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = DrawingPdfSourceMetadata(drawing)
    If String.IsNullOrWhiteSpace(metadata("Part Number")) Then Throw New System.InvalidOperationException("The drawing's Part Number is missing.")
    AddModelSourceMetadata(metadata, model)
    If String.IsNullOrWhiteSpace(metadata("Model Part Number")) Then Throw New System.InvalidOperationException("The referenced model's Part Number is missing.")
    metadata("Part Number") = metadata("Model Part Number")
    metadata("Stock Number") = SourceProperty(model, "Design Tracking Properties", "Stock Number")
    metadata("Model Description") = SourceProperty(model, "Design Tracking Properties", "Description")
    metadata("Model Company") = SourceProperty(model, "Inventor Document Summary Information", "Company")
    metadata("Model Title") = SourceProperty(model, "Inventor Summary Information", "Title")
    Return metadata
End Function

Function SourceMetadataJson(metadata As System.Collections.Generic.Dictionary(Of String, String)) As String
    Dim entries As New System.Collections.Generic.List(Of String)
    For Each entry In metadata
        entries.Add(SourceJsonString(entry.Key) & ":" & SourceJsonString(entry.Value))
    Next
    Return "{" & String.Join(",", entries) & "}"
End Function

Function SourceJsonString(value As String) As String
    Dim text As New System.Text.StringBuilder("""")
    For Each character As Char In If(value, "")
        Select Case character
            Case """"c : text.Append("\""")
            Case "\"c : text.Append("\\")
            Case Else
                If AscW(character) >= 0 AndAlso AscW(character) < 32 Then
                    text.Append("\u").Append(AscW(character).ToString("x4"))
                Else
                    text.Append(character)
                End If
        End Select
    Next
    Return text.Append("""").ToString()
End Function
' END shared source metadata.
```

### `MatStream_PublishDrawing.iLogicVb`

```vb
' ============================================================================
' iLogic rule: MatStream_PublishDrawing
'
' Purpose: automatically publish the saved drawing PDF and its metadata; include its
' parts-list BOM whenever a parts list exists. There is no profile-selection dialog.
' Inventor Drawing always finds/creates the PDF document by its full filename.
' When a parts list exists, Inventor Parts List finds/creates the referenced model
' parent and upserts its BOM. The PDF document is linked to that model parent.
' One populated parts list identifying one saved model is required for BOM publishing.
' Empty or multiple parts lists report an error rather than silently omit BOM data.
' Connect must be signed into the intended workspace with the required profiles enabled.
' Lookup, mappings, categories and no-match behavior remain configurable in MatStream.
' Default ExportAndPublish writes artifacts beneath the user temp folder.
' Action=Export prepares artifacts only; Action=Publish sends an existing bundle.
' Native CAD files are not uploaded, saved or checked out from Vault.
' ============================================================================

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
    Dim selectedProfile As String = DrawingProfileForDocument(drawing)
    Dim withPartsList As Boolean = FindDrawingPartsList(drawing) IsNot Nothing
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String)
    Dim parts As PartsList = Nothing
    Dim rows As New System.Collections.Generic.List(Of String)
    If withPartsList Then
        parts = MetadataPartsList(drawing)
        Dim model As Document = MetadataDrawingModel(drawing, parts)
        If SkipUnidentifiedModel(model, folder, correlation, "Drawing") Then Return
        metadata = DrawingSourceMetadata(drawing, model)
        Dim titles As New System.Collections.Generic.HashSet(Of String)(System.StringComparer.OrdinalIgnoreCase)
        For Each column As PartsListColumn In parts.PartsListColumns
            If Not titles.Add(column.Title) Then Throw New System.InvalidOperationException("Parts-list column headings must be unique.")
        Next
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
    Else
        metadata = DrawingPdfSourceMetadata(drawing)
    End If
    ' The Job Processor may supply the PDF that Vault already created for this exact drawing
    ' iteration (MatStream.PdfPath). Publish that file instead of creating a second PDF.
    ' Desktop runs never pass it and always create the PDF here.
    Dim suppliedPdf As String = Argument("MatStream.PdfPath", "")
    If Not String.IsNullOrWhiteSpace(suppliedPdf) Then
        If Not String.Equals(System.IO.Path.GetExtension(suppliedPdf), ".pdf", System.StringComparison.OrdinalIgnoreCase) OrElse Not System.IO.File.Exists(suppliedPdf) OrElse New System.IO.FileInfo(suppliedPdf).Length = 0 Then
            Throw New System.InvalidOperationException("The supplied Vault PDF is missing or empty.")
        End If
        If System.IO.File.Exists(pdf) Then System.IO.File.Delete(pdf)
        System.IO.File.Copy(suppliedPdf, pdf)
    Else
        Dim translator As TranslatorAddIn = host.ApplicationAddIns.ItemById("{0AC6FD96-2F4D-42CE-8BE0-8AEA580399E4}")
        If Not translator.Activated Then translator.Activate()
        Dim context As TranslationContext = host.TransientObjects.CreateTranslationContext()
        context.Type = IOMechanismEnum.kFileBrowseIOMechanism
        Dim options As NameValueMap = host.TransientObjects.CreateNameValueMap()
        If translator.HasSaveCopyAsOptions(drawing, context, options) Then options.Value("Sheet_Range") = PrintRangeEnum.kPrintAllSheets
        Dim medium As DataMedium = host.TransientObjects.CreateDataMedium()
        medium.FileName = pdf
        translator.SaveCopyAs(drawing, context, options, medium)
    End If
    If withPartsList Then
        If System.IO.File.Exists(bom) Then System.IO.File.Delete(bom)
        parts.Export(bom, PartsListFileFormatEnum.kMicrosoftExcel)
        System.IO.File.WriteAllText(rowPath, "[" & String.Join(",", rows) & "]", New System.Text.UTF8Encoding(False))
    End If
    System.IO.File.WriteAllText(meta, SourceMetadataJson(metadata), New System.Text.UTF8Encoding(False))

    Dim bundle As New System.Collections.Generic.Dictionary(Of String, String)
    bundle.Add("CorrelationId", correlation)
    bundle.Add("MetadataPath", meta)
    bundle.Add("PdfPath", pdf)
    bundle.Add("Operation", If(withPartsList, "Drawing", "DrawingPdf"))
    bundle.Add("BomPath", If(withPartsList, bom, ""))
    bundle.Add("PartsListPath", If(withPartsList, rowPath, ""))
    bundle.Add("MetadataProfile", selectedProfile)
    bundle.Add("BomProfile", If(withPartsList, BomImportProfileName(), ""))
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
Function BomImportProfileName() As String
    Return "Inventor Parts List"
End Function

' BEGIN shared source metadata (embedded to keep each external rule self-contained).
Function SourceProperty(document As Object, setName As String, name As String) As String
    Try
        Return System.Convert.ToString(document.PropertySets.Item(setName).Item(name).Value)
    Catch
        Return ""
    End Try
End Function

Function CommonSourceMetadata(document As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Return New System.Collections.Generic.Dictionary(Of String, String) From {
        {"Part Number", SourceProperty(document, "Design Tracking Properties", "Part Number")},
        {"Description", SourceProperty(document, "Design Tracking Properties", "Description")},
        {"Revision", SourceProperty(document, "Inventor Summary Information", "Revision Number")},
        {"Author", SourceProperty(document, "Inventor Summary Information", "Author")},
        {"Title", SourceProperty(document, "Inventor Summary Information", "Title")},
        {"Company", SourceProperty(document, "Inventor Document Summary Information", "Company")},
        {"Project", SourceProperty(document, "Design Tracking Properties", "Project")}}
End Function

Sub AddModelSourceMetadata(metadata As System.Collections.Generic.Dictionary(Of String, String), model As Object)
    If model Is Nothing OrElse (model.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso model.DocumentType <> DocumentTypeEnum.kPartDocumentObject) OrElse String.IsNullOrWhiteSpace(model.FullFileName) Then
        Throw New System.InvalidOperationException("Select a saved Inventor part or assembly model.")
    End If
    metadata.Add("Model File Path", model.FullFileName)
    metadata.Add("Model Part Number", SourceProperty(model, "Design Tracking Properties", "Part Number"))
    metadata.Add("Model Revision", SourceProperty(model, "Inventor Summary Information", "Revision Number"))
    Dim kind As String = If(model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject, "Assembly", "Part")
    metadata.Add("Model Document Type", kind)
    If model.DocumentType = DocumentTypeEnum.kAssemblyDocumentObject AndAlso System.Convert.ToInt32(model.ComponentDefinition.Type) = CInt(ObjectTypeEnum.kWeldmentComponentDefinitionObject) Then kind = "Weld Assembly"
    metadata.Add("Model Type", kind)
    metadata.Add("Model Subtype", model.SubType)
    metadata.Add("Model BOM Structure", CType(System.Convert.ToInt32(model.ComponentDefinition.BOMStructure), BOMStructureEnum).ToString())
End Sub

Function ModelSourceMetadata(model As Object, vaultState As String) As System.Collections.Generic.Dictionary(Of String, String)
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = CommonSourceMetadata(model)
    metadata.Add("Stock Number", SourceProperty(model, "Design Tracking Properties", "Stock Number"))
    AddModelSourceMetadata(metadata, model)
    metadata.Add("Vault State", vaultState)
    Return metadata
End Function

Function FindDrawingPartsList(drawing As Object) As Object
    Dim parts As Object = Nothing
    For Each sheet As Object In drawing.Sheets
        For Each candidate As Object In sheet.PartsLists
            If parts IsNot Nothing Then Throw New System.InvalidOperationException("Select a drawing with one populated parts list.")
            parts = candidate
        Next
    Next
    If parts IsNot Nothing AndAlso parts.PartsListRows.Count = 0 Then Throw New System.InvalidOperationException("The drawing has an empty parts list. Fill it before publishing.")
    Return parts
End Function

Function MetadataPartsList(drawing As Object) As Object
    Dim parts As Object = FindDrawingPartsList(drawing)
    If parts Is Nothing Then Throw New System.InvalidOperationException("The drawing has no populated parts list.")
    Return parts
End Function

Function DrawingProfileForDocument(drawing As Object) As String
    FindDrawingPartsList(drawing) ' Validate the optional parts list before export.
    Return "Inventor Drawing"
End Function

Function AutoDrawingSourceMetadata(drawing As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Dim parts As Object = FindDrawingPartsList(drawing)
    If parts Is Nothing Then Return DrawingPdfSourceMetadata(drawing)
    Return DrawingSourceMetadata(drawing, MetadataDrawingModel(drawing, parts))
End Function

Function MetadataDrawingModel(drawing As Object, parts As Object) As Object
    Dim model As Object = parts.ReferencedDocumentDescriptor.ReferencedDocument
    If model Is Nothing OrElse (model.DocumentType <> DocumentTypeEnum.kAssemblyDocumentObject AndAlso model.DocumentType <> DocumentTypeEnum.kPartDocumentObject) Then
        Throw New System.InvalidOperationException("The parts list must identify one saved part or assembly model.")
    End If
    For Each sheet As Object In drawing.Sheets
        For Each view As Object In sheet.DrawingViews
            If view.ReferencedDocumentDescriptor IsNot Nothing AndAlso Not String.Equals(view.ReferencedDocumentDescriptor.ReferencedDocument.FullFileName, model.FullFileName, System.StringComparison.OrdinalIgnoreCase) Then
                Throw New System.InvalidOperationException("Drawings referencing multiple root models need an explicit publishing policy.")
            End If
        Next
    Next
    Return model
End Function

Function DrawingPdfSourceMetadata(drawing As Object) As System.Collections.Generic.Dictionary(Of String, String)
    If drawing Is Nothing OrElse String.IsNullOrWhiteSpace(drawing.FullFileName) Then Throw New System.InvalidOperationException("Open a saved Inventor drawing first.")
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = CommonSourceMetadata(drawing)
    metadata("PDF File Name") = System.IO.Path.GetFileNameWithoutExtension(drawing.FullFileName) & ".pdf"
    metadata("Drawing Part Number") = metadata("Part Number")
    metadata("Drawing Revision") = metadata("Revision")
    Return metadata
End Function

Function DrawingSourceMetadata(drawing As Object, model As Object) As System.Collections.Generic.Dictionary(Of String, String)
    Dim metadata As System.Collections.Generic.Dictionary(Of String, String) = DrawingPdfSourceMetadata(drawing)
    If String.IsNullOrWhiteSpace(metadata("Part Number")) Then Throw New System.InvalidOperationException("The drawing's Part Number is missing.")
    AddModelSourceMetadata(metadata, model)
    If String.IsNullOrWhiteSpace(metadata("Model Part Number")) Then Throw New System.InvalidOperationException("The referenced model's Part Number is missing.")
    metadata("Part Number") = metadata("Model Part Number")
    metadata("Stock Number") = SourceProperty(model, "Design Tracking Properties", "Stock Number")
    metadata("Model Description") = SourceProperty(model, "Design Tracking Properties", "Description")
    metadata("Model Company") = SourceProperty(model, "Inventor Document Summary Information", "Company")
    metadata("Model Title") = SourceProperty(model, "Inventor Summary Information", "Title")
    Return metadata
End Function

Function SourceMetadataJson(metadata As System.Collections.Generic.Dictionary(Of String, String)) As String
    Dim entries As New System.Collections.Generic.List(Of String)
    For Each entry In metadata
        entries.Add(SourceJsonString(entry.Key) & ":" & SourceJsonString(entry.Value))
    Next
    Return "{" & String.Join(",", entries) & "}"
End Function

Function SourceJsonString(value As String) As String
    Dim text As New System.Text.StringBuilder("""")
    For Each character As Char In If(value, "")
        Select Case character
            Case """"c : text.Append("\""")
            Case "\"c : text.Append("\\")
            Case Else
                If AscW(character) >= 0 AndAlso AscW(character) < 32 Then
                    text.Append("\u").Append(AscW(character).ToString("x4"))
                Else
                    text.Append(character)
                End If
        End Select
    Next
    Return text.Append("""").ToString()
End Function
' END shared source metadata.
```

### `MatStream_PublishGLBModel.iLogicVb`

Run on a part or assembly; documented in [Inventor 3D model](inventor-3d-model.md).

---

## Reading the result

Everything Connect does appears in its **Activity** log:

```
[publish-entity] Profile: Inventor Drawing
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
