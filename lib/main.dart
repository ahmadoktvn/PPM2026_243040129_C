import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

// =====================================================================
// PROFILE PAGE
// =====================================================================
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String nama = 'Ahmad';
  String bio = 'Belajar Flutter!';
  String pendidikan = 'Teknik Informatika - Semester 6';
  String lokasi = 'Bandung, Jawa Barat';
  String kontak = 'ahmadoktvn@gmail.com';

  // Menggunakan XFile agar kompatibel untuk Web dan Mobile
  XFile? profileImage;
  List<Map<String, dynamic>> pengalamanList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Profil Saya'),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menu Utama', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(leading: const Icon(Icons.person), title: const Text('Profil'), onTap: () => Navigator.pop(context)),
            ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Widget Gallery'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const GalleryHome()));
              },
            ),
            ListTile(
              leading: const Icon(Icons.upload_file),
              title: const Text('Upload Pengalaman'),
              onTap: () async {
                Navigator.pop(context);
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UploadPengalamanPage()),
                );
                if (result != null) {
                  setState(() {
                    pengalamanList.add(result);
                  });
                }
              },
            ),
            ListTile(leading: const Icon(Icons.settings), title: const Text('Pengaturan'), onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // === HEADER PROFIL ===
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue.shade100,
                    // Logika penyesuaian gambar (Web vs HP)
                    backgroundImage: profileImage != null
                        ? (kIsWeb ? NetworkImage(profileImage!.path) : FileImage(File(profileImage!.path))) as ImageProvider
                        : null,
                    child: profileImage == null ? const Icon(Icons.person, size: 50, color: Colors.white) : null,
                  ),
                  const SizedBox(height: 12),
                  Text(nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('Mahasiswa Teknik Informatika', style: TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // === BARIS STATISTIK ===
            Row(
              children: const [
                Expanded(child: _StatBox(label: 'Post', value: '12')),
                Expanded(child: _StatBox(label: 'Teman', value: '128')),
                Expanded(child: _StatBox(label: 'Like', value: '1.2K')),
              ],
            ),
            const SizedBox(height: 24),

            // === SECTION CARD ===
            _SectionCard(icon: Icons.info_outline, title: 'Tentang', content: bio),
            _SectionCard(icon: Icons.school, title: 'Pendidikan', content: pendidikan),
            _SectionCard(icon: Icons.location_on, title: 'Lokasi', content: lokasi),
            _SectionCard(icon: Icons.email, title: 'Kontak', content: kontak),

            // === SECTION SKILLS ===
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.star, color: Colors.blue, size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Skills', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8, runSpacing: 4,
                            children: const [
                              Chip(label: Text('Flutter')),
                              Chip(label: Text('Dart')),
                              Chip(label: Text('Java')),
                              Chip(label: Text('Python')),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // === SECTION PENGALAMAN (BONUS) ===
            if (pengalamanList.isNotEmpty) ...[
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Pengalaman', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              ...pengalamanList.map((pengalaman) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Logika penyesuaian gambar (Web vs HP)
                      if (pengalaman['image'] != null)
                        kIsWeb
                            ? Image.network(pengalaman['image'].path, width: double.infinity, height: 150, fit: BoxFit.cover)
                            : Image.file(File(pengalaman['image'].path), width: double.infinity, height: 150, fit: BoxFit.cover),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(pengalaman['judul'], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(pengalaman['deskripsi']),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],

            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditProfilePage(
                initialNama: nama,
                initialBio: bio,
                initialPendidikan: pendidikan,
                initialLokasi: lokasi,
                initialKontak: kontak,
                initialImage: profileImage,
              ),
            ),
          );

          if (result != null) {
            setState(() {
              nama = result['nama'];
              bio = result['bio'];
              pendidikan = result['pendidikan'];
              lokasi = result['lokasi'];
              kontak = result['kontak'];
              profileImage = result['image'];
            });
          }
        },
        icon: const Icon(Icons.edit),
        label: const Text('Edit Profil'),
      ),
    );
  }
}

// =====================================================================
// HALAMAN EDIT PROFIL
// =====================================================================
class EditProfilePage extends StatefulWidget {
  final String initialNama;
  final String initialBio;
  final String initialPendidikan;
  final String initialLokasi;
  final String initialKontak;
  final XFile? initialImage;

  const EditProfilePage({
    super.key,
    required this.initialNama,
    required this.initialBio,
    required this.initialPendidikan,
    required this.initialLokasi,
    required this.initialKontak,
    this.initialImage,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _namaController;
  late TextEditingController _bioController;
  late TextEditingController _pendidikanController;
  late TextEditingController _lokasiController;
  late TextEditingController _kontakController;
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.initialNama);
    _bioController = TextEditingController(text: widget.initialBio);
    _pendidikanController = TextEditingController(text: widget.initialPendidikan);
    _lokasiController = TextEditingController(text: widget.initialLokasi);
    _kontakController = TextEditingController(text: widget.initialKontak);
    _imageFile = widget.initialImage;
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Informasi Profil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            TextField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama Lengkap', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _bioController, decoration: const InputDecoration(labelText: 'Bio/Tentang', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _pendidikanController, decoration: const InputDecoration(labelText: 'Pendidikan', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _lokasiController, decoration: const InputDecoration(labelText: 'Lokasi', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _kontakController, decoration: const InputDecoration(labelText: 'Kontak', border: OutlineInputBorder())),
            const SizedBox(height: 24),

            const Text('Foto Profil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 8),
            // Logika penyesuaian gambar (Web vs HP)
            if (_imageFile != null)
              kIsWeb
                  ? Image.network(_imageFile!.path, height: 100, width: 100, fit: BoxFit.cover)
                  : Image.file(File(_imageFile!.path), height: 100, width: 100, fit: BoxFit.cover),

            ElevatedButton.icon(onPressed: _pickImage, icon: const Icon(Icons.image), label: const Text('Ganti Foto dari Galeri')),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  'nama': _namaController.text,
                  'bio': _bioController.text,
                  'pendidikan': _pendidikanController.text,
                  'lokasi': _lokasiController.text,
                  'kontak': _kontakController.text,
                  'image': _imageFile,
                });
              },
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Simpan Perubahan', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// HALAMAN UPLOAD PENGALAMAN (BONUS)
// =====================================================================
class UploadPengalamanPage extends StatefulWidget {
  const UploadPengalamanPage({super.key});

