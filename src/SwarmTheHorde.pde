import processing.sound.*;

//Main class

//font
PFont PixelFont;

//images
PImage fat, moldy, demon, chicken, ball, flabbergasted, logarithmic, seasoned, angel, blurry, croissant, sleepy, angelhank, fat1, moldy1, demon1, chicken1, ball1, flabbergasted1, logarithmic1, seasoned1, angel1, blurry1, croissant1, sleepy1;
PImage gamebar, levelup, titleborder, gametitle;

//sounds
//music
SoundFile SillyRat, LastChance;
//effects
SoundFile buttonclick, playclick, projectile, enemyhit, playerhit, levelUp, pickupexp, pickupfood;

//screens
String screen = "title"; //title, game, charselect, settings, lose, win, pause, level up, evolution, credits, tutorial

//waves and player level
int wave = 1;
int level = 1;


boolean isGameOver = false;
boolean isPaused = false;
boolean gameAlreadyPlayed = false;
boolean isPiercing = false;
boolean isPiercingThrice = false;
boolean hasPierced = false;


//random enemy generation
int randEnemy;

//random food drops
int randFood;

//timers
Timer pTime, enemyTime, waveTime;

//player
Player player;

//stat trackers
float playerDamage; //tracker for projectile damage
float foodHeal = 50; //tracker for food heal amount
float totalDamage = 0;
int totalKills = 0;
String currentEvo;
int pjctHitCount = 0;

//enemies
ArrayList<Enemy> enemies = new ArrayList<Enemy>();

//projectiles
ArrayList<Projectile> projectiles = new ArrayList<Projectile>();

//exp
ArrayList<Exp> exps = new ArrayList<Exp>();

//food
ArrayList<Food> foods = new ArrayList<Food>();

//buttons
Button btnStart, btnSettings, btnQuit, btnBack, btnMenu, btnRestart, btnResume, btnPause, btnDamageUpgrade, btnHealthUpgrade, btnFRUpgrade, btnSpeedUpgrade, btnYippee, btnSkip, btnSelectA, btnSelectH, btnTutorial, btnCredits;

