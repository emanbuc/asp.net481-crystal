# Dockerfile for ASP.NET 4.8 with Crystal Reports Runtime
#https://github.com/emanbuc/winserver2022-asp
FROM smartpeg.azurecr.io/winserver2022-asp:latest 


WORKDIR /app
COPY . .

SHELL ["powershell", "-Command", "$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue';"]

RUN Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned

# install Crystal Reports run-time
RUN .\Install-CrystalReports.ps1 -Verbose

