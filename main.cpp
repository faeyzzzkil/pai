#include <iostream>
#include <cstdlib> 

using namespace std;
enum class Bahasa {
    Indonesia,
    English
};
const char* teks(Bahasa bahasa, const char* indonesia, const char* english) {
    return bahasa == Bahasa::Indonesia ? indonesia : english;
}
void bersihkanLayar() {
    #ifdef _WIN32
        system("cls");
    #else
        system("clear");
    #endif
}

int totalHarga = 0;
int totalKalori = 0;
float totalProtein = 0;
int diskon = 0;
int totalBayar = 0;
void menuMakananBerat(Bahasa bahasa) {
    int pilih, porsi = 0;

    cout << "╭────────────────────────────────────────────────────────────────╮\n";
    cout << teks(bahasa,
            "│                         Makanan Berat                          │\n",
            "│                          Main Course                           │\n");
    cout << "├────────────────────────────────────────────────────────────────┤\n";
    cout << teks(bahasa,
            "│ [1] Nasi merah Dada Ayam - Rp 25.000 (450 kkal) (35 gram)      │\n",
            "│ [1] Chicken Brown Rice Bowl- Rp 25.000 (450 cal) (35 grams)    │\n");
    cout << teks(bahasa,
            "│ [2] Salad Sayur - Rp 22.000 (250 kkal) (5 gram)                │\n",
            "│ [2] Veggie Salad - Rp 22.000 (250 cal) (5 grams)               │\n");
    cout << teks(bahasa,
            "│ [3] Kebab Sayur - Rp 30.000 (400 kkal) (22 gram)                │\n",
            "│ [3] Salad Wrap - Rp 30.000 (400 cal) (22 grams)                │\n");
    cout << teks(bahasa,
            "│ [4] Kentang Tumbuk - Rp 20.000 (250 kkal) (6 gram)              │\n",
            "│ [4] Mashed Potatoes - Rp 20.000 (250 cal) (6 grams)            │\n");
    cout << teks(bahasa,
            "│ [5] Sandwich - Rp 23.000 (380 kkal) (18 gram)                  │\n",
            "│ [5] Sandwich - Rp 23.000 (380 cal) (18 grams)                  │\n");
    cout << "╰────────────────────────────────────────────────────────────────╯\n";

    cout << teks(bahasa, "Pilih (1-5): ", "Choose (1-5): ");
    cin >> pilih;

    if (pilih < 1 || pilih > 5) {
        cout << teks(bahasa, "Pilih Kategori Yang Valid\n", "Choose a Valid Category\n");
        return;
    }
    cout << teks(bahasa, "Jumlah porsi: ", "Servings: ");
    cin >> porsi;
    if (porsi <= 0) {
    cout << teks(bahasa, "Jumlah porsi harus lebih dari 0.\n",
                         "Servings must be more than 0.\n");
    return;
    }
    if (porsi > 0) {
        if(pilih == 1) {
            totalHarga += 25000 * porsi;
            totalKalori += 450 * porsi;
            totalProtein += 35 * porsi;
        }
        else if(pilih == 2) {
            totalHarga += 22000 * porsi;
            totalKalori += 250 * porsi;
            totalProtein += 5 * porsi;
        }
        else if(pilih == 3) {
            totalHarga += 30000 * porsi;
            totalKalori += 400 * porsi;
            totalProtein += 22 * porsi;
        }
        else if(pilih == 4) {
            totalHarga += 20000 * porsi;
            totalKalori += 250 * porsi;
            totalProtein += 6 * porsi;
        }
        else if(pilih == 5) {
            totalHarga += 23000 * porsi;
            totalKalori += 380 * porsi;
            totalProtein += 18 * porsi;
        }
        else {
            cout << teks(bahasa,"Pilihan Tidak Ada\n","Invalid Option\n");
        }
    }
}

