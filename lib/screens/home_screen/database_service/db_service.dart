import 'package:path/path.dart';
import 'package:score_hcm/screens/home_screen/model/person.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  Future<Database> _db() async{
    final path = join(await getDatabasesPath(), 'person.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute('CREATE TABLE person(name TEXT, faceJpg BLOB, templates BLOB)');
      },
    );
  }

  Future<void> insertPerson(Person person) async {
    final db = await _db();
    await db.insert('person', person.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Person>> loadAllPersons() async {
    final db = await _db();
    final maps = await db.query('person');
    return List.generate(maps.length, (i) => Person.fromMap(maps[i]));
  }

  Future<void> deletePerson(int index) async {
    final db = await _db();
    final persons = await loadAllPersons();
    await db.delete('person', where: 'name = ?', whereArgs: [persons[index].name]);
  }

  Future<void> deleteAllPersons() async {
    final db = await _db();
    await db.delete('person');
  }
}