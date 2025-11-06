import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirestoneService {
final FirebaseFirestore _db = FirebaseFirestore.instance;

//Crear nota
Future<void>addNote(String text, String category) async{
  await _db.collection('notes').add({
    'text': text,
    'category': category,
    'createAt': DateTime.now(),
  });
}

//Leer nota
Stream<QuerySnapshot> getNotesStream(){
  return _db.collection('notes').orderBy('createAt',descending: true).snapshots();
}

//Actualizar nota
Future<void>updateNote(String id, String text, String category) async{
  await _db.collection('notes').doc(id).update({'text':text, 'category': category});
}

//Eliminar nota
Future<void> deleteNote(String id) async{
  await _db.collection('notes').doc(id).delete();
}


}
