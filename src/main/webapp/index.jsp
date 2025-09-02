<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Simple Calculator</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      padding: 20px;
      max-width: 300px;
      margin: auto;
    }
    input[type="number"] {
      width: 100%;
      padding: 8px;
      margin: 6px 0;
      box-sizing: border-box;
    }
    select, button {
      width: 100%;
      padding: 8px;
      margin: 6px 0;
    }
    #result {
      margin-top: 12px;
      font-weight: bold;
      font-size: 1.2em;
      min-height: 1.5em;
    }
  </style>
</head>
<body>
  <h2>Simple Calculator</h2>
  <input id="num1" type="number" placeholder="Enter first number" />
  <input id="num2" type="number" placeholder="Enter second number" />
  <select id="operator">
    <option value="+">Add (+)</option>
    <option value="-">Subtract (-)</option>
    <option value="*">Multiply (×)</option>
    <option value="/">Divide (÷)</option>
  </select>
  <button onclick="calculate()">Calculate</button>

  <div id="result"></div>

  <script>
    function calculate() {
      const num1 = parseFloat(document.getElementById('num1').value);
      const num2 = parseFloat(document.getElementById('num2').value);
      const operator = document.getElementById('operator').value;
      const resultDiv = document.getElementById('result');

      if (isNaN(num1) || isNaN(num2)) {
        resultDiv.textContent = 'Please enter valid numbers.';
        return;
      }

      let result;
      switch (operator) {
        case '+':
          result = num1 + num2;
          break;
        case '-':
          result = num1 - num2;
          break;
        case '*':
          result = num1 * num2;
          break;
        case '/':
          if (num2 === 0) {
            resultDiv.textContent = 'Error: Cannot divide by zero.';
            return;
          }
          result = num1 / num2;
          break;
        default:
          resultDiv.textContent = 'Invalid operation.';
          return;
      }

      resultDiv.textContent = `Result: ${result}`;
    }
  </script>
</body>
</html>