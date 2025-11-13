import 'package:flutter/material.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager_ndef/nfc_manager_ndef.dart';
import 'package:ndef_record/ndef_record.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://yxldcqikxllkueocymyp.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl4bGRjcWlreGxsa3Vlb2N5bXlwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAxMzk3NTMsImV4cCI6MjA3NTcxNTc1M30.SYMoaX6M4vJfD4Tv0Ho08aaRxp_1jhxyyK5-SqkUiRE',
  );
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NFC Reader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const NFCHomePage(),
    );
  }
}

class NFCHomePage extends StatefulWidget {
  const NFCHomePage({super.key});

  @override
  State<NFCHomePage> createState() => _NFCHomePageState();
}

class _NFCHomePageState extends State<NFCHomePage> {
  String _nfcData = 'Ready to scan NFC tags...';
  bool _isNfcAvailable = false;
  bool _isScanning = false;
  List<Map<String, dynamic>> _tableData = [];
  bool _isLoadingData = false;
  String? _currentTableName;
  final TextEditingController _remarkController = TextEditingController();
  bool _isSubmittingRemark = false;
  
  // Controllers for add cow dialog
  final TextEditingController _cowIdController = TextEditingController();
  final TextEditingController _cowNameController = TextEditingController();
  final TextEditingController _cowBreedController = TextEditingController();
  final TextEditingController _cowAgeController = TextEditingController();
  final TextEditingController _wristbandIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _checkNfcAvailability();
    // Start scanning automatically when NFC is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isNfcAvailable) {
        _startNfcScan();
      }
    });
  }

  Future<void> _checkNfcAvailability() async {
    final isAvailable = await NfcManager.instance.isAvailable();
    setState(() {
      _isNfcAvailable = isAvailable;
    });
    
    // Start scanning automatically if NFC is available
    if (isAvailable) {
      _startNfcScan();
    }
  }

  Future<void> _startNfcScan() async {
    if (!_isNfcAvailable) {
      _showSnackBar('NFC is not available on this device');
      return;
    }

    setState(() {
      _isScanning = true;
      _tableData.clear();
      _currentTableName = null;
      _isLoadingData = false;
      _remarkController.clear();
    });

    try {
      await NfcManager.instance.startSession(
        pollingOptions: {
          NfcPollingOption.iso14443,
          NfcPollingOption.iso15693,
          NfcPollingOption.iso18092,
        },
        onDiscovered: (NfcTag tag) async {
          _handleNfcTag(tag);
        },
      );
    } catch (e) {
      setState(() {
        _isScanning = false;
      });
      _showSnackBar('Error starting NFC scan: $e');
    }
  }

  Future<void> _stopNfcScan() async {
    await NfcManager.instance.stopSession();
    setState(() {
      _isScanning = false;
    });
  }

  Future<void> _handleNfcTag(NfcTag tag) async {
    try {
      final ndef = Ndef.from(tag);
      
      if (ndef == null) {
        setState(() {
          _nfcData = 'This tag is not compatible with NDEF';
        });
        return;
      }

      // Read NDEF records
      final ndefMessage = await ndef.read();
      String tableName = '';
      
      if (ndefMessage?.records.isNotEmpty == true) {
        for (final record in ndefMessage!.records) {
          // Try to parse as Text Record first
          if (record.type.isNotEmpty && record.type[0] == 0x54) { // 'T' for Text record
            final textData = _parseTextRecord(record);
            // Extract just the text content (without language code)
            final lines = textData.split('\n');
            for (final line in lines) {
              if (line.startsWith('Text (')) {
                final parts = line.split(': ');
                if (parts.length > 1) {
                  tableName = parts[1].trim();
                  break;
                }
              }
            }
          } else if (record.type.isNotEmpty && record.type[0] == 0x55) { // 'U' for URI record
            final uriData = _parseUriRecord(record);
            // Extract table name from URI if needed
            final lines = uriData.split('\n');
            for (final line in lines) {
              if (line.startsWith('URI: ')) {
                final uri = line.substring(5).trim();
                // You can extract table name from URI if needed
                tableName = uri;
                break;
              }
            }
          } else {
            // For other record types, use raw data as table name
            tableName = String.fromCharCodes(record.payload);
          }
        }
      }

      if (tableName.isNotEmpty) {
        setState(() {
          _nfcData = 'Table: $tableName';
          _currentTableName = tableName;
        });
        
        // Fetch data from Supabase
        await _fetchTableData(tableName);
      } else {
        setState(() {
          _nfcData = 'No table name found in NFC tag';
        });
      }

      // Stop scanning after reading
      await _stopNfcScan();
    } catch (e) {
      setState(() {
        _nfcData = 'Error reading NFC tag: $e';
      });
      await _stopNfcScan();
    }
  }

  Future<void> _fetchTableData(String tableName) async {
    setState(() {
      _isLoadingData = true;
    });

    try {
      final response = await Supabase.instance.client
          .from(tableName)
          .select()
          .order('last_update', ascending: false) // Sort by timestamp, newest first
          .limit(100); // Limit to 100 records for performance

      setState(() {
        _tableData = List<Map<String, dynamic>>.from(response);
        _isLoadingData = false;
        if (_tableData.isEmpty) {
          _nfcData = 'No data found in table "$tableName"';
        } else {
          _nfcData = 'Found ${_tableData.length} records in table "$tableName"';
        }
      });
    } catch (e) {
      setState(() {
        _nfcData = 'Error fetching data from table "$tableName": $e';
        _isLoadingData = false;
        _tableData.clear();
      });
    }
  }

  String _parseTextRecord(NdefRecord record) {
    try {
      final payload = record.payload;
      if (payload.length < 3) return 'Invalid text record\n';
      
      // First byte is status byte (language code length)
      final languageCodeLength = payload[0] & 0x3F;
      
      // Extract language code (usually 2 characters like "en")
      final languageCode = String.fromCharCodes(
        payload.sublist(1, 1 + languageCodeLength)
      );
      
      // Extract the actual text content (everything after language code)
      final textContent = String.fromCharCodes(
        payload.sublist(1 + languageCodeLength)
      );
      
      return 'Text (${languageCode}): $textContent\n';
    } catch (e) {
      return 'Error parsing text record: $e\n';
    }
  }

  String _parseUriRecord(NdefRecord record) {
    try {
      final payload = record.payload;
      if (payload.isEmpty) return 'Invalid URI record\n';
      
      // First byte contains URI identifier code
      final uriIdentifierCode = payload[0];
      String uriPrefix = '';
      
      // Common URI prefixes based on identifier code
      switch (uriIdentifierCode) {
        case 0x01: uriPrefix = 'http://www.'; break;
        case 0x02: uriPrefix = 'https://www.'; break;
        case 0x03: uriPrefix = 'http://'; break;
        case 0x04: uriPrefix = 'https://'; break;
        case 0x05: uriPrefix = 'tel:'; break;
        case 0x06: uriPrefix = 'mailto:'; break;
        case 0x07: uriPrefix = 'ftp://anonymous:anonymous@'; break;
        case 0x08: uriPrefix = 'ftp://ftp.'; break;
        case 0x09: uriPrefix = 'ftps://'; break;
        case 0x0A: uriPrefix = 'sftp://'; break;
        case 0x0B: uriPrefix = 'smb://'; break;
        case 0x0C: uriPrefix = 'nfs://'; break;
        case 0x0D: uriPrefix = 'ftp://'; break;
        case 0x0E: uriPrefix = 'dav://'; break;
        case 0x0F: uriPrefix = 'news:'; break;
        case 0x10: uriPrefix = 'telnet://'; break;
        case 0x11: uriPrefix = 'imap:'; break;
        case 0x12: uriPrefix = 'rtsp://'; break;
        case 0x13: uriPrefix = 'urn:'; break;
        case 0x14: uriPrefix = 'pop:'; break;
        case 0x15: uriPrefix = 'sip:'; break;
        case 0x16: uriPrefix = 'sips:'; break;
        case 0x17: uriPrefix = 'tftp:'; break;
        case 0x18: uriPrefix = 'btspp://'; break;
        case 0x19: uriPrefix = 'btl2cap://'; break;
        case 0x1A: uriPrefix = 'btgoep://'; break;
        case 0x1B: uriPrefix = 'tcpobex://'; break;
        case 0x1C: uriPrefix = 'irdaobex://'; break;
        case 0x1D: uriPrefix = 'file://'; break;
        case 0x1E: uriPrefix = 'urn:epc:id:'; break;
        case 0x1F: uriPrefix = 'urn:epc:tag:'; break;
        case 0x20: uriPrefix = 'urn:epc:pat:'; break;
        case 0x21: uriPrefix = 'urn:epc:raw:'; break;
        case 0x22: uriPrefix = 'urn:epc:'; break;
        case 0x23: uriPrefix = 'urn:nfc:'; break;
        default: uriPrefix = ''; break;
      }
      
      // Extract the URI content
      final uriContent = String.fromCharCodes(payload.sublist(1));
      final fullUri = uriPrefix + uriContent;
      
      return 'URI: $fullUri\n';
    } catch (e) {
      return 'Error parsing URI record: $e\n';
    }
  }

  Future<void> _submitRemark() async {
    if (_currentTableName == null || _tableData.isEmpty) {
      _showSnackBar('No table data available to submit remark');
      return;
    }

    if (_remarkController.text.trim().isEmpty) {
      _showSnackBar('Please enter a remark before submitting');
      return;
    }

    setState(() {
      _isSubmittingRemark = true;
    });

    try {
      // Get the latest row (first in the list since we sorted by last_update desc)
      final latestRow = _tableData.first;
      
      // Use record_id as the unique identifier
      if (!latestRow.containsKey('record_id')) {
        throw Exception('Could not find record_id field in the table data');
      }

      final recordId = latestRow['record_id']?.toString();
      if (recordId == null) {
        throw Exception('record_id is null in the latest row');
      }

      // Update the remark in the database using record_id
      await Supabase.instance.client
          .from(_currentTableName!)
          .update({'remark': _remarkController.text.trim()})
          .eq('record_id', recordId);

      // Update local data
      setState(() {
        _tableData.first = Map<String, dynamic>.from(_tableData.first)
          ..['remark'] = _remarkController.text.trim();
      });

      _showSnackBar('Remark submitted successfully!');
      _remarkController.clear();
    } catch (e) {
      _showSnackBar('Error submitting remark: $e');
    } finally {
      setState(() {
        _isSubmittingRemark = false;
      });
    }
  }

  Future<void> _refreshData() async {
    if (_currentTableName != null) {
      await _fetchTableData(_currentTableName!);
      _showSnackBar('Data refreshed successfully!');
    } else {
      _showSnackBar('No table data to refresh');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showAddCowDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Add cow details'),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: _cowIdController,
                    decoration: const InputDecoration(
                      labelText: 'Cow ID',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _cowNameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _cowBreedController,
                    decoration: const InputDecoration(
                      labelText: 'Breed',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _cowAgeController,
                    decoration: const InputDecoration(
                      labelText: 'Age',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _wristbandIdController,
                    decoration: const InputDecoration(
                      labelText: 'Wristband ID',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                _clearCowForm();
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                _addCow();
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Add Cow'),
            ),
          ],
        );
      },
    );
  }

  void _clearCowForm() {
    _cowIdController.clear();
    _cowNameController.clear();
    _cowBreedController.clear();
    _cowAgeController.clear();
    _wristbandIdController.clear();
  }

  Future<void> _addCow() async {
    // Get form data
    final cowId = _cowIdController.text.trim();
    final cowName = _cowNameController.text.trim();
    final cowBreed = _cowBreedController.text.trim();
    final cowAge = _cowAgeController.text.trim();
    final wristbandId = _wristbandIdController.text.trim();

    // Validate required fields
    if (cowId.isEmpty || cowName.isEmpty || cowBreed.isEmpty || cowAge.isEmpty || wristbandId.isEmpty) {
      _showSnackBar('Please fill in all fields');
      return;
    }

    // Validate age is a number
    final age = int.tryParse(cowAge);
    if (age == null) {
      _showSnackBar('Please enter a valid age (number)');
      return;
    }

    // Generate table name: {id}_{name} (convert to lowercase and replace spaces/special chars)
    // Remove 'cow' prefix from ID if it exists to avoid duplication
    String cleanCowId = cowId.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_');
    if (cleanCowId.startsWith('cow_')) {
      cleanCowId = cleanCowId.substring(4); // Remove 'cow_' prefix
    }
    final tableName = 'cow_${cleanCowId}_${cowName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '_')}';

    try {
      // Create the table in Supabase
      await _createCowTable(tableName, cowId, cowName, cowBreed, age, wristbandId);
      
      _showSnackBar('Cow table "$tableName" created successfully!\nID: $cowId, Name: $cowName, Breed: $cowBreed, Age: $age, Wristband: $wristbandId');
      
      // Clear form after successful addition
      _clearCowForm();
    } catch (e) {
      _showSnackBar('Error creating cow table: $e');
    }
  }

  Future<void> _createCowTable(String tableName, String cowId, String cowName, String cowBreed, int age, String wristbandId) async {
    try {
      // Call the Supabase function to create the table automatically
      final response = await Supabase.instance.client.rpc('create_cow_table', params: {
        'table_name': tableName,
        'cow_id': cowId,
        'cow_name': cowName,
        'cow_breed': cowBreed,
        'cow_age': age,
        'wristband_id': wristbandId,
      });
      
      // The function returns a success message
      _showSnackBar('✅ $response');
      
    } catch (e) {
      // Handle any errors
      _showSnackBar('❌ Error creating table: $e');
      throw e;
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MootTag NFC Reader'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: _showAddCowDialog,
                icon: const Icon(Icons.add),
                tooltip: 'Add New Cow',
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
              ),
              IconButton(
                onPressed: _refreshData,
                icon: const Icon(Icons.refresh),
                tooltip: 'Refresh Data',
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16.0, 
          16.0, 
          16.0, 
          16.0 + MediaQuery.of(context).padding.bottom + 20.0
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Small NFC status card
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.nfc,
                      size: 20,
                      color: _isNfcAvailable ? Colors.blue : Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isNfcAvailable 
                        ? 'NFC Available' 
                        : 'NFC Not Available',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // NFC Data Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Text(
                          'NFC Data:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        if (_isScanning)
                          Text(
                            'Scanning...',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.blue,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _isScanning && _nfcData == 'Ready to scan NFC tags...' 
                        ? 'Bring an NFC tag close to the device...'
                        : _nfcData,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Table Data Card
            if (_isLoadingData)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Loading data...',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      const CircularProgressIndicator(),
                    ],
                  ),
                ),
              )
            else if (_tableData.isNotEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Table Data: $_currentTableName',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Found ${_tableData.length} records',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 400),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SingleChildScrollView(
                            child: DataTable(
                              columnSpacing: 20,
                              horizontalMargin: 12,
                              columns: _tableData.isNotEmpty
                                  ? _tableData.first.keys.map((key) => DataColumn(
                                        label: Text(
                                          key.toString(),
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      )).toList()
                                  : [],
                              rows: _tableData.map((record) {
                                return DataRow(
                                  cells: record.values.map((value) => DataCell(
                                        Container(
                                          constraints: const BoxConstraints(maxWidth: 150),
                                          child: Text(
                                            value?.toString() ?? '',
                                            style: Theme.of(context).textTheme.bodySmall,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      )).toList(),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            // Remark Card - only show when table data is available
            if (_tableData.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Remark',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _remarkController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          hintText: 'Enter your remarks here...',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.all(12.0),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: _isSubmittingRemark ? null : _submitRemark,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 12.0,
                              ),
                            ),
                            child: _isSubmittingRemark
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                    ),
                                  )
                                : const Text('Submit Remark'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    NfcManager.instance.stopSession();
    _remarkController.dispose();
    _cowIdController.dispose();
    _cowNameController.dispose();
    _cowBreedController.dispose();
    _cowAgeController.dispose();
    _wristbandIdController.dispose();
    super.dispose();
  }
}