void setup() {
  size(1200, 1000);
  background(255);
  pixelDensity(1);
  textAlign(CENTER, CENTER);
  textMode(CENTER);
  rectMode(CENTER);
  imageMode(CENTER);

  //set up font
  PixelFont = createFont("PixelFont.ttf", 32);
  textFont(PixelFont);

  //set up player
  player = new Player(600, 500);

  //setup timers
  pTime = new Timer(0); //will get set when player chooses character (in mouse clicked)
  enemyTime = new Timer(3000);
  waveTime = new Timer(60000);

  //image setup
  fat = loadImage("fatrat.png");
  demon = loadImage("demonrat.png");
  chicken = loadImage("chickenrat.png");
  ball = loadImage("ballrat.png");
  flabbergasted = loadImage("flabberghastedrat.png");
  logarithmic = loadImage("logarithmicrat.png");
  moldy = loadImage("moldyrat.png");
  seasoned = loadImage("seasonedrat.png");
  blurry = loadImage("blurryrat.png");
  croissant = loadImage("croissantrat.png");
  angel = loadImage("angelrat.png");
  sleepy = loadImage("sleepyrat.png");
  angelhank = loadImage("angelhank.png");

  //images just for the title screen, i have no better solution T_T
  fat1 = loadImage("fatrat.png");
  demon1 = loadImage("demonrat.png");
  chicken1 = loadImage("chickenrat.png");
  ball1 = loadImage("ballrat.png");
  flabbergasted1 = loadImage("flabberghastedrat.png");
  logarithmic1 = loadImage("logarithmicrat.png");
  moldy1 = loadImage("moldyrat.png");
  seasoned1 = loadImage("seasonedrat.png");
  blurry1 = loadImage("blurryrat.png");
  croissant1 = loadImage("croissantrat.png");
  angel1 = loadImage("angelrat.png");
  sleepy1 = loadImage("sleepyrat.png");

  gamebar = loadImage("gamebar.png");
  levelup = loadImage("levelup.png");
  titleborder = loadImage("titleborder.png");
  gametitle = loadImage("gametitle.png");

  //sound setup
  SillyRat = new SoundFile(this, "SillyRat.wav");
  SillyRat.loop();
  LastChance = new SoundFile(this, "LastChance.wav");
  buttonclick = new SoundFile(this, "buttonclick.wav");
  playclick = new SoundFile(this, "playclick.wav");
  projectile = new SoundFile(this, "projectile.wav");
  enemyhit = new SoundFile(this, "enemyhit.wav");
  playerhit = new SoundFile(this, "playerhit.wav");
  levelUp = new SoundFile(this, "levelup.wav");
  pickupexp = new SoundFile(this, "pickupexp.wav");
  pickupfood = new SoundFile(this, "pickupfood.wav");

  //button setup, parameters in order are text, x position, y position, width, height, normal color, hovering color, text size
  btnStart = new Button ("Start", 600, 500, 400, 100, #fa55a1, #f882b8, 95);
  btnSettings = new Button("Extras", 600, 625, 200, 50, #fa55a1, #f882b8, 45);
  btnQuit = new Button("Quit", 600, 700, 150, 50, #fa55a1, #f882b8, 45);
  btnBack = new Button("Back", 110, 50, 150, 50, #fa55a1, #f882b8, 45);
  btnRestart = new Button("Restart", 600, 500, 400, 100, #fa55a1, #f882b8, 85);
  btnMenu = new Button("Main Menu", 600, 625, 210, 50, #fa55a1, #f882b8, 45);
  btnResume = new Button("Resume", 600, 700, 210, 50, #fa55a1, #f882b8, 45);
  btnPause = new Button("Pause", 1100, 170, 150, 50, #fa55a1, #f882b8, 45);
  btnDamageUpgrade = new Button("Select", 735, 330, 80, 30, #fa55a1, #f882b8, 25);
  btnHealthUpgrade = new Button("Select", 735, 430, 80, 30, #fa55a1, #f882b8, 25);
  btnFRUpgrade = new Button("Select", 730, 530, 80, 30, #fa55a1, #f882b8, 25);
  btnSpeedUpgrade = new Button("Select", 720, 630, 80, 30, #fa55a1, #f882b8, 25);
  btnYippee = new Button("Yippee!", 600, 755, 120, 40, #fa55a1, #f882b8, 35);
  btnSkip = new Button("Skip", 600, 730, 120, 50, #fa55a1, #f882b8, 40);
  btnSelectA = new Button("Select", 850, 700, 120, 50, #fa55a1, #f882b8, 40);
  btnSelectH = new Button("Select", 350, 700, 120, 50, #fa55a1, #f882b8, 40);
  btnTutorial = new Button ("Tutorial", 600, 450, 400, 100, #fa55a1, #f882b8, 95);
  btnCredits = new Button ("Credits", 600, 650, 400, 100, #fa55a1, #f882b8, 95);
}

void draw() {
  //screen manager
  switch (screen) {
  case "game":
    gameScreen();
    break;
  case "title":
    startScreen();
    break;
  case "charselect":
    characterSelect();
    break;
  case "settings":
    settingsScreen();
    break;
  case "pause":
    pauseScreen();
    break;
  case "lose":
    gameOver();
    break;
  case "win":
    win();
    break;
  case "level up":
    levelUp();
    break;
  case "evolution":
    evolution();
    break;
  case "tutorial":
    tutorialScreen();
    break;
  case "credits":
    creditsScreen();
    break;
  }
}

void startScreen() {
  background(255);
  image(titleborder, 600, 500);
  image(gametitle, 600, 130);

  fill(0);
  textSize(120);
  textSize(35);
  text("Humanity's last chance is... guinea pigs!?", 600, 230);
  image(flabbergasted1, 600, 350, 125, 125);
  image(fat1, 600, 900);
  image(moldy1, 500, 900);
  image(ball1, 400, 900);
  image(blurry1, 300, 900);
  image(demon1, 200, 900);
  image(angel1, 100, 900);
  image(sleepy1, 700, 900);
  image(logarithmic1, 800, 900);
  image(seasoned1, 900, 900);
  image(chicken1, 1000, 900);
  image(croissant1, 1100, 900);

  //rendering buttons
  btnStart.display();
  btnSettings.display();
  btnQuit.display();
}

void characterSelect() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(100);
  text("Select Your Character!", 600, 130);
  textSize(60);
  text("Fat Rat", 350, 320);
  text("Moldy Rat", 850, 320);
  textSize(40);
  text("Damage, Health", 350, 775);
  text("Fire Rate, Move Speed", 850, 775);
  image(fat, 350, 500);
  fat.resize(170, 170);
  image(moldy, 850, 500);
  moldy.resize(170, 170);

  //rendering buttons
  btnBack.display();
  btnSelectA.display();
  btnSelectH.display();
}

void gameScreen() {
  //where everything in the game is running
  //only runs if the game isn't over or paused
  if (isGameOver == false && isPaused == false) {
    background(255);
    strokeWeight(1);
    stroke(0);

    //rendering player
    player.display();



    if (player.health <= 0) {
      isGameOver = true;
      screen = "lose";
    }

    if (wave == 16) {
      isPaused = true;
      screen = "win";
    }

    //random enemy spawning, each enemy is weighted differently based on waves
    if (enemyTime.isFinished()) {
      randEnemy = (int)random(1, 11);
      if (wave <= 3) {
        enemies.add(new Enemy(random(0, 1300), 0, "blue"));
      } else if (wave == 4) {
        if (randEnemy <= 5) {
          enemies.add(new Enemy(random(0, 1300), 0, "blue"));
        } else {
          enemies.add(new Enemy(random(0, 1300), 0, "red"));
        }
      } else if (wave >= 5 && wave <= 7) {
        enemies.add(new Enemy(random(0, 1300), 0, "red"));
      } else if (wave > 7 && wave <= 9) {
        if (randEnemy <= 2) {
          enemies.add(new Enemy(random(0, 1300), 0, "green"));
        } else {
          enemies.add(new Enemy(random(0, 1300), 0, "red"));
        }
      } else if (wave == 10) {
        enemies.add(new Enemy(random(0, 1300), 0, "green"));
      } else if (wave == 11) {
        if (randEnemy <= 4) {
          enemies.add(new Enemy(random(0, 1300), 0, "black"));
        } else {
          enemies.add(new Enemy(random(0, 1300), 0, "green"));
        }
      } else if (wave > 11 && wave <= 13) {
        enemies.add(new Enemy(random(0, 1300), 0, "black"));
      } else if (wave > 13 && wave <= 15) {
        enemies.add(new Enemy(random(0, 1300), 0, "pink"));
      }
      enemyTime.start();
    }

    //rendering enemies
    for (int j = 0; j < enemies.size(); j++) {
      Enemy enemy = enemies.get(j);
      if (enemy.intersect(player)) {
        if (playerhit.isPlaying()==false) {
          playerhit.play();
        }
      }
      enemy.display();
    }

    //spawning player projectiles when timer has ended
    if (pTime.isFinished()) {
      projectiles.add(new Projectile(player.x, player.y, mouseX, mouseY));
      pTime.start();
      if (projectile.isPlaying()==false) {
        projectile.play();
      }
    }

    //checking for enemy/projectile collision, projectile rendering, exp spawning
    for (int i = 0; i < projectiles.size(); i++) {
      Projectile pjct = projectiles.get(i);
      if (pjct.offScreen()) {
        projectiles.remove(pjct);
      }
      for (int j = 0; j < enemies.size(); j++) {
        //temp until better solution
        Enemy enemy = enemies.get(j);
        if (pjct.intersect(enemy)) {
          enemy.health -= playerDamage;
          totalDamage += playerDamage;

          if (enemy.health <= 0) {
            totalKills += 1;
            if (wave >= 6) {
              exps.add(new Exp(enemy.x, enemy.y, "tier2"));
            } else {
              exps.add(new Exp(enemy.x, enemy.y, "tier1"));
            }
            enemies.remove(enemy);

            randFood = int(random(1, 40)); //has a 1/40 chance to spawn food when enemy dies
            if (randFood == 1) {
              foods.add(new Food(enemy.x + 20, enemy.y + 20));
            }
          }
          if (isPiercing) {
            if (hasPierced == false) {
              hasPierced = true;
            } else {
              projectiles.remove(pjct);
              hasPierced = false;
            }
          } else if (isPiercingThrice) {
            pjctHitCount += 1;
            if (pjctHitCount == 3) {
              projectiles.remove(pjct);
              pjctHitCount = 0;
            }
          } else {
            projectiles.remove(pjct);
          }
          if (enemyhit.isPlaying()==false) {
            enemyhit.play();
          }
        }
      }
      pjct.display();
    }
  }


  //rendering food and check for intersection
  for (int f = 0; f < foods.size(); f++) {
    Food food = foods.get(f);
    food.display();
    if (food.intersect(player)) {
      foods.remove(food);
      player.health += foodHeal;
      if (pickupfood.isPlaying()==false) {
        pickupfood.play();
      }
    }
  }

  //rendering exp, player level up
  for (int k = 0; k < exps.size(); k++) {
    Exp exp = exps.get(k);
    exp.display();
    if (exp.intersect(player)) {
      exps.remove(exp);
      println("Exp:" + player.exp);
      println("Max Exp:" + player.maxExp);
      //player needs more exp to level up the higher their level is
      if (player.exp >= player.maxExp) {
        player.exp -= player.maxExp;
        level += 1;
        player.maxExp += 50;
        if (level == 15 || level == 25 || level == 35 || level == 45 || level == 55) {
          screen = "evolution";
        } else {
          screen = "level up";
        }
        if (levelUp.isPlaying()==false) {
          levelUp.play();
        }
      }
      if(pickupexp.isPlaying()==false) {
        pickupexp.play();
      }
    }
  }

  //wave timer
  if (waveTime.isFinished()) {
    wave += 1;
    if (wave <= 11) {
      enemyTime.totalTime -= 235;
    }
    waveTime.start();
  }



  //gamebar
  fill(#fccce9);
  rectMode(CENTER);
  fill(255);
  noStroke();
  rect(600, 62, 1200, 124);
  image(gamebar, 600, 62);

  fill(0);
  textSize(60);
  text("Wave: " + wave, 150, 60);
  text("Level: " + level, 600, 60);
  text("Kills: " + totalKills, 1050, 60);
  textSize(30);
  text("Current Evolution: " + currentEvo, 600, 95);
  
  //pause button
  btnPause.display();
}


void levelUp() {
  isPaused = true;
  image(levelup, 600, 500);
  fill(0);
  textSize(50);
  text("Level Up!", 600, 260);
  textSize(25);
  text("+2 Damage" + " " + "(" + playerDamage + " " + "-" + " " + (playerDamage + 2) + ")", 535, 330);
  text("+5 Health" + " " + "(" + player.maxHealth + " " + "-" + " " + (player.maxHealth + 5) + ")", 540, 430);
  text("-0.03 Fire Rate" + " " + "(" + (pTime.totalTime/1000) + " " + "-" + " " + ((pTime.totalTime - 30)/1000) + ")", 548, 530);
  text("+0.3 Speed" + " " + "(" + player.speed + " " + "-" + " " + (player.speed + 0.3) + ")", 530, 630);

  //rendering buttons
  btnDamageUpgrade.display();
  btnHealthUpgrade.display();
  btnFRUpgrade.display();
  btnSpeedUpgrade.display();
  btnSkip.display();
}

void evolution() {
  isPaused = true;
  image(levelup, 600, 500);
  fill(0);
  textSize(50);
  text("New Evolution!", 600, 260);
  textSize(40);
  if (player.character == "hank") {
    if (level == 15) {
      text("Flabbergasted Rat", 600, 350);
      image(flabbergasted, 600, 490);
      flabbergasted.resize(140, 140);
      textSize(30);
      text("+15 Damage", 600, 630);
      text("-0.25 Fire Rate", 600, 665);
      text("+20 Health", 600, 700);
      text("Projectiles Hit Twice!", 600, 600);
      currentEvo = "Flabbergasted Rat";
      isPiercing = true;
    } else if (level == 25) {
      text("Ball Rat", 600, 350);
      image(ball, 600, 490);
      ball.resize(140, 140);
      text("+20 Damage", 600, 625);
      text("-0.25 Fire Rate", 600, 665);
      text("+20 Health", 600, 700);
      currentEvo = "Ball Rat";
    } else if (level == 35) {
      text("Chicken Rat", 600, 350);
      image(chicken, 600, 490);
      chicken.resize(140, 140);
      text("+25 Damage", 600, 625);
      text("-0.25 Fire Rate", 600, 665);
      text("+20 Health", 600, 700);
      currentEvo = "Chicken Rat";
    } else if (level == 45) {
      text("Logarithmic Rat", 600, 350);
      image(logarithmic, 600, 490);
      logarithmic.resize(140, 140);
      text("+30 Damage", 600, 625);
      text("-0.25 Fire Rate", 600, 665);
      text("+25 Health", 600, 700);
      text("Projectiles Hit Thrice!", 600, 600);
      isPiercing = false;
      isPiercingThrice = true;
      currentEvo = "Logarithmic Rat";
    } else if (level == 55) {
      text("Demon Rat", 600, 350);
      image(demon, 600, 490);
      demon.resize(140, 140);
      text("+40 Damage", 600, 625);
      text("-0.25 Fire Rate", 600, 665);
      text("+30 Health", 600, 700);
      currentEvo = "Demon Rat";
    }
  } else if (player.character == "apricot") {
    if (level == 15) {
      text("Seasoned Rat", 600, 350);
      image(seasoned, 600, 490);
      seasoned.resize(140, 140);
      textSize(30);
      text("+10 Damage", 600, 625);
      text("-0.30 Fire Rate", 600, 665);
      text("+15 Health", 600, 700);
      currentEvo = "Seasoned Rat";
    } else if (level == 25) {
      text("Sleepy Rat", 600, 350);
      image(sleepy, 600, 490);
      sleepy.resize(140, 140);
      text("+10 Damage", 600, 625);
      text("-0.35 Fire Rate", 600, 665);
      text("+15 Health", 600, 700);
      text("Projectiles Hit Twice!", 600, 600);
      isPiercing = true;
      currentEvo = "Sleepy Rat";
    } else if (level == 35) {
      text("Blurry Rat", 600, 350);
      image(blurry, 600, 490);
      blurry.resize(140, 140);
      text("+10 Damage", 600, 625);
      text("-0.35 Fire Rate", 600, 665);
      text("+15 Health", 600, 700);
      currentEvo = "Blurry Rat";
    } else if (level == 45) {
      text("Croissant Rat", 600, 350);
      image(croissant, 600, 490);
      croissant.resize(140, 140);
      text("+10 Damage", 600, 625);
      text("-0.35 Fire Rate", 600, 665);
      text("+15 Health", 600, 700);
      currentEvo = "Croissant Rat";
    } else if (level == 55) {
      text("Angel Rat", 600, 350);
      angel.resize(140, 140);
      image(angel, 600, 490);
      text("+20 Damage", 600, 625);
      text("-0.45 Fire Rate", 600, 665);
      text("+20 Health", 600, 700);
      currentEvo = "Angel Rat";
    }
  }
  //rendering buttons
  btnYippee.display();
}

void settingsScreen() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(130);
  //temp
  text("Extras", 600, 130);

  //rendering buttons
  btnBack.display();
  btnTutorial.display();
  btnCredits.display();
}

void tutorialScreen() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(130);
  //temp
  text("Tutorial", 600, 130);
  textSize(40);
  text("Defeat enemies and collect EXP drops! Use your mouse to aim.", 600, 300);
  text("Once enough EXP is collected, you can upgrade one of your stats.", 600, 400);
  text("There will be different evolutions that are unlocked once your level is high\nenough, each character has unique ones!", 600, 525);
  text("Enemies will progressive get harder as the waves go\n on, allocate your stats wisely!", 600, 650);
  text("You will achieve victory once you have survived\n 15 waves (about 15 minutes).", 600, 800);

  //rendering buttons
  btnBack.display();
}

void creditsScreen() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(130);
  //temp
  text("Credits", 600, 130);
  textSize(70);
  text("Made by Angie Liu!", 600, 400);
  textSize(40);
  text("In loving memory of Apricot and Hank.\n 2021 - 2026. \n May you rest in peace and fly high.", 600, 600);
  angel.resize(200, 200);
  angelhank.resize(200, 200);
  image(angel, 450, 750);
  image(angelhank, 750, 750);

  //rendering buttons
  btnBack.display();
}

void pauseScreen() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(130);
  text("Paused", 600, 110);
  textSize(30);
  text("Don't keep them waiting too long.", 600, 160);
  textSize(45);
  text("Evolution: " + currentEvo, 600, 240);
  text("Damage: " + totalDamage, 600, 280);
  text("Kills: " + totalKills, 600, 320);
  text("Wave: " + wave, 600, 360);
  text("Level: " + level, 600, 400);

  //rendering buttons
  btnRestart.display();
  btnMenu.display();
  btnResume.display();
}

void gameOver() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(100);
  //temp
  text("You're DEAD.", 600, 110);
  textSize(30);
  text("The world mourns a great hero...", 600, 160);
  textSize(45);
  text("Evolution: " + currentEvo, 600, 240);
  text("Damage: " + totalDamage, 600, 280);
  text("Kills: " + totalKills, 600, 320);
  text("Wave: " + wave, 600, 360);
  text("Level: " + level, 600, 400);

  //rendering buttons
  btnRestart.display();
  btnMenu.display();
}

void win() {
  background(255);
  image(titleborder, 600, 500);

  fill(0);
  textSize(100);
  //temp
  text("You have made history!", 600, 110);
  textSize(30);
  text("As the world's first guinea pig to stop the end of human exsistance, you will be honored, Hero!", 600, 160);
  textSize(45);
  text("Evolution: " + currentEvo, 600, 240);
  text("Damage: " + totalDamage, 600, 280);
  text("Kills: " + totalKills, 600, 320);
  text("Wave: " + wave, 600, 360);
  text("Level: " + level, 600, 400);

  //rendering buttons
  btnRestart.display();
  btnMenu.display();
}

//used to reset the game
void reset () {
  isGameOver = false;
  isPaused = false;
  if (player.character == "hank") {
    player.health = 120;
    player.maxHealth = 120;
    playerDamage = 20;
    player.speed = 4;
    pTime.totalTime = 3200;
    currentEvo = "Fat Rat";
  } else if (player.character == "apricot") {
    player.health = 90;
    player.maxHealth = 90;
    playerDamage = 13;
    player.speed = 5.5;
    pTime.totalTime = 2300;
    currentEvo = "Moldy Rat";
  }
  player.x = 600;
  player.y = 500;
  player.exp = 0;
  player.maxExp = 100;
  level = 1;
  wave = 1;
  totalKills = 0;
  totalDamage = 0;
  isPiercing = false;
  isPiercingThrice = false;
  pjctHitCount = 0;
  hasPierced = false;
  projectiles.clear();
  enemies.clear();
  exps.clear();
  pTime.start();
  enemyTime.totalTime = 3000;
  enemyTime.start();
  waveTime.start();
}

void mousePressed() {
  switch (screen) {
  case "title":
    if (btnStart.clicked()) {
      screen = "charselect";
      //only called reset if game has been played already
      if (gameAlreadyPlayed) {
        reset();
      }
      if (playclick.isPlaying()==false) {
        playclick.play();
      }
      break;
    } else if (btnSettings.clicked()) {
      screen = "settings";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnQuit.clicked()) {
      exit();
    }
  case "settings":
    if (btnBack.clicked()) {
      screen = "title";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnTutorial.clicked()) {
      screen = "tutorial";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnCredits.clicked()) {
      screen = "credits";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "tutorial":
    if (btnBack.clicked()) {
      screen = "settings";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "credits":
    if (btnBack.clicked()) {
      screen = "settings";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "charselect":
    if (btnSelectA.clicked()) {
      screen = "game";
      player.character = "apricot";
      reset();
      gameAlreadyPlayed = true;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      SillyRat.stop();
      LastChance.loop();
      break;
    } else if (btnSelectH.clicked()) {
      screen = "game";
      player.character = "hank";
      reset();
      gameAlreadyPlayed = true;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      SillyRat.stop();
      LastChance.loop();
      break;
    } else if (btnBack.clicked()) {
      screen = "title";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "lose":
    if (btnRestart.clicked()) {
      screen = "game";
      reset();
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnMenu.clicked()) {
      screen = "title";
      isGameOver = false;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      LastChance.stop();
      SillyRat.loop();
      break;
    }
  case "win":
    if (btnRestart.clicked()) {
      screen = "game";
      reset();
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnMenu.clicked()) {
      screen = "title";
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      LastChance.stop();
      SillyRat.loop();
      break;
    }
  case "pause":
    if (btnRestart.clicked()) {
      screen = "game";
      reset();
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnMenu.clicked()) {
      screen = "title";
      isGameOver = false;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      LastChance.stop();
      SillyRat.loop();
      break;
    } else if (btnResume.clicked()) {
      screen = "game";
      isPaused = false;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "level up":
    if (btnDamageUpgrade.clicked()) {
      screen = "game";
      isPaused = false;
      playerDamage += 2;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnHealthUpgrade.clicked()) {
      screen = "game";
      isPaused = false;
      if (player.health == player.maxHealth) {
        player.health += 5;
      }
      player.maxHealth += 5;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnFRUpgrade.clicked()) {
      screen = "game";
      isPaused = false;
      pTime.totalTime -= 30;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnSpeedUpgrade.clicked()) {
      screen = "game";
      isPaused = false;
      player.speed += 0.3;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    } else if (btnSkip.clicked()) {
      screen = "game";
      isPaused = false;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "evolution":
    if (btnYippee.clicked()) {
      screen = "game";
      isPaused = false;

      if (player.character == "hank") {
        if (level == 15) {
          player.maxHealth += 20;
          pTime.totalTime -= 250;
          playerDamage += 15;
        } else if (level == 25) {
          player.maxHealth += 20;
          pTime.totalTime -= 250;
          playerDamage += 20;
        } else if (level == 35) {
          player.maxHealth += 20;
          pTime.totalTime -= 250;
          playerDamage += 25;
        } else if (level == 45) {
          player.maxHealth += 25;
          pTime.totalTime -= 250;
          playerDamage += 30;
        } else if (level == 55) {
          player.maxHealth += 30;
          pTime.totalTime -= 250;
          playerDamage += 40;
        }
      } else if (player.character == "apricot") {
        if (level == 15) {
          player.maxHealth += 15;
          pTime.totalTime -= 300;
          playerDamage += 10;
        } else if (level == 25) {
          player.maxHealth += 15;
          pTime.totalTime -= 350;
          playerDamage += 10;
        } else if (level == 35) {
          player.maxHealth += 15;
          pTime.totalTime -= 350;
          playerDamage += 10;
        } else if (level == 45) {
          player.maxHealth += 15;
          pTime.totalTime -= 350;
          playerDamage += 10;
        } else if (level == 55) {
          player.maxHealth += 20;
          pTime.totalTime -= 450;
          playerDamage += 20;
        }
      }
      //testing
      println(player.maxHealth);
      println(pTime.totalTime);
      println(playerDamage);
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  case "game":
    if(btnPause.clicked()) {
      screen = "pause";
      isPaused = true;
      if (buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
      break;
    }
  }
}

void keyPressed() {
  //player movement
  if (key == 'a' || keyCode == LEFT) {
    player.isMovingLeft = true;
  }
  if (key == 'd' || keyCode == RIGHT) {
    player.isMovingRight = true;
  }
  if (key == 'w' || keyCode == UP) {
    player.isMovingUp = true;
  }
  if (key == 's' || keyCode == DOWN) {
    player.isMovingDown = true;
  }
  if (screen == "game") {
    if (keyCode == 9) {
      isPaused = true;
      screen = "pause";
      if(buttonclick.isPlaying()==false) {
        buttonclick.play();
      }
    }
  }
}

void keyReleased() {
  //stops movement if the key is released
  if (key == 'a' || keyCode == LEFT) {
    player.isMovingLeft = false;
  }
  if (key == 'd' || keyCode == RIGHT) {
    player.isMovingRight = false;
  }
  if (key == 'w' || keyCode == UP) {
    player.isMovingUp = false;
  }
  if (key == 's' || keyCode == DOWN) {
    player.isMovingDown = false;
  }
}
