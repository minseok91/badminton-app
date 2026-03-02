import 'package:flutter/material.dart';
import 'dart:math';

class TeamBuildingTab extends StatefulWidget {
  @override
  _TeamBuildingTabState createState() => _TeamBuildingTabState();
}

class _TeamBuildingTabState extends State<TeamBuildingTab> {
  final TextEditingController _participantController = TextEditingController();
  final TextEditingController _courtCountController = TextEditingController();

  List<String> _participants = [];
  int _courtCount = 0;
  List<List<String>> _teams = [];

  void _addParticipant() {
    final name = _participantController.text.trim();
    if (name.isNotEmpty) {
      setState(() {
        _participants.add(name);
        _participantController.clear();
      });
    }
  }

  void _generateTeams() {
    final courtText = _courtCountController.text.trim();
    if (courtText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('코트 수를 입력해주세요.')),
      );
      return;
    }

    final courtCount = int.tryParse(courtText);
    if (courtCount == null || courtCount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('올바른 코트 수를 입력해주세요.')),
      );
      return;
    }

    if (_participants.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('참석자를 추가해주세요.')),
      );
      return;
    }

    setState(() {
      _courtCount = courtCount;
      _teams.clear();

      List<String> shuffledParticipants = List.from(_participants)..shuffle(Random());

      int maxCapacity = _courtCount * 4;
      List<String> selectedParticipants = shuffledParticipants.take(maxCapacity).toList();

      for (int i = 0; i < selectedParticipants.length; i += 4) {
        int end = (i + 4 < selectedParticipants.length) ? i + 4 : selectedParticipants.length;
        _teams.add(selectedParticipants.sublist(i, end));
      }
    });
  }

  @override
  void dispose() {
    _participantController.dispose();
    _courtCountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _participantController,
                  decoration: InputDecoration(
                    labelText: '참석자 이름 입력',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addParticipant(),
                ),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: _addParticipant,
                child: Text('추가'),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _courtCountController,
                  decoration: InputDecoration(
                    labelText: '사용할 코트 수',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            '전체 참석자 (${_participants.length}명)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 8),
          Container(
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(4),
            ),
            child: ListView.builder(
              itemCount: _participants.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(_participants[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _participants.removeAt(index);
                      });
                    },
                  ),
                  dense: true,
                  visualDensity: VisualDensity.compact,
                );
              },
            ),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: _generateTeams,
            child: Text('팀 짜기'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: _teams.isEmpty
                ? Center(child: Text('팀을 짜면 여기에 표시됩니다.'))
                : ListView.builder(
                    itemCount: _teams.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '코트 ${index + 1}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: _teams[index].map((member) {
                                  return Chip(
                                    label: Text(member),
                                    backgroundColor: Colors.blue.shade100,
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
