if(this.getBytesLoaded() == this.getBytesTotal())
{
   gotoAndStop(10);
   delete this.onEnterFrame;
}
