package com.huawei.openalliance.ad.views;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.dq;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fo;
import com.huawei.hms.ads.fp;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.id;
import com.huawei.hms.ads.ip;
import com.huawei.hms.ads.jb;
import com.huawei.hms.ads.ka;
import com.huawei.hms.ads.kc;
import com.huawei.hms.ads.km;
import com.huawei.hms.ads.ko;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.beans.metadata.AdSource;
import com.huawei.openalliance.ad.beans.metadata.MetaData;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.inter.HiAd;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.aj;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes3.dex */
public class SmartScreenSplashView extends RelativeLayout implements ka, km {
    private AdSlotParam B;
    private com.huawei.openalliance.ad.inter.listeners.b C;
    protected ec Code;
    private jb D;
    private com.huawei.openalliance.ad.inter.listeners.a F;
    private int I;
    private SloganView L;
    private fs S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private View f20747a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private View f20748b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private kc f20749c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private TextView f20750d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private PPSCircleProgressBar f20751e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private PPSLabelView f20752f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private TextView f20753g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f20754h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RelativeLayout f20755i;
    private RelativeLayout j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f20756k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f20757l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final String f20758m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f20759n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f20760o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f20761p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f20762q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private a f20763r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private float f20764s;

    public static class a extends BroadcastReceiver {
        private WeakReference<kc> Code;

        public a(kc kcVar) {
            this.Code = new WeakReference<>(kcVar);
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            kc kcVar;
            if (intent == null || !"android.media.VOLUME_CHANGED_ACTION".equals(intent.getAction()) || (kcVar = this.Code.get()) == null || !(kcVar instanceof PPSVideoView)) {
                return;
            }
            ((PPSVideoView) kcVar).L();
        }
    }

    public SmartScreenSplashView(Context context) {
        super(context);
        this.I = 0;
        this.f20754h = 0;
        this.f20757l = 0;
        this.f20758m = "skip_btn_delay_id_" + hashCode();
        this.f20760o = false;
        this.f20761p = false;
        this.f20762q = 1;
        this.f20764s = 0.18f;
        Code(context);
    }

