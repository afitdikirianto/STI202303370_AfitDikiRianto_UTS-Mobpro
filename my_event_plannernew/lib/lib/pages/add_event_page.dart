import 'package:flutter/material.dart';
import '../models/event.dart';
import '../utils/file_storage.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final titleC = TextEditingController();
  final descC = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String category = "Seminar";
  List<Event> events = [];

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    events = await FileStorage.loadEvents();
  }

  Future<void> _pickDate() async {
    DateTime? result = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (result != null) setState(() => selectedDate = result);
  }

  Future<void> _pickTime() async {
    TimeOfDay? result = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (result != null) setState(() => selectedTime = result);
  }

  Future<void> _saveEvent() async {
    if (titleC.text.isEmpty ||
        descC.text.isEmpty ||
        selectedDate == null ||
        selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Lengkapi semua data event"),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(16),
          elevation: 6,
        ),
      );
      return;
    }

    DateTime fullDateTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      selectedTime!.hour,
      selectedTime!.minute,
    );

    Event newEvent = Event(
      title: titleC.text,
      description: descC.text,
      category: category,
      dateTime: fullDateTime,
    );

    events.add(newEvent);
    await FileStorage.saveEvents(events);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Event berhasil ditambahkan 🎉"),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        elevation: 6,
        duration: const Duration(seconds: 2),
      ),
    );

    titleC.clear();
    descC.clear();
    setState(() {
      selectedDate = null;
      selectedTime = null;
      category = "Seminar";
    });
  }

  void _showAddEventSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: titleC,
                decoration: const InputDecoration(labelText: "Judul Event"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descC,
                decoration: const InputDecoration(labelText: "Deskripsi Event"),
                maxLines: 3,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField(
                value: category,
                items: ["Seminar", "Ulang Tahun", "Kegiatan Kampus", "Lainnya"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => setState(() => category = value!),
                decoration: const InputDecoration(labelText: "Kategori"),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _pickDate,
                child: const Text("Pilih Tanggal"),
              ),
              Text(
                selectedDate == null
                    ? "Belum pilih tanggal"
                    : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _pickTime,
                child: const Text("Pilih Waktu"),
              ),
              Text(
                selectedTime == null
                    ? "Belum pilih waktu"
                    : selectedTime!.format(context),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveEvent,
                child: const Text("Simpan Event"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: _showAddEventSheet,
        child: const Text("Tambah Event"),
      ),
    );
  }
}
