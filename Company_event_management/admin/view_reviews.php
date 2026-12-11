<?php
include_once '../classes/DBConnection.php'; 
$conn = OpenCon();

$sql = "SELECT * FROM reviews";
$result = $conn->query($sql);

CloseCon($conn);
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>View Reviews</title>
  <link rel="stylesheet" href="path/to/your/css/styles.css"> <!-- link to your CSS file -->
</head>
<body>
  <div class="container">
    <h1>Reviews</h1>
    <table>
      <thead>
        <tr>
          <th>Client Name</th>
          <th>Package Name</th>
          <th>Event Type</th>
          <th>Event Venue</th>
          <th>Event Schedule</th>
          <th>Remarks</th>
          <th>Rating</th>
          <th>Comment</th>
        </tr>
      </thead>
      <tbody>
        <?php if ($result->num_rows > 0): ?>
          <?php while($row = $result->fetch_assoc()): ?>
            <tr>
              <td><?php echo $row['clientName']; ?></td>
              <td><?php echo $row['packageName']; ?></td>
              <td><?php echo $row['eventType']; ?></td>
              <td><?php echo $row['eventVenue']; ?></td>
              <td><?php echo $row['eventSchedule']; ?></td>
              <td><?php echo $row['remarks']; ?></td>
              <td><?php echo $row['rating']; ?></td>
              <td><?php echo $row['comment']; ?></td>
            </tr>
          <?php endwhile; ?>
        <?php else: ?>
          <tr>
            <td colspan="8">No reviews found</td>
          </tr>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</body>
</html>
