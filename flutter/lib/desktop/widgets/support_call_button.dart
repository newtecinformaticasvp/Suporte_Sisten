import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hbb/common.dart';
import 'package:flutter_hbb/models/platform_model.dart';
import 'package:url_launcher/url_launcher.dart';

const String kSupportWhatsAppNumber = '5553999685013';

Widget buildSupportCallButton(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Center(
      child: ElevatedButton.icon(
        icon: const Icon(Icons.support_agent),
        label: const Text('Chamar suporte'),
        onPressed: () => _callSupport(context),
      ),
    ),
  );
}

Future<void> _callSupport(BuildContext context) async {
  final id = await bind.mainGetMyId();
  final password = await bind.mainGetTemporaryPassword();
  final text =
      'Preciso de suporte no Suporte Sisten.\nID: $id\nSenha: $password';
  final url = Uri.parse(
      'https://wa.me/$kSupportWhatsAppNumber?text=${Uri.encodeComponent(text)}');
  final opened = await launchUrl(url, mode: LaunchMode.externalApplication);
  if (!opened) {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
            'Não foi possível abrir o WhatsApp. As informações foram copiadas; envie para o suporte.'),
      ));
    }
  }
}
