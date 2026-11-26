package com.huawei.openalliance.ad.ppskit.views;

import android.app.ActionBar;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nu;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.ym;
import com.huawei.openalliance.ad.ppskit.yv;
import java.util.Timer;
import java.util.TimerTask;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRewardWebView extends PPSWebView implements nu.a, ym {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f19328g = "PPSRewardWebView";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f19329h = "about:blank";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19330i = 72;
    private static final int j = 16;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f19331k = 14;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private nu f19332l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Timer f19333m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ProgressBar f19334n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private TextView f19335o;

    public static class a implements com.huawei.openalliance.ad.ppskit.k {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.k
        public void a() {
            lw.a(PPSRewardWebView.f19328g, "activity show callback");
            yv.a().a(true);
        }

        @Override // com.huawei.openalliance.ad.ppskit.k
        public void b() {
            lw.a(PPSRewardWebView.f19328g, "activity finish callback");
            yv.a().a(false);
        }
    }

    public class b extends WebChromeClient {
        private b() {
        }

        @Override // android.webkit.WebChromeClient
        public void onProgressChanged(WebView webView, int i10) {
            if (PPSRewardWebView.this.f19334n != null && PPSRewardWebView.this.f19335o != null) {
                if (i10 == 100) {
                    PPSRewardWebView.this.f19334n.setVisibility(8);
                    PPSRewardWebView.this.f19335o.setVisibility(8);
                } else {
                    if (PPSRewardWebView.this.f19334n.getVisibility() == 8) {
                        PPSRewardWebView.this.f19334n.setVisibility(0);
                    }
                    if (PPSRewardWebView.this.f19335o.getVisibility() == 8) {
                        PPSRewardWebView.this.f19335o.setVisibility(0);
                    }
                }
            }
            super.onProgressChanged(webView, i10);
        }
    }

    public static class c extends TimerTask {
        private c() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            yv.a().g();
            if (lw.a()) {
                lw.a(PPSRewardWebView.f19328g, "one mississippi, %d sec left", Integer.valueOf(yv.a().c()));
            }
        }
    }

    public PPSRewardWebView(Context context) {
        super(context);
    }

    public PPSRewardWebView(Context context, ActionBar actionBar, ContentRecord contentRecord, CustomEmuiActionBar.a aVar, boolean z10, boolean z11) {
        super(context, actionBar, contentRecord, aVar, z10, z11);
    }

    public PPSRewardWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSRewardWebView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    public PPSRewardWebView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
    }

    private void o() {
        if (yv.a().c() <= 0) {
            return;
        }
        lw.a(f19328g, "start timer for reward gain");
        Timer timer = new Timer();
        this.f19333m = timer;
        timer.schedule(new c(), 0L, 1000L);
    }

    public void a() {
        Context context = getContext();
        TextView textView = new TextView(context);
        this.f19335o = textView;
        textView.setId(R.id.trial_play_loading_text);
        this.f19335o.setText(R.string.hiad_loading_tips);
        this.f19335o.setTextSize(1, 14.0f);
        this.f19335o.setTextColor(context.getResources().getColor(R.color.hiad_50_percent_white));
        this.f19334n = new ProgressBar(context);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13);
        addView(this.f19335o, layoutParams);
        RelativeLayout.LayoutParams layoutParams2 = new RelativeLayout.LayoutParams(ay.a(context, 72.0f), ay.a(context, 72.0f));
        layoutParams2.setMargins(0, 0, 0, ay.a(context, 16.0f));
        layoutParams2.addRule(2, R.id.trial_play_loading_text);
        layoutParams2.addRule(13);
        addView(this.f19334n, layoutParams2);
        WebView webView = getWebView();
        if (webView != null) {
            webView.setWebChromeClient(new b());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void a(long j10, int i10) {
        lw.a(f19328g, "onViewShowEndRecord");
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSWebView
    public void b() {
        yv.a().a(this);
        this.f19332l = new nu(this, this);
        super.b();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void b(long j10, int i10) {
        lw.a(f19328g, "onViewPhysicalShowEnd");
        Timer timer = this.f19333m;
        if (timer != null) {
            timer.cancel();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void c() {
        lw.a(f19328g, "onViewShowStartRecord");
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void d() {
        lw.a(f19328g, "onViewPhysicalShowStart");
        o();
    }

    public void e() {
        WebView webView = getWebView();
        if (webView != null) {
            webView.loadUrl("about:blank");
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        lw.a(f19328g, "onAttachedToWindow");
        ComplianceActivity.a(new a());
        nu nuVar = this.f19332l;
        if (nuVar != null) {
            nuVar.e();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f19328g, "onDetachedFromWindow");
        ComplianceActivity.i();
        nu nuVar = this.f19332l;
        if (nuVar != null) {
            nuVar.f();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        nu nuVar = this.f19332l;
        if (nuVar != null) {
            nuVar.g();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void s() {
    }

    public void setWebViewBackgroundColor(int i10) {
        WebView webView = getWebView();
        if (webView != null) {
            webView.setBackgroundColor(i10);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void t() {
        if (lw.a()) {
            lw.a(f19328g, "onRewardTimeGained");
        }
        Timer timer = this.f19333m;
        if (timer != null) {
            timer.cancel();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void u() {
    }
}
