import 'package:flutter/material.dart';
import '../utils/converter.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  final TextEditingController _controller = TextEditingController();
  UnitCategory _category = UnitCategory.temperature;
  String _from = '°C';
  String _to = '°F';
  String? _error;
  double? _result;

  @override
  bool get wantKeepAlive => true; // keep the input when switching tabs

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Validates the input and recalculates the result (live).
  void _update() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      _error = null;
      _result = null;
      return;
    }
    final value = double.tryParse(text);
    if (value == null) {
      _error = 'Enter a valid number';
      _result = null;
      return;
    }
    if (value < 0 && _category != UnitCategory.temperature) {
      _error = 'Value cannot be negative';
      _result = null;
      return;
    }
    _error = null;
    _result = convert(_category, _from, _to, value);
  }

  void _changeCategory(UnitCategory category) {
    final units = unitsByCategory[category]!;
    setState(() {
      _category = category;
      _from = units[0];
      _to = units[1];
      _update();
    });
  }

  void _swapUnits() {
    setState(() {
      final temp = _from;
      _from = _to;
      _to = temp;
      _update();
    });
  }

  Widget _unitDropdown(
      String label, String value, ValueChanged<String> onChanged) {
    return Expanded(
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            items: unitsByCategory[_category]!
                .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<UnitCategory>(
            segments: const [
              ButtonSegment(
                  value: UnitCategory.temperature, label: Text('Temp')),
              ButtonSegment(value: UnitCategory.length, label: Text('Length')),
              ButtonSegment(value: UnitCategory.weight, label: Text('Weight')),
            ],
            selected: {_category},
            onSelectionChanged: (selection) => _changeCategory(selection.first),
          ),
          const SizedBox(height: 20),
          TextField(
            key: const Key('valueField'),
            controller: _controller,
            keyboardType: const TextInputType.numberWithOptions(
                decimal: true, signed: true),
            decoration: InputDecoration(
              labelText: 'Value',
              border: const OutlineInputBorder(),
              errorText: _error,
            ),
            onChanged: (_) => setState(_update),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _unitDropdown('From', _from, (v) {
                setState(() {
                  _from = v;
                  _update();
                });
              }),
              IconButton(
                tooltip: 'Swap units',
                onPressed: _swapUnits,
                icon: const Icon(Icons.swap_horiz),
              ),
              _unitDropdown('To', _to, (v) {
                setState(() {
                  _to = v;
                  _update();
                });
              }),
            ],
          ),
          const SizedBox(height: 24),
          if (_result != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text('${_controller.text.trim()} $_from =',
                        style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(
                      '${formatNumber(_result!)} $_to',
                      key: const Key('resultText'),
                      style: theme.textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            )
          else
            const Center(child: Text('Enter a value to convert')),
        ],
      ),
    );
  }
}
