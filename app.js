function loadTracks() {
    fetch('api/tracks.php')
        .then(function (response) {
            return response.text();
        })
        .then(function (html) {
            var container = document.getElementById('tracks-container');
            container.innerHTML = html;

            var tracks = container.querySelectorAll('.track');
            var totalRevenue = 0;

            tracks.forEach(function (track) {
                var items = track.querySelectorAll('.store-list li');
                items.forEach(function (item) {
                    var text = item.textContent;
                    var amount = parseFloat(text.split('$')[1]);
                    if (!isNaN(amount)) {
                        totalRevenue += amount;
                    }
                });
            });
        });
}

document.getElementById('add-track-form').addEventListener('submit', function (e) {
    e.preventDefault();

    var form = e.target;
    var data = new FormData(form);

    fetch('api/add_track.php', {
        method: 'POST',
        body: data
    }).then(function () {
        form.reset();
        loadTracks();
    });
});

loadTracks();
