
import java.util.ArrayList;

ArrayList<VinylRecord> records = new ArrayList<VinylRecord>();

float scrollOffset = 0;
int selectedRecord = -1;

final int HEADER_HEIGHT = 145;
final int COLUMNS = 10;
final int CELL_HEIGHT = 135;

void setup() {
  size(1500, 950);
 surface.setTitle("My Music Diary");

  loadMusicData();
}
//to load the music csv data into the sketch 
void loadMusicData() {
  Table table = loadTable("music_diary.csv", "header");

  records.clear();

  for (TableRow row : table.rows()) {
    String song = clean(row.getString("Top song?"));
   
// Ignore empty rows
    if (song.length() == 0) {
      continue;
    }
    String duration = clean(
      row.getString("how long did you spend listening to music ?")
    );
    String startTime = clean(
      row.getString("what time of day did you start listening to music?")
    );
    String artist = clean(
      row.getString("the artist you listened to the most?")
    );
    String mood = clean(
      row.getString("what mood were you in when listening to music?")
    );
    String activity = clean(
      row.getString("what were you doing while listening?")
    );
    String genre = clean(
      row.getString("whats the main genre you listened to?")
    );
    String date = clean(row.getString("whats the date?"));

    records.add(new VinylRecord(
      song, artist, mood, activity,
      genre, duration, startTime,  date
    ));
  }    
}

String clean(String value) {
  if (value == null) {
    return "";
  }
return value.trim();

}

void draw() {
  background(250, 246, 239);

  drawHeading();
  drawrecords();
  drawInfoBox();
}

  void drawHeading() {
  fill(35);
  textAlign(CENTER, CENTER);

  textSize(27);
  text(" MY MUSIC DIARY ", width / 2, 45);

  stroke(220, 215, 205);
  line(30, 105, width - 30, 105);

  fill(110);
  textSize(11);
  text("Scroll to see more", width / 2, 123);
}

  void drawrecords() {
  int totalRows = (int) ceil(records.size() / (float) COLUMNS);

  for (int i = 0; i < records.size(); i++) {
    int column = i % COLUMNS;
    int row = i / COLUMNS;

    float cellWidth = width / (float) COLUMNS;

    float x = cellWidth * column + cellWidth / 2;
    float y = HEADER_HEIGHT + row * CELL_HEIGHT
      + CELL_HEIGHT / 2 - scrollOffset;

// Only draw the vinyls that are visible on screen
    if (y < HEADER_HEIGHT - 70 || y > height + 70) {
      continue;
    }

    float vinylSize = min(82, cellWidth * 0.65);

    records.get(i).display(x, y, vinylSize, i + 1);
  }
}

float getMaxscroll(){
  int totalRows = (int) ceil(records.size() / (float) COLUMNS);
  float contentHeight = HEADER_HEIGHT + totalRows * CELL_HEIGHT+ 150;
  return max(0, contentHeight - height);
}

  void mouseWheel(processing.event.MouseEvent event){
  scrollOffset += event.getCount() * 35;
  scrollOffset = constrain(scrollOffset, 0, getMaxscroll());
}

// Allows you to scroll 
  void keyPressed() {
  if (keyCode == DOWN) {
    scrollOffset += 50;
  }

  if (keyCode == UP) {
    scrollOffset -= 50;
  }

  scrollOffset = constrain(scrollOffset, 0,getMaxscroll());
}


  void mousePressed(){
  
  float boxX = width/ 2 - 220;
  float boxY = height/ 2 - 230;
  float boxW = 440;
  float boxH = 460;
  
  if (selectedRecord != -1) {
    
    if (mouseX > boxX + boxW - 42 &&
        mouseX < boxX + boxW - 12 &&
        mouseY > boxY + 12 &&
        mouseY < boxY + 42) {
          
     selectedRecord = -1;
     return;
        }
        
 if (mouseX> boxX && mouseX < boxX + boxW &&
     mouseY> boxY && mouseY < boxY + boxH){
       return;
     }}
     
for (int i = 0; i < records.size(); i++){
  
  int column= i % COLUMNS;
  int row= i / COLUMNS;
  float cellWidth = width/ (float) COLUMNS;
  
  float x = cellWidth * column + cellWidth/ 2;
  float y = HEADER_HEIGHT + row * CELL_HEIGHT +CELL_HEIGHT/ 2 - scrollOffset; 
  
  float vinylSize = min(82,  cellWidth* 0.6);
  float distance = dist(mouseX, mouseY, x, y);
  
  if (distance< vinylSize / 2+5){
    selectedRecord = i;
    return;
  }
}
  
  selectedRecord= -1;
}

  void drawInfoBox(){
  
  if (selectedRecord == -1){
    return;
  }
  
  VinylRecord record = records.get(selectedRecord);
  float boxX= width /2 - 220;
  float boxY = height/ 2 - 230;
  float boxW = 440;
  float boxH = 460;
  
// the info box background colour 
noStroke();
fill(250,242,246);
rect(boxX, boxY, boxW, boxH, 20);

// i added an outline for the box so its more clearer
noFill();
stroke(210,200,185);
strokeWeight(2);
rect(boxX, boxY, boxW, boxH, 20);

// creating a close x button for the info box 
noStroke();
fill(250,169,199);
ellipse(boxX+ boxW - 27, boxY+ 27,27,27);

fill(60);
textAlign(CENTER, CENTER);
textSize(17);
text("X", boxX+ boxW - 27, boxY + 27);

// a title for the info box 
fill(45);
textAlign(CENTER);
textSize(20);
text("LISTENING EXPERIENCE #" + (selectedRecord +1),
     boxX +boxW/ 2, boxY + 43);
     
// information section 
textAlign(LEFT);
fill(55);
textSize(13);
float left = boxX+ 30;
float y = boxY + 135;
float spacing = 25;

text("SONG: " + record.song, left, y);
y+= spacing;

text("TOP ARTIST: " + record.artist, left, y);
y+= spacing;

text("MOOD: " + record.mood, left, y);
y+= spacing;

text("ACTIVITY: " + record.activity,left, y);
y+= spacing;

text("MAIN GENRE: " + record.genre,left, y);
y+= spacing;

text("DURATION: " + record.duration,left, y);
y+= spacing;

text("START TIME: " + record.startTime,left, y);
y+= spacing;

text("DATE: " + record.date, left, y);

// the colour key 
y+=40;
stroke(220,210,200);
line(left, y -12, boxX+ boxW - 28, y-12);

noStroke();
fill(45);
textSize(14);
text("what does each colour represent?", left, y+5);
y+=29;

drawKeyItem(left,y, record.moodColour(),
"The main vinyl colour = mood");
y+=24;

drawKeyItem(left,y, record.activityColour(),
"Centre circle colour = activity");
y+=24;

drawKeyItem(left,y, record.genreColour(),
"Groove colour= genre");
y+=24;

drawKeyItem(left,y, color(100),
"Number of grooves= duration");
}

void drawKeyItem(float x, float y, color c, String description){
 noStroke();
 fill(c);
 ellipse(x+7, y-4,13,13);
 fill(72);
 textAlign(LEFT);
 textSize(10);
 text(description, x+22,y);
}
 
