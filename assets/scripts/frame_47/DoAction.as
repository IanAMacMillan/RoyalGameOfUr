function startGame()
{
   player1 = player1_mc.getSelected();
   player2 = player2_mc.getSelected();
   trace("Player1: " + player1);
   trace("Player2: " + player2);
   gotoAndPlay(59);
}
_quality = "BEST";
if(player1 == undefined)
{
   player1_mc.select("person");
   player2_mc.select("computer");
}
else
{
   player1_mc.select(player1);
   player2_mc.select(player2);
}
stop();
