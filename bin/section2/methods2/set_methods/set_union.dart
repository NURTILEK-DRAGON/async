// Set<String> frontendSkills = {'HTML', 'CSS', 'JavaScript'};
// Set<String> backendSkills = {'JavaScript', 'Python', 'SQL'};

// Set<String> allSkills = frontendSkills.union(backendSkills);
// print(allSkills);  // {HTML, CSS, JavaScript, Python, SQL}

import 'dart:io';

void main() {
  // Read project name
  String? projectName = stdin.readLineSync();

  // Read first team member's skills
  Set<String> member1Skills = <String>{};
  String? skill;
  while ((skill = stdin.readLineSync()) != "member1_done") {
    if (skill != null) {
      member1Skills.add(skill);
    }
  }

  Set<String> member2Skills = <String>{};
  while ((skill = stdin.readLineSync()) != "member2_done") {
    if (skill != null) {
      member2Skills.add(skill);
    }
  }

  print("Project: $projectName");
  print("Team Member 1 skills: $member1Skills");
  print("Team Member 2 skills: $member2Skills");
  Set<String> combinedSkills = member1Skills.union(member2Skills);
  print('Combined project skills: $combinedSkills');
  print('Total unique skills available: ${combinedSkills.length}');
  Set<String> overlapping = member1Skills.intersection(member2Skills);
  String overlappingSkills = overlapping.isNotEmpty
      ? overlapping.join(', ')
      : 'None';
  print('Overlapping skills: $overlappingSkills');
  print('Status: Project skill profile created successfully');
  // Print combined skills, total count, overlapping skills, and status
}
