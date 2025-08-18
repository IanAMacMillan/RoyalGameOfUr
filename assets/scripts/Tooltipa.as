function Tooltipa()
{
   this.topY = 0;
   this.bottomY = 452;
   this.leftX = 0;
   this.rightX = 700;
   this.maxWidth = 230;
   this.mouseXOffset = -9;
   this.mouseYOffset = -27;
   this.textX = 4;
   this.textY = -12;
   this.widthAroundText = 14;
   this.setWidth(25);
   this.graphics_mc.depth = 0;
   this._alpha = 0;
   this.fadedOut = true;
   this.createEmptyMovieClip("moveControl_mc",1);
}
Object.registerClass("Tooltipa",Tooltipa);
Tooltipa.prototype = new MovieClip();
Tooltipa.prototype.triggerTooltip = function(str, delay, requestingMc)
{
   this.requestingMc = requestingMc;
   var useDelay;
   if(delay == undefined || delay == null)
   {
      useDelay = 10;
   }
   else
   {
      useDelay = delay;
   }
   this.waitingText = str;
   if(this.fadedOut)
   {
      this.waitThenFadeIn(useDelay);
   }
   else
   {
      this.fadeIn();
   }
};
Tooltipa.prototype.startMoving = function()
{
   this.x = this._parent._xmouse + this.mouseXOffset + 3;
   this.y = this._parent._ymouse + this.mouseYOffset - 1;
   this._x = Math.round(this.x);
   this._y = Math.round(this.y);
   this.moveControl_mc.onMouseMove = function()
   {
      var x = this._parent._parent._xmouse + this._parent.mouseXOffset;
      var y = this._parent._parent._ymouse + this._parent.mouseYOffset;
      this._parent.moveTo(x,y);
   };
   this.moveControl_mc.onMouseMove();
};
Tooltipa.prototype.moveTo = function(x, y)
{
   if(y < this.topY)
   {
      y = this.topY;
   }
   if(y > this.bottomY)
   {
      y = this.bottomY;
   }
   if(x < this.leftX)
   {
      x = this.leftX;
   }
   if(x > this.rightX)
   {
      x = this.rightX;
   }
   this.moveControl_mc.tx = x;
   this.moveControl_mc.ty = y;
   this.moveControl_mc.onEnterFrame = function()
   {
      var xDif = this.tx - this._parent.x;
      var yDif = this.ty - this._parent.y;
      this._parent.x += xDif / 2;
      this._parent.y += yDif / 2;
      if(Math.abs(xDif) < 1 && Math.abs(yDif))
      {
         this._parent.x = this.tx;
         this._parent.y = this.ty;
         delete this.onEnterFrame;
      }
      this._parent._x = Math.round(this._parent.x);
      this._parent._y = Math.round(this._parent.y);
   };
};
Tooltipa.prototype.stopMoving = function()
{
   delete this.moveControl_mc.onEnterFrame;
   delete this.moveControl_mc.onMouseMove;
};
Tooltipa.prototype.hideTooltip = function(requestingMc)
{
   if(this.requestingMc == requestingMc)
   {
      this.waitThenFadeOut();
   }
};
Tooltipa.prototype.waitThenFadeIn = function(delay)
{
   this.waitDelay = delay;
   this.count = 0;
   this.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count >= this.waitDelay)
      {
         delete this.onEnterFrame;
         this.startMoving();
         this.fadeIn();
      }
   };
};
Tooltipa.prototype.waitThenFadeOut = function()
{
   this.count = 0;
   this.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count >= 4)
      {
         delete this.onEnterFrame;
         this.fadeOut();
      }
   };
};
Tooltipa.prototype.fadeIn = function()
{
   this.fadedOut = false;
   this.setText(this.waitingText);
   this.onEnterFrame = function()
   {
      var alph = this._alpha;
      alph += 20;
      if(alph >= 100)
      {
         alph = 100;
         delete this.onEnterFrame;
      }
      this._alpha = alph;
   };
   this.onEnterFrame();
};
Tooltipa.prototype.fadeOut = function()
{
   this.onEnterFrame = function()
   {
      var alph = this._alpha;
      alph -= 20;
      if(alph <= 0)
      {
         alph = 0;
         this.fadeOutComplete();
      }
      this._alpha = alph;
   };
   this.onEnterFrame();
};
Tooltipa.prototype.fadeOutComplete = function()
{
   delete this.currentText;
   this.fadedOut = true;
   this.setWidth(25);
   this.currentTextRef_mc.removeMovieClip();
   this.stopMoving();
   delete this.onEnterFrame;
};
Tooltipa.prototype.setText = function(str)
{
   if(str == this.currentText)
   {
      return undefined;
   }
   this.currentText = str;
   this.fadeOutCurrentText();
   var dep = ++this.graphics_mc.depth;
   this.currentTextRef_mc = this.graphics_mc.attachMovie("TooltipText","text" + dep + "_mc",dep);
   this.currentTextRef_mc._x = this.textX;
   this.currentTextRef_mc._y = this.textY;
   this.currentTextRef_mc.tf_txt.autoSize = "left";
   this.currentTextRef_mc.tf_txt.text = str;
   if(this.currentTextRef_mc.tf_txt.textWidth > this.maxWidth)
   {
      this.currentTextRef_mc.tf_txt._width = this.maxWidth - 5;
      this.currentTextRef_mc.tf_txt.wordWrap = true;
      this.currentTextRef_mc.tf_txt.autoSize = "center";
   }
   else
   {
      this.currentTextRef_mc._y += 8;
   }
   this.currentTextRef_mc.text_mc._alpha = 0;
   this.currentTextRef_mc._visible = false;
   var textWidth = this.currentTextRef_mc.tf_txt.textWidth;
   var textWidth = this.currentTextRef_mc.tf_txt._width - 3;
   this.tWidth = textWidth + this.widthAroundText;
   var tForm = new TextFormat();
   tForm.align = "center";
   this.currentTextRef_mc.tf_txt.setTextFormat(tForm);
   if(this._alpha <= 0)
   {
      this.setWidth(this.tWidth);
   }
   this.adjustWidth();
};
Tooltipa.prototype.fadeOutCurrentText = function()
{
   if(this.currentTextRef_mc)
   {
      this.currentTextRef_mc._visible = false;
      this.currentTextRef_mc.onEnterFrame = function()
      {
         this._alpha -= 20;
         if(this._alpha <= 0)
         {
            this._alpha = 0;
            delete this.onEnterFrame;
            this.removeMovieClip();
         }
      };
      this.currentTextRef_mc.onEnterFrame();
   }
};
Tooltipa.prototype.fadeInCurrentText = function()
{
   this.currentTextRef_mc._visible = true;
   this.currentTextRef_mc.onEnterFrame = function()
   {
      this._alpha += 30;
      if(this._alpha >= 100)
      {
         this._alpha = 100;
         delete this.onEnterFrame;
      }
   };
};
Tooltipa.prototype.setWidth = function(wid)
{
   this.width = wid;
   var middleWidth = this.width - this.graphics_mc.left_mc._width - this.graphics_mc.right_mc._width;
   this.graphics_mc.middle_mc._width = middleWidth;
   this.graphics_mc.right_mc._x = this.graphics_mc.middle_mc._x + this.graphics_mc.middle_mc._width;
   this.shadow_mc.middle_mc._xscale = this.graphics_mc.middle_mc._xscale;
   this.shadow_mc.right_mc._x = this.graphics_mc.right_mc._x;
};
Tooltipa.prototype.adjustWidth = function()
{
   this.graphics_mc.onEnterFrame = function()
   {
      var dif = this._parent.tWidth - this._parent.width;
      var toAdd = dif / 2;
      if(Math.abs(toAdd) > 23)
      {
         toAdd = 23 * toAdd / Math.abs(toAdd);
      }
      var newWidth;
      if(Math.abs(dif) < 1)
      {
         newWidth = this._parent.tWidth;
         this._parent.fadeInCurrentText();
         delete this.onEnterFrame;
      }
      else
      {
         newWidth = this._parent.width + toAdd;
      }
      this._parent.setWidth(newWidth);
   };
};
