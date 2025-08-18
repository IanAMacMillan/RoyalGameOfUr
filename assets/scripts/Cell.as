function Cell()
{
   this.init();
}
Cell.prototype = new MovieClip();
Object.registerClass("Cell",Cell);
Cell.prototype.init = function()
{
   this._visible = false;
   this.hitArea = this.hit_mc;
   this.hit_mc._visible = false;
   this.tf_txt.text = this.id;
   this.stop();
};
Cell.prototype.makeClickable = function()
{
   trace("Make clickable: " + this);
   this.onRelease = function()
   {
      this.controllerRef_mc.destinationCellSelected(this.id);
   };
};
Cell.prototype.makeNotClickable = function()
{
   delete this.onRelease;
};
