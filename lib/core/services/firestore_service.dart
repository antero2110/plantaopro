import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> adicionarProfissional({
    required String nome,
    required String coren,
    required String telefone,
    required String cargo,
  }) async {
    await _db.collection('profissionais').add({
      'nome': nome,
      'coren': coren,
      'telefone': telefone,
      'cargo': cargo,
      'criadoEm': Timestamp.now(),
    });
  }

  Future<void> adicionarEscala({
    required String profissional,
    required DateTime data,
    required String horaInicio,
    required String horaFim,
    required String tipo,
  }) async {
    await _db.collection('escalas').add({
      'profissional': profissional,
      'data': Timestamp.fromDate(data),
      'horaInicio': horaInicio,
      'horaFim': horaFim,
      'tipo': tipo,
      'criadoEm': Timestamp.now(),
    });
  }

  Future<void> adicionarTroca({
    required String solicitante,
    required String destinatario,
    required String dataPlantao,
    required String status,
  }) async {
    await _db.collection('trocas').add({
      'solicitante': solicitante,
      'destinatario': destinatario,
      'dataPlantao': dataPlantao,
      'status': status,
      'criadoEm': Timestamp.now(),
    });
  }
}