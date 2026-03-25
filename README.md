# Land Use Change Map

Interactive web-based visualization of global land-use change impacts on biodiversity, displayed on a Robinson projection.

## Data Source

The shapefile data (`Source_Data_Figure_1a`) is from the supplementary material of:

> Cabernard, L., Pfister, S. & Hellweg, S. **Biodiversity impacts of recent land-use change driven by increases in agri-food imports.** *Nature Sustainability* **7**, 1512–1524 (2024). https://doi.org/10.1038/s41893-024-01433-4

## Usage

Serve the folder with any local HTTP server and open `map.html` in a browser. For example:

```powershell
# PowerShell
./serve.ps1
```

Or with Python:

```bash
python -m http.server
```

The map loads the shapefile automatically and renders features colored by a diverging scale (blue = negative, red = positive land-use change values).

## License

The source data is subject to the terms of the original publication. See the [Nature Sustainability article](https://www.nature.com/articles/s41893-024-01433-4#MOESM5) for details.
