# Arquivo combina vários arquivos .sql em um único arquivo migration.sql, inserindo “GO” entre eles.

# 1. Descobre o diretório onde o próprio script está salvo.
# 2. Define o caminho do arquivo final (migration.sql).
# 3. Apaga esse arquivo caso já exista.
# 4. Lista todos os arquivos .sql do diretório.
# 5. Lê cada arquivo e adiciona seu conteúdo ao arquivo final.
# 6. Insere a palavra GO entre cada arquivo.


# Selecionar o diretório atual
# Inicia definindo uma variável (nesse caso, com um '$'):
# Path coleta o endereço do diretório (sempre que trabalhar com caminho, necessita do -Path antes)
$scriptDirectory = Split-Path -Path $MyInvocation.MyCommand.Definition -Parent

# Arquivo de saída com todos scripts SQL
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"

# Verifica se arquivo já existe (se sim, deleta)
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

# Coleta o conteúdo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name

# Concatena arquivos
foreach($file in $sqlFiles) {
    # Sempre que trabalhar com caminho, necessita do -Path antes
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath $outputFile
}

# Mensagem final
Write-Host "Todos arquivos foram combinados em $outputFile"