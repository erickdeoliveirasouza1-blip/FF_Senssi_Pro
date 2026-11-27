import 'package:flutter/material.dart';

void main() => runApp(const FFSensiPro());

const red = Color(0xFFE53935);
const bg = Color(0xFF090909);
const panel = Color(0xFF171717);

class FFSensiPro extends StatelessWidget {
  const FFSensiPro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FF SENSI PRO',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: red, brightness: Brightness.dark),
        useMaterial3: true,
        cardTheme: CardThemeData(color: panel, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  String device = 'Android';
  String playStyle = 'Capa';
  String fingers = '4 dedos';
  String fps = '60 FPS';
  double dpi = 450;
  double general = 180, redDot = 175, scope2 = 165, scope4 = 150, sniper = 85, look = 120;
  bool generated = false;
  bool diagnostic = false;

  void generate() {
    setState(() {
      final factor = device == 'PC' ? 1.0 : (dpi / 450).clamp(.65, 1.25);
      general = (180 * factor).clamp(1, 200);
      redDot = (174 * factor).clamp(1, 200);
      scope2 = (162 * factor).clamp(1, 200);
      scope4 = (148 * factor).clamp(1, 200);
      sniper = (82 * factor).clamp(1, 200);
      look = (118 * factor).clamp(1, 200);
      generated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboard(),
      _sensitivity(),
      _hud(),
      _aim(),
      _fpsPage(),
      _diagnostics(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(children: [
          Icon(Icons.gps_fixed, color: red),
          SizedBox(width: 9),
          Text('FF SENSI ', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          Text('PRO', style: TextStyle(color: red, fontWeight: FontWeight.w900)),
        ]),
        actions: [Padding(padding: const EdgeInsets.only(right: 16), child: Center(child: _pill('SAFE MODE')))],
      ),
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: const Color(0xFF111111),
        indicatorColor: red.withOpacity(.22),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.tune), label: 'Sensi'),
          NavigationDestination(icon: Icon(Icons.dashboard_customize), label: 'HUD'),
          NavigationDestination(icon: Icon(Icons.center_focus_strong), label: 'Mira'),
          NavigationDestination(icon: Icon(Icons.speed), label: 'FPS'),
          NavigationDestination(icon: Icon(Icons.health_and_safety), label: 'Diagnóstico'),
        ],
      ),
    );
  }

  Widget _dashboard() => ListView(padding: const EdgeInsets.all(16), children: [
    Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(colors: [Color(0xFF651515), Color(0xFF1A1010)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        border: Border.all(color: red.withOpacity(.5)),
      ),
      child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('CONFIGURE. TREINE. EVOLUA.', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.3)),
        SizedBox(height: 8),
        Text('FF SENSI PRO', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900)),
        SizedBox(height: 5),
        Text('Seu centro de configurações e treinamento.', style: TextStyle(color: Colors.white70)),
      ]),
    ),
    const SizedBox(height: 18),
    const Text('ACESSO RÁPIDO', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
    const SizedBox(height: 10),
    GridView.count(
      crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.55,
      children: [
        _quick('Sensibilidade', Icons.tune, () => setState(() => tab = 1)),
        _quick('Criador de HUD', Icons.dashboard_customize, () => setState(() => tab = 2)),
        _quick('Treino de mira', Icons.center_focus_strong, () => setState(() => tab = 3)),
        _quick('FPS compatível', Icons.speed, () => setState(() => tab = 4)),
        _quick('Diagnóstico seguro', Icons.health_and_safety, () => setState(() => tab = 5)),
        _quick('Painel rápido', Icons.widgets_outlined, () => _showQuickPanel()),
      ],
    ),
    const SizedBox(height: 14),
    _note('Importante', 'O app recomenda ajustes; não altera arquivos do Free Fire, não injeta código e não garante desbloqueio de FPS.'),
  ]);

  Widget _sensitivity() => ListView(padding: const EdgeInsets.all(16), children: [
    _heading('GERADOR DE SENSIBILIDADE', 'Ajustes iniciais para você testar e personalizar.'),
    _dropdown('Dispositivo', device, ['Android', 'iPhone / iPad', 'PC'], (v) => setState(() => device = v!)),
    _dropdown('Estilo de jogo', playStyle, ['Capa', 'Precisão', 'Equilibrado'], (v) => setState(() => playStyle = v!)),
    if (device != 'PC') ...[
      Text('DPI / escala: ${dpi.round()}', style: const TextStyle(fontWeight: FontWeight.w600)),
      Slider(value: dpi, min: 250, max: 800, divisions: 55, activeColor: red, onChanged: (v) => setState(() => dpi = v)),
    ],
    const SizedBox(height: 8),
    ElevatedButton.icon(onPressed: generate, icon: const Icon(Icons.auto_awesome), label: const Text('GERAR CONFIGURAÇÃO'), style: _buttonStyle()),
    if (generated) ...[
      const SizedBox(height: 14),
      _valueTile('Geral', general), _valueTile('Red Dot', redDot), _valueTile('Mira 2x', scope2),
      _valueTile('Mira 4x', scope4), _valueTile('AWM / Sniper', sniper), _valueTile('Olhadinha', look),
      OutlinedButton.icon(onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Configuração pronta para você copiar manualmente.')));
      }, icon: const Icon(Icons.copy), label: const Text('COPIAR VALORES')),
    ],
    _note('Dica', 'Use os valores como ponto de partida e ajuste no campo de treinamento. A sensibilidade ideal varia por aparelho e preferência.'),
  ]);

  Widget _hud() => ListView(padding: const EdgeInsets.all(16), children: [
    _heading('CRIADOR DE HUD', 'Monte uma referência de layout para configurar manualmente no jogo.'),
    _dropdown('Dispositivo', device, ['Android', 'iPhone / iPad', 'PC'], (v) => setState(() => device = v!)),
    _dropdown('Quantidade de dedos', fingers, ['2 dedos', '3 dedos', '4 dedos', '5 dedos'], (v) => setState(() => fingers = v!)),
    _dropdown('Estilo', playStyle, ['Capa', 'Precisão', 'Movimentação', 'Personalizado'], (v) => setState(() => playStyle = v!)),
    const SizedBox(height: 12),
    Container(
      height: 220, padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF203528), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white24)),
      child: Stack(children: [
        const Align(alignment: Alignment.topLeft, child: Text('HUD PREVIEW', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold))),
        const Align(alignment: Alignment.bottomLeft, child: _HudButton(label: 'MOVIMENTO', size: 72)),
        const Align(alignment: Alignment.bottomRight, child: _HudButton(label: 'ATIRAR', size: 66, hot: true)),
        const Align(alignment: Alignment.centerRight, child: _HudButton(label: 'MIRA', size: 48)),
        const Align(alignment: Alignment.topRight, child: _HudButton(label: 'PULAR', size: 42)),
        const Align(alignment: Alignment.center, child: _HudButton(label: 'AGACHAR', size: 38)),
      ]),
    ),
    const SizedBox(height: 12),
    _note('Seu preset', '$fingers • $playStyle • $device'),
    const Text('A prévia é ilustrativa. Use o editor de HUD do próprio jogo para mover e redimensionar os controles.'),
  ]);

  Widget _aim() => ListView(padding: const EdgeInsets.all(16), children: [
    _heading('AUXÍLIO DE MIRA', 'Ferramentas de treino e recomendações legítimas.'),
    _feature(Icons.track_changes, 'Treino de rastreamento', 'Pratique acompanhar alvos em movimento.'),
    _feature(Icons.ads_click, 'Controle de puxada', 'Treine movimentos curtos e consistentes.'),
    _feature(Icons.center_focus_strong, 'Precisão com mira', 'Compare sua estabilidade com Red Dot, 2x e 4x.'),
    _feature(Icons.settings, 'Ajustes recomendados', 'Combine sensibilidade com seu estilo de jogo.'),
    _note('Sem trapaças', 'Não há aimbot, mira automática, leitura de inimigos ou injeção no jogo.'),
  ]);

  Widget _fpsPage() => ListView(padding: const EdgeInsets.all(16), children: [
    _heading('FPS E TAXA DE ATUALIZAÇÃO', 'Escolha uma meta para verificar a compatibilidade.'),
    _dropdown('Meta de FPS', fps, ['30 FPS', '60 FPS', '90 FPS', '120 FPS', '144 FPS'], (v) => setState(() => fps = v!)),
    _feature(Icons.monitor, 'FPS não é o mesmo que Hz', 'A tela pode ter uma taxa de atualização maior que a taxa de quadros do jogo.'),
    _feature(Icons.verified, 'Compatibilidade', 'O valor disponível depende do aparelho, do sistema, do jogo e das opções oficiais.'),
    _note('Selecionado', '$fps — meta escolhida, não uma promessa de desbloqueio.'),
  ]);

  Widget _diagnostics() => ListView(padding: const EdgeInsets.all(16), children: [
    _heading('INJECTION CENTER', 'Central de diagnóstico seguro do dispositivo.'),
    Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(children: [Icon(Icons.shield_outlined, color: Colors.greenAccent), SizedBox(width: 8), Text('SAFE MODE', style: TextStyle(fontWeight: FontWeight.bold))]),
        const SizedBox(height: 10),
        const Text('Verificações demonstrativas. Esta versão não lê dados internos do jogo nem altera o sistema.'),
        const SizedBox(height: 12),
        ElevatedButton.icon(onPressed: () => setState(() => diagnostic = true), icon: const Icon(Icons.play_arrow), label: const Text('INICIAR VERIFICAÇÃO'), style: _buttonStyle()),
        if (diagnostic) ...[
          const SizedBox(height: 12),
          _result('Compatibilidade do app', 'Interface executada'),
          _result('Integridade', 'Sem alterações feitas pelo app'),
          _result('FPS', 'Consulte as opções oficiais do dispositivo e do jogo'),
          _result('Injeção no jogo', 'Não realizada'),
        ],
      ]),
    ),
  ]);

  Widget _heading(String title, String subtitle) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
      const SizedBox(height: 5),
      Text(subtitle, style: const TextStyle(color: Colors.white60)),
    ]),
  );

  Widget _dropdown(String label, String value, List<String> values, ValueChanged<String?> onChanged) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: DropdownButtonFormField<String>(
      value: value, decoration: InputDecoration(labelText: label, filled: true, fillColor: panel, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
      items: values.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(), onChanged: onChanged,
    ),
  );

  Widget _valueTile(String label, double value) => Card(child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label), Text(value.round().toString(), style: const TextStyle(color: red, fontWeight: FontWeight.w900, fontSize: 18))]),
  ));

  Widget _quick(String title, IconData icon, VoidCallback action) => InkWell(
    onTap: action, borderRadius: BorderRadius.circular(16),
    child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white10)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: red, size: 26), const SizedBox(height: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ]),
    ),
  );

  Widget _feature(IconData icon, String title, String body) => Card(child: ListTile(leading: Icon(icon, color: red), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(body)));

  Widget _note(String title, String body) => Container(
    margin: const EdgeInsets.only(top: 14), padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: const Color(0xFF241313), borderRadius: BorderRadius.circular(14), border: Border.all(color: red.withOpacity(.3))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: red, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text(body, style: const TextStyle(color: Colors.white70))]),
  );

  Widget _result(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [const Icon(Icons.check_circle_outline, color: Colors.greenAccent, size: 18), const SizedBox(width: 8), Expanded(child: Text('$label: $value'))]),
  );

  Widget _pill(String text) => Container(padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5), decoration: BoxDecoration(color: Colors.green.withOpacity(.14), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.green.withOpacity(.4))), child: Text(text, style: const TextStyle(color: Colors.greenAccent, fontSize: 10, fontWeight: FontWeight.bold)));

  ButtonStyle _buttonStyle() => ElevatedButton.styleFrom(backgroundColor: red, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(48), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)));

  void _showQuickPanel() {
    showModalBottomSheet(context: context, backgroundColor: panel, showDragHandle: true, builder: (ctx) => Padding(
      padding: const EdgeInsets.all(18), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('MINI PAINEL', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          _sheetChip('Sensibilidade', () { Navigator.pop(ctx); setState(() => tab = 1); }),
          _sheetChip('HUD', () { Navigator.pop(ctx); setState(() => tab = 2); }),
          _sheetChip('Mira', () { Navigator.pop(ctx); setState(() => tab = 3); }),
          _sheetChip('FPS', () { Navigator.pop(ctx); setState(() => tab = 4); }),
          _sheetChip('Diagnóstico', () { Navigator.pop(ctx); setState(() => tab = 5); }),
        ]),
        const SizedBox(height: 12),
        const Text('Painel dentro do app. Sobreposição real sobre outros aplicativos exige implementação nativa e permissões específicas.', style: TextStyle(color: Colors.white60)),
      ]),
    ));
  }

  Widget _sheetChip(String label, VoidCallback action) => ActionChip(label: Text(label), onPressed: action, backgroundColor: const Color(0xFF332020), side: BorderSide(color: red.withOpacity(.4)));
}

class _HudButton extends StatelessWidget {
  final String label;
  final double size;
  final bool hot;
  const _HudButton({required this.label, required this.size, this.hot = false});
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size, alignment: Alignment.center,
    decoration: BoxDecoration(shape: BoxShape.circle, color: (hot ? red : Colors.black).withOpacity(.78), border: Border.all(color: Colors.white70, width: 1.2)),
    child: Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.white)),
  );
}
