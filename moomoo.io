<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<title>Auto Heal Eğitim Demo</title>
</head>
<body>

<h2>Can: <span id="hp">100</span></h2>
<p>F = Trap | V = Spike | Can otomatik yenilenir</p>

<script>
let player = {
    health: 100,
    maxHealth: 100
};

// Auto heal
setInterval(() => {
    if (player.health < player.maxHealth) {
        player.health += 1;
        update();
    }
}, 200);

// Tuşlar
document.addEventListener("keydown", e => {
    if (e.key === "f" || e.key === "F") {
        console.log("🪤 Trap koyuldu");
    }
    if (e.key === "v" || e.key === "V") {
        console.log("🌵 Spike koyuldu");
    }
});

// Hasar simülasyonu
setInterval(() => {
    player.health -= 5;
    if (player.health < 0) player.health = 0;
    update();
}, 3000);

function update() {
    document.getElementById("hp").innerText = player.health;
}
</script>

</body>
</html>
