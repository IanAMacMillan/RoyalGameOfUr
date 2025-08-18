function Bubble()
{
   this.init();
}
Bubble.prototype = new MovieClip();
Object.registerClass("Bubble",Bubble);
Bubble.prototype.init = function()
{
   this.panel_mc.tf_txt._visible = false;
   this.panel_mc.continue_btn._visible = false;
   this.panel_mc.tf_txt.autoSize = "left";
   this.continueYOffset = this.panel_mc.continue_btn._y - (this.panel_mc.tf_txt._y + this.panel_mc.tf_txt.textHeight);
   this.originalBottomPos = this.panel_mc.bottom_mc._y + this.panel_mc.bottom_mc._height;
   this.bufferBelowContinue = this.originalBottomPos - (this.panel_mc.continue_btn._y + this.panel_mc.continue_btn._height);
   this.setText(this.texta);
   this.panel_mc.continue_btn.onPress = function()
   {
      trace("ob: " + this._parent._parent.cbObj + ", func: " + this._parent._parent.cbFunc);
      this._parent._parent.cbObj[this._parent._parent.cbFunc](this._parent._parent.cbArg);
      trace(">> > > " + this._parent._parent.cbObj[this._parent.cbFunc]);
      trace("CALL REMOVE BUTTON");
      this._parent._parent._parent.removeBubble(this._parent._parent);
   };
   this.blank_btn.onPress = function()
   {
   };
   this.blank_btn.useHandCursor = false;
};
Bubble.prototype.fadeIn = function()
{
   this.onEnterFrame = function()
   {
      trace(this + " > " + this._alpha);
      this._alpha += 12;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
         this.panel_mc.tf_txt._visible = true;
         this.panel_mc.continue_btn._visible = true;
         this.fadedIn();
      }
   };
};
Bubble.prototype.fadedIn = function()
{
   this.count = 0;
   this.onEnterFrame = function()
   {
      this.count = this.count + 1;
      if(this.count >= 100)
      {
         delete this.onEnterFrame;
         this.continue_btn.onPress();
      }
   };
};
Bubble.prototype.setText = function(str)
{
   this.panel_mc.tf_txt.text = str;
   this.updateHeight();
};
Bubble.prototype.updateHeight = function()
{
   this.panel_mc.continue_btn._y = this.panel_mc.tf_txt._y + this.panel_mc.tf_txt.textHeight + this.continueYOffset;
   var panelHeight = Math.round(this.panel_mc.continue_btn._y + this.panel_mc.continue_btn._height + this.bufferBelowContinue);
   var midHeight = panelHeight - Math.round(this.panel_mc.bottom_mc._height + this.panel_mc.top_mc._height);
   this.panel_mc.middle_mc._height = midHeight;
   this.panel_mc.bottom_mc._y = Math.round(this.panel_mc.middle_mc._y + this.panel_mc.middle_mc._height) - 2;
   trace("YL " + this.panel_mc.bottom_mc._y);
   trace("midHeight: " + midHeight);
   this.panel_mc._y = -1 * Math.round(this.panel_mc._height / 2);
};
