trace("HERE");
if(demoLineRef_mc)
{
   demoLineRef_mc.removeMovieClip();
   delete demoLineRef_mc;
}
demoLineRef_mc = ur_mc.demoRoute(0);
