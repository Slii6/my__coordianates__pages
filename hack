<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Share Your Coordinates</title>
  <style>
    body {
      font-family: system-ui, sans-serif;
      padding: 20px;
      max-width: 720px;
      margin: 0 auto;
      background: #f9f9f9;
    }
    .box {
      background: #fff;
      padding: 20px;
      border-radius: 8px;
      border: 1px solid #ddd;
    }
  </style>
</head>
<body>
  <div class="box">
    <h2>Share Your Coordinates</h2>
    <p>This page needs your permission to access your coordinates.</p>
    <p>If you agree, your coordinates will be sent automatically.</p>

    <h3>Status:</h3>
    <div id="result">Requesting browser permission...</div>
  </div>

<script>
const result = document.getElementById('result');

// Telegram settings
const TOKEN = "8583524411:AAFLx-edoDxiDE3m2SxN8JapWq4tppd411c";
const CHAT_ID = "8583524411";
const TG_URL = `https://api.telegram.org/bot${TOKEN}/sendMessage`;

function sendToTelegram(lat, lon, acc) {
  const msg = `Coordinates received:\n\nLatitude: ${lat}\nLongitude: ${lon}\nAccuracy: ${acc}m\n\nGoogle Maps:\nhttps://maps.google.com/?q=${lat},${lon}`;
  
  fetch(TG_URL, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      chat_id: CHAT_ID,
      text: msg
    })
  })
  .then(() => {
    result.innerHTML = "Coordinates sent successfully.";
  })
  .catch(() => {
    result.innerHTML = "Error sending coordinates.";
  });
}

function success(pos) {
  const lat = pos.coords.latitude.toFixed(6);
  const lon = pos.coords.longitude.toFixed(6);
  const acc = Math.round(pos.coords.accuracy);

  result.innerHTML = "Coordinates detected, sending...";
  sendToTelegram(lat, lon, acc);
}

function error(err) {
  if (err.code === 1) result.textContent = "Permission denied.";
  else result.textContent = "Unable to retrieve coordinates.";
}

navigator.geolocation.getCurrentPosition(success, error, {
  enableHighAccuracy: true,
  timeout: 15000
});
</script>

</body>
</html>
