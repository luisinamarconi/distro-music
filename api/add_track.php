<?php
$conn = new mysqli("localhost", "root", "", "music_dist");

$title      = $_POST['title'];
$artistName = $_POST['artist_name'];
$labelName  = $_POST['label_name'];

$sql = "INSERT INTO tracks (title, artist_name, label_name)
        VALUES ('$title', '$artistName', '$labelName')";

$conn->query($sql);

echo "ok";
