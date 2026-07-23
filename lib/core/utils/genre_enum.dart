enum Genre {
  anadoluRock,
  turkMetal,
  turkPunk,
  turkAlternatif,
  turkProgresif,
}

extension GenreLabel on Genre {
  String get label {
    switch (this) {
      case Genre.anadoluRock:
        return 'Anadolu Rock';
      case Genre.turkMetal:
        return 'Türk Metal';
      case Genre.turkPunk:
        return 'Türk Punk';
      case Genre.turkAlternatif:
        return 'Türkçe Alternatif Rock';
      case Genre.turkProgresif:
        return 'Türk Progresif / Psychedelic Rock';
    }
  }
}
