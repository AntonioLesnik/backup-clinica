
ORIGEM="/clinica/dados"
DESTINO="/mnt/hd_externo/backups"
LOG="/var/log/backup_clinica.log"
DATA=$(date +%Y-%m-%d)
ARQUIVO="backup_${DATA}.tar.gz"

echo "Iniciando backup noturno - $DATA"

mkdir -p "$DESTINO"

if [ ! -d "$ORIGEM" ]; then
    echo "Erro: Diretório de origem não encontrado!"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - ERRO: Diretório origem inexistente" >> "$LOG"
    exit 1
fi

tar -czf "$DESTINO/$ARQUIVO" "$ORIGEM" 2>/dev/null

if [ $? -eq 0 ]; then
    TAMANHO=$(du -sh "$DESTINO/$ARQUIVO" | cut -f1)
    echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCESSO: Backup criado - $ARQUIVO - Tamanho: $TAMANHO" >> "$LOG"
    echo "Backup criado com sucesso: $ARQUIVO ($TAMANHO)"
else
    echo "$(date '+%Y-%m-%d %H:%M:%S') - ERRO: Falha ao criar backup" >> "$LOG"
    echo "Erro ao criar backup!"
    exit 1
fi

find "$DESTINO" -name "backup_*.tar.gz" -mtime +30 -delete

echo "Backups antigos (mais de 30 dias) removidos."
echo "Backup concluído com sucesso!"
