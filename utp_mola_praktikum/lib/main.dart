
import 'package:flutter/material.dart';


void main() {
 
  runApp(const GoogleFotoClone());
}


class GoogleFotoClone extends StatelessWidget {
  
  const GoogleFotoClone({Key? key}) : super(key: key);

  
  @override
  Widget build(BuildContext context) {
     return MaterialApp(
     
      debugShowCheckedModeBanner: false,
      
      title: 'Google Foto Clone',
     
      theme: ThemeData(
        
        scaffoldBackgroundColor: Colors.white,
        
        appBarTheme: const AppBarTheme(
         
          backgroundColor: Colors.white,
        
          foregroundColor: Colors.black87,
         
          elevation: 0,
        ),
      ),
     
      home: const MainNavigationScreen(),
    );
  }
}


// NAVIGASI UTAMA (3 TAB DI BAWAH)
class MainNavigationScreen extends StatefulWidget {
  
  const MainNavigationScreen({Key? key}) : super(key: key);

   @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}


class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

 
  final List<Widget> _pages = [
    const HalamanBerandaFoto(),
    const HalamanPencarian(),
    const HalamanGaleri(),
  ];

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        body: _pages[_selectedIndex],
     bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
         onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        // ngatur background navigasi
        backgroundColor: Colors.white,
        // ngatur background navigasi yg lagi di klik
        indicatorColor: Colors.blue.shade100,
        destinations: const [
          
          NavigationDestination(
            // Ikon saat g diklik
            icon: Icon(Icons.photo_outlined),
            // Ikon saat diklik
            selectedIcon: Icon(Icons.photo),
            // label ikon
            label: 'Foto',
          ),
          
          NavigationDestination(
           
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Telusuri',
          ),
        
          NavigationDestination(
           
            icon: Icon(Icons.photo_library_outlined),
            selectedIcon: Icon(Icons.photo_library),
            label: 'Galeri',
          ),
        ],
      ),
    );
  }
}


// TAMPILAN 1: HALAMAN BERANDA FOTO
class HalamanBerandaFoto extends StatelessWidget {
  
