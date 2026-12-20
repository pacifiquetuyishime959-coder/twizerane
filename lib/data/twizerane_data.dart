class TwizeraneGuide {
  final String id;
  final String icon;
  final String titleFr;
  final String titleRn;
  final List<String> pointsFr;
  final List<String> pointsRn;

  const TwizeraneGuide({
    required this.id,
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.pointsFr,
    required this.pointsRn,
  });
}

class TwizeraneHealthCenter {
  final String name;
  final String location;
  final String servicesFr;
  final String servicesRn;

  const TwizeraneHealthCenter({
    required this.name,
    required this.location,
    required this.servicesFr,
    required this.servicesRn,
  });
}

const List<TwizeraneGuide> twizeranePeaceGuides = [
  TwizeraneGuide(
    id: 'P1',
    icon: '🕊️',
    titleFr: 'Conséquences des accusations non vérifiées',
    titleRn: 'Ingaruka zo kwagirizanya ata vyemezo',
    pointsFr: [
      'Une accusation non vérifiée peut briser une famille et isoler des personnes vulnérables.',
      'Les rumeurs peuvent provoquer des menaces, des violences et de la méfiance entre voisins.',
      'Ne jamais désigner publiquement une personne comme sorcière.',
    ],
    pointsRn: [
      'Kwagirizanya ata vyemezo birashobora gusambura imiryango n’ugucanishamwo ababanyi.',
      'Ibuhuha birashobora gutera ubwoba, urwanko n’ihohoterwa.',
      'Ntukigere udoma urutoke umuntu ngo ni umurozi.',
    ],
  ),
  TwizeraneGuide(
    id: 'P2',
    icon: '🛡️',
    titleFr: 'Déconstruire les rumeurs & réagir pacifiquement',
    titleRn: 'Kurwanya ibuhuha no kwitwara mu mahoro',
    pointsFr: [
      'Vérifier les faits et éviter de propager des paroles qui nuisent à la réputation d’autrui.',
      'Chercher le dialogue encadré avec un médiateur formé lorsque cela est sûr.',
      'Protéger en priorité la sécurité et la dignité des personnes menacées.',
    ],
    pointsRn: [
      'Suzuma ukuri kandi wirinde gukwiragiza amajambo ababaza abandi.',
      'Rondera ikiyago hamwe n’umuhuza abifitiye ubumenyi mu gihe bidateye ikibazo.',
      'Kingira ubuzima n’iteka vy’abantu bafise ubwoba.',
    ],
  ),
];

const List<TwizeraneHealthCenter> twizeraneHealthCenters = [
  TwizeraneHealthCenter(
    name: 'Centre de Santé Communautaire (Démo)',
    location: 'Bujumbura',
    servicesFr: 'Consultations générales, pédiatrie, soins maternels.',
    servicesRn: 'Kwivuza bisanzwe, amagara y’abana n’abavyeyi.',
  ),
  TwizeraneHealthCenter(
    name: 'Hôpital Régional Partenaire (Démo)',
    location: 'Gitega',
    servicesFr: 'Examens médicaux, urgences, suivi des traitements.',
    servicesRn: 'Ibipimo vyo kwa muganga, ibirugo vyihutirwa, gukurikirana imiti.',
  ),
  TwizeraneHealthCenter(
    name: 'Centre de Santé Rural (Démo)',
    location: 'Ngozi',
    servicesFr: 'Fièvre, maladies infectieuses, orientation médicale.',
    servicesRn: 'Inyonko, indwara zandukira, kurungikwa kwa muganga.',
  ),
];

const List<String> twizeraneProtectionReasonsFr = [
  'Accusations répétées',
  'Menaces ou intimidations',
  'Rejet familial ou exclusion',
  'Demande de médiation volontaire',
  'Risque de violence physique',
];

const List<String> twizeraneProtectionReasonsRn = [
  'Kwagirizwa kenshi',
  'Ubwoba canke gutera akaga',
  'Kudakundwa mu muryango canke guhezwa',
  'Gusaba umuhuza ku bushake',
  'Ikibazo c’ihohoterwa',
];
