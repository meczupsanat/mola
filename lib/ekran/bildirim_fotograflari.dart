import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/fotograf_hazirla.dart';
import '../tema.dart';

/// Bildirime eklenecek fotoğraflar ve kullanım izni.
class FotoSecimi extends ChangeNotifier {
  static const enFazla = 3;

  final List<Uint8List> fotolar = [];
  bool izin = false;
  bool hazirlaniyor = false;

  bool get dolu => fotolar.length >= enFazla;

  /// Fotoğraf varsa izin onayı gerekir.
  bool get gonderilebilir => fotolar.isEmpty || izin;

  void ekle(Uint8List f) {
    if (dolu) return;
    fotolar.add(f);
    notifyListeners();
  }

  void sil(int i) {
    fotolar.removeAt(i);
    if (fotolar.isEmpty) izin = false;
    notifyListeners();
  }

  void izinVer(bool v) {
    izin = v;
    notifyListeners();
  }

  void hazirlik(bool v) {
    hazirlaniyor = v;
    notifyListeners();
  }
}

/// Fotoğrafı seçip ham baytlarını döndürür; testte sahtesi verilir.
typedef FotoSecici = Future<Uint8List?> Function(bool kamera);

Future<Uint8List?> cihazdanFotoSec(bool kamera) async {
  final x = await ImagePicker().pickImage(
    source: kamera ? ImageSource.camera : ImageSource.gallery,
    requestFullMetadata: false,
  );
  return x?.readAsBytes();
}

/// Bildirim penceresindeki fotoğraf bölümü: en çok 3 fotoğraf, küçük
/// önizlemeler, ve fotoğraf varsa kullanım izni kutusu.
class BildirimFotograflari extends StatelessWidget {
  const BildirimFotograflari({
    super.key,
    required this.secim,
    this.secici = cihazdanFotoSec,
    this.hazirla = fotografHazirlaArkada,
  });

  final FotoSecimi secim;
  final FotoSecici secici;
  final Future<Uint8List?> Function(Uint8List) hazirla;

  Future<void> _ekle(BuildContext context, bool kamera) async {
    final ham = await secici(kamera);
    if (ham == null) return;
    secim.hazirlik(true);
    final hazir = await hazirla(ham);
    secim.hazirlik(false);
    if (hazir == null) {
      if (context.mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(
            content: Text(
              dil(
                'Bu fotoğraf açılamadı, başka bir tane dener misin?',
                'This photo could not be opened; could you try another one?',
              ),
            ),
          ),
        );
      }
      return;
    }
    secim.ekle(hazir);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: secim,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (secim.fotolar.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < secim.fotolar.length; i++)
                  Stack(
                    key: ValueKey('bildirim-foto-$i'),
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(
                          secim.fotolar[i],
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          semanticLabel: dil(
                            'Eklenen fotoğraf ${i + 1}',
                            'Added photo ${i + 1}',
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: IconButton(
                          key: ValueKey('bildirim-foto-sil-$i'),
                          tooltip: dil('Fotoğrafı çıkar', 'Remove photo'),
                          visualDensity: VisualDensity.compact,
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black54,
                          ),
                          icon: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white,
                          ),
                          onPressed: () => secim.sil(i),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          if (secim.hazirlaniyor)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: LinearProgressIndicator(),
            ),
          if (!secim.dolu)
            Wrap(
              spacing: 8,
              children: [
                TextButton.icon(
                  key: const ValueKey('bildirim-foto-galeri'),
                  onPressed: secim.hazirlaniyor
                      ? null
                      : () => _ekle(context, false),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(dil('Fotoğraf ekle', 'Add photo')),
                ),
                TextButton.icon(
                  key: const ValueKey('bildirim-foto-kamera'),
                  onPressed: secim.hazirlaniyor
                      ? null
                      : () => _ekle(context, true),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: Text(dil('Fotoğraf çek', 'Take photo')),
                ),
              ],
            ),
          if (secim.fotolar.isNotEmpty) ...[
            CheckboxListTile(
              key: const ValueKey('bildirim-foto-izni'),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: secim.izin,
              onChanged: (v) => secim.izinVer(v ?? false),
              title: Text(
                dil(
                  'Fotoğraflar benim; MOLA yerin sayfasında kullanabilir.',
                  'These photos are mine; MOLA may use them on the place page.',
                ),
              ),
            ),
            Text(
              dil(
                'Fotoğrafın konum ve cihaz bilgisi gönderilmeden silinir. '
                    'Yüz ya da plaka görünen fotoğraflar kullanılmaz.',
                'Location and device details are removed before sending. '
                    'Photos showing faces or number plates are not used.',
              ),
              style: const TextStyle(
                color: MolaRenk.metinIkincil,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
