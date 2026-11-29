// class BankAccount{
//   double balance=0;
//   int accountId=0;
//   BankAccount(this.balance,this.accountId);
//   BankAccount.empty();
//
//   void withdraw(double amount){
//     if(balance>=amount){
//       balance-=amount;
//     }
//     else{
//       print('insufficient balance');
//     }
//   }
//   void deposit(double amount){
//     balance+=amount;
//   }
// }
// void main(){
//   BankAccount account1=BankAccount(2500,1234);
//
//    account1.withdraw(50);
//    account1.deposit(30);
//    print(account1.balance);
// }





// class Holiday{
//   String name='';
//   int day=0;
//   String month='';
//   Holiday(this.name,this.day,this.month)
//  static bool inSameMonth(Holiday first,Holiday second){
//     return first.month==second.month;
//  }
// static double avgDate(List<Holiday> holidays){
//   int totalDays = 0;
//
//   for (Holiday holiday in holidays) {
//     totalDays += holiday.day;
//   }
//
//   return totalDays / holidays.length;
// }
// }
// void main(){
//   Holiday holiday= Holiday('Independence Day',4,'july');
//   print('holidaay');
// }




class Movie {
 String title;
 String studio;
 String rating;

 // Takes title, studio, and rating.
 Movie(this.title, this.studio, this.rating);

 // Takes title and studio; rating defaults to PG.
 Movie.withDefaultRating(this.title, this.studio) : rating = 'PG';

 // Returns movies whose rating contains "PG".
 static List<Movie> getPG(List<Movie> movies) {
  return movies.where((movie) => movie.rating.contains('PG')).toList();
 }
}

void main() {
 Movie casinoRoyale =
 Movie('Casino Royale', 'Eon Productions', 'PG13');
 Movie findingNemo =
 Movie.withDefaultRating('Finding Nemo', 'Pixar');
 Movie anotherMovie = Movie('Example Movie', 'Example Studio', 'R');

 List<Movie> pgMovies =
 Movie.getPG([casinoRoyale, findingNemo, anotherMovie]);

 print('Movies with PG in their rating:');
 for (Movie movie in pgMovies) {
  print('${movie.title} — ${movie.studio} — ${movie.rating}');
 }
}
