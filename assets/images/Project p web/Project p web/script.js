// SEARCH
function searchWisata() {
  let input = document.getElementById("searchInput").value.toLowerCase();
  let cards = document.getElementsByClassName("wisata");

  for (let i = 0; i < cards.length; i++) {
    let text = cards[i].innerText.toLowerCase();
    cards[i].style.display = text.includes(input) ? "" : "none";
  }
}

let hargaGlobal = 0;
let nomorGlobal = "";
let namaGlobal = "";

// OPEN MODAL
function openModal(nama, desc, jam, harga, no, img) {
  document.getElementById("modal").style.display = "flex";

  document.getElementById("modalNama").innerText = nama;
  document.getElementById("modalDesc").innerText = desc;
  document.getElementById("modalJam").innerText = "🕒 " + jam;
  document.getElementById("modalHarga").innerText = "💰 Rp" + harga;
  document.getElementById("modalImg").src = img;

  hargaGlobal = harga;
  nomorGlobal = no;
  namaGlobal = nama;

  document.getElementById("jumlah").value = 1;
  updateTotal();
}

// CLOSE
function closeModal() {
  document.getElementById("modal").style.display = "none";
}

// TOTAL + WA
function updateTotal() {
  let jumlah = document.getElementById("jumlah").value;
  let total = jumlah * hargaGlobal;

  document.getElementById("total").innerText = "Rp" + total;

  document.getElementById("btnWA").onclick = function() {
    let pesan = `Halo, saya ingin reservasi:
Wisata: ${namaGlobal}
Jumlah orang: ${jumlah}
Total: Rp${total}`;

    window.open("https://wa.me/" + nomorGlobal + "?text=" + encodeURIComponent(pesan));
  }
}