void menuMakananRingan(Bahasa bahasa) {
    int pilih, porsi = 0;

    cout << "╭────────────────────────────────────────────────────╮\n";
    cout << teks(bahasa, 
            "│                      Makanan Ringan                │\n",
            "│                      Snacks                        │\n");
    cout << "├────────────────────────────────────────────────────┤\n";
    cout << teks(bahasa,
            "│ [1] Edamame rebus - Rp 15.000 (120 kkal) (11gram)  │\n", 
            "│ [1] Boiled Edamame - Rp 15.000 (120 cal) (11grams) │\n");
    cout << teks(bahasa,
            "│ [2] Yogurt - Rp 15.000 (150 kkal) (12 gram)        │\n",
            "│ [2] Yogurt - Rp 15.000 (150 cal) (12 grams)        │\n");
    cout << teks(bahasa,
            "│ [3] Tahu Kukus - Rp 20.000 (80 kkal) (8 gram)      │\n",
            "│ [3] Steamed Tofu - Rp 20.000 (80 cal) (8 grams)    │\n");
    cout << teks(bahasa, 
            "│ [4] Pisang - Rp 5.000 (90 kkal) (1 gram)           │\n",
            "│ [4] Banana - Rp 5.000 (90 cal) (1 grams)           │\n");
    cout << teks(bahasa, 
            "│ [5] Telur rebus - Rp 5.000 (80 kkal) (7gram)       │\n", 
            "│ [5] Boiled Egg - Rp 5.000 (80 cal) (7grams)        │\n");
    cout << "╰────────────────────────────────────────────────────╯\n";
    cout << teks(bahasa, "Pilih (1-5): ", "Choose (1-5): ");
    cin >> pilih;

    if (pilih < 1 || pilih > 5) {
        cout << teks(bahasa, "Pilih Kategori Yang Valid\n", "Choose a Valid Category\n");
        return;
    }
    cout << teks(bahasa, "Jumlah porsi: ", "Servings: ");
    cin >> porsi;
    if (porsi <= 0) {
    cout << teks(bahasa, "Jumlah porsi harus lebih dari 0.\n",
                         "Servings must be greater than 0.\n");
    return;
    }
    if (porsi > 0) {
        if(pilih == 1) {
            totalHarga += 15000 * porsi;
            totalKalori += 120 * porsi;
            totalProtein += 11 * porsi;
        }
        else if(pilih == 2) {
            totalHarga += 15000 * porsi;
            totalKalori += 150 * porsi;
            totalProtein += 12 * porsi;
        }
        else if(pilih == 3) {
            totalHarga += 20000 * porsi;
            totalKalori += 80 * porsi;
            totalProtein += 8 * porsi;
        }
        else if(pilih == 4) {
            totalHarga += 5000 * porsi;
            totalKalori += 90 * porsi;
            totalProtein += 1 * porsi;
        }
        else if(pilih == 5) {
            totalHarga += 5000 * porsi;
            totalKalori += 80 * porsi;
            totalProtein += 7 * porsi;
        }
        else {
            cout << teks(bahasa,"Pilihan Tidak Ada\n","Invalid Option\n");
        }
    }
}

void menuMinuman(Bahasa bahasa){
    int pilih, porsi = 0;
    
    cout << "╭────────────────────────────────────────────────────╮\n";
    cout << teks(bahasa, 
            "│                      MINUMAN                       │\n", 
            "│                       DRINKS                       │\n");
    cout << "├────────────────────────────────────────────────────┤\n";
    cout << teks(bahasa, 
            "│ [1] Air Putih   - Rp 5.000  (0 kkal, 0 gram)       │\n", 
            "│ [1] Mineral Water - Rp 5.000  (0 cal, 0 grams)     │\n");
    cout << teks(bahasa, 
            "│ [2] Air Kelapa  - Rp 10.000 (2 kkal, 0.2 gram)     │\n", 
            "│ [2] Coconut Water - Rp 10.000 (2 cal, 0.2 grams)   │\n");
    cout << teks(bahasa, 
            "│ [3] Jus Apel    - Rp 15.000 (150 kkal, 1 gram)     │\n", 
            "│ [3] Apple Juice   - Rp 15.000 (150 cal, 1 gram)    │\n");
    cout << teks(bahasa, 
            "│ [4] Jus Mangga  - Rp 26.000 (200 kkal, 1 gram)     │\n", 
            "│ [4] Mango Juice   - Rp 26.000 (200 cal, 1 gram)    │\n");
    cout << teks(bahasa, 
            "│ [5] Jus Sayur   - Rp 10.000 (100 kkal, 3 gram)     │\n", 
            "│ [5] Vegetable Juice - Rp 10.000 (100 cal, 3 grams) │\n");
    cout << "╰────────────────────────────────────────────────────╯\n";
    cout << teks(bahasa, "Pilih (1-5): ", "Choose (1-5): ");
    cin >> pilih;
    if (pilih < 1 || pilih > 5) {
        cout << teks(bahasa, "Pilih Kategori Yang Valid\n", "Choose a Valid Category\n");
        return;
    }
    cout << teks(bahasa, "Jumlah porsi: ", "Servings: ");
    cin >> porsi;
    if (porsi <= 0) {
    cout << teks(bahasa, "Jumlah porsi harus lebih dari 0.\n",
                         "Servings must be more than 0.\n");
    return;
    }
    if (porsi > 0) {
        if(pilih == 1) {
            totalHarga += 5000 * porsi;
            totalKalori += 0 * porsi;
            totalProtein += 0 * porsi;
        }
        else if(pilih == 2) {
            totalHarga += 10000 * porsi;
            totalKalori += 2 * porsi;
            totalProtein += 0.2 * porsi;
        }
        else if(pilih == 3) {
            totalHarga += 15000 * porsi;
            totalKalori += 150 * porsi;
            totalProtein += 1 * porsi;
        }
        else if(pilih == 4) {
            totalHarga += 26000 * porsi;
            totalKalori += 200 * porsi;
            totalProtein += 1 * porsi;
        }
        else if(pilih == 5) {
            totalHarga += 10000 * porsi;
            totalKalori += 100 * porsi;
            totalProtein += 3 * porsi;
        }
        else {
            cout << teks(bahasa,"Pilihan Tidak Ada  \n","Invalid Option  \n");
        }
    }
}
void pilihKategori(Bahasa bahasa) {
    int kate;
    char tambah;

    while(true) {
        bersihkanLayar();
        cout << "╭──────────────────────────────────────────────────╮\n";
        cout << teks(bahasa, 
                "│ Silakan pilih kategori:                          │\n", 
                "│ Please select a category:                        │\n");
        cout << "├──────────────────────────────────────────────────┤\n";
        cout << teks(bahasa, 
                "│ [1] Makanan Berat                                │\n", 
                "│ [1] Main Course                                  │\n");
        cout << teks(bahasa, 
                "│ [2] Makanan Ringan                               │\n", 
                "│ [2] Snack                                        │\n");
        cout << teks(bahasa, 
                "│ [3] Minuman                                      │\n", 
                "│ [3] Drink                                        │\n");
        cout << "╰──────────────────────────────────────────────────╯\n";
        cout << teks(bahasa, "Pilih kategori (1-3): ", "Choose Category (1-3): ");
        cin >> kate;

        if(kate == 1) {
            menuMakananBerat(bahasa);
        }
        else if(kate == 2) {
            menuMakananRingan(bahasa);
        }
        else if(kate == 3) {
            menuMinuman(bahasa);
        }
        else {
        cout << teks(bahasa, "Pilihan Tidak ada\n", "Invalid Choice\n");
        cout << teks(bahasa, "Tekan Enter Untuk Coba Lagi...","Press Enter To Try Again...");
        cin.ignore();
        cin.get();
        continue;
        }

        cout << teks(bahasa, "\nPilih Kategori Menu Lagi (y/n)? ", "\nSelect Another Menu (y/n)? ");
        cin >> tambah;

        if (tambah != 'y' && tambah != 'Y') {
        break;
    }
  }
}

