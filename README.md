# ASP.NET 4.8 + Crystal Reports Integration

This project provides resources and scripts to build a Docker image that include Crystal Reports and ASP.NET 4.8 for ASP.NET web applications

## Usage

Build Image: 
`docker build --tag smartpeg.azurecr.io/winserver2022-aspnet-crystal . `

Push to Registry

```python
az login
az acr login --name smartpeg
```

## Project Structure

- `dockerfile` — Dockerfile for building the project environment.
- `installCrystal/` — Contains Crystal Reports installer and PowerShell modules/scripts: copy inside this folder the Crystal Report runtime installer. Such as `CR13SP32MSI32_0-80007712.MSI` and set accordingly the variable $installerPath in `Install-CrystalReports.ps1`

`
## License

This project is provided as-is for internal use. See individual module documentation for licensing details.

## Authors

- Maintained by your team.

## Support

For issues or questions, please contact the project maintainers.
