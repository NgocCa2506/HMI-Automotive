<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Hệ thống HMI cho Ô tô sử dụng ESP32 và QML</title>
  <style>
    :root {
      --primary: #1a73e8;
      --accent: #0d47a1;
      --bg: #f9fafb;
      --card: #ffffff;
      --border: #e0e0e0;
      --text: #212121;
      --muted: #616161;
      --code-bg: #f3f4f6;
      --green: #2e7d32;
      --red: #c62828;
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Segoe UI', system-ui, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.7;
      padding: 0 0 60px;
    }

    /* ── Header ── */
    .hero {
      background: linear-gradient(135deg, #0d47a1 0%, #1565c0 50%, #1976d2 100%);
      color: #fff;
      padding: 60px 40px 50px;
      text-align: center;
    }
    .hero .badge-row { display: flex; gap: 8px; justify-content: center; flex-wrap: wrap; margin-bottom: 24px; }
    .badge {
      display: inline-block;
      padding: 4px 12px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
      letter-spacing: .5px;
    }
    .badge-blue  { background: rgba(255,255,255,.2); color: #fff; border: 1px solid rgba(255,255,255,.4); }
    .badge-green { background: #43a047; color: #fff; }
    .badge-gray  { background: rgba(255,255,255,.15); color: #fff; border: 1px solid rgba(255,255,255,.3); }

    .hero h1 { font-size: 2rem; font-weight: 700; margin-bottom: 10px; }
    .hero p  { font-size: 1.05rem; opacity: .85; max-width: 640px; margin: 0 auto 24px; }

    .hero-meta { display: flex; gap: 24px; justify-content: center; flex-wrap: wrap; font-size: 14px; opacity: .9; }
    .hero-meta span { display: flex; align-items: center; gap: 6px; }

    /* ── Layout ── */
    .container { max-width: 960px; margin: 0 auto; padding: 0 24px; }

    /* ── Section titles ── */
    h2 {
      font-size: 1.45rem;
      font-weight: 700;
      color: var(--accent);
      border-left: 5px solid var(--primary);
      padding-left: 14px;
      margin: 48px 0 20px;
    }
    h3 { font-size: 1.1rem; font-weight: 600; margin: 28px 0 10px; color: var(--text); }

    p  { margin-bottom: 12px; }
    ul, ol { margin: 10px 0 14px 24px; }
    li { margin-bottom: 6px; }

    /* ── Cards ── */
    .card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 24px;
      margin-bottom: 16px;
      box-shadow: 0 1px 4px rgba(0,0,0,.06);
    }

    /* ── Tech grid ── */
    .tech-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 14px; margin-top: 16px; }
    .tech-item {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 16px 18px;
      display: flex;
      align-items: center;
      gap: 12px;
    }
    .tech-icon {
      width: 40px; height: 40px;
      border-radius: 8px;
      display: flex; align-items: center; justify-content: center;
      font-size: 18px;
      flex-shrink: 0;
    }
    .tech-icon.blue   { background: #e3f2fd; }
    .tech-icon.orange { background: #fff3e0; }
    .tech-icon.green  { background: #e8f5e9; }
    .tech-icon.purple { background: #f3e5f5; }
    .tech-icon.red    { background: #ffebee; }
    .tech-title { font-weight: 600; font-size: 14px; }
    .tech-sub   { font-size: 12px; color: var(--muted); }

    /* ── Image placeholder ── */
    .img-wrap { text-align: center; margin: 20px 0; }
    .img-placeholder {
      display: inline-flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      width: 100%;
      max-width: 720px;
      height: 320px;
      background: #f0f4ff;
      border: 2px dashed #90caf9;
      border-radius: 12px;
      color: #1565c0;
      gap: 10px;
      font-size: 14px;
    }
    .img-placeholder .img-icon { font-size: 36px; }
    .img-placeholder .img-label { font-weight: 600; font-size: 15px; }
    .img-placeholder .img-hint  { font-size: 12px; color: #5c85d6; font-family: monospace; }
    .img-caption { font-size: 13px; color: var(--muted); margin-top: 8px; font-style: italic; }

    /* Actual images (when link is provided) */
    .img-wrap img { max-width: 100%; border-radius: 10px; border: 1px solid var(--border); }

    /* ── Feature list ── */
    .feature-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
    @media(max-width:600px){ .feature-grid { grid-template-columns: 1fr; } }
    .feature-card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 10px;
      padding: 18px 20px;
    }
    .feature-card h4 { font-size: 14px; font-weight: 700; margin-bottom: 8px; color: var(--accent); }
    .feature-card ul { margin-left: 18px; font-size: 14px; }

    /* ── Code blocks ── */
    pre {
      background: #1e1e2e;
      color: #cdd6f4;
      border-radius: 10px;
      padding: 20px;
      overflow-x: auto;
      font-size: 13.5px;
      line-height: 1.6;
      margin: 14px 0;
    }
    code {
      background: var(--code-bg);
      padding: 2px 7px;
      border-radius: 4px;
      font-size: 13px;
      font-family: 'Consolas', monospace;
    }
    pre code { background: none; padding: 0; font-size: inherit; }

    /* ── Status table ── */
    table { width: 100%; border-collapse: collapse; margin: 16px 0; font-size: 14px; }
    th { background: #e3f2fd; color: var(--accent); font-weight: 600; padding: 10px 14px; text-align: left; }
    td { padding: 10px 14px; border-bottom: 1px solid var(--border); }
    tr:last-child td { border-bottom: none; }
    .ok   { color: var(--green); font-weight: 600; }
    .fail { color: var(--red); font-weight: 600; }

    /* ── Diagram block ── */
    .diagram {
      background: #0d1117;
      color: #58a6ff;
      border-radius: 10px;
      padding: 20px 24px;
      font-family: monospace;
      font-size: 13px;
      line-height: 1.8;
      overflow-x: auto;
      margin: 14px 0;
    }
    .diagram .dim { color: #8b949e; }
    .diagram .bright { color: #79c0ff; }
    .diagram .arrow  { color: #ff7b72; }

    /* ── Step list ── */
    .steps { counter-reset: step; list-style: none; margin: 0; padding: 0; }
    .steps li {
      counter-increment: step;
      display: flex;
      gap: 16px;
      align-items: flex-start;
      padding: 14px 0;
      border-bottom: 1px solid var(--border);
      font-size: 14.5px;
    }
    .steps li:last-child { border-bottom: none; }
    .steps li::before {
      content: counter(step);
      min-width: 30px; height: 30px;
      background: var(--primary);
      color: #fff;
      border-radius: 50%;
      display: flex; align-items: center; justify-content: center;
      font-weight: 700; font-size: 13px;
      flex-shrink: 0;
    }

    /* ── Alert ── */
    .alert {
      border-radius: 8px;
      padding: 14px 18px;
      margin: 14px 0;
      font-size: 14px;
      display: flex;
      gap: 10px;
      align-items: flex-start;
    }
    .alert-info    { background: #e3f2fd; border-left: 4px solid #1976d2; color: #0d47a1; }
    .alert-warning { background: #fff8e1; border-left: 4px solid #f9a825; color: #6d4c00; }

    /* ── Footer ── */
    footer {
      text-align: center;
      font-size: 13px;
      color: var(--muted);
      padding: 40px 24px 0;
      border-top: 1px solid var(--border);
      margin-top: 60px;
    }

    hr { border: none; border-top: 1px solid var(--border); margin: 36px 0; }
  </style>
</head>
<body>

<!-- ═══════════════════════════ HERO ═══════════════════════════ -->
<div class="hero">
  <div class="badge-row">
    <span class="badge badge-blue">ESP32</span>
    <span class="badge badge-blue">Qt / QML</span>
    <span class="badge badge-green">Hoàn thành</span>
    <span class="badge badge-gray">C++</span>
    <span class="badge badge-gray">UART Serial</span>
    <span class="badge badge-gray">Đồ án chuyên ngành 2</span>
  </div>
  <h1>🚗 Hệ thống HMI cho Ô tô</h1>
  <p>Thiết kế và xây dựng hệ thống giao diện người–máy (HMI) mô phỏng bảng điều khiển ô tô gồm màn hình <strong>Cluster</strong> và màn hình giải trí <strong>IVI</strong>, sử dụng ESP32 và Qt/QML.</p>
</div>

<!-- ═══════════════════════════ BODY ═══════════════════════════ -->
<div class="container">

  <!-- GIỚI THIỆU -->
  <h2 id="gioi-thieu">1. Giới thiệu</h2>
  <p>
    Đề tài xây dựng mô hình mô phỏng <strong>HMI (Human–Machine Interface)</strong> trên xe ô tô bao gồm hai thành phần chính:
  </p>
  <ul>
    <li><strong>Cluster</strong> – bảng đồng hồ trung tâm hiển thị tốc độ, vòng tua, đèn cảnh báo.</li>
    <li><strong>IVI (In-Vehicle Infotainment)</strong> – màn hình giải trí trung tâm với chức năng phát nhạc và cài đặt.</li>
  </ul>
  <p>
    Phần cứng sử dụng <strong>ESP32</strong> kết nối các nút nhấn, biến trở và cảm biến DHT22; giao tiếp với phần mềm trên PC qua <strong>UART–Serial</strong>. Giao diện được viết bằng <strong>Qt/QML</strong> với C++ làm backend.
  </p>

  <!-- TÍNH NĂNG -->
  <h2 id="tinh-nang">2. Tính năng</h2>
  <div class="feature-grid">
    <div class="feature-card">
      <h4>🖥️ Màn hình Cluster</h4>
      <ul>
        <li>Đồng hồ tốc độ (0–160 km/h)</li>
        <li>Đồng hồ vòng tua (0–8 RPM)</li>
        <li>Các đèn cảnh báo: xi-nhan, đèn pha, ABS, check-engine…</li>
        <li>Cập nhật dữ liệu real-time từ ESP32</li>
        <li>Hiển thị nhiệt độ &amp; thời tiết (DHT22)</li>
        <li>Đồng hồ thời gian thực</li>
      </ul>
    </div>
    <div class="feature-card">
      <h4>🎵 Màn hình IVI</h4>
      <ul>
        <li>Phát nhạc từ thẻ nhớ qua DFPlayer Mini</li>
        <li>Điều khiển Play / Pause / Next / Previous</li>
        <li>Hiển thị tên bài hát &amp; tiến trình</li>
        <li>Danh sách phát (Playlist)</li>
        <li>Điều chỉnh âm lượng</li>
        <li>Cài đặt Light/Dark mode &amp; ngôn ngữ</li>
      </ul>
    </div>
    <div class="feature-card">
      <h4>🔌 Phần cứng ESP32</h4>
      <ul>
        <li>Nút nhấn mô phỏng xi-nhan, đèn pha, phanh…</li>
        <li>Biến trở điều chỉnh tốc độ / RPM</li>
        <li>Cảm biến DHT22 đo nhiệt độ &amp; độ ẩm</li>
        <li>Giao tiếp UART 115200 bps</li>
        <li>Lưu cài đặt vào EEPROM</li>
      </ul>
    </div>
    <div class="feature-card">
      <h4>💻 Phần mềm Qt/QML</h4>
      <ul>
        <li>QSerialPort nhận/gửi dữ liệu ESP32</li>
        <li>Signal–Slot đồng bộ C++ ↔ QML</li>
        <li>Animation mượt (gauge, icon)</li>
        <li>Hỗ trợ đa ngôn ngữ (Anh/Việt)</li>
        <li>Chế độ sáng / tối</li>
      </ul>
    </div>
  </div>

  <!-- KIẾN TRÚC -->
  <h2 id="kien-truc">3. Kiến trúc hệ thống</h2>

  <h3>3.1 Sơ đồ khối</h3>
  <div class="img-wrap">
    <!-- THAY THẾ src="#" bằng đường dẫn ảnh thực tế -->
    <img src="images/diagram2.png" alt="Sơ đồ khối hệ thống"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">🗂️</span>
      <span class="img-label">Sơ đồ khối hệ thống</span>
    </div>
    <p class="img-caption">Sơ đồ khối hệ thống</p>
  </div>

  <!-- CÔNG NGHỆ -->
  <h2 id="cong-nghe">4. Công nghệ &amp; Linh kiện</h2>

  <h3>4.1 Phần mềm</h3>
  <div class="tech-grid">
    <div class="tech-item">
      <div class="tech-icon blue">⚡</div>
      <div><div class="tech-title">Qt 6 / QML</div><div class="tech-sub">GUI Framework</div></div>
    </div>
    <div class="tech-item">
      <div class="tech-icon orange">🔗</div>
      <div><div class="tech-title">QSerialPort</div><div class="tech-sub">Serial communication</div></div>
    </div>
    <div class="tech-item">
      <div class="tech-icon purple">⚙️</div>
      <div><div class="tech-title">C++17</div><div class="tech-sub">Backend logic</div></div>
    </div>
    <div class="tech-item">
      <div class="tech-icon green">📋</div>
      <div><div class="tech-title">Arduino IDE</div><div class="tech-sub">ESP32 firmware</div></div>
    </div>
    <div class="tech-item">
      <div class="tech-icon blue">🎨</div>
      <div><div class="tech-title">EasyEDA</div><div class="tech-sub">PCB design</div></div>
    </div>
    <div class="tech-item">
      <div class="tech-icon red">📦</div>
      <div><div class="tech-title">Git / VCS</div><div class="tech-sub">Version control</div></div>
    </div>
  </div>

  <h3>4.2 Phần cứng</h3>
  <div class="tech-grid">
    <div class="tech-item">
      <div class="tech-icon orange">🔲</div>
      <div>
        <div class="tech-title">ESP32-WROOM-32E</div>
        <div class="tech-sub">Xtensa LX6 240 MHz, Wi-Fi + BLE</div>
      </div>
    </div>
    <div class="tech-item">
      <div class="tech-icon blue">🔌</div>
      <div>
        <div class="tech-title">USB–UART CP2102</div>
        <div class="tech-sub">Silicon Labs, tối đa 921600 bps</div>
      </div>
    </div>
    <div class="tech-item">
      <div class="tech-icon green">🎵</div>
      <div>
        <div class="tech-title">DFPlayer Mini (MP3-TF-16P)</div>
        <div class="tech-sub">MP3/WAV/WMA, thẻ TF, FAT32</div>
      </div>
    </div>
    <div class="tech-item">
      <div class="tech-icon purple">🌡️</div>
      <div>
        <div class="tech-title">DHT22</div>
        <div class="tech-sub">±0.5°C, ±2%RH, 3.3–6V</div>
      </div>
    </div>
  </div>

  <!-- GIAO DIỆN -->
  <h2 id="giao-dien">5. Giao diện</h2>

  <h3>5.1 Màn hình Cluster – Chế độ 1 (Sạc pin)</h3>
  <div class="img-wrap">
    <img src="images/Cluster1.png" alt="Giao diện Cluster 1"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">📊</span>
      <span class="img-label">Giao diện màn hình Cluster 1</span>
    </div>
    <p class="img-caption">Giao diện màn hình Cluster – hiển thị chế độ sạc pin</p>
  </div>

  <h3>5.2 Màn hình Cluster – Chế độ 2 (Thời tiết)</h3>
  <div class="img-wrap">
    <img src="images/Cluster2.png" alt="Giao diện Cluster 2"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">📊</span>
      <span class="img-label">Giao diện màn hình Cluster 2</span>
    </div>
    <p class="img-caption">Giao diện màn hình Cluster – hiển thị thông tin thời tiết</p>
  </div>

  <h3>5.3 Màn hình IVI – Phát nhạc</h3>
  <div class="img-wrap">
    <img src="images/IVI.png" alt="Giao diện IVI phát nhạc"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">🎵</span>
      <span class="img-label">Giao diện IVI – Phát nhạc</span>
    </div>
    <p class="img-caption">Giao diện phát nhạc trên màn hình IVI</p>
  </div>

  <h3>5.5 Sơ đồ nguyên lý &amp; PCB</h3>
  <div class="img-wrap">
    <img src="images/pcb.png" alt="Sơ đồ nguyên lý"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">🔧</span>
      <span class="img-label">Sơ đồ nguyên lý phần cứng</span>
    </div>
    <p class="img-caption">Sơ đồ nguyên lý phần cứng (EasyEDA)</p>
  </div>
  <div class="img-wrap">
    <img src="images/pcb1.png" alt="Thiết kế PCB"
         onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';" />
    <div class="img-placeholder" style="display:none;">
      <span class="img-icon">🟩</span>
      <span class="img-label">Thiết kế mạch PCB</span>
    </div>
    <p class="img-caption">Thiết kế mạch PCB</p>
  </div>

  <!-- CÀI ĐẶT -->
  <h2 id="cai-dat">6. Cài đặt &amp; Chạy thử</h2>

  <h3>6.1 Yêu cầu</h3>
  <div class="alert alert-info">
    ℹ️ Đảm bảo đã cài <strong>Qt 6.x</strong> (bao gồm Qt Quick &amp; QSerialPort), <strong>Arduino IDE</strong> (board esp32 by Espressif), driver <strong>CP210x</strong>.
  </div>
  <ul>
    <li>OS: Linux / Windows 10+ / macOS</li>
    <li>Qt 6.2+ với module <code>QtSerialPort</code></li>
    <li>Arduino IDE 2.x + ESP32 board package</li>
    <li>Driver CP2102 (Silicon Labs)</li>
  </ul>

  <h3>6.2 Nạp firmware ESP32</h3>
  <ol class="steps">
    <li>Kết nối ESP32 với máy tính qua USB–UART CP2102.</li>
    <li>Mở thư mục <code>firmware/esp32/</code> bằng Arduino IDE.</li>
    <li>Chọn board <strong>ESP32 Dev Module</strong> và cổng COM tương ứng.</li>
    <li>Nhấn <strong>Upload</strong> để nạp chương trình.</li>
  </ol>

  <h3>6.3 Build &amp; chạy ứng dụng Qt</h3>
  <pre><code># Clone repository
git clone https://github.com/NgocCa2506/HMI-Automotive
cd HMI-Automotive

# Build bằng Qt Creator (khuyến nghị)
# Hoặc build bằng command line:
mkdir build && cd build
cmake .. -DCMAKE_PREFIX_PATH=/path/to/Qt6
cmake --build . --parallel

# Chạy ứng dụng
./HMI_Automotive</code></pre>

  <h3>6.4 Cấu trúc thư mục</h3>
  <pre><code>hmi-automotive-esp32/
├── firmware/
│   └── esp32/          # Code Arduino cho ESP32
│       ├── main.ino
│       ├── SerialProtocol.h
│       └── DFPlayerController.h
├── src/
│   ├── backend/        # C++ classes
│   │   ├── SerialManager.h/.cpp
│   │   └── MediaController.h/.cpp
│   └── qml/            # Giao diện QML
│       ├── Cluster/
│       │   ├── ClusterWindow.qml
│       │   └── SpeedGauge.qml
│       └── IVI/
│           ├── IVIWindow.qml
│           └── MusicPlayer.qml
├── docs/
│   └── images/         # Ảnh dùng trong README
├── CMakeLists.txt
└── README.html         # File này</code></pre>

  <h3>6.5 Giao thức Serial</h3>
  <p>Dữ liệu truyền dưới dạng JSON, tốc độ <strong>115200 bps</strong>:</p>
  <pre><code>// ESP32 → PC (dữ liệu sensor)
{"speed":85,"rpm":3200,"temp":29,"humid":65,
 "turn_left":0,"turn_right":1,"high_beam":0,"brake":0,"fuel":41}

// PC → ESP32 (điều khiển nhạc)
{"cmd":"play","track":2}
{"cmd":"pause"}
{"cmd":"next"}
{"cmd":"volume","val":80}</code></pre>

  <!-- KẾT QUẢ KIỂM THỬ -->
  <h2 id="ket-thu">7. Kết quả kiểm thử</h2>

  <h3>7.1 Giao diện Cluster</h3>
  <table>
    <tr><th>#</th><th>Chức năng</th><th>Mô tả</th><th>Kết quả</th></tr>
    <tr><td>1</td><td>Hiển thị tốc độ</td><td>ESP32 gửi Speed 0 → 160 km/h</td><td class="ok">✅ Đạt – Gauge cập nhật mượt</td></tr>
    <tr><td>2</td><td>Hiển thị vòng tua</td><td>ESP32 gửi 0 → 8 RPM</td><td class="ok">✅ Đạt – Kim quét chính xác</td></tr>
    <tr><td>3</td><td>Đèn cảnh báo</td><td>Thao tác nút trên ESP32</td><td class="ok">✅ Đạt – Icon bật/tắt đúng</td></tr>
    <tr><td>4</td><td>Cập nhật realtime</td><td>Gửi dữ liệu liên tục</td><td class="ok">✅ Đạt – UI phản hồi tức thì</td></tr>
  </table>

  <h3>7.2 Giao diện IVI</h3>
  <table>
    <tr><th>#</th><th>Chức năng</th><th>Mô tả</th><th>Kết quả</th></tr>
    <tr><td>1</td><td>Play / Pause</td><td>Nhấn nút IVI hoặc ESP32</td><td class="ok">✅ Đạt – UI và phần cứng đồng bộ</td></tr>
    <tr><td>2</td><td>Chuyển bài</td><td>Nhấn Next / Previous</td><td class="ok">✅ Đạt – DFPlayer đổi bài chính xác</td></tr>
    <tr><td>3</td><td>Hiển thị tên bài</td><td>Gửi số track từ ESP32</td><td class="ok">✅ Đạt – Tên bài cập nhật đúng</td></tr>
    <tr><td>4</td><td>Trạng thái phát</td><td>Gửi playing/paused từ ESP32</td><td class="ok">✅ Đạt – Icon đổi đúng trạng thái</td></tr>
    <tr><td>5</td><td>Tương tác 2 chiều</td><td>QML gửi lệnh xuống ESP32</td><td class="ok">✅ Đạt – ESP32 xử lý và phản hồi</td></tr>
  </table>

  <h3>7.3 Phần cứng ESP32</h3>
  <table>
    <tr><th>#</th><th>Chức năng</th><th>Mô tả</th><th>Kết quả</th></tr>
    <tr><td>1</td><td>Đọc button</td><td>Nhấn từng nút mô phỏng</td><td class="ok">✅ Đạt – Không bị double-click</td></tr>
    <tr><td>2</td><td>Gửi dữ liệu Serial</td><td>Quét tốc độ, RPM, icon</td><td class="ok">✅ Đạt – Chuỗi gửi đúng format</td></tr>
    <tr><td>3</td><td>Nhận lệnh từ PC</td><td>Điều khiển nhạc từ QML</td><td class="ok">✅ Đạt – ESP32 xử lý đúng</td></tr>
    <tr><td>4</td><td>Ổn định đường truyền</td><td>Serial 115200 bps</td><td class="ok">✅ Đạt – Không mất gói dữ liệu</td></tr>
  </table>

  <!-- HẠN CHẾ -->
  <h2 id="han-che">8. Hạn chế &amp; Hướng phát triển</h2>
  <div class="feature-grid">
    <div class="feature-card">
      <h4>⚠️ Hạn chế hiện tại</h4>
      <ul>
        <li>Mới là mô phỏng, chưa triển khai trên ô tô thật</li>
        <li>Tốc độ/RPM mô phỏng qua nút nhấn, chưa lấy từ cảm biến thực</li>
        <li>IVI chưa có GPS, Bluetooth, kết nối điện thoại</li>
        <li>Giao diện chưa đạt chuẩn HMI công nghiệp</li>
      </ul>
    </div>
    <div class="feature-card">
      <h4>🚀 Hướng phát triển</h4>
      <ul>
        <li>Tích hợp CAN Bus để lấy dữ liệu ECU thực</li>
        <li>Thêm Bluetooth / Wi-Fi cho IVI</li>
        <li>Tích hợp định vị GPS</li>
        <li>Điều khiển bằng giọng nói</li>
        <li>Triển khai trên màn hình HMI thực tế</li>
      </ul>
    </div>
  </div>

  <h2>📚 Tài liệu tham khảo</h2>
  <div class="card">
    <ol style="font-size:14px; line-height:2;">
      <li><a href="https://doc.qt.io" target="_blank">Qt Company – Qt Documentation</a></li>
      <li><a href="https://qmlbook.github.io" target="_blank">Qt Company – QML Application Development Guide</a></li>
      <li><a href="https://www.espressif.com/en/support/documents/technical-documents" target="_blank">Espressif – ESP32 Series Datasheet &amp; Technical Reference</a></li>
      <li><a href="https://www.silabs.com" target="_blank">Silicon Labs – CP2102 USB-to-UART Bridge</a></li>
      <li><a href="https://wiki.dfrobot.com" target="_blank">DFRobot – DFPlayer Mini / MP3-TF-16P Documentation</a></li>
      <li><a href="https://doc.qt.io/qt-6/qserialport.html" target="_blank">Qt – QSerialPort Module</a></li>
    </ol>
  </div>

  <hr/>
  <div class="alert alert-warning">
    💡 <strong>Ghi chú ảnh:</strong> Các ảnh placeholder sẽ tự động hiển thị khi bạn đặt file ảnh đúng vào thư mục <code>docs/images/</code>. Tên file cần khớp với thuộc tính <code>src</code> trong các thẻ <code>&lt;img&gt;</code>.
  </div>

</div>

<!-- FOOTER -->
<footer>
  <p>© 2025 Nguyễn Ngọc Ca &amp; – Trường ĐH Công nghệ Thông tin &amp; Truyền thông Việt Hàn (VKU)</p>
  <p style="margin-top:6px; color:#90a4ae;">Đồ án Chuyên ngành 2 · Khoa Kỹ thuật Máy tính và Điện tử · Đà Nẵng, 12/2025</p>
</footer>

</body>
</html>