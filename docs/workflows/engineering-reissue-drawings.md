# Engineering — Update and reissue drawings

A revised drawing needs a new issue so recipients can distinguish it from the package they received earlier. Keep the original issue and client response as part of the project history.

## Update the drawing

1. Read the latest applicable client response and record the work in **Engineering Disposition**.
2. Complete the changes and technical approval in the authoring and release process.
3. Open the existing Library drawing and replace its **Attached File** with the revised PDF. Save it so earlier files remain in History.
4. Use **Change Revision** according to the assigned revision scheme. Check that the PDF title block and MatStream revision agree.

From the project's Explorer, select the drawing and choose **Actions → Change Revision**. Review the suggested revision and choose **Apply**. The drawing beneath an inherited assembly is still the shared Library drawing; changing it updates that shared record. Existing issued packages retain their captured versions.

Changing revision metadata does not edit the attached file. Both need to describe the intended engineering release.

## Prepare the replacement issue

1. Create a new Transmittal for each required recipient channel and select the correct **Document Project** and issue purpose.
2. Use **Supersedes Transmittals** to link the issue being replaced.
3. Select the revised documents in **Project Documents** and review their captured versions in **Document Issue Lines**.
4. Generate the covering PDF and check its details and files.
5. Move the package through the configured preparation states to **Issued**.

An issue purpose does not itself release an assembly for production. Complete the applicable engineering and production-release checks separately.

## Reissue through Distribution Channels

Select the appropriate **Distribution Channel Reference** before generating the cover. For the client, use **Actions → Share**, review named recipients and create the fixed package link. For internal channels, use **Send to workspace recipients** and review the resolved users.

Check **Distribution Records** to see who received which package. A replacement issue does not revoke the earlier portal link; manage that access separately if it should be withdrawn.

## Complete the response history

On the client response, link the revised drawing and replacement Transmittals. Confirm that the captured references represent the intended issued evidence. Record what was addressed, finish the configured handling check and close the response when the work and handoff are complete.

## Administrator configuration

Maintain revision schemes and permissions, issue purposes, version capture and lifecycle checks in the normal category and lifecycle configuration. Configure recipients and covering-PDF mappings through [Distribution Channels](engineering-distribution-channels.md). Keep the [PDF consistency check](engineering-transmittal-pdf.md#configure-the-blocking-issue-criterion) enabled where issuance must be blocked by a stale covering file.
