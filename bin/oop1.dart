class BankAccount {
  int accountID;
  double balance;

  BankAccount(this.accountID, this.balance);


  BankAccount.empty(this.accountID) : balance = 0;


  void deposit(double amount) {
    balance += amount;
  }


  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
    } else {
      print("Insufficient balance");
    }
  }


  void display() {
    print("Account ID: $accountID");
    print("Balance: $balance");
  }
}

void main() {

  BankAccount account1 = BankAccount(101, 500);

  // Using the no-argument balance constructor
  BankAccount account2 = BankAccount.empty(102);

  account1.deposit(200);
  account1.withdraw(100);

  account2.deposit(300);
  account2.withdraw(50);

  account1.display();
  account2.display();
}