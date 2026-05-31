<?php
$conn = new mysqli("localhost", "root", "", "music_dist");

$result = $conn->query("SELECT * FROM tracks");

$html = "";

while ($track = $result->fetch_assoc()) {
    $trackId = $track['id'];

    $distResult = $conn->query(
        "SELECT td.revenue, s.name
         FROM track_distributions td
         JOIN stores s ON td.store_id = s.id
         WHERE td.track_id = $trackId"
    );

    $storesHtml = "";
    while ($dist = $distResult->fetch_assoc()) {
        $storesHtml .= "<li>" . $dist['name'] . ": $" . number_format($dist['revenue'], 2) . "</li>";
    }

    $html .= "<div class='track' data-id='" . $track['id'] . "'>";
    $html .= "<h3>" . $track['title'] . "</h3>";
    $html .= "<p><strong>Artist:</strong> " . $track['artist_name'] . "</p>";
    $html .= "<p><strong>Label:</strong> " . $track['label_name'] . "</p>";
    $html .= "<p><strong>Q2 Distribution:</strong></p>";
    $html .= "<ul class='store-list'>" . $storesHtml . "</ul>";
    $html .= "</div>";
}

echo $html;
