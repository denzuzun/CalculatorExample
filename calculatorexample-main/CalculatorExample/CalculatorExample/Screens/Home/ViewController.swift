import UIKit

class ViewController: UIViewController {

    private var entries: [Entry] = [] //all inputs are assigned to an array
    private var currentNumber = "" //current issue
    private var expressionText = "" //the completed section visible on the screen
    private var didJustCalculate = false //did the user just click the “equals” button?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resultTextLabel.text = "0"
    }
    @IBOutlet weak var resultTextLabel: UILabel!
    @IBAction func digitTapped(_ sender: UIButton) {
        let digit = String(sender.tag)
            
            if didJustCalculate || currentNumber == "0" {
                currentNumber = digit
                expressionText = ""
                didJustCalculate = false
            }else {
                currentNumber += digit
            }
            
            resultTextLabel.text = expressionText + currentNumber
    }
    
    @IBAction func commaTapped(_ sender: UIButton) {
       if currentNumber.contains(".") {
           showErrorMessage(message: ". is already used")
           return }
        if currentNumber.isEmpty { currentNumber = "0." }
        else { currentNumber.append(".") }
        resultTextLabel.text = expressionText + currentNumber
    }
    
    @IBAction func operationTapped(_ sender: UIButton) {
        guard let operation = Operation(rawValue: sender.tag) else { return }
        if !currentNumber.isEmpty {
            entries.append(.number(Double(currentNumber)!))
            expressionText += currentNumber
            currentNumber = ""
        }
        
        //If the last element is an operator, the user wants to change the operation
        if let last = entries.last {
            switch last {
            case .operation:
                // If the last element is an operation, delete the old operation and replace it with the new one
                entries.removeLast()
                expressionText.removeLast()
            case .number:
                break
            }
        }
        entries.append(.operation(operation))
        switch operation {
        case .add:      expressionText += "+"
        case .subtract: expressionText += "-"
        case .multiply: expressionText += "x"
        case .divide:   expressionText += "÷"
        }
        resultTextLabel.text = expressionText
    }
    
    @IBAction func equalsPressed(_ sender: UIButton) {
        if !currentNumber.isEmpty {
            entries.append(.number(Double(currentNumber)!))
        }
        if let lastEntry = entries.last, case .operation = lastEntry {
            showErrorMessage(message: "Invalid expression")
            return
        }
        if entries.isEmpty {
            showErrorMessage(message: "Please enter a number.")
            return
        }
        var result: Double = 0.0
        if case .number(let firstNumber) = entries[0] {
            result = firstNumber
        }else{
            showErrorMessage(message: "Invalid expression")
            return
        }
        var index = 1
        while index < entries.count - 1 {
            if case .operation(let operation) = entries[index],
               case .number(let number) = entries[index + 1] {
                switch operation {
                case .add:      result += number
                case .subtract: result -= number
                case .multiply: result *= number
                case .divide:
                    if number == 0 {
                        showErrorMessage(message: "Cannot divide by zero")
                        return
                    }
                }
                index += 2
            }
            //the remainder when divided by one
            if result.truncatingRemainder(dividingBy: 1) == 0 {
                resultTextLabel.text = "\(Int(result))"
                currentNumber = "\(Int(result))"
            }else{
                resultTextLabel.text = String(format: "%.2f", result)
                currentNumber = String(format: "%.2f", result)
            }
        }
        entries.removeAll()
        expressionText = ""
        didJustCalculate = true
        }
    @IBAction func clearTapped(_ sender: UIButton) {
            entries.removeAll()
            currentNumber = ""
            expressionText = ""
            didJustCalculate = false
            resultTextLabel.text = "0"
        }
    @IBAction func percentTapped(_ sender: UIButton) {
        if !currentNumber.isEmpty {
            let number = Double(currentNumber)!
            currentNumber = "\(number / 100)"
            resultTextLabel.text = expressionText + currentNumber
        }
    }
    @IBAction func signTapped(_ sender: UIButton) {
        if !currentNumber.isEmpty {
            let number = Double(currentNumber)!
            currentNumber = "\(number * -1)"
            resultTextLabel.text = expressionText + currentNumber
        }
    }
      private func showErrorMessage(message: String){
        let errorAlert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert,
        )
        errorAlert.addAction(UIAlertAction(title: "OK", style: .default))
        present(errorAlert, animated: true)
    }
    }

