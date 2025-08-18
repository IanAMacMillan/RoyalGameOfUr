function Counter()
{
   this.init();
}
Object.registerClass("Counter",Counter);
Counter.prototype = new MovieClip();
Counter.prototype.init = function()
{
   this.hitArea = this.hit_mc;
   this.hit_mc._visible = false;
   this.graphic_mc.colr_mc.gotoAndStop(this.colrFrame);
   this.highlight_mc._visible = false;
   this.disableMe();
   this.onRollOver = function()
   {
      trace("Rooloo this: " + this.computerPlaying);
      if(this.computerPlaying)
      {
         return undefined;
      }
      trace(" is in: " + this.isEnabled);
      if(!this.isEnabled)
      {
         if(this.message.length > 1)
         {
            this.tooltipRef_mc.triggerTooltip(this.message,15,this);
         }
      }
      else
      {
         this.lineRef_mc = this.controllerRef_mc.showRouteForClip(this);
      }
   };
   this.onRollOut = function()
   {
      if(!this.isEnabled)
      {
         this.tooltipRef_mc.hideTooltip(this);
      }
      else if(this.lineRef_mc != undefined)
      {
         this.controllerRef_mc.hideLine(this.lineRef_mc);
         delete this.lineRef_mc;
      }
   };
   this.onDragOut = function()
   {
      if(!this.isEnabled)
      {
         this.tooltipRef_mc.hideTooltip(this);
      }
   };
   this.onPress = function(override)
   {
      if(this.computerPlaying && !override)
      {
         return undefined;
      }
      if(this.isEnabled)
      {
         this.controllerRef_mc.counterClicked(this);
         if(this.lineRef_mc != undefined)
         {
            this.controllerRef_mc.hideLine(this.lineRef_mc);
            delete this.lineRef_mc;
         }
      }
   };
};
Counter.prototype.setState = function(allowedToMove, message)
{
   this.message = message;
   if(this.controllerRef_mc.teams_arr[this.controllerRef_mc.currentTeam].player == "computer")
   {
      this.computerPlaying = true;
   }
   else
   {
      this.computerPlaying = false;
   }
   if(allowedToMove)
   {
      this.isEnabled = true;
      this.useHandCursor = true;
   }
   else
   {
      this.isEnabled = false;
      this.useHandCursor = false;
   }
   if(this.computerPlaying)
   {
      this.useHandCursor = false;
   }
};
Counter.prototype.swappaDepths = function(num)
{
   this.tf_txt.text = num;
   this.swapDepths(num);
};
Counter.prototype.enableMe = function()
{
   this.isEnabled = true;
   this.useHandCursor = true;
};
Counter.prototype.disableMe = function()
{
   this.isEnabled = false;
   this.useHandCursor = false;
};
Counter.prototype.raiseUp = function()
{
   this.shadow_mc._x = 2;
   this.shadow_mc._y = 2;
   this.graphic_mc._x = -1;
   this.graphic_mc._y = -1;
   this.graphic_mc._xscale = this.graphic_mc._yscale = 85;
};
Counter.prototype.putDown = function()
{
   this.shadow_mc._x = 1;
   this.shadow_mc._y = 1;
   this.graphic_mc._x = 0;
   this.graphic_mc._y = 0;
   this.graphic_mc._xscale = this.graphic_mc._yscale = 80;
};
Counter.prototype.moveToCell = function(targetPlaceOnRoute, delay)
{
   this.goingHome = false;
   this.shifting = false;
   this.targetPlaceOnRoute = targetPlaceOnRoute;
   this.delay = delay;
   this.waitThenMoveToCell();
};
Counter.prototype.goHome = function()
{
   this._parent.swapDepths(100);
   this.goingHome = true;
   this.shifting = false;
   this.targetPlaceOnRoute = 0;
   this.delay = delay;
   this.waitThenMoveToCell();
};
Counter.prototype.shiftHomePos = function(delay)
{
   this.goingHome = true;
   this.shifting = true;
   this.placeOnRoute = 1;
   this.targetPlaceOnRoute = 0;
   this.delay = delay;
   this.waitThenMoveToCell();
};
Counter.prototype.shiftFinishedPos = function(delay)
{
   this.goingHome = false;
   this.shifting = true;
   this.placeOnRoute = this.teamObj.route_arr.length - 2;
   this.targetPlaceOnRoute = this.teamObj.route_arr.length - 1;
   this.delay = delay;
   this.waitThenMoveToCell();
};
Counter.prototype.currentHopFinished = function()
{
   if(!this.shifting)
   {
      this.controllerRef_mc.addPieceToCell(this,this.placeOnRoute);
   }
   if(this.placeOnRoute == this.targetPlaceOnRoute)
   {
      this.putDown();
      if(!this.shifting)
      {
         if(!this.goingHome)
         {
            this.controllerRef_mc.mcMoveToCellFinished(this);
         }
         else
         {
            this.controllerRef_mc.mcSentHomeFinished(this);
         }
      }
      delete this.onEnterFrame;
   }
   else
   {
      this.waitThenMoveToCell();
   }
};
Counter.prototype.waitThenMoveToCell = function()
{
   this.count = 0;
   this.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count > this.delay)
      {
         this.moveToNextCell();
      }
   };
   this.onEnterFrame();
};
Counter.prototype.moveToNextCell = function()
{
   if(!this.goingHome)
   {
      this.swapDepths(++this._parent.highestDepth);
   }
   if(!this.shifting)
   {
      this.raiseUp();
   }
   if(!this.shifting)
   {
      this.controllerRef_mc.removePieceFromCell(this,this.placeOnRoute);
   }
   if(this.goingHome)
   {
      this.placeOnRoute--;
   }
   else
   {
      this.placeOnRoute = this.placeOnRoute + 1;
   }
   if(!this.shifting)
   {
      var tSquareNum = this.teamObj.route_arr[this.placeOnRoute];
      var tSquareObj = this.controllerRef_mc.cellObjects_arr[tSquareNum];
      this.occupantNum = tSquareObj.occupants_arr.length + 1;
      var homeConfig = tSquareObj.occupants_arr.length + 1;
   }
   if(this.placeOnRoute == this.targetPlaceOnRoute)
   {
      var offsetNumber = this.occupantNum;
   }
   else
   {
      var offsetNumber = 1 + random(6);
   }
   var xAndYPos = this.controllerRef_mc.getXAndY(this.placeOnRoute,this.teamNum,offsetNumber,homeConfig);
   this.tX = xAndYPos.x;
   this.tY = xAndYPos.y;
   if(this.shifting)
   {
      this.spd = 4;
      this.range = 1;
   }
   else if(this.goingHome)
   {
      this.spd = 1.2;
      this.range = 2;
   }
   else
   {
      this.spd = 2;
      this.range = 2;
   }
   this.onEnterFrame = function()
   {
      var xDif = this.tX - this._x;
      var yDif = this.tY - this._y;
      this._x += xDif / this.spd;
      this._y += yDif / this.spd;
      if(Math.abs(xDif) < this.range && Math.abs(yDif) < this.range)
      {
         this._x = this.tX;
         this._y = this.tY;
         delete this.onEnterFrame;
         if(this.goingHome)
         {
            this.delay = 1;
         }
         else
         {
            this.delay = 4;
         }
         this.putDown();
         this.currentHopFinished();
      }
   };
   this.onEnterFrame();
};
