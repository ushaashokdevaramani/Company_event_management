<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "odjms_db";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Create a new review
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['create_review'])) {
    $booking_id = $_POST['booking_id'];
    $client_name = $_POST['client_name'];
    $rating = $_POST['rating'];
    $comment = $_POST['comment'];
    
    $sql = "INSERT INTO review_list (booking_id, client_name, rating, comment)
            VALUES ('$booking_id', '$client_name', '$rating', '$comment')";
    
    if ($conn->query($sql) === TRUE) {
        echo "<p style='color: green;'>New review created successfully</p>";
    } else {
        echo "<p style='color: red;'>Error: " . $sql . "<br>" . $conn->error . "</p>";
    }
}

// Read all reviews
$sql = "SELECT * FROM review_list";
$result = $conn->query($sql);

echo "<h2>Reviews</h2>";
echo "<table border='1' style='width: 100%; border-collapse: collapse;'>";
echo "<tr style='background-color: #f2f2f2; color: black;'>
<th style='padding: 8px; text-align: left;'>ID</th>
<th style='padding: 8px; text-align: left;'>Booking ID</th>
<th style='padding: 8px; text-align: left;'>Client Name</th>
<th style='padding: 8px; text-align: left;'>Rating</th>
<th style='padding: 8px; text-align: left;'>Comment</th>
<th style='padding: 8px; text-align: left;'>Date Created</th>
<th style='padding: 8px; text-align: left;'>Actions</th>
</tr>";

if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        echo "<tr>";
        echo "<td style='padding: 8px;'>" . $row['id'] . "</td>";
        echo "<td style='padding: 8px;'>" . $row['booking_id'] . "</td>";
        echo "<td style='padding: 8px;'>" . $row['client_name'] . "</td>";
        echo "<td style='padding: 8px;'>" . $row['rating'] . "</td>";
        echo "<td style='padding: 8px;'>" . $row['comment'] . "</td>";
        echo "<td style='padding: 8px;'>" . $row['date_created'] . "</td>";
        echo "<td style='padding: 8px;'>
                <form method='POST' action='review.php' style='display:inline;'>
                    <input type='hidden' name='delete_review' value='" . $row['id'] . "'>
                    <input type='submit' value='Delete' style='color: white; background-color: red; border: none; padding: 5px 10px; cursor: pointer;'>
                </form>
                <form method='GET' action='edit_review.php' style='display:inline;'>
                    <input type='hidden' name='id' value='" . $row['id'] . "'>
                    <input type='submit' value='Edit' style='color: white; background-color: blue; border: none; padding: 5px 10px; cursor: pointer;'>
                </form>
              </td>";
        echo "</tr>";
    }
} else {
    echo "<tr><td colspan='7' style='padding: 8px; text-align: center;'>0 results</td></tr>";
}
echo "</table>";

// Delete a review
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['delete_review'])) {
    $id = $_POST['delete_review'];
    
    $sql = "DELETE FROM review_list WHERE id='$id'";
    
    if ($conn->query($sql) === TRUE) {
        echo "<p style='color: green;'>Review deleted successfully</p>";
    } else {
        echo "<p style='color: red;'>Error: " . $sql . "<br>" . $conn->error . "</p>";
    }
}

$conn->close();
?>

<h2>Create Review</h2>
<form method="POST" action="review.php" style="max-width: 600px; margin: auto;">
    <label for="booking_id">Booking ID:</label><br>
    <input type="text" id="booking_id" name="booking_id" required style="width: 100%; padding: 10px; margin: 5px 0 15px 0; box-sizing: border-box;"><br>
    <label for="client_name">Client Name:</label><br>
    <input type="text" id="client_name" name="client_name" required style="width: 100%; padding: 10px; margin: 5px 0 15px 0; box-sizing: border-box;"><br>
    <label for="rating">Rating (1-5):</label><br>
    <input type="number" id="rating" name="rating" min="1" max="5" required style="width: 100%; padding: 10px; margin: 5px 0 15px 0; box-sizing: border-box;"><br>
    <label for="comment">Comment:</label><br>
    <textarea id="comment" name="comment" rows="4" cols="50" required style="width: 100%; padding: 10px; margin: 5px 0 15px 0; box-sizing: border-box;"></textarea><br>
    <input type="submit" name="create_review" value="Submit" style="color: white; background-color: green; border: none; padding: 10px 20px; cursor: pointer;">
</form>
