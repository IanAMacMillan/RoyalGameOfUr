function PersonComputer()
{
   this.init();
}
PersonComputer.prototype = new MovieClip();
Object.registerClass("PersonComputer",PersonComputer);
PersonComputer.prototype.init = function()
{
};
PersonComputer.prototype.getSelected = function()
{
   this.selected = this.radios_arr.playerType.value;
   return this.selected;
};
PersonComputer.prototype.select = function(str)
{
   trace("Select: " + str);
   if(str == "person")
   {
      var selectMc = this.person_mc;
      var deSelectMc = this.computer_mc;
   }
   else
   {
      var selectMc = this.computer_mc;
      var deSelectMc = this.person_mc;
   }
   selectMc.setSelected(true);
   deSelectMc.setSelected(false);
   this.selected = str;
};
