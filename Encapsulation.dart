// DART ASSIGNMENT — OOP Concepts
// Topics: Encapsulation, Inheritance, Polymorphism, Abstraction

// =======================================================
// 🧱 ABSTRACTION — Abstract Class
// =======================================================
abstract class Account {
  void deposit(double amount); // abstract method
  void withdraw(double amount); // abstract method
  void displayInfo(); // abstract method
}

// =======================================================
// 🔒 ENCAPSULATION — Hiding Data Using Private Variables
// =======================================================
class BankAccount extends Account {
  // Private variables (cannot be accessed directly outside the class)
  String _accountHolder;
  double _balance;

  // Constructor
  BankAccount(this._accountHolder, this._balance);

  // Controlled access — Getter and Setter
  String get accountHolder => _accountHolder;
  double get balance => _balance;

  set accountHolder(String name) {
    if (name.isNotEmpty) {
      _accountHolder = name;
    } else {
      print("❌ Invalid name");
    }
  }

  // Implementing abstract methods
  @override
  void deposit(double amount) {
    _balance += amount;
    print("✅ Deposited: \$${amount.toStringAsFixed(2)}");
  }

  @override
  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance -= amount;
      print("💸 Withdrawn: \$${amount.toStringAsFixed(2)}");
    } else {
      print("⚠️ Insufficient funds!");
    }
  }

  @override
  void displayInfo() {
    print("👤 Account Holder: $_accountHolder");
    print("💰 Balance: \$${_balance.toStringAsFixed(2)}");
  }
}

// =======================================================
// 🧬 INHERITANCE — Child Classes Extend the Superclass
// =======================================================
class SavingsAccount extends BankAccount {
  double interestRate;

  SavingsAccount(String holder, double balance, this.interestRate)
      : super(holder, balance);

  // POLYMORPHISM — Overriding the displayInfo method
  @override
  void displayInfo() {
    super.displayInfo(); // Call parent method
    print("🏦 Account Type: Savings");
    print("📈 Interest Rate: ${interestRate.toStringAsFixed(2)}%");
  }

  // Additional method specific to SavingsAccount
  void applyInterest() {
    double interest = balance * (interestRate / 100);
    deposit(interest);
    print("💹 Interest Applied: \$${interest.toStringAsFixed(2)}");
  }
}

class CurrentAccount extends BankAccount {
  double overdraftLimit;

  CurrentAccount(String holder, double balance, this.overdraftLimit)
      : super(holder, balance);

  // POLYMORPHISM — Overriding withdraw method differently
  @override
  void withdraw(double amount) {
    if (amount <= balance + overdraftLimit) {
      super.withdraw(amount);
      print("⚡ Overdraft protection applied if needed.");
    } else {
      print("❌ Withdrawal exceeds overdraft limit!");
    }
  }

  @override
  void displayInfo() {
    super.displayInfo();
    print("🏦 Account Type: Current");
    print("💳 Overdraft Limit: \$${overdraftLimit.toStringAsFixed(2)}");
  }
}

// =======================================================
// 🧠 MAIN FUNCTION — Testing All Concepts
// =======================================================
void main() {
  print("=== 🏦 BANK SYSTEM DEMO ===\n");

  // Create objects of subclasses
  SavingsAccount savings = SavingsAccount("Oluwafemi", 5000.0, 5.0);
  CurrentAccount current = CurrentAccount("Ayobami", 2000.0, 1000.0);

  // Demonstrating Encapsulation and Abstraction
  savings.displayInfo();
  savings.deposit(1000);
  savings.applyInterest();

  print("\n-----------------------------\n");

  current.displayInfo();
  current.withdraw(2500);
  current.withdraw(4000); // Exceeds limit
}
