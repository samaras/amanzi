import 'package:flutter/material.dart';
import '../../app/app_drawer.dart';
import '../../shared/widgets/global_search.dart';

class SelfSufficiencyScreen extends StatefulWidget {
  const SelfSufficiencyScreen({super.key});

  @override
  State<SelfSufficiencyScreen> createState() => _SelfSufficiencyScreenState();
}

class _SelfSufficiencyScreenState extends State<SelfSufficiencyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Self Sufficiency'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Icon(Icons.water_drop, color: Colors.cyanAccent),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                showSearch(context: context, delegate: GlobalSearch()),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Borehole'),
            Tab(text: 'Treatment'),
            Tab(text: 'Desalination'),
          ],
        ),
      ),
      drawer: const AppDrawer(),
      body: TabBarView(
        controller: _tabController,
        children: [_boreholeTab(), _treatmentTab(), _desalinationTab()],
      ),
    );
  }

  Widget _boreholeTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'What is a Borehole?',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Boring process steps:',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        ..._processSteps(),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Cost estimate: R15,000 - R80,000 depending on depth & geology',
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Typical depth in Gauteng: 40-120m'),
        const SizedBox(height: 16),
        Text('Videos:', style: Theme.of(context).textTheme.titleMedium),
        ..._videoLinks(),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Legal requirements: DWS registration required, Water Use Licence info',
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('Aquifer map description for Gauteng region'),
      ],
    );
  }

  List<Widget> _processSteps() {
    final steps = [
      'Site Assessment & Geophysical Survey',
      'Drilling (percussion/rotary methods)',
      'Casing Installation',
      'Development & Yield Testing',
      'Water Quality Testing',
      'Pump Installation',
    ];
    return steps
        .asMap()
        .entries
        .map(
          (e) => ListTile(
            leading: CircleAvatar(child: Text('${e.key + 1}')),
            title: Text(e.value),
          ),
        )
        .toList();
  }

  List<Widget> _videoLinks() {
    final titles = [
      'How Borehole Drilling Works in SA',
      'Borehole Water Quality Testing',
      'Installing a Solar Borehole Pump',
    ];
    return titles
        .map(
          (t) => Card(
            child: ListTile(
              leading: Container(width: 60, height: 40, color: Colors.grey),
              title: Text(t),
              trailing: const Icon(Icons.play_arrow),
            ),
          ),
        )
        .toList();
  }

  Widget _treatmentTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Purifying Borehole / Rainwater at Home',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        _expansionCard('🔵 Sediment Filtration', 'remove particles'),
        _expansionCard('🟡 Activated Carbon', 'remove taste/odor/chlorine'),
        _expansionCard('🔴 UV Sterilization', 'kill bacteria/viruses'),
        _expansionCard('⚪ Reverse Osmosis', 'remove dissolved solids'),
        _expansionCard('🟢 Ceramic Filters', 'low-cost, long-lasting'),
        _expansionCard(
          '☀️ Solar Disinfection (SODIS)',
          'free, plastic bottle method',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DIY Rainwater Harvesting Guide',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Roof collection calculator (input roof size → estimated monthly litres)',
                ),
                Text('Components needed list with cost estimates'),
                Text('Regulations: exempt from licensing if <5000L storage'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Water quality testing: E.coli, nitrates, pH, TDS, iron'),
        const SizedBox(height: 16),
        Text('Water Treatment Train infographic (flow diagram)'),
      ],
    );
  }

  Widget _expansionCard(String title, String desc) {
    return ExpansionTile(
      title: Text(title),
      children: [Padding(padding: const EdgeInsets.all(8), child: Text(desc))],
    );
  }

  Widget _desalinationTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'SA\'s Coastal Opportunity',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text('Reverse Osmosis process in 5 steps (infographic)'),
        const SizedBox(height: 16),
        Text('Types comparison table:'),
        Table(
          border: TableBorder.all(),
          children: [
            TableRow(
              children: [
                Text('Type'),
                Text('Cost'),
                Text('Scale'),
                Text('Best For'),
              ],
            ),
            TableRow(
              children: [
                Text('Reverse Osmosis'),
                Text('Medium'),
                Text('Small-Large'),
                Text('Most uses'),
              ],
            ),
            TableRow(
              children: [
                Text('Multi-Stage Flash'),
                Text('High'),
                Text('Industrial'),
                Text('Municipalities'),
              ],
            ),
            TableRow(
              children: [
                Text('Solar Still'),
                Text('Very Low'),
                Text('Micro'),
                Text('Emergency'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'SA desalination projects map (Cape Town, Mossel Bay, Richards Bay)',
        ),
        const SizedBox(height: 16),
        Text('DIY Emergency Solar Still instructions'),
        const SizedBox(height: 16),
        Text('Cost card: Municipal RO plants cost ~R8-15/kL to produce'),
        const SizedBox(height: 16),
        Text(
          'Future projects: NamWater pipeline, proposed Koeberg desalination',
        ),
      ],
    );
  }
}
