_quality = "BEST";
this.onEnterFrame = function()
{
   var bytesL = this.getBytesLoaded();
   var bytesT = this.getBytesTotal();
   var dec = bytesL / bytesT;
   if(isNaN(dec))
   {
      dec = 0;
   }
   loader_mc.bar_mc._xscale = 100 * dec;
   if(dec == 1)
   {
      delete this.onEnterFrame;
      this.allLoaded = true;
      if(this.loaderIsOn)
      {
         play();
      }
   }
};
