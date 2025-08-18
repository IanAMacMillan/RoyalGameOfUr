function Radio()
{
   this.radioControllerRef_mc = this._parent;
   trace(">> " + this.radioControllerRef_mc);
   this.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(!this.radioControllerRef_mc.radios_arr)
      {
         this.radioControllerRef_mc.radios_arr = [];
      }
      this.onPress = function()
      {
         this.setSelected(true);
      };
   };
}
Radio.prototype = new MovieClip();
Object.registerClass("Radio",Radio);
Radio.prototype.setSelected = function(bool, fromPress)
{
   trace("set sel: " + this + ": " + bool);
   if(bool)
   {
      this.radioGraphics_mc.gotoAndStop("selected");
      this.enabled = false;
      if(!this.radioControllerRef_mc.radios_arr)
      {
         this.radioControllerRef_mc.radios_arr = [];
      }
      this.radioControllerRef_mc.radios_arr[this.grouping].setSelected(false);
      this.radioControllerRef_mc.radios_arr[this.grouping] = this;
      this.radioControllerRef_mc.radioGroupSelected(this.grouping);
   }
   else
   {
      this.radioGraphics_mc.gotoAndStop("notSelected");
      this.enabled = true;
   }
};
