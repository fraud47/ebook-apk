import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class EbookReaderScreen extends StatefulWidget {
  final String title;
  const EbookReaderScreen({super.key, required this.title});

  @override
  State<EbookReaderScreen> createState() => _EbookReaderScreenState();
}

class _EbookReaderScreenState extends State<EbookReaderScreen> {
  double _brightness = 0.5;
  double _fontSize = 18;
  Color _backgroundColor = Colors.white;
  String _selectedFont = 'Urbanist';
  int _textAlignIndex = 0; // 0: left, 1: center, 2: right, 3: justify

  void _showThemeSettings() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Brightness', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Slider(
                    value: _brightness,
                    onChanged: (val) => setModalState(() => setState(() => _brightness = val)),
                    activeColor: Colors.orange,
                    inactiveColor: Colors.grey.shade200,
                  ),
                  const SizedBox(height: 16),
                  const Text('Background Color', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ColorOption(color: Colors.white, isSelected: _backgroundColor == Colors.white, onTap: () => setModalState(() => setState(() => _backgroundColor = Colors.white))),
                      _ColorOption(color: const Color(0xFF1E1E1E), isSelected: _backgroundColor == const Color(0xFF1E1E1E), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF1E1E1E)))),
                      _ColorOption(color: const Color(0xFF7D5A50), isSelected: _backgroundColor == const Color(0xFF7D5A50), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF7D5A50)))),
                      _ColorOption(color: const Color(0xFF5A7D81), isSelected: _backgroundColor == const Color(0xFF5A7D81), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF5A7D81)))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ColorOption(color: const Color(0xFF4A5BB0), isSelected: _backgroundColor == const Color(0xFF4A5BB0), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF4A5BB0)))),
                      _ColorOption(color: const Color(0xFF1B9B82), isSelected: _backgroundColor == const Color(0xFF1B9B82), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF1B9B82)))),
                      _ColorOption(color: const Color(0xFF8B44BD), isSelected: _backgroundColor == const Color(0xFF8B44BD), onTap: () => setModalState(() => setState(() => _backgroundColor = const Color(0xFF8B44BD)))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
                        child: const Text('Custom', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('Font', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['Urbanist', 'Roboto', 'Source Sans Pro', 'Georgia', 'Poppins'].map((font) {
                        final isSel = _selectedFont == font;
                        return GestureDetector(
                          onTap: () => setModalState(() => setState(() => _selectedFont = font)),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: isSel ? Colors.orange : Colors.white,
                              border: Border.all(color: Colors.orange),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(font, style: TextStyle(color: isSel ? Colors.white : Colors.orange, fontWeight: FontWeight.bold)),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text('Font Size', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Slider(
                    value: _fontSize,
                    min: 12,
                    max: 30,
                    onChanged: (val) => setModalState(() => setState(() => _fontSize = val)),
                    activeColor: Colors.orange,
                    inactiveColor: Colors.grey.shade200,
                  ),
                  const SizedBox(height: 24),
                  const Text('Align Text', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 12),
                  Row(
                    children: [0, 1, 2, 3].map((idx) {
                      final isSel = _textAlignIndex == idx;
                      final icons = [Icons.format_align_left, Icons.format_align_center, Icons.format_align_right, Icons.format_align_justify];
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setModalState(() => setState(() => _textAlignIndex = idx)),
                          child: Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: isSel ? Colors.orange : Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(icons[idx], color: isSel ? Colors.white : Colors.black),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      drawer: const _ChaptersDrawer(),
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.router.maybePop(),
          icon: Icon(Icons.arrow_back, color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white),
        ),
        title: Text(
          widget.title,
          style: TextStyle(color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.font_download_outlined, color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz, color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black : Colors.white)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Text(
          'The yew hedges muffled the sound of the men\'s footsteps. There was a rustle somewhere to their right: Yaxley drew his wand again, pointing it over his companion\'s head, but the source of the noise proved to be nothing more than a pure-white peacock, strutting majestically along the top of the hedge.\n\n"He always did himself well, Lucius. Peacocks . . ." Yaxley thrust his wand back under his cloak with a snort.\n\nA handsome manor house grew out of the darkness at the end of the straight drive, lights glinting in the diamond-paned downstairs windows. Somewhere in the dark garden beyond the hedge a fountain was playing. Gravel crackled beneath their feet as Snape and Yaxley sped toward the front door, which swung inward at their approach, though nobody had visibly opened it.\n\nThe hallway was large, dimly lit, and sumptuously decorated, with a magnificent carpet covering most of the stone floor. The eyes of the pale-faced portraits on the walls followed Snape and Yaxley as they strode past. The two men halted at a heavy wooden door leading into the next room, hesitated for the space of a heartbeat, then Snape turned the bronze handle.\n\nThe drawing room was full of silent people, sitting at a long and ornate table. The ...',
          style: TextStyle(
            fontSize: _fontSize,
            fontFamily: _selectedFont,
            color: _backgroundColor.computeLuminance() > 0.5 ? Colors.black87 : Colors.white70,
            height: 1.6,
          ),
          textAlign: _textAlignIndex == 0 ? TextAlign.left : _textAlignIndex == 1 ? TextAlign.center : _textAlignIndex == 2 ? TextAlign.right : TextAlign.justify,
        ),
      ),
      bottomNavigationBar: Builder(
        builder: (context) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.grey,
            unselectedItemColor: Colors.grey,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            onTap: (index) {
              if (index == 0) {
                Scaffold.of(context).openDrawer();
              } else if (index == 3) {
                _showThemeSettings();
              }
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.format_list_bulleted), label: 'Chapters'),
              BottomNavigationBarItem(icon: Icon(Icons.nightlight_round_outlined), label: 'Night Mode'),
              BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Comments'),
              BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
            ],
          );
        }
      ),
    );
  }
}

class _ColorOption extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const _ColorOption({required this.color, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: Colors.orange, width: 2) : Border.all(color: Colors.grey.shade300),
        ),
      ),
    );
  }
}

class _ChaptersDrawer extends StatelessWidget {
  const _ChaptersDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 60, 20, 20),
            child: Text('Chapters', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 20,
              itemBuilder: (context, index) {
                final isCurrent = index == 0;
                return Container(
                  color: isCurrent ? Colors.orange.withOpacity(0.05) : null,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    title: Text('Chapter ${index + 1}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    subtitle: Text(
                      _getChapterTitle(index),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isCurrent ? Colors.orange : Colors.black,
                      ),
                    ),
                    onTap: () => Navigator.pop(context),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getChapterTitle(int index) {
    const titles = [
      'The Dark Lord Ascending',
      'In Memoriam',
      'The Dursleys Departing',
      'The Seven Potters',
      'Fallen Warrior',
      'The Ghoul in Pajamas',
      'The Will of Albus Dumbledore',
      'The Wedding',
      'A Place to Hide',
      'Kreacher\'s Tale',
    ];
    return index < titles.length ? titles[index] : 'Chapter ${index + 1}';
  }
}