    public SmartScreenSplashView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.I = 0;
        this.f20754h = 0;
        this.f20757l = 0;
        this.f20758m = "skip_btn_delay_id_" + hashCode();
        this.f20760o = false;
        this.f20761p = false;
        this.f20762q = 1;
        this.f20764s = 0.18f;
        Code(context);
    }

    public SmartScreenSplashView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.I = 0;
        this.f20754h = 0;
        this.f20757l = 0;
        this.f20758m = "skip_btn_delay_id_" + hashCode();
        this.f20760o = false;
        this.f20761p = false;
        this.f20762q = 1;
        this.f20764s = 0.18f;
        Code(context);
    }

    private void Code(Context context) {
        V(context);
        this.Code = ec.Code(context.getApplicationContext());
        this.D = new ip(context.getApplicationContext(), this);
        this.f20757l = this.Code.ab();
    }

    private void Code(kc kcVar) {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.media.VOLUME_CHANGED_ACTION");
        if (this.f20763r == null) {
            this.f20763r = new a(kcVar);
        }
        getContext().registerReceiver(this.f20763r, intentFilter);
    }

    private void S() {
        if (this.f20750d == null || this.f20751e == null) {
            return;
        }
        int i10 = this.f20757l;
        if (i10 > 0) {
            ex.V("SmartScreenSplashView", "%d delay, skip btn show", Integer.valueOf(i10));
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.SmartScreenSplashView.1
                @Override // java.lang.Runnable
                public void run() {
                    if (SmartScreenSplashView.this.f20750d != null) {
                        ex.Code("SmartScreenSplashView", "skip hint show");
                        SmartScreenSplashView.this.f20750d.setVisibility(0);
                    }
                    if (SmartScreenSplashView.this.f20751e != null) {
                        ex.Code("SmartScreenSplashView", "coutDownView show");
                        SmartScreenSplashView.this.f20751e.setVisibility(0);
                    }
                    SmartScreenSplashView.this.f20761p = true;
                }
            }, this.f20758m, this.f20757l);
        } else {
            ex.V("SmartScreenSplashView", "direct show skip hint");
            this.f20761p = true;
            this.f20750d.setVisibility(0);
            this.f20751e.setVisibility(0);
        }
    }

    private void V(Context context) {
        View.inflate(context, w.e(context) ? R.layout.hiad_view_tv_splash_ad_elderly : R.layout.hiad_view_tv_splash_ad, this);
        this.f20755i = (RelativeLayout) findViewById(R.id.rl_splash_container);
        this.j = (RelativeLayout) findViewById(R.id.hiad_logo_container);
        this.f20750d = (TextView) findViewById(R.id.hiad_skip_text);
        this.f20751e = (PPSCircleProgressBar) findViewById(R.id.hiad_count_progress);
        this.f20752f = (PPSLabelView) findViewById(R.id.hiad_ad_label);
        this.f20753g = (TextView) findViewById(R.id.hiad_ad_source);
        setFocusable(true);
    }

    private void V(AdContentData adContentData) {
        MetaData metaDataS;
        if (adContentData == null) {
            return;
        }
        if (this.f20752f != null) {
            String strQ = adContentData.q();
            if (TextUtils.isEmpty(strQ)) {
                this.f20752f.setVisibility(8);
            } else {
                MetaData metaDataS2 = adContentData.S();
                if (metaDataS2 == null || AdSource.Code(metaDataS2.k()) == null) {
                    this.f20752f.setText(strQ);
                } else {
                    this.f20752f.V(AdSource.Code(metaDataS2.k()), strQ);
                }
                this.f20752f.setVisibility(0);
            }
        }
        if (this.f20753g == null || (metaDataS = adContentData.S()) == null) {
            return;
        }
        String strV = ax.V(metaDataS.D());
        if (TextUtils.isEmpty(strV)) {
            this.f20753g.setVisibility(8);
        } else {
            this.f20753g.setText(strV);
            this.f20753g.setVisibility(0);
        }
    }

    private void setVisibleAndBringToFont(View view) {
        if (view != null) {
            view.setVisibility(0);
            view.bringToFront();
        }
    }

    @Override // com.huawei.hms.ads.ka
    public Integer Code(AdContentData adContentData) {
        return null;
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(int i10) {
        fo foVarCode = fp.Code(i10, this);
        this.S = foVarCode;
        foVarCode.Code(this.C);
        this.S.Code(this.F);
        this.S.Code(this.I);
        this.S.V(this.f20756k);
        this.S.l();
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(int i10, int i11, String str, boolean z10, Integer num) {
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(int i10, boolean z10) {
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(View view) {
    }

    public void Code(View view, int i10) {
        this.f20748b = view;
        view.setVisibility(i10);
        this.f20754h = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.huawei.hms.ads.ka
    public void Code(kc kcVar, Integer num) {
        if (bb.D(getContext())) {
            ex.I("SmartScreenSplashView", "showAdView - activity finished, not add view");
            return;
        }
        if (kcVar == 0 || !(kcVar instanceof View)) {
            return;
        }
        View view = (View) kcVar;
        this.f20749c = kcVar;
        kcVar.setAudioFocusType(this.f20762q);
        Code(this.f20749c);
        ViewParent parent = view.getParent();
        if (parent == this.f20755i) {
            view.setVisibility(0);
            return;
        }
        if (parent != null && (parent instanceof ViewGroup)) {
            ex.V("SmartScreenSplashView", "showAdView, remove adView.");
            ((ViewGroup) parent).removeView(view);
        } else if (parent != null) {
            return;
        }
        setVisibleAndBringToFont(this.j);
        setVisibleAndBringToFont(this.f20748b);
        this.f20755i.addView(view, new RelativeLayout.LayoutParams(-1, -1));
        view.setVisibility(0);
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(ko koVar) {
        View view = this.f20747a;
        if (view != null) {
            view.setVisibility(0);
            new id(this.Code, koVar).V();
            return;
        }
        SloganView sloganView = this.L;
        if (sloganView != null) {
            sloganView.setSloganShowListener(koVar);
            this.L.Code();
            return;
        }
        ex.V("SmartScreenSplashView", "create default slogan");
        setSloganResId(R.drawable.hiad_default_slogan);
        SloganView sloganView2 = this.L;
        if (sloganView2 != null) {
            sloganView2.setSloganShowListener(koVar);
            this.L.Code();
        }
    }

    @Override // com.huawei.hms.ads.ka
    public void Code(AdContentData adContentData, int i10) {
        ex.Code("SmartScreenSplashView", "showLabelView and logo.");
        if (this.f20750d != null && this.f20751e != null) {
            if (adContentData != null && adContentData.S() != null && adContentData.k() == 9) {
                long j = adContentData.S().j();
                this.f20759n = j;
                this.f20751e.Code(0, ax.Code(Integer.valueOf((int) ((j * 1.0f) / 1000.0f))));
            }
            S();
        }
        if (this.j != null && this.f20748b != null) {
            ex.V("SmartScreenSplashView", "show logo, visibility: %s", Integer.valueOf(this.f20754h));
            this.j.addView(this.f20748b);
            this.f20748b.setVisibility(this.f20754h);
        }
        V(adContentData);
    }

    @Override // com.huawei.hms.ads.ka
    public void I(int i10) {
        ex.Code("SmartScreenSplashView", "update left time, total: %s, left: %s", Long.valueOf(this.f20759n), Integer.valueOf(i10));
        long j = this.f20759n;
        int iDoubleValue = j > 0 ? (int) ((1.0d - aj.Code(Double.valueOf(((double) ((i10 - 1) * 1000)) / j), 2, 4).doubleValue()) * 100.0d) : 0;
        if (iDoubleValue >= 100) {
            iDoubleValue = 100;
        }
        PPSCircleProgressBar pPSCircleProgressBar = this.f20751e;
        if (pPSCircleProgressBar != null) {
            pPSCircleProgressBar.Code(iDoubleValue, ax.Code(Integer.valueOf(i10)));
        }
    }

    @Override // com.huawei.hms.ads.ka
    public kc V(int i10) {
        if (i10 == 2) {
            return new PPSImageView(getContext());
        }
        if (i10 != 9) {
            return null;
        }
        PPSVideoView pPSVideoView = new PPSVideoView(getContext(), this.B.V(), 0, this.B.I(), 18);
        pPSVideoView.setHideSoundIcon(true);
        pPSVideoView.setIgnoreSoundCtrl(false);
        pPSVideoView.setStartVol(this.f20764s);
        return pPSVideoView;
    }

    @Override // com.huawei.hms.ads.ka
    public void V() {
        SloganView sloganView = this.L;
        if (sloganView != null) {
            sloganView.V();
        }
        View view = this.f20747a;
        if (view != null) {
            view.setVisibility(8);
        }
    }

    @Override // com.huawei.hms.ads.km
    public void destroyView() {
        ex.V("SmartScreenSplashView", "destroyView ");
        kc kcVar = this.f20749c;
        if (kcVar != null) {
            kcVar.destroyView();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        fs fsVar;
        ex.V("SmartScreenSplashView", "dispatchKeyEvent:" + keyEvent.getKeyCode() + ", " + keyEvent.getAction());
        if (this.f20761p && 4 == keyEvent.getKeyCode() && keyEvent.getAction() == 1 && (fsVar = this.S) != null) {
            fsVar.Code(0, 0);
        }
        return true;
    }

    public com.huawei.openalliance.ad.inter.listeners.b getAdListener() {
        return this.C;
    }

    @Override // com.huawei.hms.ads.ka
    public AdSlotParam getAdSlotParam() {
        AdSlotParam adSlotParam = this.B;
        if (adSlotParam != null) {
            adSlotParam.Code(18);
        }
        return this.B;
    }

    @Override // com.huawei.hms.ads.ka
    public int getAdType() {
        return 18;
    }

    @Override // com.huawei.hms.ads.ka
    public int getAudioFocusType() {
        return 0;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    public float getStartMaxVol() {
        return this.f20764s;
    }

    public String getUniqueId() {
        return null;
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        fs fsVar;
        ex.V("SmartScreenSplashView", "onKeyDown, keyCode: %s", Integer.valueOf(keyEvent.getKeyCode()));
        if (this.f20761p && 4 == keyEvent.getKeyCode() && keyEvent.getAction() == 1 && (fsVar = this.S) != null) {
            fsVar.Code(0, 0);
        }
        return false;
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
        ex.V("SmartScreenSplashView", "pauseView ");
        kc kcVar = this.f20749c;
        if (kcVar != null) {
            kcVar.pauseView();
        }
        if (getContext() != null) {
            try {
                if (this.f20763r != null) {
                    getContext().unregisterReceiver(this.f20763r);
                    this.f20763r = null;
                }
            } catch (Throwable th2) {
                ex.I("SmartScreenSplashView", "unregister err: %s", th2.getClass().getSimpleName());
            }
        }
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
        ex.V("SmartScreenSplashView", "resumeView ");
        kc kcVar = this.f20749c;
        if (kcVar != null) {
            kcVar.resumeView();
        }
    }

    public void setAdActionListener(com.huawei.openalliance.ad.inter.listeners.a aVar) {
        this.F = aVar;
        fs fsVar = this.S;
        if (fsVar != null) {
            fsVar.Code(aVar);
        }
    }

    public void setAdListener(com.huawei.openalliance.ad.inter.listeners.b bVar) {
        this.C = bVar;
        this.D.Code(bVar);
        fs fsVar = this.S;
        if (fsVar != null) {
            fsVar.Code(bVar);
        }
    }

    public void setAdSlotParam(AdSlotParam adSlotParam) {
        if (w.Code(getContext())) {
            int iB = com.huawei.openalliance.ad.utils.d.B(getContext(), adSlotParam.V());
            int iC = com.huawei.openalliance.ad.utils.d.C(getContext(), adSlotParam.V());
            adSlotParam.Z(iB);
            adSlotParam.B(iC);
            adSlotParam.I(8);
            adSlotParam.L(Integer.valueOf(this.I));
            adSlotParam.Z((Integer) 0);
            adSlotParam.B(Integer.valueOf((HiAd.Code(getContext()).isNewProcess() && com.huawei.openalliance.ad.utils.d.L(getContext())) ? 0 : 1));
            this.B = adSlotParam;
            com.huawei.openalliance.ad.inter.h hVarCode = com.huawei.openalliance.ad.inter.g.Code(getContext());
            if (hVarCode instanceof com.huawei.openalliance.ad.inter.g) {
                ((com.huawei.openalliance.ad.inter.g) hVarCode).I(adSlotParam);
            }
        }
    }

    public void setAudioFocusType(int i10) {
        this.f20762q = i10;
        kc kcVar = this.f20749c;
        if (kcVar != null) {
            kcVar.setAudioFocusType(i10);
        }
    }

    public void setLinkedSupportMode(int i10) {
        this.I = i10;
    }

    public void setLogo(View view) {
        Code(view, 0);
    }

    public void setSloganResId(int i10) {
        if (w.Code(getContext())) {
            if (bb.D(getContext())) {
                ex.I("SmartScreenSplashView", "setSloganResId - activity finished, not add view");
                return;
            }
            if (this.B == null) {
                throw new dq("Must invoke SplashAdView's setAdSlotParam method before invoke setSloganResId method");
            }
            if (this.L == null) {
                SloganView sloganView = new SloganView(getContext(), this.B.V(), i10, 18);
                this.L = sloganView;
                this.f20755i.addView(sloganView, new RelativeLayout.LayoutParams(-1, -1));
                this.L.V();
            }
        }
    }

    public void setSloganView(View view) {
        if (view != null) {
            this.f20747a = view;
            view.setVisibility(8);
        }
    }

    public void setStartMaxVol(float f10) {
        if (f10 >= 0.0f) {
            if (f10 <= 1.0f) {
                AudioManager audioManager = (AudioManager) getContext().getSystemService(MimeTypes.BASE_TYPE_AUDIO);
                int streamMaxVolume = audioManager.getStreamMaxVolume(3);
                int streamVolume = audioManager.getStreamVolume(3);
                ex.V("SmartScreenSplashView", "music max %s, current %s， maxVol： %s", Integer.valueOf(streamMaxVolume), Integer.valueOf(streamVolume), Float.valueOf(f10));
                float f11 = streamVolume;
                float f12 = streamMaxVolume * 1.0f * f10;
                float f13 = f11 * 1.0f >= f12 ? f12 / f11 : 1.0f;
                if (ex.Code()) {
                    ex.Code("SmartScreenSplashView", "maxVol end: %s", Float.valueOf(f13));
                }
                this.f20764s = f13;
                return;
            }
        }
        ex.I("SmartScreenSplashView", "valid max vol is from 0.0 to 1.0");
    }
}
