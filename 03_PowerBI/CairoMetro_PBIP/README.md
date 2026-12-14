# Cairo Metro Power BI Project (PBIP)

A complete Power BI Project (`.pbip`) using **TMDL** for the semantic model (`CairoMetro.SemanticModel`) and **PBIR** for the report layer (`CairoMetro.Report`).

## Prerequisites & How to Open

1. Install **Power BI Desktop** (March 2024 or newer recommended).
2. Enable the required Preview features in Power BI Desktop:
   - Go to **File → Options and settings → Options → Preview features**
   - Enable **Power BI Project (.pbip) save option**
   - Enable **Store reports using enhanced metadata format (PBIR)**
   - Restart Power BI Desktop if prompted.
3. Open `CairoMetro_PBIP/CairoMetro.pbip` (or `CairoMetro_PBIP/CairoMetro.Report/definition.pbir`).

## How to Change `FilePath` (Excel Source Path)

The Excel workbook path is parameterized via the Power Query parameter **`FilePath`** (currently set to `E:\corce\data analysis\createva\task\مطلوب للتقديم\CAIRO\Cairo_Metro_Cleaned.xlsx`).

### Option A: Inside Power BI Desktop (Recommended)
1. On the **Home** ribbon, click **Transform data → Edit parameters**.
2. Enter the full path to your `Cairo_Metro_Cleaned.xlsx` file in the **FilePath** field.
3. Click **OK**, then click **Refresh** on the **Home** ribbon to load the 6 sheets (`Stations`, `Lines`, `Station_Lines`, `Trips`, `Station_Activity`, `Incidents`).

### Option B: Directly in TMDL
Edit `CairoMetro.SemanticModel/definition/expressions.tmdl` and update the string literal assigned to `expression FilePath = "..."`.

## Data Model Summary

- **Imported Tables (6):** `Stations`, `Lines`, `Station_Lines`, `Trips`, `Station_Activity`, `Incidents` (`README`, `Summary`, `Cleaning_Log`, and `Activity_Master` are excluded).
- **Calculated Date Table:** `Dim_Date` (`2025-01-01` to `2026-12-31`), marked as Date Table on `[Date]`, with `Month` sorted by `Month No` and `Day Name` sorted by `Day No`.
- **Measure Table:** `_Measures` containing `Total Entries`, `Total Exits`, `Avg Daily Entries`, `Avg Entries per Record`, `Total Trips`, `Avg Delay`, `On-Time %`, `Total Incidents`, `Avg Resolution Time`, and `Incident Rate per 1000`.
- **Relationships:** All 7 relationships are single-direction from the "one" side; key/ID columns and fact `date` columns are hidden from Report View.

## Manual Verification Checklist (In Power BI Desktop)

After opening `CairoMetro.pbip` and clicking **Refresh**:

- [ ] **Data Load:** Confirm only the 6 required sheets + `Dim_Date` + `_Measures` appear in the Data pane, with no query/type errors.
- [ ] **Model View:** Verify all 7 single-direction relationships are active and `Dim_Date` is marked as the Date Table on `[Date]`.
- [ ] **Page-Level Filter:** Confirm `Dim_Date[Is Complete Month] = "Yes"` is active in the Filters pane on both **Passenger Overview** and **Operational Performance** (excluding December 2026).
- [ ] **Line Colors:** Verify `Line 1` = `#1B365D` (Blue), `Line 2` = `#C8102E` (Red), and `Line 3` = `#00843D` (Green) on both the Monthly Entries line chart and Entries by Line donut chart.
- [ ] **Sync Slicers:**
  - Change `Dim_Date[Year-Month]` or `Lines[line_name]` on Page 1 and verify Page 2 updates identically.
  - Change `Station_Activity[ticket_category]` on Page 1 and confirm it does not appear on Page 2.
  - Change `Trips[direction]` on Page 2 and confirm it does not appear on Page 1.
- [ ] **Visual Interactions (Page 2):** Select `Inbound` or `Outbound` in the Direction slicer and verify that `Donut_IncidentsByType`, `Col_PeakHoursEntries`, and `Bar_AvgResolutionByIncidentType` do **not** filter or highlight.
- [ ] **Top 10 Stations Bar Chart:** Verify `Bar_Top10StationsByEntries` displays exactly 10 stations sorted descending by `Total Entries`.
- [ ] **Theme & Typography:** Confirm `#F4F6F9` page background, `#FFFFFF` visual cards with 8px rounded corners and subtle drop shadows, 20pt bold page titles, 12pt semibold visual titles, and 28pt bold card values.
