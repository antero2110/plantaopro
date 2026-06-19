import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

Future<void> adicionarProfissional({
  required String nome,
  required String matricula,
  required String coren,
  required String telefone,
  required String cargo,
  required String turno,
  required DateTime dataInicioEscala,
}) async {
  await _db.collection('profissionais').add({
    'nome': nome,
    'matricula': matricula,
    'coren': coren,
    'telefone': telefone,
    'cargo': cargo,
    'turno': turno,
    'dataInicioEscala': Timestamp.fromDate(
      dataInicioEscala,
    ),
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
  required DateTime dataPlantao,
  required String status,
}) async {
    await _db.collection('trocas').add({
      'solicitante': solicitante,
      'destinatario': destinatario,
      'dataPlantao': Timestamp.fromDate(
  dataPlantao,
),
      'status': status,
      'criadoEm': Timestamp.now(),
    });
  }
  Future<void> adicionarAfastamento({
  required String profissionalId,
  required String profissionalNome,
  required String tipo,
  required DateTime dataInicio,
  required DateTime dataFim,
  required String observacao,
}) async {
  await _db.collection('afastamentos').add({
    'profissionalId': profissionalId,
    'profissionalNome': profissionalNome,
    'tipo': tipo,
    'dataInicio': Timestamp.fromDate(dataInicio),
    'dataFim': Timestamp.fromDate(dataFim),
    'observacao': observacao,
    'criadoEm': Timestamp.now(),
  });
}
}