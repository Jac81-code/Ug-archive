### Project Title
A Web-Based Platform for Preserving and Promoting Cultural Music

### Problem Statement
Negative Situation: Uganda’s cultural music is at risk of being lost due to poor digital preservation and low online visibility. Most traditional music is only passed down orally or kept on fragile physical recordings that are quickly deteriorating.
 
Who is affected: Emerging and established cultural musicians struggle to promote work and earn income. Artists from rural areas are particularly left behind, as they lack the digital tools to reach national or global listeners.

Existing Interventions & Insufficiency: Current platforms (e.g., DJ Erycom, Mdundo) focus on contemporary/urban music, leaving cultural music underrepresented and lacking specialized metadata or monetization for traditional artists. These platforms treat music as simple audio files, ignoring the cultural context like the instrument used, the tribe, or the region which is essential for preserving our heritage.

Consequence: Valuable cultural heritage fades, and artists lack opportunities for sustainable careers. As a result, younger generations see traditional music as 'outdated' instead of a viable career path, leading to a permanent loss of our musical identity."

### Solution
To address these challenges, this project delivers a dedicated web-based platform designed specifically for cultural music. The system enables the digital preservation of traditional songs, provides an archival database that captures essential cultural metadata (like tribe and instrumentation), and offers monetization tools and event promotion to support the livelihoods of cultural musicians. By bridging the digital divide, this platform ensures that Uganda's musical heritage remains accessible, vibrant, and economically viable for future generations.

### Setup Instructions

To run this project on your local machine, please follow these steps:Prerequisites: Ensure you have a local web server environment installed, such as XAMPP or WAMP, which includes PHP and MySQL.  Download Files: Clone this repository or download the project folder to your computer.  Deploy to Server: Move the project folder into your server's root directory (e.g., C:\xampp\htdocs\ for XAMPP).  Import Database:Open your web browser and navigate to http://localhost/phpmyadmin/.  Create a new database named cultural_music_db (or the name specified in your config).  Click the Import tab and select the .sql file located in the /database folder of this repository.  Configure Connection: Open config.php (or your database connection file) and ensure the database credentials match your local MySQL settings (usually username: root and password: '').  Run the Project: Start your Apache and MySQL servers via your control panel, then open your browser and navigate to http://localhost/your_folder_name to view the platform. 
