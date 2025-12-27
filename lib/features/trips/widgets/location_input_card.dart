import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LocationInputCard extends StatefulWidget {
  final bool showDestination;
  const LocationInputCard({
    super.key,
    this.showDestination = true,
  });

  @override
  State<LocationInputCard> createState() => _LocationInputCardState();
}

class _LocationInputCardState extends State<LocationInputCard> {
  DateTime? _scheduledDateTime;

  static const double _indicatorWidth = 20;

  OutlineInputBorder _inputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      isDense: true,
      enabledBorder: _inputBorder(),
      focusedBorder: _inputBorder(),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12, // 48px height
      ),
    );
  }

  Future<void> _pickSchedule(BuildContext context) async {
    final DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );
    if (date == null) return;

    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null) return;

    setState(() {
      _scheduledDateTime = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  String _formattedSchedule() {
    if (_scheduledDateTime == null) return '';
    return DateFormat('EEE, d MMM • h:mm a').format(_scheduledDateTime!);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                /// PICKUP
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Fixed-width indicator
                    SizedBox(
                      width: _indicatorWidth,
                      child: Column(
                        children: [
                          Container(
                            width: 12,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: Colors.orange,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Where are you?",
                            style: TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            style: const TextStyle(fontSize: 14),
                            decoration: _inputDecoration(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
      
                if (widget.showDestination) ...[
                  const SizedBox(height: 14),
      
                  /// DROP + SCHEDULE
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Fixed-width indicator
                      SizedBox(
                        height: 36,
                        width: _indicatorWidth,
                        child: Center(
                          child: Icon(
                            Icons.location_on,
                            size: 18,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Label + Schedule icon
                            Row(
                              children: [
                                const Text(
                                  "Where you want to go?",
                                  style: TextStyle(color: Colors.grey, fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              style: const TextStyle(fontSize: 14),
                              decoration: _inputDecoration(),
                            ),
      
                            if (_scheduledDateTime != null) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.schedule,
                                    size: 14,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _formattedSchedule(),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.orange,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Positioned(
            right: 20,
            top: -20,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _pickSchedule(context),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ]
                ),
                child: Icon(
                  Icons.calendar_month,
                  size: 24,
                  color: _scheduledDateTime == null
                      ? Colors.grey
                      : Colors.orange,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
