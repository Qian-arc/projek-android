import 'package:flutter/material.dart';
import '../controllers/matakuliah_controller.dart';
import '../models/mata_kuliah.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class MataKuliahPage extends StatefulWidget {
  const MataKuliahPage({super.key});

  @override
  _MataKuliahPageState createState() => _MataKuliahPageState();
}

class _MataKuliahPageState extends State<MataKuliahPage> {
  late Future<List<MataKuliah>> futureMataKuliah;
  final ApiService apiService = ApiService();

  final TextEditingController kodeController = TextEditingController();
  final TextEditingController matakuliahController = TextEditingController();
  final TextEditingController sksController = TextEditingController();
  final TextEditingController semesterController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureMataKuliah = apiService.fetchMataKuliah();
  }

  Future<void> generatePdf(List<MataKuliah> mataKuliahs) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            children: [
              pw.Text('Laporan Mata Kuliah', style: const pw.TextStyle(fontSize: 24)),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                headers: ['Kode', 'Mata Kuliah', 'SKS', 'Semester'],
                data: mataKuliahs.map((mk) {
                  return [
                    mk.kode,
                    mk.matakuliah,
                    mk.sks.toString(),
                    mk.semester.toString()
                  ];
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  void _showForm({MataKuliah? mataKuliah}) {
    if (mataKuliah != null) {
      kodeController.text = mataKuliah.kode;
      matakuliahController.text = mataKuliah.matakuliah;
      sksController.text = mataKuliah.sks.toString();
      semesterController.text = mataKuliah.semester.toString();
    } else {
      kodeController.clear();
      matakuliahController.clear();
      sksController.clear();
      semesterController.clear();
    }

    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: kodeController, decoration: const InputDecoration(labelText: 'Kode')),
              TextField(controller: matakuliahController, decoration: const InputDecoration(labelText: 'Mata Kuliah')),
              TextField(controller: sksController, decoration: const InputDecoration(labelText: 'SKS'), keyboardType: TextInputType.number),
              TextField(controller: semesterController, decoration: const InputDecoration(labelText: 'Semester'), keyboardType: TextInputType.number),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (mataKuliah == null) {
                    apiService.createMataKuliah(MataKuliah(
                      id: 0,
                      kode: kodeController.text,
                      matakuliah: matakuliahController.text,
                      sks: int.parse(sksController.text),
                      semester: int.parse(semesterController.text),
                    )).then((value) {
                      setState(() {
                        futureMataKuliah = apiService.fetchMataKuliah();
                      });
                      Navigator.pop(context);
                    });
                  } else {
                    apiService.updateMataKuliah(mataKuliah.id, MataKuliah(
                      id: mataKuliah.id,
                      kode: kodeController.text,
                      matakuliah: matakuliahController.text,
                      sks: int.parse(sksController.text),
                      semester: int.parse(semesterController.text),
                    )).then((value) {
                      setState(() {
                        futureMataKuliah = apiService.fetchMataKuliah();
                      });
                      Navigator.pop(context);
                    });
                  }
                },
                child: Text(mataKuliah == null ? 'Tambah' : 'Update'),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mata Kuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            onPressed: () async {
              List<MataKuliah> mataKuliahs = await futureMataKuliah;
              await generatePdf(mataKuliahs);
            },
          ),
        ],
      ),
      body: FutureBuilder<List<MataKuliah>>(
        future: futureMataKuliah,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Tidak ada data mata kuliah'));
          }

          List<MataKuliah> mataKuliahs = snapshot.data!;
          return ListView.builder(
            itemCount: mataKuliahs.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(mataKuliahs[index].matakuliah),
                subtitle: Text(
                  'Kode: ${mataKuliahs[index].kode}, SKS: ${mataKuliahs[index].sks}, Semester: ${mataKuliahs[index].semester}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => _showForm(mataKuliah: mataKuliahs[index]),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        apiService.deleteMataKuliah(mataKuliahs[index].id).then((value) {
                          setState(() {
                            futureMataKuliah = apiService.fetchMataKuliah();
                          });
                        });
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(),
        child: const Icon(Icons.add),
      ),
    );
  }
}