  const HalamanBerandaFoto({Key? key}) : super(key: key);

 
  List<String> get _hariIni => [
        'assets/images/foto1.jpg', 
        'assets/images/foto2.jpg', 
        'assets/images/foto3.jpg', 
        'assets/images/foto4.jpg', 
        'assets/images/foto11.jpg', 
      ];

  
  List<String> get _kemarin => [
        'assets/images/foto5.jpg', 
        'assets/images/foto6.jpg', 
        'assets/images/foto7.jpg', 
        'assets/images/foto8.jpg', 
        'assets/images/foto9.jpg', 
      ];

 
  List<String> get _sabtu => [
        'assets/images/foto1.jpg', 
        'assets/images/foto2.jpg', 
        'assets/images/foto3.jpg', 
        'assets/images/foto4.jpg', 
        'assets/images/foto5.jpg', 
      ];

  
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      
      appBar: AppBar(
      
        title: const Text('Google Foto', style: TextStyle(fontSize: 20)),
       
        actions: [
          
          IconButton(onPressed: () {}, icon: const Icon(Icons.cast)),
          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/foto11.jpg'),
            ),
          ),
        ],
      ),

      body: CustomScrollView(
       
        slivers: [
          _buildTanggalHeader('Hari ini'),
          _buildFotoGrid(context, _hariIni),
          _buildTanggalHeader('Kemarin'),
          _buildFotoGrid(context, _kemarin),
          _buildTanggalHeader('Sabtu, 14 Okt'),
          _buildFotoGrid(context, _sabtu),
        ],
      ),
    );
  }

 Widget _buildTanggalHeader(String tanggal) {
    return SliverToBoxAdapter(
      
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
        
        child: Text(
          tanggal,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

 
  Widget _buildFotoGrid(BuildContext context, List<String> listFoto) {
    
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 2,
          crossAxisSpacing: 2,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            
            final pathFoto = listFoto[index];
          
            return GestureDetector(
            
              onTap: () {
          
                Navigator.push(
                  context,
                
                  MaterialPageRoute(
                  
                    builder: (context) => LayarDetailFoto(imagePath: pathFoto),
                  ),
                );
              },
             
              child: Image.asset(
                pathFoto,
               
                fit: BoxFit.cover,
           
                errorBuilder: (context, error, stackTrace) {
                 
                  return Container(
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            );
          },
         
          childCount: listFoto.length,
        ),
      ),
    );
  }
}


// TAMPILAN 2: HALAMAN PENCARIAN
class HalamanPencarian extends StatelessWidget {
  
  const HalamanPencarian({Key? key}) : super(key: key);

  
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      
      appBar: AppBar(
        title: Container(
          height: 45, 
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(30),
          ),
          
          child: const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              hintText: 'Telusuri foto Anda',
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        //pp sebelah kolom pencarian
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/images/foto11.jpg'),
            ),
          )
        ],
      ),
      
      body: ListView(
        padding: const EdgeInsets.all(16), 
        children: [
          // Judul kategori 
          const Text('Orang & hewan peliharaan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12), 
          
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal, 
              itemCount: 5, 
              itemBuilder: (context, index) {
               
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  
                  child: CircleAvatar(
                    radius: 45, 
                    backgroundImage:
                        AssetImage('assets/images/foto${index + 1}.jpg'), 
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 30), 
          const Text('Tempat',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 25), 

          Row(
            children: [
              _buildKategoriCard('Bandar Lampung', 'assets/images/foto6.jpg'),
              const SizedBox(width: 30 ), 
              _buildKategoriCard('Bandung', 'assets/images/foto7.jpg'),
            ],
          ),
        ],
      ),
    );
  }

   Widget _buildKategoriCard(String judul, String imgPath){ 
    return Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12), 
        child: Stack(
          children: [
           
            Image.asset(imgPath,
                height: 100, width: double.infinity, fit: BoxFit.cover),
            //ngatur transparansi kategori tmpt
            Container(
              height: 100,
              color: Colors.black.withOpacity(0.3), // Tingkat transparansi hitam 30%.
              alignment: Alignment.center, 
              child: Text(
                judul,
                style: const TextStyle(
                  color: Colors.white, 
                  fontWeight: FontWeight.bold, 
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}


// TAMPILAN 3: HALAMAN GALERI (LIBRARY)

class HalamanGaleri extends StatelessWidget {

  const HalamanGaleri({Key? key}) : super(key: key);

  
  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
     
      appBar: AppBar(
        title: const Text('Galeri'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Baris menu pintasan cepat (Favorit, Arsip, Sampah).
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween, 
            children: [
              _buildMenuChip(Icons.favorite_border, 'Favorit'),
              _buildMenuChip(Icons.archive_outlined, 'Arsip'),
              _buildMenuChip(Icons.delete_outline, 'Sampah'),
            ],
          ),
          const SizedBox(height: 24), 
          const Text('Foto di perangkat',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          SizedBox(
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                
                _buildAlbumFolder('Kamera', 'assets/images/foto8.jpg'),
                _buildAlbumFolder('WhatsApp Images', 'assets/images/foto9.jpg'),
                _buildAlbumFolder('Screenshots', 'assets/images/foto10.jpg'),
                _buildAlbumFolder('Instagram', 'assets/images/foto11.jpg'),
              ],
            ),
          )
        ],
      ),
    );
  }

  
  Widget _buildMenuChip(IconData ikon, String judul) {
    return Container(
      width: 100, 
      padding: const EdgeInsets.symmetric(vertical: 12), 
      decoration: BoxDecoration(
        color: Colors.blue.shade50, 
        borderRadius: BorderRadius.circular(12), 
      ),
    
      child: Column(
        children: [
         
          Icon(ikon, color: Colors.blue.shade700),
          const SizedBox(height: 8), // Spasi antar ikon dan teks.
          
          Text(judul,
              style: TextStyle(color: Colors.blue.shade700, fontSize: 12)),
        ],
      ),
    );
  }


  Widget _buildAlbumFolder(String judul, String imgPath) {
   
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
           
            child: Image.asset(imgPath,
                height: 110, width: 110, fit: BoxFit.cover),
          ),
          const SizedBox(height: 8), 
          Text(judul,
              style:
                  const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        ],
      ),
    );
  }
}


// TAMPILAN 4: DETAIL FOTO FULL SCREEN

class LayarDetailFoto extends StatelessWidget {
  final String imagePath;

  const LayarDetailFoto({Key? key, required this.imagePath}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, 
      appBar: AppBar(
        backgroundColor: Colors.black, 
        foregroundColor: Colors.white, 
        elevation: 0, 
       
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.cast)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.star_border)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: Center(
        
        child: InteractiveViewer(
          // Menampilkan foto yang dipilih dan menyesuaikan agar muat utuh di layar.
          child: Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ),
      
      bottomNavigationBar: BottomAppBar(
        color: Colors.black, 
        height: 75, 
        padding: EdgeInsets.zero, 
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0), 
          
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            
              _actionIcon(Icons.share, 'Bagikan'),
              _actionIcon(Icons.tune, 'Edit'),
              _actionIcon(Icons.lens, 'Lens'),
              _actionIcon(Icons.delete_outline, 'Hapus'),
            ],
          ),
        ),
      ),
    );
  }

 
  Widget _actionIcon(IconData icon, String label) {
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
     
        Icon(icon, color: Colors.white),
        const SizedBox(height: 4), 
        
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }
}