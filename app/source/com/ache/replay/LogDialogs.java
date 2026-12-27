package com.ache.replay;

import android.app.*;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.*;
import android.view.*;
import android.widget.*;
import static android.view.ViewGroup.LayoutParams.*;

/** Presentation only. SettingsActivity owns selection, raw text and export. */
public final class LogDialogs {
    private final Activity a;
    private final Dialog dialog;
    private final LinearLayout panel, actions;
    private final int accent;
    private final int width;
    private int dp(int n) { return Math.round(n*a.getResources().getDisplayMetrics().density); }
    private LinearLayout box(boolean vertical) {
        LinearLayout b=new LinearLayout(a);
        b.setOrientation(vertical?LinearLayout.VERTICAL:LinearLayout.HORIZONTAL);
        return b;
    }
    private GradientDrawable shape(int color,int radius) {
        GradientDrawable d=new GradientDrawable(); d.setColor(color); d.setCornerRadius(dp(radius)); return d;
    }
    private TextView text(String s,int size,int color) {
        TextView t=new TextView(a); t.setText(s); t.setTextSize(size); t.setTextColor(color);
        t.setLineSpacing(dp(2),1); t.setIncludeFontPadding(false); return t;
    }
    private LogDialogs(Activity activity,String title) {
        a=activity;
        int theme=Hos4.TXT_ACCENT;
        accent=Color.luminance(theme)<.38 ? Color.rgb(140+Color.red(theme)*115/255,140+Color.green(theme)*115/255,140+Color.blue(theme)*115/255):theme;
        dialog=new Dialog(a); dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        panel=box(true); panel.setPadding(dp(16),dp(18),dp(16),dp(10));
        GradientDrawable bg=shape(Appearance.surface|0xff000000,22);
        bg.setStroke(Math.max(1,dp(1)),0x37ffffff); panel.setBackground(bg);
        TextView heading=text(title,18,0xfffff7fc); heading.setTypeface(Typeface.DEFAULT_BOLD);
        heading.setPadding(dp(3),0,0,dp(12)); panel.addView(heading);
        actions=box(false); actions.setGravity(Gravity.END); actions.setPadding(0,dp(8),0,0);
        int w=a.getWindow().getDecorView().getWidth();
        if(w<=0)w=a.getResources().getDisplayMetrics().widthPixels;
        width=Math.min(dp(480),Math.max(1,w-dp(32)));
    }
    private void action(String label,int id,DialogInterface.OnClickListener listener) {
        boolean main=id==DialogInterface.BUTTON_POSITIVE;
        TextView t=text(label,14,main?0xff231827:0xfff1e4ee);
        t.setGravity(Gravity.CENTER); t.setMinHeight(dp(48)); t.setPadding(dp(8),0,dp(8),0);
        t.setBackground(shape(main?accent:0x15ffffff,16));
        t.setForeground(new RippleDrawable(android.content.res.ColorStateList.valueOf(0x32ffffff),null,shape(-1,16)));
        t.setOnClickListener(v->{dialog.dismiss(); if(listener!=null)listener.onClick(dialog,id);});
        LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,WRAP_CONTENT,1);
        if(actions.getChildCount()>0)lp.leftMargin=dp(10);
        actions.addView(t,lp);
    }
    private void show(View content) {
        ScrollView scroll=new ScrollView(a); scroll.setBackground(shape(0x30000000,14));
        scroll.setClipToOutline(true); scroll.addView(content,MATCH_PARENT,WRAP_CONTENT);
        panel.addView(scroll,new LinearLayout.LayoutParams(MATCH_PARENT,WRAP_CONTENT,1));
        panel.addView(actions,MATCH_PARENT,WRAP_CONTENT);
        int h=a.getWindow().getDecorView().getHeight();
        if(h<=0)h=a.getResources().getDisplayMetrics().heightPixels;
        int cap=Math.min(dp(710),Math.round(h*.82f));
        FrameLayout frame=new FrameLayout(a){
            protected void onMeasure(int w,int hSpec){
                int limit=MeasureSpec.getMode(hSpec)==MeasureSpec.UNSPECIFIED?cap:Math.min(cap,MeasureSpec.getSize(hSpec));
                super.onMeasure(w,MeasureSpec.makeMeasureSpec(limit,MeasureSpec.AT_MOST));
            }
        };
        frame.addView(panel,MATCH_PARENT,WRAP_CONTENT); dialog.setContentView(frame);
        Window window=dialog.getWindow(); window.setBackgroundDrawable(new ColorDrawable(0));
        window.setDimAmount(.48f); window.setLayout(width,WRAP_CONTENT);
        dialog.setCanceledOnTouchOutside(true); dialog.show();
    }
    public static void reports(Activity a,View list) {
        LogDialogs d=new LogDialogs(a,"错误报告 · 近 7 天");
        LinearLayout root=(LinearLayout)list;
        LinearLayout bar=(LinearLayout)root.getChildAt(0);
        root.removeView(bar); bar.setPadding(0,0,0,d.dp(6));
        if(root.getChildCount()==0){
            TextView empty=d.text("近 7 天暂无运行记录",14,0xffe6dfea);
            empty.setGravity(Gravity.CENTER); empty.setMinHeight(d.dp(88)); root.addView(empty);
        }else{
            TextView count=(TextView)bar.getChildAt(0); count.setTextColor(0xffded3e6);
            for(int i=1;i<3;i++){
                TextView b=(TextView)bar.getChildAt(i); b.setMinHeight(d.dp(48)); b.setMinWidth(d.dp(48));
                b.setPadding(d.dp(6),0,d.dp(6),0); b.setGravity(Gravity.CENTER); b.setTextColor(d.accent);
                if(i==2)b.setBackground(d.shape(0x19ffffff,14));
            }
            boolean narrow=d.width<d.dp(320)||a.getResources().getConfiguration().fontScale>1.25f||a.getResources().getConfiguration().screenHeightDp<440;
            if(narrow){bar.removeView(count);root.addView(count,0);count.setPadding(d.dp(12),d.dp(10),0,0);count.setLayoutParams(new LinearLayout.LayoutParams(MATCH_PARENT,WRAP_CONTENT));}
            if(a.getResources().getConfiguration().screenHeightDp<440)root.addView(bar,0);
            else d.panel.addView(bar,MATCH_PARENT,WRAP_CONTENT);
            LinearLayout groups=(LinearLayout)root.getChildAt(root.getChildCount()-2);
            groups.setBackground(null);groups.setPadding(0,0,0,0);
            for(int i=0;i<groups.getChildCount();i++){
                LinearLayout group=(LinearLayout)groups.getChildAt(i);
                LinearLayout head=(LinearLayout)group.getChildAt(0);
                head.setPadding(0,d.dp(6),d.dp(10),d.dp(6));head.setBackgroundColor(0x18ffffff);
                TextView pick=(TextView)head.getChildAt(0), arrow=(TextView)head.getChildAt(1);
                TextView stamp=(TextView)head.getChildAt(2), info=(TextView)head.getChildAt(3);
                pick.setPadding(0,0,0,0);pick.setMinWidth(d.dp(48));pick.setMinHeight(d.dp(48));pick.setGravity(Gravity.CENTER);pick.setTextSize(19);
                pick.setContentDescription("选择运行记录 "+stamp.getText());
                head.removeView(stamp);head.removeView(info);head.removeView(arrow);
                LinearLayout meta=d.box(true);stamp.setTextSize(14);stamp.setTextColor(-1);info.setTextSize(12);info.setTextColor(0xffd8cbdf);
                info.setPadding(0,d.dp(4),0,0);meta.addView(stamp,MATCH_PARENT,WRAP_CONTENT);meta.addView(info,MATCH_PARENT,WRAP_CONTENT);
                head.addView(meta,new LinearLayout.LayoutParams(0,WRAP_CONTENT,1));arrow.setTextSize(16);arrow.setTextColor(d.accent);head.addView(arrow);
                LinearLayout rows=(LinearLayout)group.getChildAt(1);
                for(int j=0;j<rows.getChildCount();j++){
                    TextView row=(TextView)rows.getChildAt(j);row.setSingleLine(false);row.setMaxLines(3);
                    row.setTextSize(13);row.setTextColor(0xffeee6f3);row.setMinHeight(d.dp(48));row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setPadding(d.dp(14),d.dp(10),d.dp(14),d.dp(10));row.setLineSpacing(d.dp(2),1);
                }
            }
            TextView hint=(TextView)root.getChildAt(root.getChildCount()-1);
            hint.setText("点日期展开，点日志查看详情。勾选后可导出。");hint.setTextSize(12);hint.setTextColor(0xffd2c8dc);
            hint.setPadding(d.dp(14),d.dp(12),d.dp(14),d.dp(12));
        }
        d.action("关闭",-1,null);d.show(root);
    }
    public static void message(Activity a,String s,int kind,DialogInterface.OnClickListener callback){
        LogDialogs d=new LogDialogs(a,kind==0?"错误日志":kind==1?"日志详情":"导出完成");
        LinearLayout body=d.box(true);body.setPadding(d.dp(14),d.dp(12),d.dp(14),d.dp(12));
        int split=s.indexOf("\n\n");
        if(kind==0 && split>0){
            TextView result=d.text(s.substring(0,split),14,d.accent);result.setPadding(0,0,0,d.dp(12));body.addView(result);
            s=s.substring(split+2).replaceAll("(?m)^[═━=─-]{5,}\\s*$","").replaceAll("\n{3,}","\n\n");
        }
        TextView t=d.text(s,kind==2?14:13,0xfff1eaf6);t.setTextIsSelectable(true);t.setLineSpacing(d.dp(4),1);
        t.setBreakStrategy(0);t.setHyphenationFrequency(0);body.addView(t,MATCH_PARENT,WRAP_CONTENT);
        if(kind==0)d.action("清空日志",-3,callback);
        if(kind==1)d.action("关闭",-2,null);
        d.action(kind==1?"复制":"知道了",-1,kind==1?callback:null);d.show(body);
    }
}
