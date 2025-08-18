function Ur()
{
   this._visible = false;
   this.skip_btn._visible = false;
   delete this.onEnterFrame;
   this._visible = true;
   this.init();
   if(this._parent.instructionsMode)
   {
      this._alpha = 100;
      this.diceControl_mc._visible = false;
      this.title_mc._visible = false;
      this.pot1_mc._visible = false;
      this.pot2_mc._visible = false;
      this.pot3_mc._visible = false;
      this.pot4_mc._visible = false;
      this.pieceHolder_mc._visible = false;
      this.message_mc._visible = false;
      this.turn_txt._visible = false;
   }
}
Object.registerClass("Ur",Ur);
Ur.prototype = new MovieClip();
Ur.prototype.init = function()
{
   trace("INIT: UR");
   this.rollProbabilities_arr = [];
   this.rollProbabilities_arr[0] = 0.0625;
   this.rollProbabilities_arr[1] = 0.25;
   this.rollProbabilities_arr[2] = 0.375;
   this.rollProbabilities_arr[3] = 0.25;
   this.rollProbabilities_arr[4] = 0.0625;
   this.safeCells_arr = [];
   this.safeCells_arr[4] = true;
   this.safeCells_arr[8] = true;
   this.safeCells_arr[20] = true;
   this.safeCells_arr[22] = true;
   this.safeCells_arr[14] = true;
   this.skip_btn._visible = false;
   this.diceControl_mc.controllerRef_mc = this;
   this.homeConfiguration = 6;
   this.getPositions();
   this.setUpTeams();
   this.setUpPieces();
   this.nextTeam();
   this.setUpMessageMc();
};
Ur.prototype.setUpMessageMc = function()
{
   this.message_mc.blink = function(blinkDuration, cbDelay, cbObj, cbFunc)
   {
      this.blinkDuration = blinkDuration;
      this.cbDelay = cbDelay;
      this.cbObj = cbObj;
      this.cbFunc = cbFunc;
      this.count = 0;
      this._visible = false;
      this.onEnterFrame = function()
      {
         this.count = this.count + 1;
         if(this.count % 3 == 0)
         {
            this._visible = !this._visible;
         }
         if(this.count > this.blinkDuration)
         {
            if(this.cbObj == null)
            {
               delete this.onEnterFrame;
            }
            this._visible = true;
         }
         if(this.count > this.cbDelay)
         {
            delete this.onEnterFrame;
            this.cbObj[this.cbFunc]();
         }
      };
      this.onEnterFrame();
   };
};
Ur.prototype.getPositions = function()
{
   this.cellObjects_arr = [];
   var i = 0;
   while(i < 24)
   {
      var obj = {};
      var mc = this.board_mc["cell" + i + "_mc"];
      mc._visible = false;
      obj.x = mc._x;
      obj.y = mc._y;
      obj.sqNum = i;
      obj.occupants_arr = [];
      this.cellObjects_arr[i] = obj;
      i++;
   }
   this.positionsInCell_arr = [];
   var mc;
   var i = 1;
   while(i < 7)
   {
      mc = this.positionsInCell_mc["counter" + i + "_mc"];
      var obj = {};
      obj.x = mc._x;
      obj.y = mc._y;
      this.positionsInCell_arr[i] = obj;
      i++;
   }
   this.positionsAtHome_arr = [];
   var i = 1;
   while(i < 7)
   {
      this.positionsAtHome_mc.gotoAndStop("home_" + i);
      this.positionsAtHome_arr[i] = [];
      var j = 1;
      while(j <= i)
      {
         var mc = this.positionsAtHome_mc["counter" + j + "_mc"];
         var obj = {};
         obj.x = mc._x;
         obj.y = mc._y;
         this.positionsAtHome_arr[i][j] = obj;
         j++;
      }
      i++;
   }
   this.positionsAtHome_mc._visible = false;
   this.positionsInCell_mc._visible = false;
};
Ur.prototype.setUpTeams = function()
{
   this.currentTeam = 1;
   this.teams_arr = [];
   var teamObj = {};
   teamObj.teamName = "White";
   teamObj.id = "a";
   teamObj.num = 0;
   teamObj.colrFrame = 1;
   teamObj.player = this._parent.player1;
   teamObj.route_arr = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15];
   this.teams_arr.push(teamObj);
   var teamObj = {};
   teamObj.id = "b";
   teamObj.num = 1;
   teamObj.teamName = "Black";
   teamObj.colrFrame = 2;
   teamObj.player = this._parent.player2;
   teamObj.route_arr = [16,17,18,19,20,5,6,7,8,9,10,11,12,21,22,23];
   this.teams_arr.push(teamObj);
};
Ur.prototype.setUpPieces = function()
{
   trace("Set up p");
   for(var i in this.teams_arr)
   {
      var nextTeamObj = this.teams_arr[i];
      var dep = ++this.pieceHolder_mc.depth;
      var newHolder_mc = this.pieceHolder_mc.createEmptyMovieClip("holder" + dep + "_mc",dep);
      newHolder_mc.highestDepth = 20;
      nextTeamObj.pieceMcs_arr = [];
      var j = 0;
      while(j < 6)
      {
         var obj = {};
         obj.colrFrame = nextTeamObj.colrFrame;
         var mc = newHolder_mc.attachMovie("counter","counter" + j + "_mc",j + 1,obj);
         nextTeamObj.pieceMcs_arr.push(mc);
         var placeOnRoute;
         if(i == 0)
         {
            placeOnRoute = 0;
         }
         else
         {
            placeOnRoute = 0;
         }
         mc.teamObj = nextTeamObj;
         mc.teamNum = nextTeamObj.num;
         mc.controllerRef_mc = this;
         mc.tooltipRef_mc = this._parent.tooltip_mc;
         mc.placeOnRoute = placeOnRoute;
         this.addPieceToCell(mc,placeOnRoute);
         var xAndY = this.getXAndY(placeOnRoute,nextTeamObj.num,j + 1);
         mc._x = xAndY.x;
         mc._y = xAndY.y;
         j++;
      }
   }
};
Ur.prototype.diceRolled = function(num)
{
   this.latestDiceRoll = num;
   if(this.latestDiceRoll != 0)
   {
      var numPossibleMoves = this.checkPossibleMoves(this.latestDiceRoll);
   }
   else
   {
      this.changeAllState(this.currentTeam,false,"You can\'t move, you rolled a zero!");
   }
   trace("NumPossMoves: " + numPossibleMoves);
   var noMove;
   if(this.currentTeamObject.player == "computer")
   {
      var noMoveCbObj = this;
      var noMoveCbFunc = "nextTeam";
   }
   else
   {
      var noMoveCbObj = this;
      var noMoveCbFunc = "nextTeam";
   }
   var displayName;
   var possessive;
   if(this.currentTeamObject.player == "computer")
   {
      displayName = this.currentTeamObject.teamName;
      possessive = "their";
   }
   else
   {
      displayName = "You";
      possessive = "your";
   }
   if(numPossibleMoves == 0)
   {
      noMove = true;
      this.message_mc.message_txt.text = displayName + " can\'t move any of " + possessive + " pieces!";
      this.message_mc.blink(35,55,noMoveCbObj,noMoveCbFunc);
   }
   else if(this.latestDiceRoll == 0)
   {
      noMove = true;
      this.message_mc.message_txt.text = displayName + " rolled a zero!";
      this.message_mc.blink(35,55,noMoveCbObj,noMoveCbFunc);
   }
   else
   {
      if(this.currentTeamObject.player == "computer")
      {
         this.message_mc.message_txt.text = displayName + " is choosing a piece to move...";
      }
      else
      {
         this.message_mc.message_txt.text = "Pick a piece to move!";
      }
      if(this.executingCompMove)
      {
         this.calculateComputerMove();
      }
   }
   if(noMove && this.currentTeamObject.player != "computer")
   {
      trace("NO MOVE");
      this.skip_btn._visible = true;
      this.skip_btn.onPress = function()
      {
         trace("Skip call next team");
         this._visible = false;
         this._parent.nextTeam();
      };
   }
};
Ur.prototype.checkPossibleMoves = function(num)
{
   var cTeamObj = this.teams_arr[this.currentTeam];
   var moveablePieces = 0;
   for(var i in cTeamObj.pieceMcs_arr)
   {
      var mc = cTeamObj.pieceMcs_arr[i];
      var startSquare = mc.placeOnRoute;
      var endSquare = startSquare + num;
      var endCellId = cTeamObj.route_arr[endSquare];
      var endCellObj = this.cellObjects_arr[endCellId];
      var moveAllowed;
      var message;
      if(endSquare == cTeamObj.route_arr.length - 1)
      {
         moveAllowed = true;
         message = "home sq";
      }
      else if(endCellObj.occupants_arr.length > 0)
      {
         var occupant = endCellObj.occupants_arr[0];
         if(occupant.teamNum == mc.teamNum)
         {
            moveAllowed = false;
            message = "You can\'t move this piece - it would land on another one of your pieces.";
         }
         else if(this.safeCells_arr[endCellId])
         {
            moveAllowed = false;
            message = "You can\'t move this piece - it would land on an opponent\'s piece on a safe square.";
         }
         else
         {
            moveAllowed = true;
            message = "occupied by opponent";
         }
      }
      else if(startSquare == cTeamObj.route_arr.length - 1)
      {
         moveAllowed = false;
         message = "This piece is already at home!";
      }
      else if(endSquare > cTeamObj.route_arr.length - 1)
      {
         moveAllowed = false;
         message = "You need an exact throw to leave the board!";
      }
      else
      {
         moveAllowed = true;
         message = "empty square";
      }
      mc.message = message;
      mc.setState(moveAllowed,message);
      if(moveAllowed)
      {
         moveablePieces++;
      }
   }
   return moveablePieces;
};
Ur.prototype.moveInProgress = function()
{
   for(var j in this.teams_arr)
   {
      var cTeamObj = this.teams_arr[j];
      var moveAllowed = false;
      var message = "";
      for(var i in cTeamObj.pieceMcs_arr)
      {
         var mc = cTeamObj.pieceMcs_arr[i];
         mc.message = message;
         mc.setState(moveAllowed,message);
      }
   }
};
Ur.prototype.changeAllState = function(teamNum, moveAllowed, message)
{
   var cTeamObj = this.teams_arr[teamNum];
   for(var i in cTeamObj.pieceMcs_arr)
   {
      var mc = cTeamObj.pieceMcs_arr[i];
      mc.message = message;
      mc.setState(moveAllowed,message);
   }
};
Ur.prototype.counterClicked = function(mc)
{
   mc._parent.swapDepths(100);
   this.message_mc.message_txt.text = "";
   this.diceControl_mc.fadeOutDice();
   this.moveInProgress();
   mc.moveToCell(mc.placeOnRoute + this.latestDiceRoll);
};
Ur.prototype.mcMoveToCellFinished = function(mc)
{
   var sendingPieceHome = this.checkCellForOpposition(mc.currentSqObj,mc.teamNum);
   if(!sendingPieceHome)
   {
      if(this.safeCells_arr[mc.currentSqObj.sqNum])
      {
         this.nextTeam(true);
      }
      else
      {
         this.nextTeam();
      }
   }
};
Ur.prototype.mcSentHomeFinished = function(mc)
{
   this.nextTeam();
};
Ur.prototype.checkCellForOpposition = function(sqObj, teamNum)
{
   var numMcsFound = 0;
   for(var i in sqObj.occupants_arr)
   {
      var mc = sqObj.occupants_arr[i];
      if(mc.teamNum != teamNum)
      {
         var foundMc = mc;
         numMcsFound++;
      }
   }
   if(foundMc)
   {
      var homeCellNum = this.teams_arr[foundMc.teamNum].route_arr[0];
      var homeCellObj = this.cellObjects_arr[homeCellNum];
      if(!this.homeRearrangeCalled)
      {
         var anticipatedPiecesAtHome = homeCellObj.occupants_arr.length + numMcsFound;
         this.rearrangeHomePieces(foundMc.teamNum,anticipatedPiecesAtHome);
      }
      foundMc.occupantNum = homeCellObj.occupants_arr.length + 1;
      foundMc.swappaDepths(this.baseDepth + foundMc.occupantNum);
      this.removePieceFromCell(foundMc,sqObj);
      foundMc.goHome();
      return true;
   }
};
Ur.prototype.startAgain = function()
{
   trace("Start again this");
   this._parent.play();
};
Ur.prototype.nextTeam = function(dontChangeTeams)
{
   trace("NEXT TEAM!");
   delete this.message_mc.cbObj;
   delete this.message_mc.cbFunc;
   this.skip_btn._visible = false;
   var lastPlace = this.currentTeamObject.route_arr.length - 1;
   var lastCellId = this.currentTeamObject.route_arr[lastPlace];
   if(this.cellObjects_arr[lastCellId].occupants_arr.length == 6)
   {
      var str = this.currentTeamObject.teamName + " has won!";
      this.bubbleControl_mc.showMessage(320,200,str,this,"startAgain",null);
      return undefined;
   }
   if(!dontChangeTeams)
   {
      this.currentTeam = this.currentTeam + 1;
      if(this.currentTeam > 1)
      {
         this.currentTeam = 0;
      }
   }
   var myTeamNum = this.currentTeam;
   var otherTeamNum = this.currentTeam != 1 ? 1 : 0;
   this.currentTeamObject = this.teams_arr[this.currentTeam];
   this.changeAllState(otherTeamNum,false,"This is not one of your pieces!");
   this.turn_txt.text = this.currentTeamObject.teamName + "\'s turn";
   var displayName;
   var possessive;
   if(this.currentTeamObject.player == "computer")
   {
      displayName = this.currentTeamObject.teamName;
      possessive = "their";
   }
   else
   {
      displayName = "You";
      possessive = "your";
   }
   if(dontChangeTeams)
   {
      if(this.currentTeamObject.player == "computer")
      {
         this.message_mc.message_txt.text = displayName + " landed on a safe square, he gets to roll again";
         this.message_mc.blink(15,40,this,"executeComputerMove");
      }
      else
      {
         this.message_mc.message_txt.text = "You landed on a safe square, roll again!";
         this.message_mc.blink(35,55,null,null);
      }
   }
   else
   {
      this.message_mc.message_txt.text = "Roll the dice!";
   }
   this.changeAllState(this.currentTeam,false,"Roll the dice first!");
   if(this.currentTeamObject.player == "computer")
   {
      this.diceControl_mc.showRollAgain(true);
   }
   else
   {
      this.diceControl_mc.showRollAgain();
   }
   if(this.currentTeamObject.player == "computer")
   {
      if(!dontChangeTeams)
      {
         this.executeComputerMove();
      }
   }
   else
   {
      this.executingCompMove = false;
   }
};
Ur.prototype.executeComputerMove = function()
{
   trace("Exec comp move");
   this.executingCompMove = true;
   this.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.diceControl_mc.rollDice();
   };
};
Ur.prototype.calculateComputerMove = function()
{
   trace("Calc comp move");
   var currentPositionsObj = this.calcCurrentPositions();
   trace("");
   trace("");
   var potentialMoves_arr = this.calcPotentialPositions(this.currentTeam,currentPositionsObj,this.latestDiceRoll);
   trace("Start Positions >>>> ");
   trace("My Positions: " + currentPositionsObj.mine_arr);
   trace("Their Positions: " + currentPositionsObj.their_arr);
   var cTeamObj = this.teams_arr[this.currentTeam];
   for(var i in potentialMoves_arr)
   {
      trace("");
      trace("");
      trace("=============================");
      var outComeObj = potentialMoves_arr[i];
      trace("Moving from: " + outComeObj.startPlaceOnRoute + " to " + outComeObj.endPlaceOnRoute);
      trace("   My pos would be: " + outcomeObj.mine_arr);
      trace("Their pos would be: " + outcomeObj.their_arr);
      var startCellId = cTeamObj.route_arr[outComeObj.startPlaceOnRoute];
      var endCellId = cTeamObj.route_arr[outComeObj.endPlaceOnRoute];
      if(this.safeCells_arr[startCellId])
      {
         outComeObj.movingFromSafeSquare = true;
      }
      if(this.safeCells_arr[endCellId])
      {
         outComeObj.movingToSafeSquare = true;
      }
      outComeObj.myDangerQuotient = this.calculateDanger(outcomeObj.mine_arr,outcomeObj.their_arr);
      outComeObj.theirDangerQuotient = this.calculateDanger(outcomeObj.their_arr,outcomeObj.mine_arr);
      outcomeObj.enemiesCaptured = 0;
      if(outcomeObj.their_arr[0] > currentPositionsObj.their_arr[0])
      {
         outcomeObj.enemiesCaptured = 1;
      }
      trace("");
      trace("-----OUTCOME START-------");
      for(var j in outComeObj)
      {
         trace(j + " : " + outComeObj[j]);
      }
      trace("------OUTCOME END--------");
      trace("=============================");
      trace("");
   }
   potentialMoves_arr.sort(this.sortMoves);
   var toUse = 0;
   var toUseObj = potentialMoves_arr[toUse];
   var cellNum = this.teams_arr[this.currentTeam].route_arr[toUseObj.startPlaceOnRoute];
   var cellObj = this.cellObjects_arr[cellNum];
   this.computerChosenMc = cellObj.occupants_arr[0];
   this.waitThenMoveComputerPiece();
};
Ur.prototype.sortMoves = function(a, b)
{
   if(a.enemiesCaptured > b.enemiesCaptured)
   {
      return -1;
   }
   if(a.enemiesCaptured < b.enemiesCaptured)
   {
      return 1;
   }
   if(a.movingToSafeSquare && !b.movingToSafeSquare)
   {
      return -1;
   }
   if(b.movingToSafeSquare && !a.movingToSafeSquare)
   {
      return 1;
   }
   if(a.myDangerQuotient < b.myDangerQuotient)
   {
      return -1;
   }
   if(a.myDangerQuotient > b.myDangerQuotient)
   {
      return 1;
   }
   if(a.theirDangerQuotient > b.theirDangerQuotient)
   {
      return -1;
   }
   if(a.theirDangerQuotient < b.theirDangerQuotient)
   {
      return 1;
   }
   if(a.startPlaceOnRoute == 0 && b.startPlaceOnRoute != 0)
   {
      return -1;
   }
   if(b.startPlaceOnRoute == 0 && a.startPlaceOnRoute != 0)
   {
      return 1;
   }
   if(a.movingFromSafeSquare && !b.movingFromSafeSquare && a.startPlaceOnRoute != 8)
   {
      return -1;
   }
   if(b.movingFromSafeSquare && !a.movingFromSafeSquare && b.startPlaceOnRoute != 8)
   {
      return 1;
   }
   if(a.endPlaceOnRoute == 15 && b.endPlaceOnRoute != 15)
   {
      return -1;
   }
   if(b.endPlaceOnRoute == 15 && a.endPlaceOnRoute != 15)
   {
      return 1;
   }
   return 0;
};
Ur.prototype.calculateDanger = function(mine_arr, their_arr)
{
   var dangerQuotient = 0;
   var potentialRoll = 1;
   while(potentialRoll <= 4)
   {
      for(var i in mine_arr)
      {
         var myPlace = Number(i);
         if(myPlace >= 5 && myPlace <= 12 && myPlace != 8)
         {
            var launchSquare = Number(i) - potentialRoll;
            if(their_arr[launchSquare] != undefined)
            {
               dangerQuotient += this.rollProbabilities_arr[potentialRoll] * (1 + (4 - potentialRoll) / 10);
               break;
            }
         }
      }
      potentialRoll++;
   }
   return dangerQuotient;
};
Ur.prototype.waitThenMoveComputerPiece = function()
{
   this.delay = 30;
   this.count = 0;
   this.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count >= this.delay)
      {
         delete this.onEnterFrame;
         this.computerChosenMc.onPress(true);
      }
   };
};
Ur.prototype.calcCurrentPositions = function()
{
   trace("Calc current positions");
   var obj = {};
   var myTeamNum = this.currentTeam;
   var otherTeamNum = this.currentTeam != 1 ? 1 : 0;
   var myTeamObj = this.teams_arr[myTeamNum];
   var otherTeamObj = this.teams_arr[otherTeamNum];
   obj.mine_arr = [];
   obj.mine_arr.length = myTeamObj.route_arr.length;
   var i = 0;
   while(i < myTeamObj.route_arr.length)
   {
      var cellId = myTeamObj.route_arr[i];
      var cellObj = this.cellObjects_arr[cellId];
      if(cellObj.occupants_arr.length > 0)
      {
         if(cellObj.occupants_arr[0].teamNum == myTeamNum)
         {
            obj.mine_arr[i] = cellObj.occupants_arr.length;
         }
      }
      i++;
   }
   obj.their_arr = [];
   obj.their_arr.length = myTeamObj.route_arr.length;
   var i = 0;
   while(i < otherTeamObj.route_arr.length)
   {
      var cellId = otherTeamObj.route_arr[i];
      var cellObj = this.cellObjects_arr[cellId];
      if(cellObj.occupants_arr.length > 0)
      {
         if(cellObj.occupants_arr[0].teamNum == otherTeamNum)
         {
            obj.their_arr[i] = cellObj.occupants_arr.length;
         }
      }
      i++;
   }
   return obj;
};
Ur.prototype.calcPotentialPositions = function(cTeam, currentPositionsObj, diceRoll)
{
   trace("Calc potential positions, dice: " + diceRoll);
   var myTeamObj = this.teams_arr[cTeam];
   var myStart_arr = currentPositionsObj.mine_arr;
   var theirStart_arr = currentPositionsObj.their_arr;
   var potentialMoves_arr = [];
   for(var i in myStart_arr)
   {
      if(myStart_arr[i] != undefined)
      {
         var potentialStartPlaceOnRoute = Number(i);
         var potentialEndPlaceOnRoute = Number(i) + diceRoll;
         var myResulting_arr = [];
         for(var j in myStart_arr)
         {
            myResulting_arr[j] = myStart_arr[j];
         }
         var theirResulting_arr = [];
         for(var j in theirStart_arr)
         {
            theirResulting_arr[j] = theirStart_arr[j];
         }
         var canMove;
         if(myStart_arr[potentialEndPlaceOnRoute] != undefined && potentialEndPlaceOnRoute != myTeamObj.route_arr.length - 1)
         {
            trace("Would land on own piece");
            canMove = false;
         }
         else if(potentialEndPlaceOnRoute >= myTeamObj.route_arr.length)
         {
            trace("Would go off end");
            canMove = false;
         }
         else if(potentialEndPlaceOnRoute >= 5 && potentialEndPlaceOnRoute <= 12 && theirStart_arr[potentialEndPlaceOnRoute] != undefined)
         {
            var endCellId = myTeamObj.route_arr[potentialEndPlaceOnRoute];
            if(!this.safeCells_arr[endCellId])
            {
               canMove = true;
               myResulting_arr[potentialStartPlaceOnRoute]--;
               if(myResulting_arr[potentialStartPlaceOnRoute] == 0)
               {
                  delete myResulting_arr[potentialStartPlaceOnRoute];
               }
               myResulting_arr[potentialEndPlaceOnRoute]++;
               theirResulting_arr[0] = theirResulting_arr[0] + 1;
               theirResulting_arr[potentialEndPlaceOnRoute]--;
               if(theirResulting_arr[potentialEndPlaceOnRoute] == 0)
               {
                  delete theirResulting_arr[potentialEndPlaceOnRoute];
               }
               trace("Takes their piece");
            }
            else
            {
               trace("Cannot take their piece it\'s on a safe square");
               canMove = false;
            }
         }
         else
         {
            canMove = true;
            myResulting_arr[potentialStartPlaceOnRoute]--;
            if(myResulting_arr[potentialStartPlaceOnRoute] == 0)
            {
               delete myResulting_arr[potentialStartPlaceOnRoute];
            }
            myResulting_arr[potentialEndPlaceOnRoute]++;
            trace("target empty");
         }
         if(canMove)
         {
            trace("Can move");
            var outcomeObj = {};
            outComeObj.startPlaceOnRoute = potentialStartPlaceOnRoute;
            outComeObj.endPlaceOnRoute = potentialEndPlaceOnRoute;
            outcomeObj.mine_arr = myResulting_arr;
            outcomeObj.their_arr = theirResulting_arr;
            potentialMoves_arr.push(outcomeObj);
         }
      }
   }
   return potentialMoves_arr;
};
Ur.prototype.addPieceToCell = function(mc, placeOnRoute)
{
   var sqId = mc.teamObj.route_arr[placeOnRoute];
   var sqObj = this.cellObjects_arr[sqId];
   var occ_arr = sqObj.occupants_arr;
   mc.placeOnRoute = placeOnRoute;
   mc.currentSqObj = sqObj;
   sqObj.occupants_arr.push(mc);
   if(placeOnRoute == mc.teamObj.route_arr.length - 1)
   {
      this.rearrangeFinishedPieces(mc.teamNum,occ_arr.length,mc);
   }
};
Ur.prototype.removePieceFromCell = function(mc, placeOnRoute)
{
   var sqId = mc.teamObj.route_arr[placeOnRoute];
   var sqObj = this.cellObjects_arr[sqId];
   delete mc.currentSqObj;
   var occ_arr = sqObj.occupants_arr;
   var foundAt;
   for(var i in occ_arr)
   {
      if(occ_arr[i] == mc)
      {
         foundAt = Number(i);
         break;
      }
   }
   occ_arr.splice(foundAt,1);
   if(placeOnRoute == 0)
   {
      this.rearrangeHomePieces(mc.teamNum,occ_arr.length);
   }
};
Ur.prototype.rearrangeHomePieces = function(teamNum, configuration)
{
   this.homeConfiguration = configuration;
   this.baseDepth += 20;
   this.homeRearrangeCalled = true;
   var homeCellNum = this.teams_arr[teamNum].route_arr[0];
   var homeCellObj = this.cellObjects_arr[homeCellNum];
   var i = 0;
   while(i < homeCellObj.occupants_arr.length)
   {
      var mc = homeCellObj.occupants_arr[i];
      mc.occupantNum = i + 1;
      mc.swappaDepths(this.baseDepth + mc.occupantNum);
      mc.shiftHomePos(i * 2);
      i++;
   }
};
Ur.prototype.rearrangeFinishedPieces = function(teamNum, configuration, movingMc)
{
   this.homeConfiguration = configuration;
   this.baseDepth += 20;
   this.homeRearrangeCalled = true;
   var finishedCellNum = this.teams_arr[teamNum].route_arr[this.teams_arr[teamNum].route_arr.length - 1];
   var finishedCellObj = this.cellObjects_arr[finishedCellNum];
   var i = 0;
   while(i < finishedCellObj.occupants_arr.length)
   {
      var mc = finishedCellObj.occupants_arr[i];
      if(mc != movingMc)
      {
         mc.occupantNum = i + 1;
         mc.swappaDepths(this.baseDepth + mc.occupantNum);
         mc.shiftFinishedPos(i * 2);
      }
      i++;
   }
};
Ur.prototype.getXAndY = function(placeOnRoute, teamNum, offsetNum, homeConfig)
{
   if(homeConfig == undefined)
   {
      homeConfig = this.homeConfiguration;
   }
   if(placeOnRoute == 0)
   {
      var offsetsObj = this.positionsAtHome_arr[homeConfig][offsetNum];
   }
   else if(placeOnRoute == this.teams_arr[teamNum].route_arr.length - 1)
   {
      var offsetsObj = this.positionsAtHome_arr[homeConfig][offsetNum];
   }
   else
   {
      var offsetsObj = this.positionsInCell_arr[offsetNum];
   }
   var cellNum = this.teams_arr[teamNum].route_arr[placeOnRoute];
   var cellPosition = this.cellObjects_arr[cellNum];
   var x = cellPosition.x + offsetsObj.x;
   var y = cellPosition.y + offsetsObj.y;
   return {x:x,y:y};
};
Ur.prototype.showRouteForClip = function(mc)
{
   var teamObj = this.teams_arr[mc.teamNum];
   var startIndex = mc.placeOnRoute;
   var endIndex = startIndex + this.latestDiceRoll;
   var pass_arr = [];
   var posObj;
   var cellNum;
   var i = startIndex;
   while(i < endIndex + 1)
   {
      cellNum = teamObj.route_arr[i];
      posObj = this.cellObjects_arr[cellNum];
      var newObj = {};
      newObj.x = posObj.x;
      newObj.y = posObj.y;
      pass_arr.push(newObj);
      i++;
   }
   pass_arr[0].x = mc._x;
   pass_arr[0].y = mc._y;
   var lineRef_mc = this.showRoute(pass_arr,15724527);
   return lineRef_mc;
};
Ur.prototype.demoRoute = function(teamNum)
{
   var teamObj = this.teams_arr[teamNum];
   var startIndex = 1;
   var endIndex = 14;
   var pass_arr = [];
   var posObj;
   var cellNum;
   var i = startIndex;
   while(i < endIndex + 1)
   {
      cellNum = teamObj.route_arr[i];
      posObj = this.cellObjects_arr[cellNum];
      var newObj = {};
      newObj.x = posObj.x;
      newObj.y = posObj.y;
      pass_arr.push(newObj);
      i++;
   }
   var lineRef_mc = this.showRoute(pass_arr,15724527);
   return lineRef_mc;
};
Ur.prototype.showRoute = function(route_arr, colour, offsets, doingRouteDemo)
{
   trace("SHOW ROUTE : " + route_arr);
   var dep = ++this.linesHolder_mc.depth;
   var newLineRef_mc = this.linesHolder_mc.createEmptyMovieClip("line" + dep + "_mc",dep);
   var actualLineRef_mc = newLineRef_mc.createEmptyMovieClip("actualLine_mc",1);
   var bottomLineRef_mc = actualLineRef_mc.createEmptyMovieClip("bottomLine_mc",10000);
   var topLineRef_mc = actualLineRef_mc.createEmptyMovieClip("topLine_mc",10001);
   actualLineRef_mc.doingRouteDemo = doingRouteDemo;
   actualLineRef_mc.controllerRef_mc = this;
   var positions = route_arr[0];
   bottomLineRef_mc.moveTo(positions.x,positions.y);
   topLineRef_mc.moveTo(positions.x,positions.y);
   bottomLineRef_mc.lineStyle(8,0,100);
   topLineRef_mc.lineStyle(4,colour,100);
   actualLineRef_mc.placeOnRoute = 0;
   actualLineRef_mc.route_arr = route_arr;
   actualLineRef_mc.aboveDep = 10002;
   actualLineRef_mc.belowDep = 1;
   actualLineRef_mc.colour = colour;
   actualLineRef_mc.count = 0;
   actualLineRef_mc.controllerRef_mc = this;
   actualLineRef_mc.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count < 3)
      {
         return undefined;
      }
      this.count = 0;
      this.placeOnRoute = this.placeOnRoute + 1;
      if(this.placeOnRoute == this.route_arr.length)
      {
         delete this.onEnterFrame;
         return undefined;
      }
      var positions = this.route_arr[this.placeOnRoute];
      this.bottomLine_mc.lineTo(positions.x,positions.y);
      this.topLine_mc.lineTo(positions.x,positions.y);
      if(this.placeOnRoute != 0)
      {
         this.aboveDep = this.aboveDep + 1;
         this.belowDep = this.belowDep + 1;
         var prevPositions = this.route_arr[this.placeOnRoute - 1];
         var yDif = positions.y - prevPositions.y;
         var xDif = positions.x - prevPositions.x;
         var rad = Math.atan2(yDif,xDif);
         var ang = rad * 180 / 3.141592653589793 + 90;
         var xp = prevPositions.x + xDif / 2;
         var yp = prevPositions.y + yDif / 2;
         var arrowRef_mc = this.attachMovie("arrow","arrow" + this.aboveDep + "_mc",this.aboveDep,{_x:xp,_y:yp});
         arrowRef_mc._alpha = 100;
         var col = new Color(arrowRef_mc);
         col.setRGB(this.colour);
         var arrow2Ref_mc = this.attachMovie("arrow2","arrow" + this.belowDep + "_mc",this.belowDep,{_x:xp,_y:yp});
         arrow2Ref_mc._alpha = 100;
         var col = new Color(arrow2Ref_mc);
         col.setRGB(3355443);
         arrowRef_mc._rotation = ang;
         arrow2Ref_mc._rotation = ang;
      }
      if(this.placeOnRoute == this.route_arr.length - 1)
      {
         this.aboveDep = this.aboveDep + 1;
         this.belowDep = this.belowDep + 1;
         var endPieceRef_mc = this.attachMovie("EndPiece","endPiece" + this.aboveDep + "_mc",this.aboveDep,{_x:positions.x,_y:positions.y});
         endPieceRef_mc._alpha = 100;
         var col = new Color(endPieceRef_mc);
         col.setRGB(this.colour);
         var endPiece2Ref_mc = this.attachMovie("EndPiece2","endPiece" + this.belowDep + "_mc",this.belowDep,{_x:positions.x,_y:positions.y});
         endPiece2Ref_mc._alpha = 100;
         var col = new Color(endPiece2Ref_mc);
         col.setRGB(this.colour);
         col.setRGB(0);
      }
   };
   newLineRef_mc._alpha = 0;
   newLineRef_mc.onEnterFrame = function()
   {
      this._alpha += 30;
      if(this._alpha >= 100)
      {
         this._alpha = 100;
         delete this.onEnterFrame;
      }
   };
   return newLineRef_mc;
};
Ur.prototype.hideLine = function(mc)
{
   mc.onEnterFrame = function()
   {
      this._alpha -= 30;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
