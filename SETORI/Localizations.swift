import Foundation

// MARK: - OCRコード → 短縮言語コード変換
func uiLangCode(from ocrCode: String) -> String {
    switch ocrCode {
    case "ja-JP":   return "ja"
    case "en-US":   return "en"
    case "ko-KR":   return "ko"
    case "zh-Hans": return "zh_hans"
    case "zh-Hant": return "zh_hant"
    case "fr-FR":   return "fr"
    case "de-DE":   return "de"
    case "es-ES":   return "es"
    case "it-IT":   return "it"
    case "pt-BR":   return "pt"
    case "ru-RU":   return "ru"
    case "ar-SA":   return "ar"
    case "th-TH":   return "th"
    case "vi-VN":   return "vi"
    case "uk-UA":   return "uk"
    default:        return "en"
    }
}

// MARK: - 翻訳辞書（機械翻訳ベース）
// NOTE: For production, use professional translation services.
let L: [String: [String: String]] = [

    // ドロップゾーン
    "drop_zone": [
        "ja": "PDF / JPG / PNG をここにドラッグ\nまたは曲リストに直接入力",
        "en": "Drag PDF / JPG / PNG here\nor type songs directly",
        "ko": "PDF / JPG / PNG를 여기에 드래그\n또는 직접 노래 입력",
        "zh_hans": "将 PDF / JPG / PNG 拖到此处\n或直接输入歌曲列表",
        "zh_hant": "將 PDF / JPG / PNG 拖到此處\n或直接輸入歌曲列表",
        "fr": "Glissez un PDF / JPG / PNG ici\nou saisissez les chansons directement",
        "de": "PDF / JPG / PNG hierher ziehen\noder Lieder direkt eingeben",
        "es": "Arrastra PDF / JPG / PNG aquí\no escribe las canciones directamente",
        "it": "Trascina PDF / JPG / PNG qui\no inserisci le canzoni direttamente",
        "pt": "Arraste PDF / JPG / PNG aqui\nou escreva as músicas diretamente",
        "ru": "Перетащите PDF / JPG / PNG сюда\nили введите список песен",
        "ar": "اسحب PDF / JPG / PNG هنا\nأو أدخل قائمة الأغاني مباشرةً",
        "th": "ลาก PDF / JPG / PNG มาวางที่นี่\nหรือพิมพ์ชื่อเพลงโดยตรง",
        "vi": "Kéo PDF / JPG / PNG vào đây\nhoặc nhập danh sách bài hát",
        "uk": "Перетягніть PDF / JPG / PNG сюди\nабо введіть список пісень"
    ],

    // Setlist.fm検索ボタン
    "search_setlist": [
        "ja": "Setlist.fmで検索",
        "en": "Search Setlist.fm",
        "ko": "Setlist.fm 검색",
        "zh_hans": "在Setlist.fm搜索",
        "zh_hant": "在Setlist.fm搜尋",
        "fr": "Rechercher sur Setlist.fm",
        "de": "Setlist.fm durchsuchen",
        "es": "Buscar en Setlist.fm",
        "it": "Cerca su Setlist.fm",
        "pt": "Pesquisar no Setlist.fm",
        "ru": "Поиск на Setlist.fm",
        "ar": "البحث في Setlist.fm",
        "th": "ค้นหาใน Setlist.fm",
        "vi": "Tìm kiếm Setlist.fm",
        "uk": "Пошук на Setlist.fm"
    ],

    // 行選択ヘッダー
    "select_lines_header": [
        "ja": "行を選択・編集",
        "en": "Select & Edit Lines",
        "ko": "줄 선택 및 편집",
        "zh_hans": "选择并编辑行",
        "zh_hant": "選擇並編輯行",
        "fr": "Sélectionner et modifier les lignes",
        "de": "Zeilen auswählen & bearbeiten",
        "es": "Seleccionar y editar líneas",
        "it": "Seleziona e modifica righe",
        "pt": "Selecionar e editar linhas",
        "ru": "Выбрать и редактировать строки",
        "ar": "تحديد السطور وتعديلها",
        "th": "เลือกและแก้ไขบรรทัด",
        "vi": "Chọn và chỉnh sửa dòng",
        "uk": "Вибрати та редагувати рядки"
    ],

    // 説明除去ボタン
    "strip_suffix": [
        "ja": "🧹 説明を除去",
        "en": "🧹 Strip suffix",
        "ko": "🧹 접미사 제거",
        "zh_hans": "🧹 去除后缀",
        "zh_hant": "🧹 去除後綴",
        "fr": "🧹 Supprimer suffixe",
        "de": "🧹 Suffix entfernen",
        "es": "🧹 Eliminar sufijo",
        "it": "🧹 Rimuovi suffisso",
        "pt": "🧹 Remover sufixo",
        "ru": "🧹 Убрать суффикс",
        "ar": "🧹 إزالة اللاحقة",
        "th": "🧹 ลบส่วนต่อท้าย",
        "vi": "🧹 Xóa hậu tố",
        "uk": "🧹 Видалити суфікс"
    ],

    // 全選択
    "select_all": [
        "ja": "全選択",
        "en": "All",
        "ko": "전체 선택",
        "zh_hans": "全选",
        "zh_hant": "全選",
        "fr": "Tout",
        "de": "Alle",
        "es": "Todo",
        "it": "Tutto",
        "pt": "Tudo",
        "ru": "Все",
        "ar": "الكل",
        "th": "เลือกทั้งหมด",
        "vi": "Tất cả",
        "uk": "Усі"
    ],

    // 全解除
    "select_none": [
        "ja": "全解除",
        "en": "None",
        "ko": "전체 해제",
        "zh_hans": "全不选",
        "zh_hant": "全不選",
        "fr": "Aucun",
        "de": "Keine",
        "es": "Ninguno",
        "it": "Nessuno",
        "pt": "Nenhum",
        "ru": "Снять",
        "ar": "لا شيء",
        "th": "ไม่เลือก",
        "vi": "Bỏ chọn",
        "uk": "Зняти"
    ],

    // 曲リストに反映
    "apply_songs": [
        "ja": "✅ 曲リストに反映",
        "en": "✅ Apply to Song List",
        "ko": "✅ 노래 목록에 적용",
        "zh_hans": "✅ 应用到歌曲列表",
        "zh_hant": "✅ 套用到歌曲清單",
        "fr": "✅ Appliquer à la liste",
        "de": "✅ Auf Songliste anwenden",
        "es": "✅ Aplicar a la lista",
        "it": "✅ Applica alla lista",
        "pt": "✅ Aplicar à lista",
        "ru": "✅ Применить к списку",
        "ar": "✅ تطبيق على القائمة",
        "th": "✅ นำไปใส่รายการเพลง",
        "vi": "✅ Áp dụng vào danh sách",
        "uk": "✅ Застосувати до списку"
    ],

    // N曲選択中
    "songs_selected": [
        "ja": "曲選択中",          // 使用側で "%d \(t("songs_selected"))" と組み合わせ
        "en": "selected",
        "ko": "곡 선택됨",
        "zh_hans": "首已选",
        "zh_hant": "首已選",
        "fr": "sélectionné(s)",
        "de": "ausgewählt",
        "es": "seleccionado(s)",
        "it": "selezionato/i",
        "pt": "selecionado(s)",
        "ru": "выбрано",
        "ar": "محدد",
        "th": "เลือกแล้ว",
        "vi": "đã chọn",
        "uk": "вибрано"
    ],

    // 範囲ドラッグ指示
    "crop_instruction": [
        "ja": "読み取り範囲を赤枠でドラッグして選択",
        "en": "Drag to draw a red box around the area to read",
        "ko": "빨간 박스로 읽을 영역을 드래그하세요",
        "zh_hans": "拖动红框选择要识别的区域",
        "zh_hant": "拖動紅框選擇要識別的區域",
        "fr": "Faites glisser un cadre rouge autour de la zone à lire",
        "de": "Roten Rahmen um den Lesebereich ziehen",
        "es": "Arrastra para marcar el área a leer",
        "it": "Trascina per selezionare l'area da leggere",
        "pt": "Arraste para selecionar a área de leitura",
        "ru": "Выделите область для чтения красной рамкой",
        "ar": "اسحب إطاراً أحمر حول المنطقة المراد قراءتها",
        "th": "ลากเพื่อวาดกรอบแดงรอบพื้นที่ที่ต้องการอ่าน",
        "vi": "Kéo để vẽ khung đỏ quanh vùng cần đọc",
        "uk": "Перетягніть червону рамку навколо потрібної ділянки"
    ],

    // キャンセル
    "cancel": [
        "ja": "✕ キャンセル",
        "en": "✕ Cancel",
        "ko": "✕ 취소",
        "zh_hans": "✕ 取消",
        "zh_hant": "✕ 取消",
        "fr": "✕ Annuler",
        "de": "✕ Abbrechen",
        "es": "✕ Cancelar",
        "it": "✕ Annulla",
        "pt": "✕ Cancelar",
        "ru": "✕ Отмена",
        "ar": "✕ إلغاء",
        "th": "✕ ยกเลิก",
        "vi": "✕ Hủy",
        "uk": "✕ Скасувати"
    ],

    // 曲リストラベル
    "song_list_label": [
        "ja": "曲リスト（1行1曲）",
        "en": "Song List (one per line)",
        "ko": "노래 목록 (한 줄에 하나씩)",
        "zh_hans": "歌曲列表（每行一首）",
        "zh_hant": "歌曲清單（每行一首）",
        "fr": "Liste de chansons (une par ligne)",
        "de": "Songliste (ein Song pro Zeile)",
        "es": "Lista de canciones (una por línea)",
        "it": "Lista canzoni (una per riga)",
        "pt": "Lista de músicas (uma por linha)",
        "ru": "Список песен (по одной на строке)",
        "ar": "قائمة الأغاني (أغنية واحدة في كل سطر)",
        "th": "รายการเพลง (หนึ่งเพลงต่อบรรทัด)",
        "vi": "Danh sách bài hát (một bài mỗi dòng)",
        "uk": "Список пісень (по одній на рядок)"
    ],

    // プレイリスト名ラベル
    "playlist_name": [
        "ja": "プレイリスト名",
        "en": "Playlist Name",
        "ko": "재생목록 이름",
        "zh_hans": "播放列表名称",
        "zh_hant": "播放清單名稱",
        "fr": "Nom de la playlist",
        "de": "Playlist-Name",
        "es": "Nombre de la lista",
        "it": "Nome della playlist",
        "pt": "Nome da playlist",
        "ru": "Название плейлиста",
        "ar": "اسم قائمة التشغيل",
        "th": "ชื่อเพลย์ลิสต์",
        "vi": "Tên danh sách phát",
        "uk": "Назва плейлиста"
    ],

    // プレイリスト名プレースホルダー
    "playlist_placeholder": [
        "ja": "例: My Playlist",
        "en": "e.g. My Playlist",
        "ko": "예: My Playlist",
        "zh_hans": "例：My Playlist",
        "zh_hant": "例：My Playlist",
        "fr": "ex : My Playlist",
        "de": "z. B. My Playlist",
        "es": "ej: My Playlist",
        "it": "es: My Playlist",
        "pt": "ex: My Playlist",
        "ru": "напр.: My Playlist",
        "ar": "مثال: My Playlist",
        "th": "เช่น My Playlist",
        "vi": "vd: My Playlist",
        "uk": "напр.: My Playlist"
    ],

    // アーティスト絞り込みラベル
    "artist_label": [
        "ja": "ライブラリ検索アーティスト（任意）",
        "en": "Filter by Artist (optional)",
        "ko": "아티스트로 필터링 (선택사항)",
        "zh_hans": "按艺术家筛选（可选）",
        "zh_hant": "依藝術家篩選（選填）",
        "fr": "Filtrer par artiste (optionnel)",
        "de": "Nach Künstler filtern (optional)",
        "es": "Filtrar por artista (opcional)",
        "it": "Filtra per artista (opzionale)",
        "pt": "Filtrar por artista (opcional)",
        "ru": "Фильтр по исполнителю (необязательно)",
        "ar": "تصفية حسب الفنان (اختياري)",
        "th": "กรองตามศิลปิน (ไม่บังคับ)",
        "vi": "Lọc theo nghệ sĩ (tùy chọn)",
        "uk": "Фільтр за виконавцем (необов'язково)"
    ],

    // アーティストプレースホルダー
    "artist_placeholder": [
        "ja": "空欄なら全曲検索",
        "en": "Leave blank to search all",
        "ko": "비워두면 전체 검색",
        "zh_hans": "留空则搜索所有",
        "zh_hant": "留空則搜尋所有",
        "fr": "Laisser vide pour tout chercher",
        "de": "Leer lassen für alle suchen",
        "es": "Dejar vacío para buscar todo",
        "it": "Lascia vuoto per cercare tutto",
        "pt": "Deixe em branco para buscar tudo",
        "ru": "Оставьте пустым для поиска всего",
        "ar": "اترك فارغاً للبحث في الكل",
        "th": "เว้นว่างเพื่อค้นหาทั้งหมด",
        "vi": "Để trống để tìm tất cả",
        "uk": "Залиште порожнім для пошуку всього"
    ],

    // プレイリスト作成ボタン
    "create_playlist": [
        "ja": "🎵 プレイリスト作成",
        "en": "🎵 Create Playlist",
        "ko": "🎵 재생목록 만들기",
        "zh_hans": "🎵 创建播放列表",
        "zh_hant": "🎵 建立播放清單",
        "fr": "🎵 Créer la playlist",
        "de": "🎵 Playlist erstellen",
        "es": "🎵 Crear lista de reproducción",
        "it": "🎵 Crea playlist",
        "pt": "🎵 Criar playlist",
        "ru": "🎵 Создать плейлист",
        "ar": "🎵 إنشاء قائمة تشغيل",
        "th": "🎵 สร้างเพลย์ลิสต์",
        "vi": "🎵 Tạo danh sách phát",
        "uk": "🎵 Створити плейлист"
    ],

    // OCR処理中
    "ocr_processing": [
        "ja": "OCR処理中...",
        "en": "Processing OCR...",
        "ko": "OCR 처리 중...",
        "zh_hans": "正在OCR识别...",
        "zh_hant": "正在OCR識別...",
        "fr": "Traitement OCR...",
        "de": "OCR wird verarbeitet...",
        "es": "Procesando OCR...",
        "it": "Elaborazione OCR...",
        "pt": "Processando OCR...",
        "ru": "Обработка OCR...",
        "ar": "جارٍ معالجة OCR...",
        "th": "กำลังประมวลผล OCR...",
        "vi": "Đang xử lý OCR...",
        "uk": "Обробка OCR..."
    ],

    // OCR完了
    "ocr_complete": [
        "ja": "OCR完了。使用する行を選択してください",
        "en": "OCR complete. Select the lines to use",
        "ko": "OCR 완료. 사용할 줄을 선택하세요",
        "zh_hans": "OCR完成，请选择要使用的行",
        "zh_hant": "OCR完成，請選擇要使用的行",
        "fr": "OCR terminé. Sélectionnez les lignes à utiliser",
        "de": "OCR abgeschlossen. Wähle die zu verwendenden Zeilen",
        "es": "OCR completado. Selecciona las líneas a usar",
        "it": "OCR completato. Seleziona le righe da usare",
        "pt": "OCR concluído. Selecione as linhas para usar",
        "ru": "OCR завершён. Выберите строки для использования",
        "ar": "اكتمل OCR. اختر السطور المراد استخدامها",
        "th": "OCR เสร็จแล้ว กรุณาเลือกบรรทัดที่ต้องการ",
        "vi": "OCR hoàn tất. Hãy chọn các dòng cần dùng",
        "uk": "OCR завершено. Виберіть потрібні рядки"
    ],

    // 曲リスト確定
    "list_confirmed": [
        "ja": "曲リストを確定しました",
        "en": "Song list confirmed",
        "ko": "노래 목록이 확정되었습니다",
        "zh_hans": "歌曲列表已确认",
        "zh_hant": "歌曲清單已確認",
        "fr": "Liste de chansons confirmée",
        "de": "Songliste bestätigt",
        "es": "Lista de canciones confirmada",
        "it": "Lista canzoni confermata",
        "pt": "Lista de músicas confirmada",
        "ru": "Список песен подтверждён",
        "ar": "تم تأكيد قائمة الأغاني",
        "th": "ยืนยันรายการเพลงแล้ว",
        "vi": "Đã xác nhận danh sách bài hát",
        "uk": "Список пісень підтверджено"
    ],

    // 曲数取得 (前半: "Setlist.fmから", 後半: "曲を取得しました")
    "fetched_prefix": [
        "ja": "Setlist.fmから",
        "en": "Fetched ",
        "ko": "Setlist.fm에서 ",
        "zh_hans": "已从Setlist.fm获取",
        "zh_hant": "已從Setlist.fm取得",
        "fr": "",
        "de": "",
        "es": "",
        "it": "",
        "pt": "",
        "ru": "Получено ",
        "ar": "تم جلب ",
        "th": "ดึงข้อมูล ",
        "vi": "Đã lấy ",
        "uk": "Отримано "
    ],
    "fetched_suffix": [
        "ja": "曲を取得しました",
        "en": "songs from Setlist.fm",
        "ko": "곡을 가져왔습니다",
        "zh_hans": "首歌曲",
        "zh_hant": "首歌曲",
        "fr": "chansons récupérées depuis Setlist.fm",
        "de": "Songs von Setlist.fm abgerufen",
        "es": "canciones obtenidas de Setlist.fm",
        "it": "canzoni recuperate da Setlist.fm",
        "pt": "músicas obtidas do Setlist.fm",
        "ru": "песен с Setlist.fm",
        "ar": "أغنية من Setlist.fm",
        "th": "เพลงจาก Setlist.fm",
        "vi": "bài từ Setlist.fm",
        "uk": "пісень з Setlist.fm"
    ],

    // プレイリスト名と曲名が必要
    "name_required": [
        "ja": "プレイリスト名と曲名が必要です",
        "en": "Playlist name and songs are required",
        "ko": "재생목록 이름과 노래가 필요합니다",
        "zh_hans": "需要播放列表名称和歌曲",
        "zh_hant": "需要播放清單名稱和歌曲",
        "fr": "Le nom et les chansons sont requis",
        "de": "Playlist-Name und Songs sind erforderlich",
        "es": "Se requiere nombre y canciones",
        "it": "Nome playlist e canzoni sono richiesti",
        "pt": "Nome da playlist e músicas são necessários",
        "ru": "Требуется название плейлиста и песни",
        "ar": "يلزم اسم القائمة والأغاني",
        "th": "ต้องระบุชื่อเพลย์ลิสต์และเพลง",
        "vi": "Yêu cầu tên danh sách và bài hát",
        "uk": "Необхідні назва плейлиста та пісні"
    ],

    // ファイル読み込み失敗
    "file_load_failed": [
        "ja": "ファイル読み込み失敗",
        "en": "Failed to load file",
        "ko": "파일 로드 실패",
        "zh_hans": "文件加载失败",
        "zh_hant": "檔案載入失敗",
        "fr": "Échec du chargement du fichier",
        "de": "Datei konnte nicht geladen werden",
        "es": "Error al cargar el archivo",
        "it": "Caricamento file fallito",
        "pt": "Falha ao carregar o arquivo",
        "ru": "Ошибка загрузки файла",
        "ar": "فشل تحميل الملف",
        "th": "โหลดไฟล์ล้มเหลว",
        "vi": "Không thể tải tệp",
        "uk": "Помилка завантаження файлу"
    ],

    // 対応していないファイル形式
    "unsupported_file": [
        "ja": "対応していないファイル形式です",
        "en": "Unsupported file format",
        "ko": "지원하지 않는 파일 형식입니다",
        "zh_hans": "不支持的文件格式",
        "zh_hant": "不支援的檔案格式",
        "fr": "Format de fichier non pris en charge",
        "de": "Nicht unterstütztes Dateiformat",
        "es": "Formato de archivo no compatible",
        "it": "Formato file non supportato",
        "pt": "Formato de arquivo não suportado",
        "ru": "Неподдерживаемый формат файла",
        "ar": "صيغة الملف غير مدعومة",
        "th": "รูปแบบไฟล์ไม่รองรับ",
        "vi": "Định dạng tệp không được hỗ trợ",
        "uk": "Непідтримуваний формат файлу"
    ],

    // PDF読み込み失敗
    "pdf_load_failed": [
        "ja": "PDF読み込み失敗",
        "en": "Failed to load PDF",
        "ko": "PDF 로드 실패",
        "zh_hans": "PDF加载失败",
        "zh_hant": "PDF載入失敗",
        "fr": "Échec du chargement PDF",
        "de": "PDF konnte nicht geladen werden",
        "es": "Error al cargar PDF",
        "it": "Caricamento PDF fallito",
        "pt": "Falha ao carregar PDF",
        "ru": "Ошибка загрузки PDF",
        "ar": "فشل تحميل PDF",
        "th": "โหลด PDF ล้มเหลว",
        "vi": "Không thể tải PDF",
        "uk": "Помилка завантаження PDF"
    ],

    // PDF変換失敗
    "pdf_convert_failed": [
        "ja": "PDF変換失敗",
        "en": "PDF conversion failed",
        "ko": "PDF 변환 실패",
        "zh_hans": "PDF转换失败",
        "zh_hant": "PDF轉換失敗",
        "fr": "Échec de la conversion PDF",
        "de": "PDF-Konvertierung fehlgeschlagen",
        "es": "Error al convertir PDF",
        "it": "Conversione PDF fallita",
        "pt": "Falha na conversão do PDF",
        "ru": "Ошибка конвертации PDF",
        "ar": "فشل تحويل PDF",
        "th": "แปลง PDF ล้มเหลว",
        "vi": "Chuyển đổi PDF thất bại",
        "uk": "Помилка конвертації PDF"
    ],

    // PDF変換完了
    "pdf_converted": [
        "ja": "PDF変換完了。範囲をドラッグで選択してください",
        "en": "PDF converted. Drag to select the area",
        "ko": "PDF 변환 완료. 드래그하여 영역을 선택하세요",
        "zh_hans": "PDF转换完成，请拖动选择区域",
        "zh_hant": "PDF轉換完成，請拖動選擇區域",
        "fr": "PDF converti. Faites glisser pour sélectionner la zone",
        "de": "PDF konvertiert. Bereich per Drag auswählen",
        "es": "PDF convertido. Arrastra para seleccionar el área",
        "it": "PDF convertito. Trascina per selezionare l'area",
        "pt": "PDF convertido. Arraste para selecionar a área",
        "ru": "PDF конвертирован. Перетащите для выбора области",
        "ar": "تم تحويل PDF. اسحب لتحديد المنطقة",
        "th": "แปลง PDF เสร็จแล้ว ลากเพื่อเลือกพื้นที่",
        "vi": "Đã chuyển đổi PDF. Kéo để chọn vùng",
        "uk": "PDF конвертовано. Перетягніть для вибору ділянки"
    ],

    // 範囲をドラッグで選択
    "select_area": [
        "ja": "範囲をドラッグで選択してください",
        "en": "Drag to select the area",
        "ko": "드래그하여 영역을 선택하세요",
        "zh_hans": "请拖动选择区域",
        "zh_hant": "請拖動選擇區域",
        "fr": "Faites glisser pour sélectionner la zone",
        "de": "Bereich per Drag auswählen",
        "es": "Arrastra para seleccionar el área",
        "it": "Trascina per selezionare l'area",
        "pt": "Arraste para selecionar a área",
        "ru": "Перетащите для выбора области",
        "ar": "اسحب لتحديد المنطقة",
        "th": "ลากเพื่อเลือกพื้นที่",
        "vi": "Kéo để chọn vùng",
        "uk": "Перетягніть для вибору ділянки"
    ],

    // 完了
    "done": [
        "ja": "完了",
        "en": "Done",
        "ko": "완료",
        "zh_hans": "完成",
        "zh_hant": "完成",
        "fr": "Terminé",
        "de": "Fertig",
        "es": "Listo",
        "it": "Fatto",
        "pt": "Concluído",
        "ru": "Готово",
        "ar": "تم",
        "th": "เสร็จสิ้น",
        "vi": "Xong",
        "uk": "Готово"
    ],

    // AppleScriptエラー
    "applescript_error": [
        "ja": "AppleScriptエラー",
        "en": "AppleScript error",
        "ko": "AppleScript 오류",
        "zh_hans": "AppleScript错误",
        "zh_hant": "AppleScript錯誤",
        "fr": "Erreur AppleScript",
        "de": "AppleScript-Fehler",
        "es": "Error de AppleScript",
        "it": "Errore AppleScript",
        "pt": "Erro de AppleScript",
        "ru": "Ошибка AppleScript",
        "ar": "خطأ في AppleScript",
        "th": "ข้อผิดพลาด AppleScript",
        "vi": "Lỗi AppleScript",
        "uk": "Помилка AppleScript"
    ]
]
