package com.ache.replay;

import android.app.Activity;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.media.*;
import android.os.*;
import android.text.TextUtils;
import android.util.LruCache;
import android.view.*;
import android.widget.*;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.concurrent.*;
import static android.view.Gravity.*;
import static android.view.View.*;
import static android.view.ViewGroup.LayoutParams.*;

public class PlayerActivity extends Activity {
    public static final String EXTRA_PATH="path";
    static final int F=MATCH_PARENT,W=WRAP_CONTENT,PINK=0xffff80aa;
    static final float[] RATES={.25f,.5f,.75f,1,1.25f,1.5f,2,3,4};
    final Handler ui=new Handler(Looper.getMainLooper());
    final ArrayList<File> files=new ArrayList<>();
    final ExecutorService scans=Executors.newSingleThreadExecutor();
    final ExecutorService frames=Executors.newSingleThreadExecutor();
    final LruCache<File,Info> cache=new LruCache<>(18);
    final HashSet<File> pending=new HashSet<>();
    FrameLayout root,overlay,controls,modal;
    LinearLayout top,bottom,keys,preview;
    TextView title,counter,clock,speed,hint,previewTime;
    ImageView thumb;
    SeekBar seek;
    Icon play,prev,next;
    VideoView video;
    MediaPlayer player;
    GestureDetector gestures;
    int index,duration,position,restoreAt,epoch,revision,desired,dragStart;
    boolean running=true,foreground,drag,locked,holding,armed,wasRunning,menuOpen,drawer,previewBusy;
    volatile boolean dead;
    float rate=1,downX,downY;
    int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    boolean wide(){return root.getWidth()>root.getHeight();}
    String fmt(int ms){int s=Math.max(0,ms)/1000;return String.format(Locale.US,"%02d:%02d",s/60,s%60);}
    String rateText(float v){return (v==(int)v?Integer.toString((int)v):Float.toString(v))+"×";}
    GradientDrawable bg(int color,int radius){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(dp(radius));return d;}
    LinearLayout row(boolean vertical){LinearLayout l=new LinearLayout(this);l.setOrientation(vertical?1:0);l.setGravity(CENTER_VERTICAL);return l;}
    TextView text(String s,int size){TextView t=new TextView(this);t.setText(s);t.setTextColor(Color.WHITE);t.setTextSize(size);t.setGravity(CENTER);t.setSingleLine();t.setEllipsize(TextUtils.TruncateAt.END);return t;}
    TextView action(LinearLayout parent,String label,Runnable r){TextView t=text(label,14);t.setOnClickListener(v->r.run());parent.addView(t,dp(50),dp(46));return t;}
    void flex(LinearLayout l,View v){l.addView(v,new LinearLayout.LayoutParams(0,W,1));}
    void add(FrameLayout l,View v,int w,int h,int g){l.addView(v,new FrameLayout.LayoutParams(w,h,g));}
    Icon icon(LinearLayout l,String name,Runnable r){Icon v=new Icon(name);v.setOnClickListener(b->r.run());l.addView(v,dp(46),dp(46));return v;}
    final class Icon extends View {
        final String name;final Paint p=new Paint(3);final Path path=new Path();
        Icon(String s){super(PlayerActivity.this);name=s;setContentDescription(s);p.setStrokeCap(Paint.Cap.ROUND);p.setStrokeJoin(Paint.Join.ROUND);}
        protected void onDraw(Canvas c){
            float unit=Math.min(getWidth(),getHeight())/46f;c.translate(getWidth()/2f,getHeight()/2f);c.scale(unit,unit);
            p.setStyle(Paint.Style.FILL);p.setColor(name.equals("播放")?0x55ffffff:0x39000000);c.drawCircle(0,0,name.equals("播放")?22:18,p);
            p.setColor(Color.WHITE);p.setStrokeWidth(2);p.setStyle(Paint.Style.STROKE);path.reset();
            if(name.equals("返回")){path.moveTo(4,-8);path.lineTo(-4,0);path.lineTo(4,8);c.drawPath(path,p);}
            else if(name.equals("旋转")){for(int i=0;i<4;i++){c.drawLine(-10,-9,-4,-9,p);c.drawLine(-10,-9,-10,-3,p);c.rotate(90);}}
            else if(name.contains("10")){
                c.save();if(name.startsWith("后"))c.scale(-1,1);
                c.drawArc(-10,-9,10,11,0,302,false,p);c.drawLine(5,-8,5,-12,p);c.drawLine(5,-8,1,-8,p);c.restore();
                p.setStyle(Paint.Style.FILL);p.setTextSize(10);p.setTextAlign(Paint.Align.CENTER);c.drawText("10",0,5,p);
            }else if(name.equals("播放")&&running){p.setStrokeWidth(4);c.drawLine(-4,-8,-4,8,p);c.drawLine(4,-8,4,8,p);}
            else {if(name.startsWith("上"))c.scale(-1,1);if(!name.equals("播放")){c.drawLine(8,-7,8,7,p);c.translate(-2,0);}p.setStyle(Paint.Style.FILL);path.moveTo(-5,-8);path.lineTo(8,0);path.lineTo(-5,8);path.close();c.drawPath(path,p);}
        }
    }
    @Override protected void onCreate(Bundle b){
        super.onCreate(b);String path=b==null?getIntent().getStringExtra(EXTRA_PATH):b.getString(EXTRA_PATH);
        if(path==null||!new File(path).isFile()){Toast.makeText(this,"片段文件不存在，可能已导出到相册。",0).show();finish();return;}
        if(b!=null){position=b.getInt("ms");running=b.getBoolean("run");rate=b.getFloat("rate",1);locked=b.getBoolean("lock");}
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        root=new FrameLayout(this);root.setBackgroundColor(Color.BLACK);setContentView(root);
        overlay=new FrameLayout(this);add(root,overlay,F,F,CENTER);controls=new FrameLayout(this);add(overlay,controls,F,F,CENTER);
        top=row(false);top.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,new int[]{0xb0000000,0}));top.setPadding(dp(6),0,dp(16),dp(12));add(controls,top,F,W,TOP);
        icon(top,"返回",this::onBackPressed);title=text("",15);title.setGravity(START|CENTER_VERTICAL);flex(top,title);counter=text("",12);top.addView(counter);
        bottom=row(true);bottom.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,new int[]{0xd0000000,0}));bottom.setPadding(dp(12),0,dp(12),dp(5));add(controls,bottom,F,W,BOTTOM);
        seek=new SeekBar(this);seek.setProgressTintList(android.content.res.ColorStateList.valueOf(PINK));seek.setThumbTintList(android.content.res.ColorStateList.valueOf(Color.WHITE));seek.setEnabled(false);bottom.addView(seek,F,dp(40));
        LinearLayout bar=row(false);bottom.addView(bar,F,dp(46));clock=text("",12);bar.addView(clock);flex(bar,new View(this));speed=action(bar,"倍速",this::rates);action(bar,"片段",this::clips);icon(bar,"旋转",this::rotate);
        keys=row(false);keys.setGravity(CENTER);add(controls,keys,W,W,CENTER);prev=icon(keys,"上一段",()->switchClip(index-1));icon(keys,"后退10秒",()->skip(-10000));play=icon(keys,"播放",this::toggle);icon(keys,"前进10秒",()->skip(10000));next=icon(keys,"下一段",()->switchClip(index+1));
        preview=row(true);preview.setBackground(bg(0xda10121a,8));preview.setPadding(dp(2),dp(2),dp(2),0);thumb=new ImageView(this);preview.addView(thumb,dp(118),dp(66));previewTime=text("",12);preview.addView(previewTime,F,dp(20));add(overlay,preview,W,W,BOTTOM|LEFT);preview.setVisibility(GONE);
        hint=text("",13);hint.setBackground(bg(0x8810101b,20));hint.setPadding(dp(16),dp(8),dp(16),dp(8));add(overlay,hint,W,W,TOP|CENTER_HORIZONTAL);hint.setVisibility(GONE);
        modal=new FrameLayout(this);modal.setOnClickListener(v->dismiss());add(overlay,modal,F,F,CENTER);modal.setVisibility(GONE);
        root.addOnLayoutChangeListener((v,l,t,r,h,ol,ot,or,oh)->{if(r-l!=or-ol||h-t!=oh-ot)layoutControls();});
        setupGestures();File initial=new File(path);files.add(initial);load();
        scans.execute(()->{File[] list=initial.getParentFile().listFiles(f->f.isFile()&&f.getName().toLowerCase(Locale.ROOT).endsWith(".mp4"));if(list==null)return;
            Map<File,Long> dates=new HashMap<>();for(File f:list)dates.put(f,f.lastModified());Arrays.sort(list,(x,y)->Long.compare(dates.get(y),dates.get(x)));
            ui.post(()->{if(dead)return;files.clear();files.addAll(Arrays.asList(list));if(!files.contains(initial))files.add(0,initial);index=files.indexOf(initial);labels();if(drawer)clips();});});
    }
    void immersive(){getWindow().getDecorView().setSystemUiVisibility(5894);}
    public void onWindowFocusChanged(boolean f){super.onWindowFocusChanged(f);if(f)immersive();}
    void layoutControls(){
        if(menuOpen)dismiss();boolean w=wide();FrameLayout.LayoutParams k=(FrameLayout.LayoutParams)keys.getLayoutParams();k.gravity=w?CENTER:BOTTOM|CENTER_HORIZONTAL;k.bottomMargin=w?0:dp(98);keys.setLayoutParams(k);
        int size=Math.min(dp(w?56:50),root.getWidth()/6);for(int i=0;i<5;i++){View v=keys.getChildAt(i);v.getLayoutParams().width=v.getLayoutParams().height=i==2?size+dp(6):size;}
        FrameLayout.LayoutParams h=(FrameLayout.LayoutParams)hint.getLayoutParams();h.topMargin=dp(w?48:74);hint.setLayoutParams(h);
    }
    void rotate(){setRequestedOrientation(wide()?ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT:ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);}
    @Override public void onBackPressed(){if(menuOpen)dismiss();else if(root!=null&&wide()&&getRequestedOrientation()==ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE)rotate();else finish();}
    String game(File f){String g=GameTag.parseGame(f);return g==null||g.isEmpty()||g.equals("未分类")?f.getName().replaceFirst("(?i)\\.mp4$",""):g;}
    String date(File f){return new SimpleDateFormat("MM-dd HH:mm",Locale.CHINA).format(new Date(f.lastModified()));}
    void labels(){File f=files.get(index);title.setText(game(f)+" · "+date(f));counter.setText((index+1)+" / "+files.size());prev.setEnabled(index>0);next.setEnabled(index+1<files.size());prev.setAlpha(prev.isEnabled()?1:.32f);next.setAlpha(next.isEnabled()?1:.32f);}
    void switchClip(int n){if(n<0||n>=files.size())return;dismiss();if(n==index)return;index=n;position=0;running=true;load();}
    void release(){epoch++;revision++;player=null;if(video!=null){video.setOnPreparedListener(null);video.setOnErrorListener(null);video.setOnCompletionListener(null);video.stopPlayback();root.removeView(video);video=null;}}
    void load(){
        release();int token=epoch;duration=0;seek.setEnabled(false);seek.setProgress(0);clock.setText("00:00 / --:--");labels();show();
        video=new VideoView(this);root.addView(video,0,new FrameLayout.LayoutParams(F,F,CENTER));video.setFocusable(false);
        video.setOnPreparedListener(mp->{if(token!=epoch)return;player=mp;duration=Math.max(0,mp.getDuration());seek.setMax(duration);seek.setEnabled(duration>0);if(position>0)jump(position);apply();show();});
        video.setOnCompletionListener(mp->{if(token!=epoch)return;running=false;position=duration;locked=false;holding=false;sync();show();});
        video.setOnErrorListener((mp,a,b)->{if(token==epoch){player=null;running=false;seek.setEnabled(false);sync();show();notice("无法播放此片段，录制可能曾中断",2600);}return true;});
        video.setVideoPath(files.get(index).getAbsolutePath());sync();
    }
    void sync(){play.invalidate();play.setContentDescription(running?"暂停":"播放");speed.setText(locked?"2×":rate==1?"倍速":rateText(rate));speed.setTextColor(locked?PINK:Color.WHITE);root.setKeepScreenOn(running&&foreground&&player!=null);}
    void apply(){
        if(player!=null&&foreground){float value=holding||locked?2:rate;
            if(!running||drag){video.pause();sync();return;}
            try{player.setPlaybackParams(new PlaybackParams().allowDefaults().setSpeed(value).setPitch(1));}
            catch(RuntimeException ex){locked=holding=false;rate=1;try{player.setPlaybackParams(new PlaybackParams().allowDefaults().setSpeed(1));}catch(RuntimeException ignored){}notice("此设备不支持该倍速，已恢复正常播放",1900);}
            video.start();
        }sync();
    }
    int now(){return player!=null&&video!=null?Math.max(0,video.getCurrentPosition()):position;}
    void jump(int ms){position=Math.max(0,Math.min(duration,ms));if(player!=null)try{player.seekTo(position,MediaPlayer.SEEK_CLOSEST);}catch(RuntimeException e){video.seekTo(position);}progress(position);}
    void progress(int ms){seek.setProgress(ms);clock.setText(fmt(ms)+" / "+fmt(duration));}
    void toggle(){if(player==null){running=true;load();return;}if(!running&&position>=duration)jump(0);running=!running;apply();show();}
    void skip(int ms){if(player==null)return;long time=SystemClock.uptimeMillis();jump((time-lastSkip<450?position:now())+ms);lastSkip=time;notice(fmt(position),700);show();}
    long lastSkip;
    final Runnable tick=new Runnable(){public void run(){if(!foreground||drag||player==null||!running||controls.getVisibility()!=VISIBLE)return;progress(now());ui.postDelayed(this,300);}};
    final Runnable hide=()->{if(running&&!drag&&!menuOpen&&player!=null)controls.setVisibility(GONE);};
    void show(){controls.setVisibility(VISIBLE);ui.removeCallbacks(hide);ui.removeCallbacks(tick);if(running&&!drag){ui.postDelayed(tick,300);if(!menuOpen)ui.postDelayed(hide,3200);}}
    final Runnable fade=()->hint.animate().alpha(0).setDuration(240).start();
    void notice(String s,int ms){ui.removeCallbacks(fade);hint.animate().cancel();hint.setAlpha(1);hint.setText(s);hint.setVisibility(s.isEmpty()?GONE:VISIBLE);if(ms>0)ui.postDelayed(fade,ms);}
    @Override protected void onResume(){super.onResume();if(root==null)return;foreground=true;immersive();if(video==null)load();else if(player!=null)apply();ui.post(tick);}
    @Override protected void onPause(){if(root!=null){foreground=false;endHold(true);endDrag(true);ui.removeCallbacks(tick);ui.removeCallbacks(hide);if(player!=null)position=now();release();sync();}super.onPause();}
    @Override protected void onSaveInstanceState(Bundle b){super.onSaveInstanceState(b);if(root==null)return;b.putString(EXTRA_PATH,files.get(index).getAbsolutePath());b.putInt("ms",now());b.putBoolean("run",running);b.putFloat("rate",rate);b.putBoolean("lock",locked);}
    @Override protected void onDestroy(){dead=true;ui.removeCallbacksAndMessages(null);scans.shutdownNow();frames.shutdownNow();cache.evictAll();if(video!=null)release();super.onDestroy();}
    void setupGestures(){
        gestures=new GestureDetector(this,new GestureDetector.SimpleOnGestureListener(){
            public boolean onDown(MotionEvent e){downX=e.getX();downY=e.getY();return true;}
            public boolean onSingleTapConfirmed(MotionEvent e){if(dead||!foreground||menuOpen)return true;if(controls.getVisibility()==VISIBLE)controls.setVisibility(GONE);else show();return true;}
            public boolean onDoubleTap(MotionEvent e){toggle();return true;}
            public void onLongPress(MotionEvent e){
                if(player==null||!foreground||drag||menuOpen||dead)return;
                float x=downX/root.getWidth();if(x>.32&&x<.68)return;
                wasRunning=running;running=holding=true;armed=false;if(position>=duration)jump(0);apply();
                if(holding){controls.setVisibility(GONE);hintHold();}
            }
        });
        overlay.setOnTouchListener((v,e)->{
            gestures.onTouchEvent(e);int a=e.getActionMasked();
            if(holding&&a==MotionEvent.ACTION_MOVE){boolean next=e.getY()-downY>=dp(46);if(armed!=next){armed=next;hintHold();}}
            if(a==MotionEvent.ACTION_UP||a==MotionEvent.ACTION_CANCEL||a==MotionEvent.ACTION_POINTER_DOWN)endHold(a!=MotionEvent.ACTION_UP);
            return true;
        });
        seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(){
            public void onStartTrackingTouch(SeekBar s){if(player==null)return;drag=true;dragStart=now();video.pause();keys.setVisibility(GONE);preview.setVisibility(VISIBLE);thumb.setImageDrawable(null);ui.removeCallbacks(hide);requestPreview(s.getProgress());}
            public void onProgressChanged(SeekBar s,int p,boolean user){if(!user)return;if(drag)requestPreview(p);else if(player!=null)jump(p);}
            public void onStopTrackingTouch(SeekBar s){endDrag(false);}
        });
    }
    void hintHold(){notice(armed?"2×   松手锁定":locked?"2×   松开恢复 1× · 下滑锁定":"2×   下滑锁定",0);}
    void endHold(boolean cancel){
        if(!holding)return;holding=false;
        if(cancel){running=wasRunning;notice("",0);}
        else if(armed){locked=true;running=true;notice("2×   已锁定",1400);}
        else if(locked){locked=false;rate=1;running=true;notice("已恢复 1×",900);}
        else{running=wasRunning;notice("",0);}
        armed=false;apply();if(!running)show();
    }
    void endDrag(boolean cancel){if(!drag)return;drag=false;revision++;preview.setVisibility(GONE);thumb.setImageDrawable(null);keys.setVisibility(VISIBLE);jump(cancel?dragStart:desired);apply();show();}
    void requestPreview(int ms){
        desired=ms;previewTime.setText(fmt(ms)+String.format(Locale.US,".%02d",ms%1000/10));clock.setText(fmt(ms)+" / "+fmt(duration));
        FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)preview.getLayoutParams();lp.bottomMargin=dp(88);
        int x=bottom.getPaddingLeft()+seek.getPaddingLeft()+(int)((seek.getWidth()-seek.getPaddingLeft()-seek.getPaddingRight())*(double)ms/Math.max(1,duration));
        lp.leftMargin=Math.max(dp(5),Math.min(root.getWidth()-dp(127),x-dp(61)));preview.setLayoutParams(lp);
        if(!previewBusy)decodePreview();
    }
    // Only one outstanding decode. While it runs, keep just the newest target.
    void decodePreview(){
        previewBusy=true;final int token=revision,ms=desired;File f=files.get(index);
        frames.execute(()->{
            Bitmap bitmap=null;MediaMetadataRetriever m=new MediaMetadataRetriever();
            try{m.setDataSource(f.getAbsolutePath());bitmap=frame(m,ms*1000L,MediaMetadataRetriever.OPTION_CLOSEST,360);}catch(Exception ignored){}finally{releaseReader(m);}
            Bitmap image=bitmap;ui.post(()->{previewBusy=false;if(dead||!drag)return;
                if(token==revision&&image!=null)thumb.setImageBitmap(image);
                if(ms!=desired||token!=revision)decodePreview();});
        });
    }
    static void releaseReader(MediaMetadataRetriever m){try{m.release();}catch(Exception ignored){}}
    static Bitmap frame(MediaMetadataRetriever m,long time,int option,int width){
        if(Build.VERSION.SDK_INT>=27)return m.getScaledFrameAtTime(time,option,width,width*9/16);
        Bitmap b=m.getFrameAtTime(time,option);if(b==null)return null;
        float k=Math.min((float)width/b.getWidth(),width*9f/16/b.getHeight());if(k>=1)return b;
        Bitmap small=Bitmap.createScaledBitmap(b,Math.max(1,(int)(b.getWidth()*k)),Math.max(1,(int)(b.getHeight()*k)),true);if(small!=b)b.recycle();return small;
    }
    void dismiss(){drawer=menuOpen=false;modal.removeAllViews();modal.setVisibility(GONE);bottom.setVisibility(VISIBLE);keys.setVisibility(VISIBLE);show();}
    void popup(){menuOpen=true;ui.removeCallbacks(hide);modal.removeAllViews();modal.setVisibility(VISIBLE);modal.setBackgroundColor(Color.TRANSPARENT);}
    void rates(){popup();LinearLayout sheet=row(true);sheet.setBackground(bg(0xf51b1b26,15));sheet.setPadding(dp(5),dp(5),dp(5),dp(5));sheet.setClickable(true);
        for(int i=0;i<3;i++){LinearLayout line=row(false);sheet.addView(line);for(int j=0;j<3;j++){
            float value=RATES[i*3+j];TextView b=action(line,rateText(value),()->{locked=false;rate=value;dismiss();apply();});
            b.setTextSize(13);b.getLayoutParams().width=dp(56);if(value==(locked?2:rate)){b.setBackground(bg(0x29ff80aa,10));b.setTextColor(PINK);}
        }}
        FrameLayout.LayoutParams lp=new FrameLayout.LayoutParams(W,W,BOTTOM|END);lp.rightMargin=dp(14);
        lp.bottomMargin=root.getHeight()-Math.min(keys.getTop(),bottom.getTop())+dp(10);
        if(root.getHeight()-lp.bottomMargin<top.getBottom()+dp(160)){
            keys.setVisibility(INVISIBLE);bottom.setVisibility(INVISIBLE);lp.bottomMargin=dp(14);
        }
        modal.addView(sheet,lp);
    }
    void clips(){popup();drawer=true;modal.setBackgroundColor(0x33000000);
        int width=wide()?Math.min(dp(320),Math.round(root.getWidth()*.35f)):Math.round(root.getWidth()*.72f);
        LinearLayout sheet=new LinearLayout(this){float x,y;public boolean dispatchTouchEvent(MotionEvent e){
            if(e.getActionMasked()==0){x=e.getX();y=e.getY();}
            if(e.getActionMasked()==MotionEvent.ACTION_UP&&e.getX()-x>dp(42)&&e.getX()-x>Math.abs(e.getY()-y)*1.5f){dismiss();return true;}
            return super.dispatchTouchEvent(e);
        }};sheet.setOrientation(1);sheet.setClickable(true);sheet.setBackgroundColor(0xf311131d);add(modal,sheet,width,F,END);sheet.setTranslationX(width);sheet.animate().translationX(0).setDuration(180).start();
        LinearLayout head=row(false);head.setPadding(dp(12),0,0,0);TextView label=text("片段  "+files.size(),16);label.setGravity(START|CENTER_VERTICAL);flex(head,label);action(head,"×",this::dismiss).setTextSize(24);sheet.addView(head,F,W);
        ListView list=new ListView(this);list.setDivider(null);list.setPadding(dp(5),0,dp(5),dp(6));sheet.addView(list,F,F);list.setAdapter(new ClipAdapter(width));list.setOnItemClickListener((p,v,n,id)->switchClip(n));list.setSelectionFromTop(index,dp(36));
    }
    static class Info {Bitmap cover;String duration="",details="";}
    Info inspect(File f){
        Info i=new Info();MediaMetadataRetriever m=new MediaMetadataRetriever();
        try{m.setDataSource(f.getAbsolutePath());i.duration=fmt(Integer.parseInt(m.extractMetadata(9)));
            int w=Integer.parseInt(m.extractMetadata(18)),h=Integer.parseInt(m.extractMetadata(19));i.details=Math.min(w,h)+"p";
            i.cover=frame(m,0,MediaMetadataRetriever.OPTION_CLOSEST_SYNC,260);
        }catch(Exception ignored){}finally{releaseReader(m);}
        MediaExtractor ex=new MediaExtractor();try{ex.setDataSource(f.getAbsolutePath());for(int j=0;j<ex.getTrackCount();j++){MediaFormat track=ex.getTrackFormat(j);if(track.getString("mime").startsWith("video/")&&track.containsKey("frame-rate")){i.details+=" · "+track.getInteger("frame-rate")+"帧";break;}}}catch(Exception ignored){}finally{ex.release();}
        i.details+=(i.details.isEmpty()?"":" · ")+Math.max(1,Math.round(f.length()/1048576f))+" MB";return i;
    }
    final class ClipAdapter extends BaseAdapter {
        final int width;ClipAdapter(int w){width=w;}
        public int getCount(){return files.size();}public File getItem(int n){return files.get(n);}public long getItemId(int n){return n;}
        public View getView(int n,View old,ViewGroup parent){
            File f=getItem(n);Info info=cache.get(f);boolean compact=width<dp(215);
            LinearLayout item=row(compact);item.setPadding(dp(6),dp(7),dp(6),dp(7));if(n==index)item.setBackground(bg(0x22ff719c,8));
            FrameLayout pic=new FrameLayout(PlayerActivity.this);pic.setBackgroundColor(0xff272638);int w=compact?width-dp(22):(int)(width*.36);item.addView(pic,w,w*9/16);
            ImageView img=new ImageView(PlayerActivity.this);img.setScaleType(ImageView.ScaleType.CENTER_CROP);add(pic,img,F,F,CENTER);
            TextView len=text("",10);len.setBackground(bg(0xbb000000,4));add(pic,len,W,W,BOTTOM|END);
            LinearLayout desc=row(true);desc.setPadding(compact?0:dp(7),0,0,0);item.addView(desc,F,W);
            TextView name=text(game(f),13),stamp=text(date(f),11),details=text("",11);for(TextView tv:new TextView[]{name,stamp,details}){tv.setGravity(START);tv.setTextColor(0xffc5c4ce);desc.addView(tv,F,W);}name.setTextColor(n==index?PINK:Color.WHITE);
            if(info!=null){img.setImageBitmap(info.cover);len.setText(info.duration);details.setText(info.details);}
            else if(pending.add(f))scans.execute(()->{Info data=inspect(f);ui.post(()->{if(dead)return;pending.remove(f);cache.put(f,data);if(drawer&&parent instanceof ListView)((ListView)parent).invalidateViews();});});
            return item;
        }
    }
}
