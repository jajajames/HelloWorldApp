# 使用 .NET SDK 進行編譯
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /app

# 複製專案檔並還原
COPY *.csproj ./
RUN dotnet restore

# 複製所有程式碼並編譯
COPY . ./
RUN dotnet publish -c Release -o out

# 使用輕量化執行環境跑程式
FROM mcr.microsoft.com/dotnet/runtime:10.0
WORKDIR /app    
COPY --from=build /app/out .

ENTRYPOINT ["dotnet", "HelloWorldApp.dll"]