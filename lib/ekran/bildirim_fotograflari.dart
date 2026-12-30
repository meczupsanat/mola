import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../dil.dart';
import '../servis/fotograf_hazirla.dart';
import '../tema.dart';
import 'bilesenler.dart';

/// Bildirime eklenecek fotoğraflar ve kullanım izni.
class FotoSecimi extends ChangeNotifier {
  FotoSecimi({this.izinGerek = true});

  /// Fotoğraf yayınlanabilir: kullanım izni kutusu çıkar. Değilse fotoğrafı
  /// yalnız MOLA ekibi görür.
  final bool izinGerek;

  static const enFazla = 3;

  final List<Uint8List> fotolar = [];
  bool izin = false;
  bool hazirlaniyor = false;
  bool _kapandi = false;

  bool get dolu => fotolar.length >= enFazla;

  /// Fotoğraf varsa izin onayı gerekir.
  bool get gonderilebilir => !izinGerek || fotolar.isEmpty || izin;

  void ekle(Uint8List f) {
    if (_kapandi || dolu) return;
    fotolar.add(f);
    notifyListeners();
  }

  void sil(int i) {
    if (_kapandi) return;
    fotolar.removeAt(i);
    if (fotolar.isEmpty) izin = false;
    notifyListeners();
  }

  void izinVer(bool v) {
    if (_kapandi) return;
    izin = v;
    notifyListeners();
  }

  void hazirlik(bool v) {
    if (_kapandi) return;
    hazirlaniyor = v;
    notifyListeners();
  }

  @override
  void dispose() {
    _kapandi = true;
    super.dispose();
  }
}

/// Fotoğrafı seçip ham baytlarını döndürür; testte sahtesi verilir.
typedef FotoSecici = Future<Uint8List?> Function(bool kamera);

Future<Uint8List?> cihazdanFotoSec(bool kamera) async {
  final x = await ImagePicker().pickImage(
    source: kamera ? ImageSource.camera : ImageSource.gallery,
    requestFullMetadata: false,
    // Telefon fotoğrafı önce kendisi küçültür: 50 MP'lik bir fotoğraf
    // belleğe tam boyda açılmaz.
    maxWidth: 2400,
    maxHeight: 2400,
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
    Uint8List? hazir;
    try {
      hazir = await hazirla(ham);
    } catch (_) {
      hazir = null;
    } finally {
      secim.hazirlik(false);
    }
    if (hazir == null) {
      if (context.mounted) {
        ScaffoldMessenger.maybeOf(context)?.showSnackBar(
          SnackBar(content: Text(ceviri.buFotografAcilamadiBaskaBirTane)),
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
                          semanticLabel: ceviri.eklenenFotograf0(i + 1),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: IconButton(
                          key: ValueKey('bildirim-foto-sil-$i'),
                          tooltip: ceviri.fotografiCikar,
                          visualDensity: VisualDensity.compact,
                          style: IconButton.styleFrom(
                            backgroundColor: FotografYazisi.serit,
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
                  label: Text(ceviri.fotografEkle),
                ),
                // Kamera yalnız telefonda; bilgisayarda düğme boşa kalırdı.
                if (!kIsWeb &&
                    (defaultTargetPlatform == TargetPlatform.android ||
                        defaultTargetPlatform == TargetPlatform.iOS))
                  TextButton.icon(
                    key: const ValueKey('bildirim-foto-kamera'),
                    onPressed: secim.hazirlaniyor
                        ? null
                        : () => _ekle(context, true),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(ceviri.fotografCek),
                  ),
              ],
            ),
          if (secim.fotolar.isNotEmpty) ...[
            if (secim.izinGerek)
              CheckboxListTile(
                key: const ValueKey('bildirim-foto-izni'),
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: secim.izin,
                onChanged: (v) => secim.izinVer(v ?? false),
                title: Text(
                  ceviri.fotograflarBenimMolaYerinSayfasindaKullanabilir,
                ),
              ),
            Text(
              ceviri.fotografinKonumVeCihazBilgisiGonderilmeden,
              style: TextStyle(color: MolaRenk.metinIkincil, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }
}