  @override
  State<UploadPengalamanPage> createState() => _UploadPengalamanPageState();
}

class _UploadPengalamanPageState extends State<UploadPengalamanPage> {
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  XFile? _imageFile;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = pickedFile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Pengalaman')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Informasi Pengalaman', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            TextField(controller: _judulController, decoration: const InputDecoration(labelText: 'Judul', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: _deskripsiController, maxLines: 3, decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 150,
                color: Colors.grey.shade300,
                child: _imageFile != null
                // Logika penyesuaian gambar (Web vs HP)
                    ? (kIsWeb ? Image.network(_imageFile!.path, fit: BoxFit.cover) : Image.file(File(_imageFile!.path), fit: BoxFit.cover))
                    : const Center(child: Text('Ketuk untuk pilih gambar')),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                if (_judulController.text.isNotEmpty && _deskripsiController.text.isNotEmpty) {
                  Navigator.pop(context, {
                    'judul': _judulController.text,
                    'deskripsi': _deskripsiController.text,
                    'image': _imageFile,
                  });
                }
              },
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
              child: const Text('Simpan Pengalaman', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// HELPER WIDGETS
// =====================================================================
class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey.shade600)),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  const _SectionCard({required this.icon, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.blue, size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(content, style: const TextStyle(height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================================
// WIDGET GALLERY (Bagian bawah ini tetap dari kode asli)
// =====================================================================
class GalleryHome extends StatelessWidget {
  const GalleryHome({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('Display', Icons.image, Colors.blue),
      ('Input', Icons.edit, Colors.green),
      ('Button', Icons.smart_button, Colors.orange),
      ('Feedback', Icons.notifications, Colors.purple),
      ('Layout', Icons.dashboard, Colors.teal),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Gallery')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final (name, icon, color) = categories[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(backgroundColor: color, child: Icon(icon, color: Colors.white)),
              title: Text(name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CategoryPage(name: name))),
            ),
          );
        },
      ),
    );
  }
}

class CategoryPage extends StatelessWidget {
  final String name;
  const CategoryPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    final body = switch (name) {
      'Display' => const _DisplayDemo(),
      'Input' => const _InputDemo(),
      'Button' => const _ButtonDemo(),
      'Feedback' => const _FeedbackDemo(),
      'Layout' => const _LayoutDemo(),
      _ => const Center(child: Text('?')),
    };
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: body),
    );
  }
}

// =====================================================================
// DEMO CLASSES
// =====================================================================
class _DisplayDemo extends StatelessWidget {
  const _DisplayDemo();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Card', style: TextStyle(fontWeight: FontWeight.bold)),
        const Card(child: ListTile(leading: Icon(Icons.album), title: Text('Judul Item'), subtitle: Text('Sub-judul'))),
        const SizedBox(height: 16),
        const Text('Chip', style: TextStyle(fontWeight: FontWeight.bold)),
        Wrap(spacing: 8, children: const [Chip(label: Text('Flutter')), Chip(label: Text('Dart')), Chip(label: Text('Mobile'))]),
        const SizedBox(height: 16),
        const Text('Divider', style: TextStyle(fontWeight: FontWeight.bold)),
        const Divider(thickness: 2),
      ],
    );
  }
}

class _InputDemo extends StatefulWidget {
  const _InputDemo();
  @override
  State<_InputDemo> createState() => _InputDemoState();
}
class _InputDemoState extends State<_InputDemo> {
  bool _checked = false;
  bool _switched = true;
  double _slider = 0.5;
  String? _dropdown = 'Apel';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TextField(decoration: InputDecoration(border: OutlineInputBorder(), labelText: 'Nama')),
        const SizedBox(height: 16),
        CheckboxListTile(title: const Text('Checkbox'), value: _checked, onChanged: (v) => setState(() => _checked = v ?? false)),
        SwitchListTile(title: const Text('Switch'), value: _switched, onChanged: (v) => setState(() => _switched = v)),
        Slider(value: _slider, onChanged: (v) => setState(() => _slider = v)),
        DropdownButton<String>(
          value: _dropdown,
          items: ['Apel', 'Jeruk', 'Mangga'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: (v) => setState(() => _dropdown = v),
        ),
      ],
    );
  }
}

class _ButtonDemo extends StatelessWidget {
  const _ButtonDemo();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ElevatedButton(onPressed: () {}, child: const Text('Elevated')),
        const SizedBox(height: 8),
        FilledButton(onPressed: () {}, child: const Text('Filled')),
      ],
    );
  }
}

class _FeedbackDemo extends StatelessWidget {
  const _FeedbackDemo();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Halo dari SnackBar!'))),
          child: const Text('Tampilkan SnackBar'),
        ),
        const SizedBox(height: 16),
        const LinearProgressIndicator(value: 0.6),
      ],
    );
  }
}

class _LayoutDemo extends StatelessWidget {
  const _LayoutDemo();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Wrap — auto-pindah baris'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: List.generate(8, (i) => Container(padding: const EdgeInsets.all(12), color: Colors.teal.shade100, child: Text('Item ${i + 1}'))),
        ),
      ],
    );
  }
}