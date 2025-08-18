function DiceControl()
{
   this.init();
}
DiceControl.prototype = new MovieClip();
Object.registerClass("DiceControl",DiceControl);
DiceControl.prototype.init = function()
{
   if(this._parent.instructionsMode)
   {
      this.rollDice_btn._alpha = 0;
      this.rollDice();
      this.rollCount = 0;
      this.onEnterFrame = function()
      {
         this.rollCount = this.rollCount + 1;
         if(this.rollCount >= 60)
         {
            this.rollCount = 0;
            this.rollDice();
         }
      };
      return undefined;
   }
   this.fadeOutDice();
};
DiceControl.prototype.rollDice = function()
{
   var roll1 = random(2);
   var roll2 = random(2);
   var roll3 = random(2);
   var roll4 = random(2);
   this.die1_mc.tf_txt.text = roll1;
   this.die1_mc._visible = true;
   this.die1_mc._alpha = 100;
   this.die2_mc._alpha = 100;
   this.die3_mc._alpha = 100;
   this.die4_mc._alpha = 100;
   this.sendDiceTo(1,roll1);
   this.sendDiceTo(2,roll2);
   this.sendDiceTo(3,roll3);
   this.sendDiceTo(4,roll4);
   this.rolledNumbers_arr = [];
   this.rolledNumbers_arr.push({mc:this.die1_mc,num:roll1});
   this.rollDice_btn._visible = false;
   this.numLeft = 1;
   this.controllerRef_mc.diceRolled(roll1 + roll2 + roll3 + roll4);
};
DiceControl.prototype.sendDiceTo = function(diceNum, rollNum)
{
   var mc = this["die" + diceNum + "_mc"];
   mc.gotoAndStop(rollNum + 1);
   var rotVariation = 30;
   mc._rotation = - rotVariation + random(rotVariation * 2);
};
DiceControl.prototype.diceRollUsed = function(num)
{
   var i = 0;
   while(i < this.rolledNumbers_arr.length)
   {
      if(this.rolledNumbers_arr[i].num == num)
      {
         var foundAt = i;
         break;
      }
      i++;
   }
   this.rolledNumbers_arr[foundAt].mc._alpha = 30;
   this.rolledNumbers_arr.splice(foundAt,1);
   this.numLeft = this.rolledNumbers_arr.length;
   return this.rolledNumbers_arr.length;
};
DiceControl.prototype.fadeOutDice = function()
{
   this.die1_mc._alpha = 30;
   this.die2_mc._alpha = 30;
   this.die3_mc._alpha = 30;
   this.die4_mc._alpha = 30;
};
DiceControl.prototype.showRollAgain = function(disabled)
{
   if(disabled)
   {
      this.rollDice_btn._visible = false;
   }
   else
   {
      this.rollDice_btn._visible = true;
   }
};
