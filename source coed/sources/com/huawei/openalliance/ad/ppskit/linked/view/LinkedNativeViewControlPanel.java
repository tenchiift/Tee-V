package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.AutoScaleSizeRelativeLayout;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedNativeViewControlPanel extends AutoScaleSizeRelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16624a = "LinkedNativeViewControlPanel";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ImageView f16625b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ImageView f16626c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ImageView f16627d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private SeekBar f16628e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ImageView f16629f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private TextView f16630g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private TextView f16631h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private View f16632i;
    private ImageView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private View f16633k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private View f16634l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private LinkedWifiAlertPlayButton f16635m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private TextView f16636n;

    public LinkedNativeViewControlPanel(Context context) {
        super(context);
        a(context);
    }

    public LinkedNativeViewControlPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        a(context);
    }

    public LinkedNativeViewControlPanel(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        a(context);
    }

    public static int a() {
        return R.drawable.hiad_linked_video_play;
    }

    private void a(Context context) {
        try {
            LayoutInflater.from(context).inflate(R.layout.hiad_linked_native_video_control_panel, this);
            this.f16633k = findViewById(R.id.hiad_linked_native_video_control_panel);
            this.f16626c = (ImageView) findViewById(R.id.hiad_linked_cb_sound);
            this.f16627d = (ImageView) findViewById(R.id.hiad_linked_cb_fullcreen);
            this.f16629f = (ImageView) findViewById(R.id.hiad_linked_restart);
            this.f16630g = (TextView) findViewById(R.id.hiad_linked_video_now_time);
            this.f16631h = (TextView) findViewById(R.id.hiad_linked_video_total_time);
            this.f16626c.setImageResource(dh.a(true, false));
            dh.a(this.f16626c);
            this.f16632i = findViewById(R.id.hiad_linked_pb_buffering);
            this.f16625b = (ImageView) findViewById(R.id.hiad_linked_btn_play_or_pause);
            this.j = (ImageView) findViewById(R.id.hiad_linked_preview_video);
            this.f16634l = findViewById(R.id.hiad_linked_non_wifi_alert);
            this.f16635m = (LinkedWifiAlertPlayButton) findViewById(R.id.hiad_linked_btn_non_wifi_play);
            d();
            this.f16636n = (TextView) findViewById(R.id.hiad_linked_non_wifi_alert_msg);
            this.f16628e = (SeekBar) (s.a(context).f() ? findViewById(R.id.hiad_linked_native_video_progress_hm) : findViewById(R.id.hiad_linked_native_video_progress));
            this.f16628e.setVisibility(0);
        } catch (RuntimeException unused) {
            lw.c(f16624a, "init RuntimeException");
        } catch (Exception e10) {
            lw.d(f16624a, "init".concat(e10.getClass().getSimpleName()));
        }
    }

    public static int b() {
        return R.drawable.hiad_linked_video_pause;
    }

    public static int c() {
        return R.drawable.hiad_linked_video_refresh;
    }

    public void a(boolean z10) {
        ImageView imageView = this.f16626c;
        if (imageView != null) {
            imageView.setVisibility(z10 ? 0 : 8);
        }
    }

    public void d() {
        c.a aVarA = this.f16635m.getStyle().a();
        this.f16635m.setTextColor(aVarA.f16642b);
        this.f16635m.setProgressDrawable(aVarA.f16641a);
    }

    public ImageView e() {
        return this.f16625b;
    }

    public ImageView f() {
        return this.f16626c;
    }

    public ImageView g() {
        return this.f16627d;
    }

    public SeekBar h() {
        return this.f16628e;
    }

    public ImageView i() {
        return this.f16629f;
    }

    public TextView j() {
        return this.f16630g;
    }

    public TextView k() {
        return this.f16631h;
    }

    public View l() {
        return this.f16632i;
    }

    public ImageView m() {
        return this.j;
    }

    public View n() {
        return this.f16634l;
    }

    public LinkedWifiAlertPlayButton o() {
        return this.f16635m;
    }

    public View p() {
        return this.f16633k;
    }

    public void setNonWifiAlertMsg(int i10) {
        TextView textView = this.f16636n;
        if (textView != null) {
            textView.setText(i10);
        }
    }

    public void setNonWifiAlertMsg(String str) {
        TextView textView = this.f16636n;
        if (textView != null) {
            textView.setText(str);
        }
    }
}