void tampilkanTUI() {
    bersihkanLayar();
    cout << "█  █ █▀▀ █▀█ █   ▀▀█▀▀ █  █ █  █   █▀▀ █▀█ █▄  █ ▀▀█▀▀ █▀▀ █▀▀ █▄  █\n";
    cout << "█▀▄█ █▀▀ █▀█ █     █   █▀▄█ ▀▄▄█   █   █▀█ █ █ █   █   █▀▀ █▀▀ █ █ █\n";
    cout << "▀  ▀ ▀▀▀ ▀ ▀ ▀▀▀   ▀   ▀  ▀ ▄▄▄▀   ▀▀▀ ▀ ▀ ▀  ▀█   ▀   ▀▀▀ ▀▀▀ ▀  ▀█\n\n";

    cout << "╭──────────────────────────────────────────────────╮\n";
    cout << "│ Silakan pilih bahasa / Please select language:   │\n";
    cout << "├──────────────────────────────────────────────────┤\n";
    cout << "│ [1] Bahasa Indonesia                             │\n";
    cout << "│ [2] English                                      │\n";
    cout << "│ [0] Keluar / Exit                                │\n";
    cout << "╰──────────────────────────────────────────────────╯\n";

    cout << " * ready | Ketik angka pilihan lalu tekan Enter\n\n";
    cout << "> ";
}

void program(Bahasa bahasa) {
    char ulang;
    do {
        bersihkanLayar();
        totalHarga = 0;
        totalKalori = 0;
        totalProtein = 0;

        pilihKategori(bahasa);

        cout << "\n========="<<
           teks(bahasa,"Note Pembayaran","Payment Receipt") 
           <<"=========="<<endl;
        cout << teks(bahasa,"Total Harga   : Rp ","Total Price: Rp ") << totalHarga << endl;
        cout << teks(bahasa,"Total Kalori  : ","Total Calories: ") << totalKalori << " kkal" << endl;
        cout << teks(bahasa,"Total Protein : ","Total Protein : ") << totalProtein << " gram" << endl;
        
        cout << teks(bahasa,"\nApakah Anda Ingin Mengulang Pesanan (y/n)? ","\nWould you like to repeat your order?");
        cin >> ulang;
    } while (ulang == 'y' || ulang == 'Y');
    cout << teks(bahasa, "\nTerima kasih sudah membeli!", "\nThank you for your purchase!") << endl;
}

int main() {
    system("color F0");
    #ifdef _WIN32
        system("chcp 65001 > nul");
    #endif

    int pilihan;

    while (true) {
        tampilkanTUI();
        if (!(cin >> pilihan)) {
            cin.clear();
            cin.ignore(10000, '\n');
            continue;
        }
        
        if (pilihan == 1) {
            program(Bahasa::Indonesia);
            break; 
        } 
        else if (pilihan == 2) {
            program(Bahasa::English);
            break;
        } 
        else if (pilihan == 0) {
            cout << "\nKeluar dari program. Sampai jumpa!\n";
            break;
        } 
        else {
            cout << "\nPilihan tidak valid! Tekan Enter untuk coba lagi...";
            cin.ignore();
            cin.get();
        }
    }

    return 0;
}
