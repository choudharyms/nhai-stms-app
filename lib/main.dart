import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:math' as math;

void main() {
  runApp(NHAIApp());
}

class NHAIApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NHAI Smart Toilets',
      theme: ThemeData(
        primaryColor: Color(0xFF003366), // NHAI Blue
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF003366)),
        useMaterial3: true,
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> facilities = [];
  bool isLoading = true;
  String apiUrl = "https://nhai-backend.vercel.app"; 

  @override
  void initState() {
    super.initState();
    loadFacilities();
  }

  Future<void> loadFacilities() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/api/facilities'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          facilities = data['data'];
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      // If API fails, use dummy data
      loadDummyData();
    }
  }

  void loadDummyData() {
    setState(() {
      facilities = [
        {
          "id": "NH1",
          "name": "Facility 1",
          "location": "Delhi-Mumbai Highway KM 145",
          "status": "active",
          "sensors": {"cleanlinessScore": 8, "usage": 245},
          "userRating": "4.2"
        },
        {
          "id": "NH2", 
          "name": "Facility 2",
          "location": "Bangalore-Chennai Highway KM 89",
          "status": "maintenance",
          "sensors": {"cleanlinessScore": 4, "usage": 89},
          "userRating": "3.1"
        }
      ];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('NHAI Smart Toilets', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF003366),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Header Stats
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFF003366),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatCard("Active", "${facilities.where((f) => f['status'] == 'active').length}", Icons.check_circle),
                      _buildStatCard("Total", "${facilities.length}", Icons.home),
                      _buildStatCard("Rating", "4.2", Icons.star),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                
                // Search Bar
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Find nearest clean toilet...",
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                
                SizedBox(height: 20),
                
                // Facilities List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    itemCount: facilities.length,
                    itemBuilder: (context, index) {
                      final facility = facilities[index];
                      return _buildFacilityCard(facility);
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StaffDashboard())),
        child: Icon(Icons.work),
        backgroundColor: Color(0xFFFF6600),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        SizedBox(height: 8),
        Text(value, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
        Text(title, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _buildFacilityCard(Map facility) {
    final cleanlinessScore = facility['sensors']['cleanlinessScore'] ?? 5;
    final isClean = cleanlinessScore >= 7;
    
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => FacilityDetailScreen(facility: facility))
        ),
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              // Status Indicator
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: isClean ? Colors.green : Colors.orange,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  isClean ? Icons.check : Icons.warning,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              
              SizedBox(width: 15),
              
              // Facility Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      facility['name'] ?? 'Unknown Facility',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      facility['location'] ?? 'Unknown Location',
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.cleaning_services, size: 16, color: Colors.blue),
                        SizedBox(width: 5),
                        Text("Score: $cleanlinessScore/10"),
                        SizedBox(width: 15),
                        Icon(Icons.star, size: 16, color: Colors.orange),
                        SizedBox(width: 5),
                        Text("${facility['userRating'] ?? '0.0'}"),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Arrow
              Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class FacilityDetailScreen extends StatefulWidget {
  final Map facility;
  
  FacilityDetailScreen({required this.facility});

  @override
  _FacilityDetailScreenState createState() => _FacilityDetailScreenState();
}

class _FacilityDetailScreenState extends State<FacilityDetailScreen> {
  int userRating = 0;
  
  @override
  Widget build(BuildContext context) {
    final cleanlinessScore = widget.facility['sensors']['cleanlinessScore'] ?? 5;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.facility['name'] ?? 'Facility Details'),
        backgroundColor: Color(0xFF003366),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF003366), Color(0xFF0066CC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Icon(Icons.home, color: Colors.white, size: 50),
                    SizedBox(height: 10),
                    Text(
                      widget.facility['location'] ?? 'Unknown Location',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildDetailStat("Cleanliness", "$cleanlinessScore/10", Icons.cleaning_services),
                        _buildDetailStat("Status", widget.facility['status'] ?? 'Unknown', Icons.info),
                        _buildDetailStat("Rating", "${widget.facility['userRating'] ?? '0.0'}", Icons.star),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // AI Analysis Section
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.smart_toy, color: Color(0xFFFF6600)),
                        SizedBox(width: 10),
                        Text("AI Analysis", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      cleanlinessScore >= 7 
                          ? "✅ Facility is in good condition. Safe to use."
                          : "⚠️ Facility needs attention. Cleaning recommended.",
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: cleanlinessScore / 10,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        cleanlinessScore >= 7 ? Colors.green : Colors.orange
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Feedback Section
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Rate this facility", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (index) {
                        return GestureDetector(
                          onTap: () => setState(() => userRating = index + 1),
                          child: Icon(
                            index < userRating ? Icons.star : Icons.star_border,
                            color: Colors.orange,
                            size: 40,
                          ),
                        );
                      }),
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: userRating > 0 ? _submitFeedback : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF6600),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text("Submit Feedback", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            SizedBox(height: 20),
            
            // Report Issue Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _reportIssue,
                icon: Icon(Icons.report_problem, color: Colors.red),
                label: Text("Report Issue", style: TextStyle(color: Colors.red)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.red),
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 20),
            
            // AI Image Analysis Demo
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.camera_alt, color: Color(0xFFFF6600)),
                        SizedBox(width: 10),
                        Text("AI Image Analysis", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _analyzeImage,
                        icon: Icon(Icons.analytics),
                        label: Text("Analyze Current Condition"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF003366),
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 25),
        SizedBox(height: 5),
        Text(value, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  void _submitFeedback() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Thank you for your feedback! ($userRating stars)"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _reportIssue() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Report Issue"),
        content: Text("Issue reported successfully. Our team will address it within 15 minutes."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
  }
  void _analyzeImage() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 15),
            Text("AI analyzing facility condition..."),
          ],
        ),
      ),
    );

    // Simulate AI processing
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pop(context);
      final score = (7 + (3 * (0.5 - DateTime.now().millisecond / 2000))).round().clamp(1, 10);
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("AI Analysis Complete"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                score >= 7 ? Icons.check_circle : Icons.warning,
                color: score >= 7 ? Colors.green : Colors.orange,
                size: 50,
              ),
              SizedBox(height: 15),
              Text("Cleanliness Score: $score/10", 
                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              Text("AI Confidence: 94.2%", style: TextStyle(color: Colors.grey[600])),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: score >= 7 ? Colors.green[50] : Colors.orange[50],
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: score >= 7 ? Colors.green : Colors.orange),
                ),
                child: Text(
                  score >= 7 
                      ? "✅ Facility is in excellent condition. Safe for use." 
                      : "⚠️ Facility needs immediate cleaning. Maintenance required.",
                  style: TextStyle(
                    color: score >= 7 ? Colors.green[800] : Colors.orange[800],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK", style: TextStyle(color: Color(0xFF003366))),
            ),
          ],
        ),
      );
    });
  }
}

class StaffDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Staff Dashboard'),
        backgroundColor: Color(0xFF003366),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Today's Tasks",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            
            Expanded(
              child: ListView(
                children: [
                  _buildTaskCard("Clean Facility NH1", "High Priority", Colors.red, Icons.cleaning_services),
                  _buildTaskCard("Restock Supplies NH3", "Medium Priority", Colors.orange, Icons.inventory),
                  _buildTaskCard("Maintenance Check NH5", "Low Priority", Colors.blue, Icons.build),
                  _buildTaskCard("User Complaint NH2", "High Priority", Colors.red, Icons.report_problem),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(String title, String priority, Color color, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 15),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(priority),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () {},
      ),
    );
  }
  
}