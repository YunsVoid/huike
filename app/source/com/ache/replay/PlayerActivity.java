package com.ache.replay;

import android.app.Activity;
import android.app.Dialog;
import android.content.res.ColorStateList;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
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
    static final int PANEL=0xff181923, SECONDARY=0xffc9c8d3, PANEL_RADIUS=22;
    static final float PANEL_DIM=.48f;
    static final float[] RATES={.25f,.5f,.75f,1,1.25f,1.5f,2,3,4};
    final Handler ui=new Handler(Looper.getMainLooper());
    final ArrayList<File> files=new ArrayList<>();
    final ExecutorService scans=Executors.newSingleThreadExecutor();
    final ExecutorService frames=Executors.newSingleThreadExecutor();
    final LruCache<File,Info> cache=new LruCache<>(18);
    final HashSet<File> pending=new HashSet<>();
    FrameLayout root,overlay,controls,modal;
    LinearLayout top,bottom,keys;
    FrameLayout preview;
    TextView title,counter,clock,speed,hint,previewTime;
    ImageView thumb;
    SeekBar seek;
    Icon play,prev,next;
    VideoView video;
    MediaPlayer player;
    GestureDetector gestures;
    int index,duration,position,epoch,desired;
    boolean running=true,foreground,drag,locked,holding,armed,wasRunning,menuOpen,drawer;
    boolean resumeAfterDrag, cancellingSeek, deletedClip;
    Dialog deleteDialog;
    ListView clipGrid;
    final PlayerPreviewQueue previewQueue=new PlayerPreviewQueue();
    Bitmap warmPreview, displayedPreview;
    boolean decodeScheduled;
    volatile boolean dead;
    float rate=1,downX,downY;
    int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    boolean wide(){return root.getWidth()>root.getHeight();}
    String fmt(int ms){int s=Math.max(0,ms)/1000;return String.format(Locale.US,"%02d:%02d",s/60,s%60);}
    String rateText(float v){return (v==(int)v?Integer.toString((int)v):Float.toString(v))+"×";}
    GradientDrawable bg(int color,int radius){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(dp(radius));return d;}
    GradientDrawable panelBackground(){
        GradientDrawable surface=bg(PANEL,PANEL_RADIUS);
        surface.setStroke(Math.max(1,dp(1)),0x37ffffff);
        return surface;
    }
    LinearLayout row(boolean vertical){LinearLayout l=new LinearLayout(this);l.setOrientation(vertical?1:0);l.setGravity(CENTER_VERTICAL);return l;}
    TextView text(String s,int size){TextView t=new TextView(this);t.setText(s);t.setTextColor(Color.WHITE);t.setTextSize(size);t.setGravity(CENTER);t.setSingleLine();t.setEllipsize(TextUtils.TruncateAt.END);return t;}
    RippleDrawable feedback(){return new RippleDrawable(ColorStateList.valueOf(0x45ffffff),null,bg(Color.WHITE,12));}
    TextView action(LinearLayout parent,String label,Runnable r){TextView t=text(label,14);t.setBackground(feedback());t.setFocusable(true);t.setOnClickListener(v->r.run());parent.addView(t,dp(50),dp(48));return t;}
    void flex(LinearLayout l,View v){l.addView(v,new LinearLayout.LayoutParams(0,W,1));}
    void add(FrameLayout l,View v,int w,int h,int g){l.addView(v,new FrameLayout.LayoutParams(w,h,g));}
    Icon icon(LinearLayout l,String name,Runnable r){Icon v=new Icon(name);v.setOnClickListener(b->r.run());l.addView(v,dp(48),dp(48));return v;}
    final class Icon extends View {
        final String name;final Paint p=new Paint(3);final Path path=new Path();
        Icon(String s){super(PlayerActivity.this);name=s;setContentDescription(s);setFocusable(true);setBackground(feedback());p.setStrokeCap(Paint.Cap.ROUND);p.setStrokeJoin(Paint.Join.ROUND);}
        @Override public CharSequence getAccessibilityClassName(){return Button.class.getName();}
        protected void onDraw(Canvas c){
            float unit=Math.min(getWidth(),getHeight())/46f;c.translate(getWidth()/2f,getHeight()/2f);c.scale(unit,unit);
            p.setStyle(Paint.Style.FILL);
            if(name.equals("播放"))p.setShadowLayer(2.5f,0,0,Color.BLACK);
            else {p.setColor(0x39000000);c.drawCircle(0,0,18,p);}
            p.setColor(Color.WHITE);p.setStrokeWidth(2);p.setStyle(Paint.Style.STROKE);path.reset();
            if(name.equals("返回")){path.moveTo(4,-8);path.lineTo(-4,0);path.lineTo(4,8);c.drawPath(path,p);}
            else if(name.equals("删除当前视频")){
                c.drawLine(-9,-6,9,-6,p);c.drawLine(-3,-9,3,-9,p);
                path.moveTo(-7,-6);path.lineTo(-6,9);path.lineTo(6,9);path.lineTo(7,-6);c.drawPath(path,p);
                c.drawLine(-2,-2,-2,5,p);c.drawLine(2,-2,2,5,p);
            }
            else if(name.equals("旋转")){for(int i=0;i<4;i++){c.drawLine(-10,-9,-4,-9,p);c.drawLine(-10,-9,-10,-3,p);c.rotate(90);}}
            else if(name.contains("10")){
                c.save();if(name.startsWith("后"))c.scale(-1,1);
                c.drawArc(-10,-9,10,11,0,302,false,p);c.drawLine(5,-8,5,-12,p);c.drawLine(5,-8,1,-8,p);c.restore();
                p.setStyle(Paint.Style.FILL);p.setTextSize(10);p.setTextAlign(Paint.Align.CENTER);c.drawText("10",0,5,p);
            }else if(name.equals("播放")&&running){p.setStrokeWidth(4);c.drawLine(-4,-8,-4,8,p);c.drawLine(4,-8,4,8,p);}
            else {if(name.startsWith("上"))c.scale(-1,1);if(!name.equals("播放")){c.drawLine(8,-7,8,7,p);c.translate(-2,0);}p.setStyle(Paint.Style.FILL);path.moveTo(-5,-8);path.lineTo(8,0);path.lineTo(-5,8);path.close();c.drawPath(path,p);}
            p.clearShadowLayer();
        }
    }
    @Override protected void onCreate(Bundle b){
        super.onCreate(b);String path=b==null?getIntent().getStringExtra(EXTRA_PATH):b.getString(EXTRA_PATH);
        if(path==null||!new File(path).isFile()){Toast.makeText(this,"片段文件不存在，可能已导出到相册。",0).show();finish();return;}
        if(b!=null){position=b.getInt("ms");running=b.getBoolean("run");rate=b.getFloat("rate",1);locked=b.getBoolean("lock");deletedClip=b.getBoolean("deletedClip");if(deletedClip)setResult(RESULT_OK);}
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN);
        root=new FrameLayout(this);root.setBackgroundColor(Color.BLACK);setContentView(root);
        overlay=new FrameLayout(this);add(root,overlay,F,F,CENTER);controls=new FrameLayout(this);add(overlay,controls,F,F,CENTER);
        top=row(false);top.setBackground(new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,new int[]{0xb0000000,0}));top.setPadding(dp(6),0,dp(16),dp(12));add(controls,top,F,W,TOP);
        icon(top,"返回",this::onBackPressed);title=text("",15);title.setGravity(START|CENTER_VERTICAL);flex(top,title);counter=text("",12);top.addView(counter);icon(top,"删除当前视频",this::confirmDelete);
        bottom=row(true);bottom.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,new int[]{0xd0000000,0}));bottom.setPadding(dp(12),0,dp(12),dp(5));add(controls,bottom,F,W,BOTTOM);
        seek=new SeekBar(this){
            @Override public boolean onTouchEvent(MotionEvent event){
                cancellingSeek=event.getActionMasked()==MotionEvent.ACTION_CANCEL;
                try{return super.onTouchEvent(event);}finally{cancellingSeek=false;}
            }
        };seek.setContentDescription("播放进度");seek.setProgressTintList(ColorStateList.valueOf(PINK));seek.setThumbTintList(ColorStateList.valueOf(Color.WHITE));seek.setEnabled(false);bottom.addView(seek,F,dp(48));
        LinearLayout bar=row(false);bottom.addView(bar,F,dp(48));clock=text("",12);bar.addView(clock);flex(bar,new View(this));speed=action(bar,"倍速",this::rates);action(bar,"片段",this::clips);icon(bar,"旋转",this::rotate);
        keys=row(false);keys.setGravity(CENTER);add(controls,keys,W,W,CENTER);prev=icon(keys,"上一段",()->switchClip(index-1));icon(keys,"后退10秒",()->skip(-10000));play=icon(keys,"播放",this::toggle);icon(keys,"前进10秒",()->skip(10000));next=icon(keys,"下一段",()->switchClip(index+1));
        preview=new FrameLayout(this);preview.setBackground(bg(Color.TRANSPARENT,12));preview.setClipToOutline(true);
        GradientDrawable rim=bg(Color.TRANSPARENT,12);rim.setStroke(Math.max(1,dp(1)),PINK);preview.setForeground(rim);
        preview.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        thumb=new ImageView(this);thumb.setScaleType(ImageView.ScaleType.FIT_CENTER);add(preview,thumb,F,F,CENTER);
        previewTime=text("",11);previewTime.setPadding(dp(5),dp(2),dp(5),dp(2));previewTime.setBackground(bg(0xb8000000,6));
        FrameLayout.LayoutParams stamp=new FrameLayout.LayoutParams(W,W,BOTTOM|END);
        stamp.setMarginEnd(dp(5));stamp.bottomMargin=dp(5);preview.addView(previewTime,stamp);
        add(overlay,preview,W,W,BOTTOM|LEFT);preview.setVisibility(GONE);
        hint=text("",13);hint.setBackground(bg(0x8810101b,20));hint.setPadding(dp(16),dp(8),dp(16),dp(8));add(overlay,hint,W,W,TOP|CENTER_HORIZONTAL);hint.setVisibility(GONE);
        modal=new FrameLayout(this);modal.setOnClickListener(v->dismiss());add(overlay,modal,F,F,CENTER);modal.setVisibility(GONE);
        root.addOnLayoutChangeListener((v,l,t,r,h,ol,ot,or,oh)->{if(r-l!=or-ol||h-t!=oh-ot)layoutControls();});
        setupGestures();File initial=new File(path);files.add(initial);load();
        scans.execute(()->{File[] list=initial.getParentFile().listFiles(f->f.isFile()&&f.getName().toLowerCase(Locale.ROOT).endsWith(".mp4"));if(list==null)return;
            Map<File,Long> dates=new HashMap<>();for(File f:list)dates.put(f,f.lastModified());Arrays.sort(list,(x,y)->Long.compare(dates.get(y),dates.get(x)));
            ui.post(()->{if(dead||isFinishing()||files.isEmpty())return;
                File current=files.get(index);files.clear();
                for(File f:list)if(f.isFile())files.add(f);
                if(!files.contains(current))files.add(0,current);
                index=files.indexOf(current);labels();if(drawer)clips();});});
    }
    void immersive(){getWindow().getDecorView().setSystemUiVisibility(5894);}
    public void onWindowFocusChanged(boolean f){super.onWindowFocusChanged(f);if(f)immersive();}
    void layoutControls(){
        endDrag(true);if(menuOpen)dismiss();boolean w=wide();FrameLayout.LayoutParams k=(FrameLayout.LayoutParams)keys.getLayoutParams();k.gravity=w?CENTER:BOTTOM|CENTER_HORIZONTAL;k.bottomMargin=w?0:dp(108);keys.setLayoutParams(k);
        int size=Math.min(dp(w?56:50),(root.getWidth()-dp(6))/5);for(int i=0;i<5;i++){View v=keys.getChildAt(i);v.getLayoutParams().width=v.getLayoutParams().height=i==2?size+dp(6):size;}
        FrameLayout.LayoutParams h=(FrameLayout.LayoutParams)hint.getLayoutParams();h.topMargin=dp(w?48:74);hint.setLayoutParams(h);
    }
    void rotate(){setRequestedOrientation(wide()?ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT:ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE);}
    @Override public void onBackPressed(){if(menuOpen)dismiss();else if(root!=null&&wide()&&getRequestedOrientation()==ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE)rotate();else finish();}
    String game(File f){String g=GameTag.parseGame(f);return g==null||g.isEmpty()||g.equals("未分类")?f.getName().replaceFirst("(?i)\\.mp4$",""):g;}
    String date(File f){return new SimpleDateFormat("MM-dd HH:mm",Locale.CHINA).format(new Date(f.lastModified()));}
    void labels(){File f=files.get(index);title.setText(game(f)+" · "+date(f));counter.setText((index+1)+" / "+files.size());prev.setEnabled(index>0);next.setEnabled(index+1<files.size());prev.setAlpha(prev.isEnabled()?1:.32f);next.setAlpha(next.isEnabled()?1:.32f);}
    void switchClip(int n){if(n<0||n>=files.size())return;dismiss();if(n==index)return;index=n;position=0;running=true;load();}
    void confirmDelete(){
        if(drag||deleteDialog!=null||files.isEmpty())return;
        File current=files.get(index);
        ui.removeCallbacks(hide);
        Dialog dialog=new Dialog(this);
        deleteDialog=dialog;
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        ScrollView scroll=new ScrollView(this);
        LinearLayout panel=row(true);panel.setPadding(dp(16),dp(18),dp(16),dp(10));
        scroll.addView(panel,F,W);
        TextView heading=dialogText("删除当前视频？",18,Color.WHITE,3);
        heading.setTypeface(null,Typeface.BOLD);panel.addView(heading,F,W);
        TextView clip=dialogText(game(current)+" · "+date(current),14,Color.WHITE,2);
        clip.setPadding(0,dp(10),0,0);panel.addView(clip,F,W);
        panel.addView(dialogText(current.getName(),12,SECONDARY,2),F,W);
        TextView warning=dialogText("删除后无法恢复。",14,0xffffbbc4,3);
        warning.setPadding(0,dp(8),0,0);panel.addView(warning,F,W);
        LinearLayout actions=row(false);actions.setPadding(0,dp(10),0,0);panel.addView(actions,F,W);
        dialogButton(actions,"取消",0xffebe2ed,0xff251d29,dialog::dismiss);
        dialogButton(actions,"删除",0xff4c242d,0xffffc3cc,()->{dialog.dismiss();deleteCurrent(current);});
        dialog.setContentView(scroll);dialog.setCanceledOnTouchOutside(true);
        Window window=dialog.getWindow();
        window.setBackgroundDrawable(Hos4.liquid(this,PANEL_RADIUS,0xf2181923));
        window.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);window.setDimAmount(PANEL_DIM);
        WindowManager manager=getSystemService(WindowManager.class);
        java.util.function.Consumer<Boolean> blurChanged=enabled->{
            if(!dialog.isShowing())return;
            window.setBackgroundDrawable(Hos4.liquid(this,PANEL_RADIUS,enabled?0xd9181923:0xf2181923));
            if(Build.VERSION.SDK_INT>=31)window.setBackgroundBlurRadius(enabled?dp(22):0);
        };
        dialog.setOnDismissListener(closed->{
            if(Build.VERSION.SDK_INT>=31)manager.removeCrossWindowBlurEnabledListener(blurChanged);
            deleteDialog=null;if(!isFinishing()&&foreground)show();
        });
        dialog.show();
        window.setLayout(Math.min(dp(328),root.getWidth()-dp(32)),W);
        if(Build.VERSION.SDK_INT>=31)manager.addCrossWindowBlurEnabledListener(getMainExecutor(),blurChanged);
    }
    TextView dialogText(String value,int size,int color,int lines){
        TextView view=clipText(value,size,color);
        view.setSingleLine(false);view.setMaxLines(lines);view.setEllipsize(TextUtils.TruncateAt.END);
        return view;
    }
    void dialogButton(LinearLayout actions,String label,int fill,int color,Runnable click){
        Button button=new Button(this);button.setAllCaps(false);button.setText(label);
        button.setTextSize(14);button.setTextColor(color);button.setMinHeight(dp(48));
        button.setPadding(dp(4),0,dp(4),0);
        button.setBackground(new InsetDrawable(new RippleDrawable(ColorStateList.valueOf(0x32ffffff),bg(fill,14),null),0,dp(7),0,dp(7)));
        button.setOnClickListener(v->click.run());
        LinearLayout.LayoutParams params=new LinearLayout.LayoutParams(W,W);
        button.setMinWidth(dp(64));actions.setGravity(END|CENTER_VERTICAL);
        if(actions.getChildCount()>0)params.setMarginStart(dp(10));
        actions.addView(button,params);
    }
    void deleteCurrent(File target){
        if(!foreground||files.isEmpty()||!target.equals(files.get(index)))return;
        boolean removed;
        try{removed=target.isFile()&&target.delete();}catch(SecurityException denied){removed=false;}
        if(!removed){Toast.makeText(this,"删除失败，片段仍保留在列表中",Toast.LENGTH_SHORT).show();return;}
        deletedClip=true;
        setResult(RESULT_OK);
        endDrag(true);
        release();
        cache.remove(target);
        int nextIndex=0;
        for(int i=0;i<index;i++)if(files.get(i).isFile())nextIndex++;
        files.remove(index);
        files.removeIf(file->!file.isFile());
        Toast.makeText(this,"已删除当前视频",Toast.LENGTH_SHORT).show();
        if(files.isEmpty()){finish();return;}
        index=Math.min(nextIndex,files.size()-1);
        position=0;
        dismiss();
        load();
    }
    void release(){
        endDrag(true);epoch++;resetPreviewRequests();warmPreview=null;
        player=null;if(video!=null){video.setOnPreparedListener(null);video.setOnErrorListener(null);video.setOnCompletionListener(null);video.stopPlayback();root.removeView(video);video=null;}
    }
    void load(){
        release();int token=epoch;duration=0;seek.setEnabled(false);seek.setProgress(0);clock.setText("00:00 / --:--");labels();show();
        video=new VideoView(this);root.addView(video,0,new FrameLayout.LayoutParams(F,F,CENTER));video.setFocusable(false);
        video.setOnPreparedListener(mp->{if(token!=epoch)return;player=mp;duration=Math.max(0,mp.getDuration());seek.setMax(duration);seek.setEnabled(duration>0);if(position>0)jump(position);apply();show();if(duration>0)queuePreview(position);});
        video.setOnCompletionListener(mp->{if(token!=epoch)return;running=false;position=duration;if(!drag){locked=false;holding=false;}sync();show();});
        video.setOnErrorListener((mp,a,b)->{if(token==epoch){player=null;running=false;endDrag(true);seek.setEnabled(false);sync();show();notice("无法播放此片段，录制可能曾中断",2600);}return true;});
        video.setVideoPath(files.get(index).getAbsolutePath());sync();
    }
    void sync(){play.invalidate();play.setContentDescription(running?"暂停":"播放");speed.setText(locked?"2×":rate==1?"倍速":rateText(rate));speed.setTextColor(locked?PINK:Color.WHITE);root.setKeepScreenOn(running&&foreground&&player!=null);}
    void apply(){
        if(player!=null&&foreground){float value=holding||locked?2:rate;
            if(!running){video.pause();sync();return;}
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
    final Runnable hide=()->{if(running&&!drag&&!menuOpen&&deleteDialog==null&&player!=null)controls.setVisibility(GONE);};
    void show(){controls.setVisibility(VISIBLE);ui.removeCallbacks(hide);ui.removeCallbacks(tick);if(running&&!drag){ui.postDelayed(tick,300);if(!menuOpen)ui.postDelayed(hide,3200);}}
    final Runnable fade=()->hint.animate().alpha(0).setDuration(240).start();
    void notice(String s,int ms){ui.removeCallbacks(fade);hint.animate().cancel();hint.setAlpha(1);hint.setText(s);hint.setVisibility(s.isEmpty()?GONE:VISIBLE);if(ms>0)ui.postDelayed(fade,ms);}
    @Override protected void onResume(){super.onResume();if(root==null)return;foreground=true;immersive();if(video==null)load();else if(player!=null)apply();ui.post(tick);}
    @Override protected void onPause(){if(root!=null){foreground=false;if(deleteDialog!=null)deleteDialog.dismiss();endHold(true);endDrag(true);ui.removeCallbacks(tick);ui.removeCallbacks(hide);if(player!=null)position=now();release();sync();}super.onPause();}
    @Override protected void onSaveInstanceState(Bundle b){super.onSaveInstanceState(b);if(root==null||files.isEmpty())return;b.putString(EXTRA_PATH,files.get(index).getAbsolutePath());b.putInt("ms",now());b.putBoolean("run",running);b.putFloat("rate",rate);b.putBoolean("lock",locked);b.putBoolean("deletedClip",deletedClip);}
    @Override protected void onDestroy(){dead=true;ui.removeCallbacksAndMessages(null);scans.shutdownNow();frames.shutdownNow();cache.evictAll();if(video!=null)release();super.onDestroy();}
    void setupGestures(){
        gestures=new GestureDetector(this,new GestureDetector.SimpleOnGestureListener(){
            public boolean onDown(MotionEvent e){downX=e.getX();downY=e.getY();return true;}
            public boolean onSingleTapConfirmed(MotionEvent e){if(dead||!foreground||menuOpen)return true;if(controls.getVisibility()==VISIBLE)controls.setVisibility(GONE);else show();return true;}
            public boolean onDoubleTap(MotionEvent e){if(!drag&&!menuOpen)toggle();return true;}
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
            public void onStartTrackingTouch(SeekBar s){
                if(player==null)return;
                drag=true;resumeAfterDrag=running;
                resetPreviewRequests();
                Info cover=cache.get(files.get(index));
                displayPreview(warmPreview!=null?warmPreview:cover==null?null:cover.cover);
                keys.setVisibility(INVISIBLE);
                ui.removeCallbacks(hide);ui.removeCallbacks(tick);
                requestPreview(s.getProgress());
            }
            public void onProgressChanged(SeekBar s,int p,boolean user){if(!user)return;if(drag)requestPreview(p);else if(player!=null)jump(p);}
            public void onStopTrackingTouch(SeekBar s){endDrag(cancellingSeek);}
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
    void endDrag(boolean cancel){
        if(!drag)return;
        drag=false;resetPreviewRequests();
        displayPreview(null);keys.setVisibility(VISIBLE);
        if(cancel||player==null){progress(now());}
        else{
            boolean restart=resumeAfterDrag&&!running; // The original playback may have reached the end.
            jump(desired);
            if(restart&&desired<duration){running=true;apply();}
        }
        show();
    }
    void requestPreview(int ms){
        desired=ms;previewTime.setText(fmt(ms)+String.format(Locale.US,".%02d",ms%1000/10));clock.setText(fmt(ms)+" / "+fmt(duration));
        layoutPreview();queuePreview(ms);
    }
    void displayPreview(Bitmap image){
        displayedPreview=image;thumb.setImageBitmap(image);layoutPreview();
    }
    void layoutPreview(){
        if(!drag||displayedPreview==null){preview.setVisibility(GONE);return;}
        int gap=dp(8);
        int availableHeight=bottom.getTop()-top.getBottom()-2*gap;
        float aspect=displayedPreview.getWidth()/(float)displayedPreview.getHeight();
        int width=Math.min(dp(wide()?320:272),Math.min(root.getWidth()-2*gap,(int)(availableHeight*aspect)));
        if(width<=0){preview.setVisibility(GONE);return;}
        FrameLayout.LayoutParams lp=(FrameLayout.LayoutParams)preview.getLayoutParams();
        int bottomMargin=root.getHeight()-bottom.getTop()+gap;
        int start=bottom.getLeft()+seek.getLeft()+seek.getPaddingLeft();
        float progress=desired/(float)Math.max(1,duration);
        if(seek.getLayoutDirection()==LAYOUT_DIRECTION_RTL)progress=1-progress;
        int x=start+Math.round((seek.getWidth()-seek.getPaddingLeft()-seek.getPaddingRight())*progress);
        int height=Math.max(1,Math.round(width/aspect));
        if(lp.width!=width||lp.height!=height||lp.bottomMargin!=bottomMargin){
            lp.width=width;lp.height=height;lp.bottomMargin=bottomMargin;preview.setLayoutParams(lp);
        }
        preview.setTranslationX(Math.max(gap,Math.min(root.getWidth()-gap-width,x-width/2)));
        preview.setVisibility(VISIBLE);
    }
    final Runnable decodeNext=()->{decodeScheduled=false;decodePreview();};
    void resetPreviewRequests(){
        previewQueue.reset();ui.removeCallbacks(decodeNext);decodeScheduled=false;
    }
    void queuePreview(int ms){
        previewQueue.offer(Math.min(ms,Math.max(0,duration-1))/100*100);
        schedulePreview();
    }
    void schedulePreview(){
        long due=previewQueue.dueAt();
        if(!dead&&!decodeScheduled&&due>=0)decodeScheduled=ui.postAtTime(decodeNext,due);
    }
    void decodePreview(){
        PlayerPreviewQueue.Request request=previewQueue.take(SystemClock.uptimeMillis());
        if(request==null){schedulePreview();return;}
        int token=epoch,size=Math.min(640,Math.max(320,dp(320)));
        boolean warm=!drag;
        File f=files.get(index);
        frames.execute(()->{
            Bitmap bitmap=null;MediaMetadataRetriever m=new MediaMetadataRetriever();
            try{m.setDataSource(f.getAbsolutePath());bitmap=frame(m,request.time*1000L,
                    warm?MediaMetadataRetriever.OPTION_CLOSEST_SYNC:MediaMetadataRetriever.OPTION_CLOSEST,size);}
            catch(Exception ignored){}finally{releaseReader(m);}
            Bitmap image=bitmap;ui.post(()->{
                boolean current=previewQueue.complete(request);
                if(image!=null){
                    if(!dead&&token==epoch&&warm){warmPreview=image;if(drag&&displayedPreview==null)displayPreview(image);}
                    else if(!dead&&token==epoch&&current&&drag)displayPreview(image);
                    else image.recycle();
                }
                schedulePreview();
            });
        });
    }
    static void releaseReader(MediaMetadataRetriever m){try{m.release();}catch(Exception ignored){}}
    static Bitmap frame(MediaMetadataRetriever m,long time,int option,int width){
        if(Build.VERSION.SDK_INT>=27)return m.getScaledFrameAtTime(time,option,width,width);
        Bitmap b=m.getFrameAtTime(time,option);if(b==null)return null;
        float k=(float)width/Math.max(b.getWidth(),b.getHeight());if(k>=1)return b;
        Bitmap small=Bitmap.createScaledBitmap(b,Math.max(1,(int)(b.getWidth()*k)),Math.max(1,(int)(b.getHeight()*k)),true);if(small!=b)b.recycle();return small;
    }
    void dismiss(){drawer=menuOpen=false;clipGrid=null;modal.removeAllViews();modal.setVisibility(GONE);bottom.setVisibility(VISIBLE);keys.setVisibility(VISIBLE);show();}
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
    void clips(){
        popup();drawer=true;modal.setBackgroundColor(Math.round(255*PANEL_DIM)<<24);
        boolean landscape=wide();
        Rect safe=new Rect();
        WindowInsets insets=root.getRootWindowInsets();
        if(insets!=null){
            safe.set(insets.getStableInsetLeft(),insets.getStableInsetTop(),
                    insets.getStableInsetRight(),insets.getStableInsetBottom());
            if(Build.VERSION.SDK_INT>=29){
                Insets gestures=insets.getSystemGestureInsets();
                safe.set(Math.max(safe.left,gestures.left),safe.top,
                        Math.max(safe.right,gestures.right),Math.max(safe.bottom,gestures.bottom));
            }
        }
        int availableWidth=root.getWidth()-safe.left-safe.right-dp(16);
        int availableHeight=root.getHeight()-safe.top-safe.bottom-dp(16);
        if(availableWidth<=0||availableHeight<=0){dismiss();return;}
        int width=Math.min(availableWidth,landscape
                ?Math.min(dp(280),Math.max(dp(208),Math.round(availableWidth*.30f))):dp(480));
        int cap=landscape?availableHeight:Math.min(availableHeight,Math.max(dp(120),availableHeight/3));
        LinearLayout sheet=new LinearLayout(this){
            float x,y;
            boolean canSwipe;
            @Override protected void onMeasure(int w,int h){
                super.onMeasure(w,MeasureSpec.makeMeasureSpec(Math.min(cap,MeasureSpec.getSize(h)),MeasureSpec.AT_MOST));
            }
            @Override public boolean dispatchTouchEvent(MotionEvent event){
                if(event.getActionMasked()==MotionEvent.ACTION_DOWN){
                    x=event.getX();y=event.getY();canSwipe=landscape||clipGrid!=null&&y<clipGrid.getTop();
                }
                float dx=event.getX()-x,dy=event.getY()-y;
                float travel=landscape?dx:dy,cross=landscape?dy:dx;
                if(canSwipe&&event.getActionMasked()==MotionEvent.ACTION_UP&&travel>dp(42)
                        &&travel>Math.abs(cross)*1.5f){
                    MotionEvent cancel=MotionEvent.obtain(event);cancel.setAction(MotionEvent.ACTION_CANCEL);
                    super.dispatchTouchEvent(cancel);cancel.recycle();dismiss();return true;
                }
                return super.dispatchTouchEvent(event);
            }
        };
        sheet.setOrientation(LinearLayout.VERTICAL);sheet.setClickable(true);
        sheet.setBackground(panelBackground());sheet.setClipToOutline(true);
        FrameLayout.LayoutParams panel=new FrameLayout.LayoutParams(width,W,landscape?RIGHT|TOP:BOTTOM|CENTER_HORIZONTAL);
        panel.setMargins(safe.left+dp(8),safe.top+dp(8),safe.right+dp(8),safe.bottom+dp(8));
        modal.addView(sheet,panel);

        LinearLayout head=row(false);head.setPadding(dp(16),dp(2),dp(8),dp(2));
        LinearLayout heading=row(true);head.addView(heading,new LinearLayout.LayoutParams(0,W,1));
        TextView label=clipText("片段",18,Color.WHITE);label.setTypeface(null,Typeface.BOLD);heading.addView(label,F,W);
        heading.addView(clipText((index+1)+" / "+files.size(),12,SECONDARY),F,W);
        TextView close=action(head,"×",this::dismiss);close.setTextSize(24);close.setContentDescription("关闭片段列表");
        sheet.addView(head,F,W);
        View divider=new View(this);divider.setBackgroundColor(0xff323341);sheet.addView(divider,F,dp(1));

        int columnGap=dp(8), columnWidth=Math.max(1,(width-dp(16)-columnGap)/2);
        clipGrid=new ListView(this);clipGrid.setDivider(new ColorDrawable(Color.TRANSPARENT));clipGrid.setDividerHeight(dp(6));
        clipGrid.setItemsCanFocus(true);clipGrid.setSelector(new ColorDrawable(Color.TRANSPARENT));
        clipGrid.setPadding(dp(8),dp(6),dp(8),dp(6));
        sheet.addView(clipGrid,new LinearLayout.LayoutParams(F,W,1));
        clipGrid.setAdapter(new ClipAdapter(columnWidth,columnGap));
        clipGrid.setSelectionFromTop(index/2,0);
    }
    TextView clipText(String value,int size,int color){
        TextView view=text(value,size);view.setGravity(START|CENTER_VERTICAL);view.setTextColor(color);return view;
    }
    static class Info {Bitmap cover;String duration="";}
    Info inspect(File f){
        Info i=new Info();MediaMetadataRetriever m=new MediaMetadataRetriever();
        try{m.setDataSource(f.getAbsolutePath());i.duration=fmt(Integer.parseInt(m.extractMetadata(9)));
            i.cover=frame(m,0,MediaMetadataRetriever.OPTION_CLOSEST_SYNC,260);
        }catch(Exception ignored){}finally{releaseReader(m);}
        return i;
    }
    final class ClipAdapter extends BaseAdapter {
        final int thumbHeight,width,gap;
        ClipAdapter(int width,int gap){
            this.width=width;this.gap=gap;
            thumbHeight=Math.max(dp(30),Math.round((width-dp(12))*(Settings.isWideThumb(PlayerActivity.this)?.5625f:.75f)));
        }
        public int getCount(){return (files.size()+1)/2;}
        public File getItem(int n){return files.get(n*2);}
        public long getItemId(int n){return n;}
        public View getView(int n,View old,ViewGroup parent){
            LinearLayout tiles=old instanceof LinearLayout?(LinearLayout)old:row(false);
            if(tiles.getChildCount()==0){
                tiles.addView(new ClipCard(thumbHeight),width,W);
                LinearLayout.LayoutParams second=new LinearLayout.LayoutParams(width,W);
                second.setMarginStart(gap);tiles.addView(new ClipCard(thumbHeight),second);
            }
            bindCard((ClipCard)tiles.getChildAt(0),n*2);
            bindCard((ClipCard)tiles.getChildAt(1),n*2+1);
            return tiles;
        }
        void bindCard(ClipCard card,int n){
            if(n>=files.size()){
                card.file=null;card.bind(null);card.setVisibility(INVISIBLE);card.setOnClickListener(null);return;
            }
            File f=files.get(n);Info info=cache.get(f);boolean current=n==index;
            card.setVisibility(VISIBLE);card.setOnClickListener(v->switchClip(n));
            card.file=f;card.current=current;
            card.name.setText(game(f));card.date.setText(date(f));
            card.marker.setVisibility(current?VISIBLE:GONE);
            GradientDrawable surface=bg(current?0xff342939:0xff232430,12);
            if(current)surface.setStroke(Math.max(1,dp(1)),PINK);
            card.setBackground(new RippleDrawable(ColorStateList.valueOf(0x38ffffff),surface,null));
            card.bind(info);
            if(info==null&&pending.add(f))scans.execute(()->{Info data=inspect(f);ui.post(()->{
                if(dead)return;
                pending.remove(f);if(!files.contains(f))return;
                cache.put(f,data);
                if(clipGrid!=null)for(int i=0;i<clipGrid.getChildCount();i++){
                    LinearLayout visible=(LinearLayout)clipGrid.getChildAt(i);
                    for(int column=0;column<2;column++){
                        ClipCard tile=(ClipCard)visible.getChildAt(column);
                        if(f.equals(tile.file))tile.bind(data);
                    }
                }
            });});
        }
    }
    final class ClipCard extends LinearLayout {
        final ImageView image;
        final TextView durationBadge,marker,name,date;
        File file;
        boolean current;
        ClipCard(int thumbHeight){
            super(PlayerActivity.this);setOrientation(VERTICAL);setPadding(dp(6),dp(6),dp(6),dp(4));
            setMinimumHeight(dp(48));setFocusable(true);
            FrameLayout pic=new FrameLayout(PlayerActivity.this);pic.setBackground(bg(0xff14151f,8));pic.setClipToOutline(true);
            addView(pic,F,thumbHeight);
            image=new ImageView(PlayerActivity.this);image.setScaleType(ImageView.ScaleType.FIT_CENTER);add(pic,image,F,F,CENTER);
            durationBadge=badge(pic,"",BOTTOM|END,0xd9000000,Color.WHITE);
            marker=badge(pic,"当前",TOP|START,PINK,0xff291524);
            name=clipText("",13,Color.WHITE);name.setTypeface(null,Typeface.BOLD);addView(name,F,W);
            date=clipText("",11,SECONDARY);addView(date,F,W);
            pic.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            name.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
            date.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }
        @Override public CharSequence getAccessibilityClassName(){return Button.class.getName();}
        TextView badge(FrameLayout pic,String value,int gravity,int fill,int color){
            TextView badge=text(value,11);badge.setTextColor(color);badge.setPadding(dp(4),0,dp(4),0);badge.setBackground(bg(fill,5));
            FrameLayout.LayoutParams params=new FrameLayout.LayoutParams(W,W,gravity);
            params.setMargins(dp(3),dp(3),dp(3),dp(3));pic.addView(badge,params);
            return badge;
        }
        void bind(Info info){
            image.setImageBitmap(info==null?null:info.cover);
            String length=info==null?"":info.duration;
            durationBadge.setText(length);durationBadge.setVisibility(length.isEmpty()?GONE:VISIBLE);
            setContentDescription((current?"当前片段，":"")+name.getText()+"，"+date.getText()
                    +(length.isEmpty()?"":"，时长 "+length));
        }
    }
}
