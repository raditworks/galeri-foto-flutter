import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/photo.dart';
import '../services/services.dart';

class FormPhotoPage extends StatefulWidget {
  final Photo? photo; // null = mode tambah, terisi = mode edit

  const FormPhotoPage({super.key, this.photo});

  @override
  State<FormPhotoPage> createState() => _FormPhotoPageState();
}

class _FormPhotoPageState extends State<FormPhotoPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judul;
  late final TextEditingController _deskripsi;
  XFile? _gambarBaru;
  Uint8List? _bytesGambarBaru;
  bool _menyimpan = false;

  bool get _modeEdit => widget.photo != null;

  @override
  void initState() {
    super.initState();
    _judul = TextEditingController(text: widget.photo?.title ?? '');
    _deskripsi = TextEditingController(text: widget.photo?.description ?? '');
  }

  @override
  void dispose() {
    _judul.dispose();
    _deskripsi.dispose();
    super.dispose();
  }

  Future<void> _pilihGambar(ImageSource sumber) async {
    try {
      final hasil = await ImagePicker().pickImage(
        source: sumber,
        maxWidth: 1280,
        imageQuality: 80,
      );
      if (hasil == null) return; // dibatalkan

      Uint8List? bytes;
      if (kIsWeb) {
        bytes = await hasil.readAsBytes();
      }

      if (!mounted) return;
      setState(() {
        _gambarBaru = hasil;
        _bytesGambarBaru = bytes;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Tidak bisa membuka gambar: $e')),
      );
    }
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_modeEdit && _gambarBaru == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih gambar terlebih dahulu')),
      );
      return;
    }

    setState(() => _menyimpan = true); // tampilkan indikator loading
    try {
      final judul = _judul.text.trim();
      final deskripsi =
      _deskripsi.text.trim().isEmpty ? null : _deskripsi.text.trim();

      if (_modeEdit) {
        await photoService.updatePhoto(
          photo: widget.photo!,
          title: judul,
          description: deskripsi,
          newImage: _gambarBaru,
        );
      } else {
        await photoService.createPhoto(
          title: judul,
          description: deskripsi,
          image: _gambarBaru!,
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto tersimpan')),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _menyimpan = false);
    }
  }

  Widget _pratinjau(ColorScheme scheme) {
    if (_gambarBaru != null) {
      if (kIsWeb) {
        if (_bytesGambarBaru == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return Image.memory(_bytesGambarBaru!, fit: BoxFit.cover);
      }
      return Image.file(File(_gambarBaru!.path), fit: BoxFit.cover);
    }
    if (_modeEdit) {
      return Image.network(widget.photo!.imageUrl, fit: BoxFit.cover);
    }
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.add_photo_alternate_outlined,
            size: 36,
            color: scheme.secondary,
          ),
          const SizedBox(height: 6),
          Text(
            'Belum ada gambar',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(_modeEdit ? 'Edit Foto' : 'Tambah Foto')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Container(
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: scheme.outline),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: _pratinjau(scheme),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _menyimpan
                        ? null
                        : () => _pilihGambar(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_rounded),
                    label: const Text('Galeri'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _menyimpan
                        ? null
                        : () => _pilihGambar(ImageSource.camera),
                    icon: const Icon(Icons.photo_camera_rounded),
                    label: const Text('Kamera'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _judul,
              enabled: !_menyimpan,
              maxLength: 100,
              decoration: const InputDecoration(
                labelText: 'Judul',
              ),
              validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Judul wajib diisi' : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _deskripsi,
              enabled: !_menyimpan,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (opsional)',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 46,
              child: FilledButton(
                onPressed: _menyimpan ? null : _simpan,
                child: _menyimpan
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}