
 import "dart:io" ;
  
void main() {
    
   List<String>tasks = [];
   while(true){
     print("1.Add task") ;
     print("2.View tasks") ;
      print("3.Remove task") ;
       print("4.Exit") ;
       String? input = stdin.readLineSync() ;
       int choice =0;
       if(input != null) {
          choice = int.parse(input);
       }
       switch(choice) {
        case 1:
        print("Enter task :") ;
        String? task = stdin.readLineSync() ;
        tasks.add(task!) ;
        break;
        case 2 :
         print("Your tasks :") ;
         for(int i=0;i<tasks.length ;i++) {
            print('${i+1}.${tasks[i]}') ;
         }
         break;
         case 3:
          print("Enter task number to delete :") ;
          String? indexInput = stdin.readLineSync() ;
           int index = int.parse(indexInput!) ;
           if(index>=0 && index < tasks.length) {
            tasks.removeAt(index) ;
            print("task deleted") ;
           }
           else{
            print("invalid index") ;
           }
           break;
           case 4:
           print("Exit") ;
           return;
           default:
           print("invalid choice") ;
       }
   }
}
