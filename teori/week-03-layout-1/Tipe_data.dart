
//void main() {

  //List<Map<String, dynamic>> users = [
    //{
      //"id": 1,
      //"nama": "Zakaria",
      //"email": "(EMAIL_ADDRESS)"
    //},
    //{
      //"id": 2,
      //"nama": "Budi Sudjatmiko",
      //"email": "(EMAIL_ADDRESS)"
    //},
    //{
      //"id": 3,
      //"nama": "Yanto Sutrisno",
      //"email": "(EMAIL_ADDRESS)"
    //},
  //];

void main() {
  List<Map<String, dynamic>> products = [
    {
      "id": 1100,
      "nama": "susu",
      "stock":100,
      "pic": "Joko",
      "status": "active",
      "created_at": "09-06-2026 09:00:00",
      "updated_at": "09-06-2026 09:00:00"
    },
    {
      "id": 1101,  
      "nama": "roma",
      "stock":50,
      "pic": "Budi",
      "status": "active",
      "created_at": "09-08-2026 09:30:00",
      "updated_at": "09-08-2026 09:30:00"
    },
    {
      "id": 1102,
      "nama": "soda",
      "stock":80,
      "pic": "Yanto",
      "status": "active",
      "created_at": "09-07-2026 10:00:00",
      "updated_at": "09-07-2026 10:00:00"
    },
  ];
        
 for (var i = 0; i <= products.length;  i++) {
    print(products[i]["nama"]);
  }
}