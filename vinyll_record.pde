class VinylRecord{
  
  String song;
  String artist;
  String mood;
  String activity;
  String genre;
  String duration;
  String startTime;
  String date;
  
  VinylRecord(
  String song,
  String artist,
  String mood,
  String activity,
  String genre,
  String duration,
  String startTime,
  String date)
{
  this.song = song;
  this.artist = artist;
  this.mood = mood;
  this.activity = activity;
  this.genre = genre;
  this.duration = duration;
  this.startTime = startTime;
  this.date = date;
}


  void display(float x, float y, float size, int number) {
    float radius = size / 2;

// Main vinyl colour represents my mood
    noStroke();
    fill(moodColour());
    ellipse(x, y, size, size);

// Coloured grooves represent the music genre
    color grooveColour = genreColour();

    int grooves = grooveCount();

    for (int i = 0; i < grooves; i++) {
      float ringSize = size - 9 - (i * 7);

      if (ringSize > size * 0.5) {
        noFill();
        stroke(grooveColour);
        strokeWeight(2);
        ellipse(x, y, ringSize, ringSize);
      }
    }

// i added an outer edge to define the circle more
    noFill();
    stroke(55, 55, 55, 170);
    strokeWeight(2);
    ellipse(x, y, size, size);

    // Centre circle colour shows the activity
    noStroke();
    fill(activityColour());
    ellipse(x, y, size * 0.34, size * 0.34);

    // Small centre hole
    fill(250, 246, 239);
    ellipse(x, y, size * 0.1, size * 0.1);

    

// the vinyls are ordered by when they were recorded 
    fill(65);
    textAlign(CENTER, CENTER);
    textSize(10);
    text(number, x, y - radius - 13);

// Song and artist name underneath each vinyl
    fill(55);
    textSize(9);
    text(shorten(song, 19), x, y + radius + 15);

    fill(100);
    textSize(8);
    text(shorten(artist, 21), x, y + radius + 28);
  }
// assigning each colour to each mood 
  color moodColour() {
    String value = mood.toLowerCase();

    if (value.contains("calm")) {
      return color(138, 108, 155);
    } else if (value.contains("energetic")) {
      return color(255, 115, 65);
    } else if (value.contains("happy")) {
      return color(255, 195, 55);
    } else if (value.contains("nostalgic")) {
      return color(232, 56, 121);
    } else if (value.contains("romantic")) {
      return color(235, 145, 175);
    } else if (value.contains("sad")) {
      return color(100, 165, 210);
    } else if (value.contains("stressed")) {
      return color(106, 101, 95);
    }

    return color(195, 190, 180);
  }
// assigning colours to each activity in similar groups 
  color activityColour() {
    String value = activity.toLowerCase();

    if (value.contains("walk") || value.contains("home")
      || value.contains("university") || value.contains("car")) {
      return color(245, 170, 127);
    } else if (value.contains("draw") || value.contains("study")) {
      return color(85, 76, 167);
    } else if (value.contains("gym")) {
      return color(190, 155, 220);
    } else if (value.contains("clean") || value.contains("skin")
      || value.contains("hair") || value.contains("ready")) {
      return color(255, 224, 46);
    } else if (value.contains("shop")) {
      return color(234, 151, 73);
    } else if (value.contains("bed")) {
      return color(139, 224, 118);
    }

    return color(225, 215, 195);
  }

// assigning each colour to the main genres
  color genreColour() {
    String value = genre.toLowerCase();

    if (value.contains("arabic") || value.contains("jazz")) {
      return color(250, 209, 126);
    } else if (value.contains("kpop")) {
      return color(193, 150, 206);
    } else if (value.contains("krnb")) {
      return color(86, 84, 118);
    } else if (value.contains("rnb")) {
      return color(122, 149, 112);
    } else if (value.contains("rock")) {
      return color(106, 178, 168);
    } else if (value.contains("pop")) {
      return color(105, 175, 220);
    } else if (value.contains("disney")) {
      return color(206, 98, 176);
    } else if (value.contains("soft")) {
      return color(234, 224, 133);
    }

    return color(155, 155, 155);
  }

// Duration represents the number of grooves in each vinyl
  int grooveCount() {
    String value = duration.toLowerCase();

    int hours = 0;
    int minutes = 0;

    java.util.regex.Matcher hourMatcher =
      java.util.regex.Pattern.compile("(\\d+)\\s*(?:hours?|hrs?)")
      .matcher(value);

    java.util.regex.Matcher minuteMatcher =
      java.util.regex.Pattern.compile("(\\d+)\\s*(?:minutes?|mins?)")
      .matcher(value);

    if (hourMatcher.find()) {
      hours = Integer.parseInt(hourMatcher.group(1));
    }

    if (minuteMatcher.find()) {
      minutes = Integer.parseInt(minuteMatcher.group(1));
    }

    int totalMinutes = hours * 60 + minutes;

    if (totalMinutes <= 20) return 3;   
    if (totalMinutes <= 40) return 4;
    if (totalMinutes <= 60) return 5;
    if (totalMinutes <= 90) return 6;
    if (totalMinutes <= 120) return 7;

    return 8;
  }

  // i added a method to make sure the top song and artist of each record doesnt overlap with other vinyls 
  String shorten(String value, int maxLength) {
    if (value.length() > maxLength) {
      return value.substring(0, maxLength - 3) + "...";
    }

    return value;
  }
}


  
