function BubbleControl()
{
   this.init();
}
BubbleControl.prototype = new MovieClip();
Object.registerClass("BubbleControl",BubbleControl);
BubbleControl.prototype.init = function()
{
   trace("Init bubble control");
   this.depth = 0;
   this.tint_mc._visible = false;
   this.tint_mc._alpha = 100;
};
BubbleControl.prototype.showMessage = function(x, y, str, cbObj, cbFunc, cbArg)
{
   this.tint_mc._visible = true;
   trace("SHOW BUBBLE: " + str);
   this.depth = this.depth + 1;
   if(this.currentBubble_mc)
   {
      trace("CALL REMOVE BUBB: FROM SHOWM");
      this.removeBubble(this.currentBubble_mc);
   }
   trace("X: " + x + ", Y: " + y);
   var initObj = {_x:x,_y:y,texta:str,cbObj:cbObj,cbFunc:cbFunc,cbArg:cbArg};
   this.currentBubble_mc = this.attachMovie("Bubble","bubble" + this.depth + "_mc",this.depth,initObj);
   trace("AH " + this.currentBubble_mc);
   this.currentBubble_mc.setText(str);
   this.currentBubble_mc._alpha = 0;
   this.currentBubble_mc.fadeIn();
};
BubbleControl.prototype.removeBubble = function(mc)
{
   trace("REmove bubble");
   mc.panel_mc.tf_txt._visible = false;
   mc.panel_mc.continue_btn._visible = false;
   mc.onEnterFrame = function()
   {
      this._alpha -= 10;
      if(this._alpha <= 0)
      {
         trace("SHOULD REMOVE");
         this._parent.tint_mc._visible = false;
         delete this.onEnterFrame;
         this.removeMovieClip();
         trace(this);
      }
   };
};
