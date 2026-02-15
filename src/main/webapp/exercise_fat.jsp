<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <title>Exercise for Fat People</title>
</head>
<body>
    <h2>Exercises for People with High BMI</h2>
    <ul>
        <li>Exercise 1</li>
        <li>Exercise 2</li>
        <li>Exercise 3</li><!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daily Exercise Plan</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            background-color: #f7f7f7;
        }
        .container {
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            position: relative;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        p {
            margin-bottom: 20px;
            color: #666;
        }
        ul {
            list-style-type: none;
            padding: 0;
        }
        li {
            margin-bottom: 10px;
            color: #444;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            cursor: pointer;
        }
        .completed {
            text-decoration: line-through;
            color: #999;
        }
        .done-button {
            display: block;
            margin: 20px auto;
            padding: 10px 20px;
            background-color: #4caf50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .done-button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Daily Exercise Plan</h1>
        <p>Complete the following exercises:</p>
        <ul id="exerciseList">
            <!-- Exercises will be added here dynamically -->
        </ul>
        <button onclick="window.location.href = 'login.jsp';" class="done-button" id="nextSetButton">Continue</button>
        <p id="totalCalories"></p>
    </div>

    <script>
        var exerciseSets = [
            [['Bench Press: 4 sets x 10-15 reps', 150], ['Dumbbell Flyes: 3 sets x 12-18 reps', 100], ['Tricep Dips: 3 sets x 12-16 reps', 90], ['Tricep Pushdowns: 3 sets x 12-16 reps', 160], ['Chest Press Machine: 3 sets x 12-15 reps', 110], ['Skull Crushers: 3 sets x 12-15 reps', 105]],
            [['Deadlifts: 4 sets x 6-8 reps', 200], ['Pull-Ups or Lat Pulldowns: 3 sets x 8-10 reps', 180], ['Barbell Rows: 3 sets x 8-10 reps', 150], ['Dumbbell Rows: 3 sets x 8-10 reps', 250], ['Bicep Curls (Barbell or Dumbbell): 3 sets x 10-12 reps', 150], ['Hammer Curls: 3 sets x 10-12 reps', 120]],
            [['Squats: 4 sets x 8-10 reps', 70], ['Lunges: 3 sets x 10-12 reps (each leg)', 90], ['Leg Press Machine: 3 sets x 10-12 reps', 80], ['Romanian Deadlifts: 3 sets x 8-10 reps', 85], ['Calf Raises: 3 sets x 12-15 reps', 120], ['Leg Curl Machine: 3 sets x 10-12 reps', 150]],
            [['Military Press: 4 sets x 8-10 reps', 250], ['Lateral Raises: 3 sets x 10-12 reps', 200], ['Front Raises: 3 sets x 10-12 reps', 180], ['Shrugs: 3 sets x 10-12 reps', 220], ['Planks: 3 sets x 30-60 seconds', 130], ['Russian Twists: 3 sets x 12-15 reps (each side)', 180]],
            [['Rest Day', 0], ['Light Stretching', 60]],
            [['Running or Cycling: 20-30 minutes', 200], ['Sit-Ups: 3 sets x 15-20 reps', 180], ['Mountain Climbers: 3 sets x 12-15 reps (each leg)', 150], ['Bicycle Crunches: 3 sets x 15-20 reps (each side)', 140], ['Jumping Jacks: 3 sets x 30-60 seconds', 170], ['Leg Raises: 3 sets x 12-15 reps', 160]],
            [['Squats: 12 reps', 70], ['Push-Ups: 12 reps', 120], ['Bent-over Rows: 12 reps', 90], ['Lunges: 12 reps (each leg)', 250], ['Plank: 30-60 seconds', 180], ['Burpees: 10 reps', 100]]
        ];

        var currentSetIndex = 0;
        var exerciseList = document.getElementById('exerciseList');
        var totalCaloriesElement = document.getElementById('totalCalories');
        var totalCaloriesBurnt = 0;

        function displayExercises(setIndex) {
            exerciseList.innerHTML = '';
            exerciseSets[setIndex].forEach(function(exercise) {
                var exerciseItem = document.createElement('li');
                exerciseItem.textContent = exercise[0];
                exerciseItem.dataset.calories = exercise[1];
                exerciseItem.addEventListener('click', toggleCompletion);
                exerciseList.appendChild(exerciseItem);
            });
        }

        function toggleCompletion(event) {
            var exerciseItem = event.target;
            var calories = parseInt(exerciseItem.dataset.calories);
            if (!exerciseItem.classList.contains('completed')) {
                exerciseItem.classList.add('completed');
                totalCaloriesBurnt += calories;
            } else {
                exerciseItem.classList.remove('completed');
                totalCaloriesBurnt -= calories;
            }
            totalCaloriesElement.textContent = 'Total Calories Burnt: ' + totalCaloriesBurnt;
        }

        document.getElementById('nextSetButton').addEventListener('click', function() {
            currentSetIndex = (currentSetIndex + 1) % exerciseSets.length;
            displayExercises(currentSetIndex);
            totalCaloriesBurnt = 0;
            totalCaloriesElement.textContent = ''; // Reset total calories display
        });

        // Display initial exercises
        displayExercises(currentSetIndex);
    </script>
</body>
</html>
        
    </ul>
    <a href="./LogoutServlet">Logout</a> | 
    <a href="start.jsp">Back to Start</a>
</body>
</html>
