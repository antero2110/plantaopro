class Troca {
  final String solicitante;
  final String destinatario;
  final String dataPlantao;
  final String status;

  Troca({
    required this.solicitante,
    required this.destinatario,
    required this.dataPlantao,
    required this.status,
  });

  Troca copyWith({
    String? solicitante,
    String? destinatario,
    String? dataPlantao,
    String? status,
  }) {
    return Troca(
      solicitante: solicitante ?? this.solicitante,
      destinatario: destinatario ?? this.destinatario,
      dataPlantao: dataPlantao ?? this.dataPlantao,
      status: status ?? this.status,
    );
  }
}