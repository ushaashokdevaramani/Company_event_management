<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "odjms_db";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['update_review'])) {
    $id = $_POST['id'];
    $booking_id = $_POST['booking_id'];
    $client_name = $_POST['client_name'];
    $rating = $_POST['rating'];
    $comment = $_POST['comment'];
    
    $sql = "UPDATE review_list SET booking_id='$booking_id', client_name='$client_name', rating='$rating', comment='$comment' WHERE id='$id'";
    
    if ($conn->query($sql) === TRUE) {
        echo "Review updated successfully";
    } else {
        echo "Error: " . $sql . "<br>" . $conn->error;
    }
}

$id = $_GET['id'];
$sql = "SELECT * FROM review_list WHERE id='$id'";
$result = $conn->query($sql);
$row = $result->fetch_assoc();

$conn->close();
?>

<h2>Edit Review</h2>
<form method="POST" action="edit_review.php">
    <input type="hidden" id="id" name="id" value="<?php echo $row['id']; ?>" required><br><br>
    <label for="booking_id">Booking ID:</label>
    <input type="text" id="booking_id" name="booking_id" value="<?php echo $row['booking_id']; ?>" required><br><br>
    <label for="client_name">Client Name:</label>
    <input type="text" id="client_name" name="client_name" value="<?php echo $row['client_name']; ?>" required><br><br>
    <label for="rating">Rating (1-5):</label>
    <input type="number" id="rating" name="rating" min="1" max="5" value="<?php echo $row['rating']; ?>" required><br><br>
    <label for="comment">Comment:</label><br>
    <textarea id="comment" name="comment" rows="4" cols="50" required><?php echo $row['comment']; ?></textarea><br><br>
    <input type="submit" name="update_review" value="Update">
</form>