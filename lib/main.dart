import 'package:flutter/material.dart';
import 'data/twizerane_data.dart';

void main() {
  runApp(const TwizeraneApp());
}

class TwizeraneRequest {
  final String reason;
  final String details;

  const TwizeraneRequest({
    required this.reason,
    required this.details,
  });
}

class TwizeraneApp extends StatefulWidget {
  const TwizeraneApp({super.key});

  @override
  State<TwizeraneApp> createState() => _TwizeraneAppState();
}

class _TwizeraneAppState extends State<TwizeraneApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final List<TwizeraneRequest> _requests = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Twizerane',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F7F6),
      ),
      home: !_entered
          ? TwizeraneWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : TwizeraneMainShell(
              isKirundi: _isKirundi,
              requests: _requests,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddRequest: (reason, details) {
                setState(() {
                  _requests.insert(
                    0,
                    TwizeraneRequest(reason: reason, details: details),
                  );
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class TwizeraneWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const TwizeraneWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF1565C0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'TWIZERANE',
                    style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Nta kirego gikwiye gusambura umuryango. Nta ndwara ikwiye kubuza umuntu kwivuza. »'
                        : '« Aucune accusation ne doit détruire une famille. Aucune maladie ne doit empêcher une personne de recevoir des soins. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Gukingira abantu, gusubiza hamwe imiryango mu mahoro no guhimiriza abantu kwivuza kwa muganga.'
                        : 'Prévention des accusations dangereuses, médiation volontaire, protection des personnes et accès aux soins de santé.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.shield_outlined),
                label: Text(
                  rn ? 'INJIRA MURI TWIZERANE' : 'ACCÉDER À LA PLATEFORME',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TwizeraneMainShell extends StatefulWidget {
  final bool isKirundi;
  final List<TwizeraneRequest> requests;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String reason, String details) onAddRequest;
  final VoidCallback onBackHome;

  const TwizeraneMainShell({
    super.key,
    required this.isKirundi,
    required this.requests,
    required this.onLanguageChanged,
    required this.onAddRequest,
    required this.onBackHome,
  });

  @override
  State<TwizeraneMainShell> createState() => _TwizeraneMainShellState();
}

class _TwizeraneMainShellState extends State<TwizeraneMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      TwizeranePeaceScreen(isKirundi: rn),
      TwizeraneProtectionScreen(
        isKirundi: rn,
        requests: widget.requests,
        onAddRequest: widget.onAddRequest,
      ),
      TwizeraneHealthScreen(isKirundi: rn),
      TwizeraneSummaryScreen(isKirundi: rn, requests: widget.requests),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text('Twizerane', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: rn ? 'Amahoro' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield),
            label: rn ? 'Gukingirwa' : 'Protection',
          ),
          NavigationDestination(
            icon: const Icon(Icons.local_hospital_outlined),
            selectedIcon: const Icon(Icons.local_hospital),
            label: rn ? 'Amagara' : 'Santé',
          ),
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: rn ? 'Suivi' : 'Suivi',
          ),
        ],
      ),
    );
  }
}

class TwizeranePeaceScreen extends StatelessWidget {
  final bool isKirundi;
  const TwizeranePeaceScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: twizeranePeaceGuides.length,
      itemBuilder: (context, i) {
        final g = twizeranePeaceGuides[i];
        final pts = rn ? g.pointsRn : g.pointsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            initiallyExpanded: i == 0,
            leading: Text(g.icon, style: const TextStyle(fontSize: 26)),
            title: Text(rn ? g.titleRn : g.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: pts
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5, height: 1.35)),
                          ))
                      .toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class TwizeraneProtectionScreen extends StatefulWidget {
  final bool isKirundi;
  final List<TwizeraneRequest> requests;
  final void Function(String reason, String details) onAddRequest;

  const TwizeraneProtectionScreen({
    super.key,
    required this.isKirundi,
    required this.requests,
    required this.onAddRequest,
  });

  @override
  State<TwizeraneProtectionScreen> createState() => _TwizeraneProtectionScreenState();
}

class _TwizeraneProtectionScreenState extends State<TwizeraneProtectionScreen> {
  final _ctrl = TextEditingController();
  int _selectedIdx = 0;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final reasons = rn ? twizeraneProtectionReasonsRn : twizeraneProtectionReasonsFr;
    final currentReason = reasons[_selectedIdx];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFFFF8E1),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              rn
                  ? 'Nta gihe umuhuza ahata umuntu guhura n’uwumutera ubwoba. Gukingira umuntu ni vyo vy’imbere.'
                  : 'Aucune médiation n’est imposée à une personne menacée. En cas de danger immédiat, contactez les services d’urgence compétents.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFFE65100), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          rn ? 'Hitamwo ikibazo' : 'Motif de la demande confidentielle',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<int>(
          value: _selectedIdx,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: List.generate(
            reasons.length,
            (i) => DropdownMenuItem(value: i, child: Text(reasons[i])),
          ),
          onChanged: (v) {
            if (v != null) setState(() => _selectedIdx = v);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _ctrl,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: rn ? 'Andika mu ibanga uko bimeze...' : 'Décrivez la situation en toute confidentialité...',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00695C),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.lock_outline),
          label: Text(rn ? 'BIKA MU IBANGA (HORS-LIGNE)' : 'ENREGISTRER (CONFIDENTIEL)'),
          onPressed: () {
            final details = _ctrl.text.trim();
            if (details.isEmpty) return;
            widget.onAddRequest(currentReason, details);
            _ctrl.clear();
          },
        ),
      ],
    );
  }
}

class TwizeraneHealthScreen extends StatelessWidget {
  final bool isKirundi;
  const TwizeraneHealthScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Text(
              rn
                  ? 'Indwara yose ikeneye gusuzumwa na muganga. Ntukitegereze ibuhuha canke ibirego.'
                  : 'Toute maladie nécessite une évaluation médicale et ne doit jamais être interprétée à travers des accusations ou des rumeurs.',
              style: const TextStyle(fontSize: 13, color: Color(0xFF0D47A1), fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...twizeraneHealthCenters.map((c) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0F2F1),
                  child: Icon(Icons.local_hospital, color: Color(0xFF00695C)),
                ),
                title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
                subtitle: Text('${c.location}\n${rn ? c.servicesRn : c.servicesFr}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class TwizeraneSummaryScreen extends StatelessWidget {
  final bool isKirundi;
  final List<TwizeraneRequest> requests;
  const TwizeraneSummaryScreen({super.key, required this.isKirundi, required this.requests});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'IBIHARURO (DEMO)' : 'TABLEAU DE SUIVI (DÉMO)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                const SizedBox(height: 6),
                Text('${requests.length} ${rn ? 'ubusabe bw’ibanga bwabitswe' : 'demande(s) confidentielle(s) enregistrée(s)'}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (requests.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                rn ? 'Nta busabe burabikwa.' : 'Aucune demande enregistrée pour le moment.',
                style: const TextStyle(color: Colors.black54),
              ),
            ),
          )
        else
          ...requests.map((r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.shield, color: Color(0xFF00695C)),
                  title: Text(r.reason, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text(r.details),
                ),
              )),
      ],
    );
  }
}
