package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.TargetApi;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.dw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.in;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.RewardEvent;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mk;
import com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter;
import com.huawei.openalliance.ad.ppskit.mv;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nn;
import com.huawei.openalliance.ad.ppskit.nu;
import com.huawei.openalliance.ad.ppskit.pp;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sg;
import com.huawei.openalliance.ad.ppskit.sr;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ai;
import com.huawei.openalliance.ad.ppskit.utils.an;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bd;
import com.huawei.openalliance.ad.ppskit.utils.bf;
import com.huawei.openalliance.ad.ppskit.utils.bg;
import com.huawei.openalliance.ad.ppskit.utils.bn;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.openalliance.ad.ppskit.utils.ds;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.utils.y;
import com.huawei.openalliance.ad.ppskit.xz;
import com.huawei.openalliance.ad.ppskit.yf;
import com.huawei.openalliance.ad.ppskit.ym;
import com.huawei.openalliance.ad.ppskit.yp;
import com.huawei.openalliance.ad.ppskit.yv;
import com.huawei.openalliance.ad.ppskit.yx;
import com.huawei.openalliance.ad.ppskit.yy;
import com.huawei.openalliance.ad.ppskit.yz;
import com.huawei.openalliance.ad.ppskit.za;
import com.huawei.openalliance.ad.ppskit.zb;
import com.huawei.openalliance.ad.ppskit.zc;
import com.huawei.openalliance.ad.ppskit.zd;
import com.huawei.openalliance.ad.ppskit.ze;
import com.huawei.openalliance.ad.ppskit.zf;
import com.huawei.openalliance.ad.ppskit.zg;
import com.huawei.openalliance.ad.ppskit.zh;
import com.huawei.openalliance.ad.ppskit.zi;
import com.huawei.openalliance.ad.ppskit.zj;
import com.huawei.openalliance.ad.ppskit.zk;
import com.huawei.openalliance.ad.ppskit.zl;
import com.huawei.openalliance.ad.ppskit.zm;
import com.huawei.openalliance.ad.ppskit.zn;
import com.huawei.openalliance.ad.ppskit.zo;
import com.huawei.openalliance.ad.ppskit.zp;
import com.huawei.openalliance.ad.ppskit.zq;
import com.huawei.openalliance.ad.ppskit.zr;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRewardView extends AutoScaleSizeRelativeLayout implements com.huawei.openalliance.ad.ppskit.msgnotify.b, nn, nu.a, pp, yf, ym, yp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19270a = "PPSRewardView";
    private static final int aq = 32;
    private static final int ar = 16;
    private static final int as = 28;
    private static final int at = 14;
    private static final int au = 12;
    private static final int av = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final double f19271b = 0.5d;
    private PPSLabelView A;
    private ChoicesView B;
    private ProgressBar C;
    private PPSLabelSourceView D;
    private PPSRewardPopUpView E;
    private MaskingView F;
    private PPSRewardPopUpView G;
    private TextView H;
    private boolean I;
    private boolean J;
    private boolean K;
    private boolean L;
    private boolean M;
    private boolean N;
    private boolean O;
    private boolean P;
    private boolean Q;
    private boolean R;
    private boolean S;
    private boolean T;
    private boolean U;
    private boolean V;
    private boolean W;
    private VideoView.f aA;
    private final com.huawei.openalliance.ad.ppskit.download.local.base.e aB;
    private dw aC;
    private View.OnClickListener aD;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private boolean f19272aa;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private boolean f19273ab;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private boolean f19274ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private boolean f19275ad;

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private int f19276ae;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private int f19277af;

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private int f19278ag;

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private int f19279ah;
    private int ai;
    private long aj;
    private bg ak;
    private com.huawei.openalliance.ad.ppskit.inter.listeners.f al;
    private com.huawei.openalliance.ad.ppskit.inter.listeners.d am;
    private bf an;
    private VideoInfo ao;
    private String ap;
    private MaterialClickInfo aw;
    private boolean ax;
    private boolean ay;
    private nl az;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f19280c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private sr f19281d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.listeners.g f19282e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private nu f19283f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.data.c f19284g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ContentRecord f19285h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RewardVideoView f19286i;
    private TextView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ImageView f19287k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ImageView f19288l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ViewGroup f19289m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private PPSAppDetailTemplateView f19290n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private TextView f19291o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private RelativeLayout f19292p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private LinearLayout f19293q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private AlertDialog f19294r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private PPSRewardWebView f19295s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Dialog f19296t;
    private Dialog u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private PPSAppDetailView f19297v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private PPSAppDetailView f19298w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private PPSExpandButtonDetailView f19299x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private PPSRewardEndCardView f19300y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private TextView f19301z;

    public PPSRewardView(Context context) {
        super(context);
        this.f19294r = null;
        this.I = false;
        this.J = false;
        this.K = false;
        this.L = false;
        this.M = true;
        this.N = false;
        this.O = false;
        this.P = false;
        this.Q = false;
        this.R = false;
        this.S = true;
        this.T = false;
        this.U = true;
        this.V = true;
        this.W = true;
        this.f19272aa = false;
        this.f19273ab = false;
        this.f19274ac = false;
        this.f19275ad = true;
        this.f19277af = 1;
        this.f19279ah = -1;
        this.ai = 0;
        this.aj = -1L;
        this.ax = false;
        this.ay = false;
        this.az = new zl(this);
        this.aA = new zi(this);
        this.aB = new zn(this);
        this.aC = new zo(this);
        this.aD = new zm(this);
        a(context);
    }

    public PPSRewardView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19294r = null;
        this.I = false;
        this.J = false;
        this.K = false;
        this.L = false;
        this.M = true;
        this.N = false;
        this.O = false;
        this.P = false;
        this.Q = false;
        this.R = false;
        this.S = true;
        this.T = false;
        this.U = true;
        this.V = true;
        this.W = true;
        this.f19272aa = false;
        this.f19273ab = false;
        this.f19274ac = false;
        this.f19275ad = true;
        this.f19277af = 1;
        this.f19279ah = -1;
        this.ai = 0;
        this.aj = -1L;
        this.ax = false;
        this.ay = false;
        this.az = new zl(this);
        this.aA = new zi(this);
        this.aB = new zn(this);
        this.aC = new zo(this);
        this.aD = new zm(this);
        a(context);
    }

    public PPSRewardView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19294r = null;
        this.I = false;
        this.J = false;
        this.K = false;
        this.L = false;
        this.M = true;
        this.N = false;
        this.O = false;
        this.P = false;
        this.Q = false;
        this.R = false;
        this.S = true;
        this.T = false;
        this.U = true;
        this.V = true;
        this.W = true;
        this.f19272aa = false;
        this.f19273ab = false;
        this.f19274ac = false;
        this.f19275ad = true;
        this.f19277af = 1;
        this.f19279ah = -1;
        this.ai = 0;
        this.aj = -1L;
        this.ax = false;
        this.ay = false;
        this.az = new zl(this);
        this.aA = new zi(this);
        this.aB = new zn(this);
        this.aC = new zo(this);
        this.aD = new zm(this);
        a(context);
    }

    @TargetApi(21)
    public PPSRewardView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19294r = null;
        this.I = false;
        this.J = false;
        this.K = false;
        this.L = false;
        this.M = true;
        this.N = false;
        this.O = false;
        this.P = false;
        this.Q = false;
        this.R = false;
        this.S = true;
        this.T = false;
        this.U = true;
        this.V = true;
        this.W = true;
        this.f19272aa = false;
        this.f19273ab = false;
        this.f19274ac = false;
        this.f19275ad = true;
        this.f19277af = 1;
        this.f19279ah = -1;
        this.ai = 0;
        this.aj = -1L;
        this.ax = false;
        this.ay = false;
        this.az = new zl(this);
        this.aA = new zi(this);
        this.aB = new zn(this);
        this.aC = new zo(this);
        this.aD = new zm(this);
        a(context);
    }

    private void D() {
        try {
            if (s.a(this.f19280c).a(this.f19280c) || !dh.a(this.f19277af)) {
                return;
            }
            setRewardView((ViewGroup) findViewById(R.id.reward_layout));
            int iA = ay.a(getContext().getApplicationContext());
            lw.b(f19270a, "top:%s", Integer.valueOf(iA));
            getRewardView().setPadding(0, iA, 0, 0);
        } catch (Throwable th2) {
            q.e("adaptStatusBar error:", f19270a, th2);
        }
    }

    private void E() {
        if (I() && this.f19291o != null && getmInsreTemplate() == 3) {
            this.f19291o.setVisibility(8);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void F() {
        lw.b(f19270a, "initTemplateView");
        if (this.f19281d.a(this.f19285h)) {
            if ((getmInsreTemplate() != 3 && getmInsreTemplate() != 4 && getmInsreTemplate() != 5) || getRewardappDetailtemplate() == null || this.f19291o == null) {
                return;
            }
            getRewardappDetailtemplate().setVisibility(0);
            getRewardappDetailtemplate().setAdLandingData(this.f19285h);
            if (getRewardAd() == null || getRewardAd().y() == null || TextUtils.isEmpty(getRewardAd().y().getAppDesc())) {
                this.f19291o.setVisibility(4);
            } else {
                this.f19291o.setVisibility(0);
                this.f19291o.setText(getRewardAd().y().getAppDesc());
            }
            b(this.f19280c);
            E();
        }
    }

    private boolean G() {
        if (getRewardAd() == null) {
            return false;
        }
        return bn.c(getRewardAd().E());
    }

    private boolean H() {
        AppDownloadButton appDownloadButton;
        return G() && getAppDetailView() != null && (appDownloadButton = getAppDetailView().getAppDownloadButton()) != null && AppStatus.INSTALLED == appDownloadButton.e();
    }

    private boolean I() {
        return tf.d(getRewardAd().G()) == 2 || ay.h(this.f19280c);
    }

    private boolean J() {
        VideoInfo videoInfo = this.ao;
        if (videoInfo == null) {
            return false;
        }
        String videoDownloadUrl = videoInfo.getVideoDownloadUrl();
        boolean z10 = (de.i(videoDownloadUrl) && TextUtils.isEmpty(im.a(this.f19280c, aw.hs).d(getContext(), videoDownloadUrl))) ? false : true;
        if (z10 || !de.i(videoDownloadUrl)) {
            return z10;
        }
        boolean zD = d(videoDownloadUrl);
        lw.b(f19270a, "online video, isCached: %s", Boolean.valueOf(zD));
        return zD;
    }

    private void K() {
        Toast toastMakeText = Toast.makeText(getContext(), R.string.hiad_network_error, 0);
        toastMakeText.setGravity(17, 0, 0);
        toastMakeText.show();
    }

    private void L() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.12
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "onClose");
                if (PPSRewardView.this.getRewardPresenter() != null) {
                    PPSRewardView.this.getRewardPresenter().b();
                }
            }
        });
        zh.c();
    }

    private void M() {
        if (getCloseDialog() == null) {
            setCloseDialog(ai.a(getContext(), (String) null, getResources().getQuantityString(R.plurals.hiad_reward_close_dialog_message, yv.a().b(), Integer.valueOf(yv.a().b())), getResources().getString(R.string.hiad_reward_close_dialog_continue), getResources().getString(R.string.hiad_reward_close_dialog_close), new za(this)));
            getCloseDialog().setOnCancelListener(new zb(this));
        }
    }

    private void N() {
        this.j.setMaxWidth((int) (((double) dh.a(getContext(), dh.y(getContext()))) * f19271b));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void O() {
        this.j.setText(a(getVideoCountDownTime(), getRewardCountDownTime()));
        if (this.j.getVisibility() != 0) {
            this.j.setVisibility(0);
        }
    }

    private void P() {
        b("1");
    }

    private boolean Q() {
        ad();
        if (!this.W) {
            if (!U()) {
                return false;
            }
            b(true);
            return true;
        }
        setBottomViewVisibility(8);
        if (getEndCardView() != null) {
            getEndCardView().a();
        }
        R();
        this.O = true;
        return true;
    }

    private void R() {
        if (!this.f19274ac || TextUtils.isEmpty(getRewardAd().V())) {
            return;
        }
        this.F = new MaskingView(this.f19280c);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        RelativeLayout relativeLayout = this.f19292p;
        if (relativeLayout != null) {
            relativeLayout.addView(this.F, layoutParams);
        }
        LinearLayout linearLayout = this.f19293q;
        if (linearLayout != null) {
            linearLayout.bringToFront();
        }
        this.F.setOnClickListener(new zd(this));
    }

    private void S() {
        if (getRewardappDetailtemplate() != null) {
            getRewardappDetailtemplate().setVisibility(4);
        }
        TextView textView = this.f19291o;
        if (textView != null) {
            textView.setVisibility(4);
        }
        if (this.f19299x == null || !this.f19281d.a(this.f19285h)) {
            return;
        }
        if (getmInsreTemplate() == 4 || getmInsreTemplate() == 5) {
            this.f19299x.setExtraViewVisibility(0);
        }
    }

    private void T() {
        if (getRewardappDetailtemplate() != null) {
            getRewardappDetailtemplate().setVisibility(0);
        }
        TextView textView = this.f19291o;
        if (textView != null) {
            textView.setVisibility(0);
        }
        if (this.f19299x != null && this.f19281d.a(this.f19285h) && (getmInsreTemplate() == 4 || getmInsreTemplate() == 5)) {
            this.f19299x.setExtraViewVisibility(8);
        }
        E();
    }

    private boolean U() {
        return com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h) && !TextUtils.isEmpty(getRewardAd().V());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V() {
        if (!this.P && Q()) {
            this.P = true;
        }
        if (this.j != null) {
            if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) {
                O();
            } else {
                this.j.setVisibility(8);
            }
        }
        if (getMuteIcon() != null) {
            getMuteIcon().setVisibility(8);
        }
        if (getRewardVideoView() != null) {
            getRewardVideoView().i();
        }
        if (this.al == null || !B()) {
            return;
        }
        this.al.c();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void W() {
        ImageView imageView = this.f19288l;
        if (imageView == null || imageView.getVisibility() == 0) {
            return;
        }
        lw.b(f19270a, "showCloseBtn");
        this.f19288l.setVisibility(0);
    }

    private void X() {
        ImageView imageView = this.f19288l;
        if (imageView != null) {
            imageView.setVisibility(8);
        }
    }

    private void Y() {
        View viewFindViewById = findViewById(R.id.reward_content_area);
        viewFindViewById.setClickable(true);
        viewFindViewById.setOnTouchListener(new zg(this));
        if (getRewardappDetailtemplate() != null) {
            getRewardappDetailtemplate().setEnabled(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z() {
        lw.b(f19270a, "init pop-up");
        boolean zBz = af.a(this.f19280c).bz(getRewardAd().d());
        if (!tf.q(getRewardAd().G())) {
            lw.b(f19270a, "switch is off, skip init popup.");
            return;
        }
        if (bn.e(getRewardAd().E()) || getRewardAd().y() == null) {
            lw.b(f19270a, "appInfo is null or web, skip init popup");
            return;
        }
        setPopUpView(new PPSRewardPopUpView(getContext(), getOrientation()));
        getPopUpView().setAdPopupData(this.f19285h);
        getPopUpView().setPopUpClickListener(new zf(this, zBz));
        Y();
    }

    private String a(int i10, int i11) {
        Resources resources = getResources();
        if (!getRewardAd().C()) {
            if (i10 <= 0) {
                return resources.getQuantityString(R.plurals.hiad_reward_before_rw_time_countdown, i11, Integer.valueOf(i11));
            }
            Locale locale = Locale.ENGLISH;
            return a9.b.c(resources.getQuantityString(R.plurals.hiad_reward_countdown, i10, Integer.valueOf(i10)), " | ", resources.getQuantityString(R.plurals.hiad_reward_before_rw_time_countdown, i11, Integer.valueOf(i11)));
        }
        String string = resources.getString(R.string.hiad_reward_awarded_success);
        if (this.P && com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h) && getRewardAd().I() != null) {
            return getRewardAd().I();
        }
        if (i10 <= 0) {
            return string;
        }
        Locale locale2 = Locale.ENGLISH;
        return a9.b.c(resources.getQuantityString(R.plurals.hiad_reward_countdown, i10, Integer.valueOf(i10)), " | ", string);
    }

    private void a(int i10) {
        if (yv.a().d() == 0) {
            W();
        }
        int i11 = this.ai;
        if (i10 > i11) {
            this.ai = i11 + 1;
            yv.a().g();
        }
    }

    private void a(Context context) {
        try {
            this.f19280c = context.getApplicationContext();
            this.f19281d = new sg(context, this);
            this.f19283f = new nu(this, this);
        } catch (Throwable unused) {
            lw.c(f19270a, "init error");
        }
    }

    private void a(Context context, int i10, int i11, int i12) {
        View.inflate(context, i10, this);
        setRewardView((ViewGroup) findViewById(i11));
        getRewardView().setBackgroundColor(getResources().getColor(i12));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Context context, ContentRecord contentRecord) {
        PersistentMessageCenter.getInstance().a(context.getPackageName(), com.huawei.openalliance.ad.ppskit.download.app.d.f15301h, this);
        b(context, contentRecord);
        this.f19292p = (RelativeLayout) findViewById(R.id.reward_content_area);
        this.f19293q = (LinearLayout) findViewById(R.id.reward_close_container);
        this.j = (TextView) findViewById(R.id.reward_count_down);
        setMuteIcon((ImageView) findViewById(R.id.reward_mute_icon));
        this.f19288l = (ImageView) findViewById(R.id.reward_close);
        if (getRewardAd() == null || !getRewardAd().C()) {
            X();
        }
        setRewardVideoView((RewardVideoView) findViewById(R.id.reward_video_view));
        this.f19298w = (PPSAppDetailView) findViewById(R.id.reward_download_area);
        this.f19299x = (PPSExpandButtonDetailView) findViewById(R.id.reward_expand_button_download_area);
        this.D = (PPSLabelSourceView) findViewById(R.id.custom_ad_bg_layout);
        boolean zC = s.a(context).c();
        this.U = zC;
        boolean zA = ay.a(zC, contentRecord.bl(), contentRecord.bk());
        this.D.a(context, zA);
        this.D.a(this, contentRecord, zA);
        this.f19301z = this.D.getAdSource();
        this.A = this.D.getAdLabel();
        ChoicesView choicesView = (ChoicesView) findViewById(R.id.reward_why_this_ad);
        this.B = choicesView;
        if (this.U) {
            choicesView.setVisibility(8);
        }
        setBackgroundColor(-16777216);
        setUseRatioInMatchParentMode(false);
        getMuteIcon().setImageResource(dh.a(getmInsreTemplate(), true));
        getMuteIcon().setOnClickListener(this.aD);
        dh.a(getMuteIcon());
        this.f19288l.setOnClickListener(this.aD);
        this.f19295s = (PPSRewardWebView) findViewById(R.id.reward_webview);
        this.C = (ProgressBar) findViewById(R.id.reward_progress);
        N();
        this.H = (TextView) findViewById(R.id.trial_click_btn);
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(contentRecord)) {
            this.H.setVisibility(0);
            this.f19295s.setWebViewBackgroundColor(getResources().getColor(R.color.hiad_black));
            this.f19295s.a();
        } else {
            this.H.setVisibility(8);
        }
        if (this.f19281d.b(contentRecord)) {
            this.f19295s.setWebViewBackgroundColor(getResources().getColor(R.color.hiad_black));
            this.f19295s.a();
        }
        if (ay.h(context)) {
            this.H.setTextSize(1, 16.0f);
            this.H.setHeight(ay.a(context, 32.0f));
            this.H.setPadding(ay.a(context, 12.0f), 0, ay.a(context, 12.0f), 0);
            this.H.setBackgroundResource(R.drawable.hiad_trial_play_btn2);
        } else {
            this.H.setTextSize(1, 14.0f);
            this.H.setHeight(ay.a(context, 28.0f));
        }
        this.H.setOnClickListener(new zp(this));
        D();
    }

    private static void a(TextView textView, String str) {
        if (textView == null) {
            return;
        }
        if (TextUtils.isEmpty(str)) {
            textView.setVisibility(8);
        } else {
            textView.setVisibility(0);
            textView.setText(str);
        }
    }

    private void a(final AdContentData adContentData, final ContentRecord contentRecord, final String str, final String str2, final boolean z10, final int i10, final boolean z11) {
        lw.a(f19270a, "registerWrapper");
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.9
            @Override // java.lang.Runnable
            public void run() {
                try {
                    PPSRewardView.this.setRewardAd(new com.huawei.openalliance.ad.ppskit.inter.data.c(adContentData, str));
                    PPSRewardView.this.getRewardAd().a(i10);
                    PPSRewardView.this.getRewardAd().g(z11);
                    PPSRewardView.this.getRewardAd().h(contentRecord.aF());
                    PPSRewardView.this.f19285h = contentRecord;
                    PPSRewardView pPSRewardView = PPSRewardView.this;
                    pPSRewardView.a(pPSRewardView.getContext(), contentRecord);
                    PPSRewardView pPSRewardView2 = PPSRewardView.this;
                    pPSRewardView2.ao = pPSRewardView2.getRewardAd().D();
                    if (PPSRewardView.this.ao == null) {
                        lw.c(PPSRewardView.f19270a, "there is no video");
                        return;
                    }
                    PPSRewardView.this.ap = str2;
                    lw.b(PPSRewardView.f19270a, "register:" + PPSRewardView.this.getRewardAd().c());
                    PPSRewardView.this.a(str, str2);
                    PPSRewardView.this.F();
                    PPSRewardView.this.a(str, z10);
                    PPSRewardView.this.b(str, str2);
                    PPSRewardView.this.Z();
                    if (!PPSRewardView.this.U) {
                        if (PPSRewardView.this.getRewardAd() != null) {
                            String strS = PPSRewardView.this.getRewardAd().S();
                            String strT = PPSRewardView.this.getRewardAd().T();
                            if (!TextUtils.isEmpty(strS)) {
                                if (TextUtils.isEmpty(strT)) {
                                    PPSRewardView.this.B.a();
                                } else {
                                    PPSRewardView.this.B.setAdChoiceIcon(strT);
                                }
                            }
                        }
                        PPSRewardView.this.B.setOnClickListener(new yz(PPSRewardView.this));
                    }
                    if (PPSRewardView.this.al != null) {
                        PPSRewardView.this.al.a();
                    }
                    PPSRewardView.this.getRewardAd().d(true);
                } catch (Throwable unused) {
                    lw.d(PPSRewardView.f19270a, "refresh ui error");
                }
            }
        });
    }

    private void a(ContentRecord contentRecord) {
        getRewardVideoView().setVideoScaleMode(1);
        getRewardVideoView().setVideoBackgroundColor(getResources().getColor(R.color.hiad_black));
        getRewardVideoView().setBackgroundColor(getResources().getColor(R.color.hiad_black));
        if (!this.f19281d.a(contentRecord)) {
            getRewardVideoView().setAutoScaleResizeLayoutOnVideoSizeChange(false);
            return;
        }
        int i10 = getmInsreTemplate();
        if (i10 != 3 && i10 != 4 && i10 != 5) {
            getRewardVideoView().setAutoScaleResizeLayoutOnVideoSizeChange(false);
        } else {
            getRewardVideoView().setUnUseDefault(false);
            getRewardVideoView().setAutoScaleResizeLayoutOnVideoSizeChange(true);
        }
    }

    private void a(AppInfo appInfo) {
        if (appInfo == null || TextUtils.isEmpty(appInfo.getIconUrl()) || !this.f19281d.a(this.f19285h)) {
            return;
        }
        if (getmInsreTemplate() == 1 || getmInsreTemplate() == 3 || getmInsreTemplate() == 5) {
            getAppDetailView().a(new ImageView(getContext()), appInfo.getIconUrl(), new yy(this));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final VideoInfo videoInfo) {
        if (videoInfo == null) {
            return;
        }
        boolean zJ = J();
        if (zJ || cf.c(getContext())) {
            lw.b(f19270a, "video is cached or is wifi network");
            if (getRewardVideoView() != null) {
                getRewardVideoView().g();
                if (zJ) {
                    setNeedRemindData(false);
                }
                getRewardVideoView().a(true, x());
                return;
            }
            return;
        }
        if (!cf.e(getContext())) {
            K();
            return;
        }
        lw.b(f19270a, "video not cached, stop");
        setCanPlay(false);
        if (getRewardVideoView() != null) {
            getRewardVideoView().b();
        }
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.10
            @Override // java.lang.Runnable
            public void run() {
                if ((PPSRewardView.this.am == null || !PPSRewardView.this.am.a(videoInfo.getVideoFileSize())) && (PPSRewardView.this.getRewardAd() == null || PPSRewardView.this.getRewardAd().W())) {
                    PPSRewardView.this.e();
                } else {
                    lw.b(PPSRewardView.f19270a, "app has handled, do not pop up dialog");
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.10.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (PPSRewardView.this.getRewardVideoView() != null) {
                                PPSRewardView.this.getRewardVideoView().g();
                                PPSRewardView.this.setCanPlay(true);
                                PPSRewardView.this.setNeedRemindData(false);
                                PPSRewardView.this.getRewardVideoView().a(true, PPSRewardView.this.x());
                            }
                        }
                    });
                }
            }
        });
    }

    private void a(Long l10, Integer num, Integer num2) {
        if (getRewardAd() == null) {
            return;
        }
        boolean zA = com.huawei.openalliance.ad.ppskit.utils.e.a(getRewardAd().f(), num2);
        if (!getRewardAd().N() || (zA && !getRewardAd().g())) {
            if (getRewardPresenter() != null) {
                getRewardPresenter().a(l10.longValue(), num.intValue(), num2);
            }
            if (zA) {
                getRewardAd().b(true);
            }
            if (getRewardAd().N()) {
                return;
            }
            getRewardAd().f(true);
            zh.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:39:0x0177 A[PHI: r1
      0x0177: PHI (r1v23 java.util.List<com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo>) = 
      (r1v20 java.util.List<com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo>)
      (r1v18 java.util.List<com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo>)
     binds: [B:41:0x0191, B:38:0x0175] A[DONT_GENERATE, DONT_INLINE]] */
    public void a(String str, String str2) {
        ContentRecord contentRecord;
        lw.b(f19270a, "initContentView, interactionType:" + getRewardAd().E());
        if (this.f19281d.a(this.f19285h) && (getmInsreTemplate() == 4 || getmInsreTemplate() == 5)) {
            setAppDetailView(this.f19299x);
            this.f19299x.setExtraViewVisibility(8);
        } else {
            setAppDetailView(I() ? this.f19299x : this.f19298w);
            getAppDetailView().setBackgroundColor(getResources().getColor(R.color.hiad_90_percent_white));
        }
        getAppDetailView().setVisibility(0);
        setMute(getRewardAd().U());
        this.f19275ad = af.a(this.f19280c).bC(str);
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h) || this.f19281d.b(this.f19285h)) {
            this.f19275ad = false;
        }
        if (this.f19281d.b(this.f19285h)) {
            ((RelativeLayout.LayoutParams) this.f19292p.getLayoutParams()).addRule(2, R.id.reward_download_container);
        }
        m();
        PPSRewardWebView pPSRewardWebView = this.f19295s;
        if (pPSRewardWebView != null) {
            pPSRewardWebView.setVisibility(8);
            this.f19295s.setAdLandingPageData(this.f19285h);
            bg bgVar = new bg(getContext(), this.f19285h, getAppDetailView().getAppDownloadButton(), this.f19295s, this.aC);
            this.ak = bgVar;
            bgVar.a(1);
            this.f19295s.a(this.ak, aw.cR);
            this.f19295s.a(new bd(getContext(), this.f19285h), aw.cS);
            bf bfVar = new bf(getContext(), str, this.f19285h, this.f19295s);
            this.an = bfVar;
            this.f19295s.a(bfVar, aw.cT);
            if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h) && this.f19275ad) {
                this.f19295s.h();
                this.Q = true;
            }
            if (this.f19295s.getAppDownloadButton() != null) {
                this.f19295s.getAppDownloadButton().setCallerPackageName(str);
                this.f19295s.getAppDownloadButton().setSdkVersion(str2);
            }
        }
        if (bn.c(getRewardAd().E())) {
            this.f19285h.b(true);
            this.f19285h.c(true);
            com.huawei.openalliance.ad.ppskit.download.local.d.a().a(getRewardAd().y(), this.aB);
        } else {
            AppInfo appInfo = new AppInfo();
            appInfo.m(getRewardAd().I());
            List<ImageInfo> listL = getRewardAd().L();
            if (br.a(listL) || TextUtils.isEmpty(listL.get(0).getUrl())) {
                listL = getRewardAd().K();
                if (!br.a(listL)) {
                    appInfo.d(listL.get(0).getUrl());
                }
            } else {
                appInfo.d(listL.get(0).getUrl());
            }
            getAppDetailView().setAppRelated(false);
            this.f19285h.a(appInfo);
            this.f19272aa = true;
            if (getRewardAd().E() == 0) {
                getAppDetailView().c();
            }
        }
        getAppDetailView().setAppDetailClickListener(new zj(this));
        getAppDetailView().setNeedPerBeforDownload(true);
        if (getmInsreTemplate() == 1 || getmInsreTemplate() == 3 || getmInsreTemplate() == 4 || getmInsreTemplate() == 5) {
            getAppDetailView().setLoadAppIconSelf(false);
        }
        getAppDetailView().setAdLandingData(this.f19285h);
        getAppDetailView().setInterType(getRewardAd().E());
        a(this.f19301z, getRewardAd().j());
        ds.a(this.D);
        if (getAppDetailView().getAppDownloadButton() != null) {
            getAppDetailView().getAppDownloadButton().setCallerPackageName(str);
            getAppDetailView().getAppDownloadButton().setSdkVersion(str2);
        }
        a(this.f19285h.P());
        this.A.a(AdSource.a(getRewardAd().k()), getRewardAd().l());
        if (dh.a() && (contentRecord = this.f19285h) != null && "3".equalsIgnoreCase(contentRecord.aa())) {
            this.ax = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str, boolean z10) {
        lw.b(f19270a, "initVideoView");
        ip ipVarA = im.a(this.f19280c, aw.hs);
        String strD = ipVarA.d(getContext(), this.ao.getVideoDownloadUrl());
        String strC = ipVarA.c(getContext(), strD);
        int i10 = 1;
        if (lw.a()) {
            lw.a(f19270a, "videourl: %s fileCachedUri: %s path: %s", dp.a(this.ao.getVideoDownloadUrl()), dp.a(strD), dp.a(strC));
        }
        if (ao.c(strC)) {
            lw.b(f19270a, "change path to local");
            this.ao.a(strC);
            i10 = 0;
        }
        if (getRewardPresenter() != null) {
            getRewardPresenter().a(str, this.f19285h, i10);
        }
        nu nuVar = this.f19283f;
        if (nuVar != null) {
            nuVar.b(getRewardAd().t(), getRewardAd().u());
        }
        if (getRewardPresenter() != null) {
            getRewardPresenter().a(getRewardAd(), this.f19285h);
        }
        getRewardVideoView().setAudioFocusType(getRewardAd().Q());
        getRewardVideoView().a(this);
        getRewardVideoView().a(this.az);
        a(this.f19285h);
        getRewardVideoView().a(getRewardAd(), this.f19285h);
        getRewardVideoView().setVisibility(0);
        getRewardVideoView().a(this.aA);
        this.f19276ae = (int) getRewardAd().M();
        yv.a().a(this);
        a(0);
        if (z10) {
            a(this.ao);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(Dialog dialog) {
        return dialog != null && dialog.isShowing();
    }

    private void aa() {
        if (getWebPopUpView() == null) {
            setWebPopUpView(new PPSRewardPopUpView(getContext(), 0));
            getWebPopUpView().setPopUpClickListener(new zq(this));
            getWebPopUpView().getDialog().setOnCancelListener(new zr(this));
        }
    }

    private void ab() {
        ContentRecord contentRecord = this.f19285h;
        if (contentRecord == null) {
            return;
        }
        if (tf.z(contentRecord.T()) != 2) {
            lw.a(f19270a, "no need popup strategy %s.", Integer.valueOf(tf.z(this.f19285h.T())));
            return;
        }
        if (this.f19285h.P() == null || this.f19285h.aa() == null) {
            lw.a(f19270a, "app or pageType para error.");
            return;
        }
        if (!"1".equals(this.f19285h.aa()) && !"2".equals(this.f19285h.aa())) {
            lw.a(f19270a, "landing type no need pop.");
            return;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h)) {
            lw.a(f19270a, "not download related no need pop.");
            return;
        }
        long jF = this.f19285h.P().F();
        if (jF < 0) {
            lw.c(f19270a, "delay time error:%s", Long.valueOf(jF));
        } else {
            lw.b(f19270a, "show app download dialog start delayTime %s", Long.valueOf(jF));
            dn.a(new zc(this), jF);
        }
    }

    private boolean ac() {
        return (this.O || com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean ad() {
        PPSLabelView pPSLabelView = this.A;
        if (pPSLabelView == null || !pPSLabelView.b()) {
            return false;
        }
        this.A.a();
        return true;
    }

    private void b(int i10) {
        int i11;
        if (this.T && (i11 = this.f19279ah) >= 0) {
            this.aj = i10 - i11;
            this.T = false;
        }
        this.f19279ah = -1;
    }

    private void b(Context context) {
        if (ay.h(context)) {
            this.f19291o.setTextSize(1, 21.0f);
            if (getmInsreTemplate() == 3) {
                this.f19291o.setVisibility(8);
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) getRewardappDetailtemplate().getLayoutParams();
                layoutParams.setMargins(layoutParams.leftMargin, layoutParams.topMargin, layoutParams.rightMargin, layoutParams.bottomMargin - ((int) Cdo.a(context, 14)));
                getRewardappDetailtemplate().setLayoutParams(layoutParams);
                return;
            }
            if (getmInsreTemplate() == 4) {
                RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) getRewardappDetailtemplate().getLayoutParams();
                layoutParams2.setMargins(layoutParams2.leftMargin, layoutParams2.topMargin - ((int) Cdo.a(context, 8)), layoutParams2.rightMargin, layoutParams2.bottomMargin);
                getRewardappDetailtemplate().setLayoutParams(layoutParams2);
                RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) this.f19291o.getLayoutParams();
                layoutParams3.setMargins(layoutParams3.leftMargin, layoutParams3.topMargin, layoutParams3.rightMargin, layoutParams3.bottomMargin);
                this.f19291o.setLayoutParams(layoutParams3);
                return;
            }
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) getRewardappDetailtemplate().getLayoutParams();
            layoutParams4.setMargins(layoutParams4.leftMargin, layoutParams4.topMargin, layoutParams4.rightMargin, layoutParams4.bottomMargin + ((int) Cdo.a(context, 2)));
            getRewardappDetailtemplate().setLayoutParams(layoutParams4);
            RelativeLayout.LayoutParams layoutParams5 = (RelativeLayout.LayoutParams) this.f19291o.getLayoutParams();
            layoutParams5.setMargins(layoutParams5.leftMargin, layoutParams5.topMargin, layoutParams5.rightMargin, layoutParams5.bottomMargin);
            this.f19291o.setLayoutParams(layoutParams5);
        }
    }

    private void b(Context context, ContentRecord contentRecord) {
        setmInsreTemplate(this.f19281d.a(contentRecord, this.f19277af));
        lw.b(f19270a, "insreTemplate %s", Integer.valueOf(getmInsreTemplate()));
        int i10 = getmInsreTemplate();
        if (i10 == 1) {
            a(context, R.layout.hiad_reward_layout, R.id.reward_layout, R.color.hiad_emui_color_subbg);
            return;
        }
        if (i10 == 3) {
            a(context, R.layout.hiad_reward_layout3, R.id.reward_layout, R.color.hiad_emui_color_subbg);
            setRewardappDetailtemplate((PPSAppDetailTemplateView) findViewById(R.id.reward_app_detail_template));
            getRewardappDetailtemplate().setLoadAppIconSelf(false);
            this.f19291o = (TextView) findViewById(R.id.reward_app_detail_appdesc_template);
            return;
        }
        if (i10 == 4) {
            a(context, R.layout.hiad_reward_layout4, R.id.reward_layout, R.color.hiad_emui_color_subbg);
            setRewardappDetailtemplate((PPSAppDetailTemplateView) findViewById(R.id.reward_app_detail_template));
            this.f19291o = (TextView) findViewById(R.id.reward_app_detail_appdesc_template);
        } else {
            if (i10 != 5) {
                a(context, R.layout.hiad_reward_layout, R.id.reward_layout, R.color.hiad_black);
                return;
            }
            a(context, R.layout.hiad_reward_layout5, R.id.reward_layout, R.color.hiad_emui_color_subbg);
            setRewardappDetailtemplate((PPSAppDetailTemplateView) findViewById(R.id.reward_app_detail_template));
            getRewardappDetailtemplate().setLoadAppIconSelf(false);
            this.f19291o = (TextView) findViewById(R.id.reward_app_detail_appdesc_template);
        }
    }

    private void b(Integer num) {
        if (getRewardPresenter() != null) {
            if (num == null) {
                num = 7;
            }
            getRewardPresenter().a(this.ap, num.intValue(), getClickInfo());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str, String str2) {
        boolean zJ = tf.j(getRewardAd().G());
        this.W = zJ;
        if (!zJ) {
            lw.b(f19270a, "switch is off, skip init endCard.");
            return;
        }
        if (getRewardAd().E() == 0) {
            this.W = false;
            lw.b(f19270a, "display type, skip init endCard.");
            return;
        }
        if (!bn.e(getRewardAd().E()) && getRewardAd().y() == null) {
            this.W = false;
            lw.b(f19270a, "appInfo is null, skip init endCard.");
            return;
        }
        boolean zBB = af.a(this.f19280c).bB(str);
        this.f19274ac = zBB;
        lw.b(f19270a, "init endCard, showMasking: %s", Boolean.valueOf(zBB));
        setEndCardView(new PPSRewardEndCardView(getContext(), getOrientation()));
        if (bn.e(getRewardAd().E())) {
            this.f19300y.setAppRelated(false);
        }
        getEndCardView().setInterType(getRewardAd().E());
        getEndCardView().setAdLandingPageData(this.f19285h);
        if (getEndCardView().getDownloadButton() != null) {
            getEndCardView().getDownloadButton().setCallerPackageName(str);
            getEndCardView().getDownloadButton().setSdkVersion(str2);
        }
        getEndCardView().setEndCardClickListener(new zk(this, str));
        getEndCardView().setMobileDataNeedRemind(getRewardAd().W());
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule(13);
        this.f19292p.addView(getEndCardView(), layoutParams);
        getEndCardView().b();
    }

    private boolean b(String str, int i10, int i11) {
        if (getRewardVideoView() == null) {
            return false;
        }
        if (!de.i(str) || i11 == -4) {
            return getRewardVideoView().a(i10, x(), i11);
        }
        return false;
    }

    private void c(long j, int i10) {
        if (getRewardAd() == null || this.J || j <= getRewardAd().t()) {
            return;
        }
        this.J = true;
        a(Long.valueOf(j), Integer.valueOf(i10), (Integer) null);
    }

    private boolean d(String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        return new mv(new mk(this.f19280c), new in(this.f19280c, aw.hr)).b(str);
    }

    private int getRewardCountDownTime() {
        return yv.a().c();
    }

    private int getVideoCountDownTime() {
        int i10;
        if (!this.P && (i10 = (this.f19276ae / 1000) - this.ai) >= 0) {
            return i10;
        }
        return 0;
    }

    private void setAppDetailViewType(int i10) {
        if (getAppDetailView() != null) {
            getAppDetailView().setDetailViewType(i10);
        }
    }

    public boolean A() {
        return this.f19273ab;
    }

    public boolean B() {
        return this.L;
    }

    public boolean C() {
        return this.I;
    }

    public void a() {
        if (!ac() || getAppDetailView() == null) {
            return;
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.1
            @Override // java.lang.Runnable
            public void run() {
                PPSAppDetailView appDetailView;
                int i10;
                if (PPSRewardView.this.P && "4".equals(PPSRewardView.this.f19285h.aa())) {
                    appDetailView = PPSRewardView.this.getAppDetailView();
                    i10 = 8;
                } else {
                    appDetailView = PPSRewardView.this.getAppDetailView();
                    i10 = 0;
                }
                appDetailView.setVisibility(i10);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void a(long j, int i10) {
        c(this.aj, i10);
    }

    public void a(ContentRecord contentRecord, String str, String str2, boolean z10, int i10, boolean z11) {
        if (getRewardAd() != null) {
            lw.c(f19270a, "has been registered");
            return;
        }
        lw.b(f19270a, "register om");
        AdContentData adContentDataA = AdContentData.a(getContext(), contentRecord);
        a(adContentDataA, contentRecord, str, str2, z10, i10, z11);
        zh.a(this, adContentDataA, getContext());
    }

    public void a(MaterialClickInfo materialClickInfo) {
        if (TextUtils.isEmpty(getRewardAd().V())) {
            lw.b(f19270a, "on download dialog clicked, landing page url is empty.");
            return;
        }
        b(true);
        setShowLpBeforeEnd(true);
        if (!this.K) {
            a(Long.valueOf(getRewardAd().t()), Integer.valueOf(getRewardAd().u()), (Integer) 1);
        }
        if (getRewardPresenter() != null) {
            getRewardPresenter().a(21, materialClickInfo);
        }
        c(false);
        W();
        getMuteIcon().setVisibility(8);
        this.j.setVisibility(8);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yf
    public void a(final RewardEvent rewardEvent) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.5
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "onEvent:" + rewardEvent.a());
                if (RewardEvent.CLOSE != rewardEvent || PPSRewardView.this.ad()) {
                    return;
                }
                PPSRewardView.this.a(false);
            }
        });
    }

    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.d dVar) {
        if (dVar == null) {
            return;
        }
        this.am = dVar;
        if (getAppDetailView() != null) {
            getAppDetailView().setOnNonWifiDownloadListener(dVar);
        }
        if (getEndCardView() != null) {
            getEndCardView().setOnNonWifiDownloadListener(dVar);
        }
    }

    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.f fVar) {
        if (fVar == null) {
            return;
        }
        this.al = fVar;
    }

    public void a(com.huawei.openalliance.ad.ppskit.inter.listeners.g gVar) {
        if (getRewardPresenter() != null) {
            getRewardPresenter().a(gVar);
        }
        this.f19282e = gVar;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0075  */
    /* JADX WARN: Code duplicated, block: B:18:0x007e  */
    /* JADX WARN: Code duplicated, block: B:21:0x0096  */
    /* JADX WARN: Code duplicated, block: B:23:? A[RETURN, SYNTHETIC] */
    public void a(xz xzVar) {
        com.huawei.openalliance.ad.ppskit.inter.listeners.f fVar;
        String str;
        lw.b(f19270a, "onClick, isAppRelated:" + xzVar.a() + ", isHandled:" + xzVar.b() + ", destination:" + xzVar.c());
        an.b();
        getRewardAd().c(true);
        if (!"web".equals(xzVar.c()) || getRewardAd().E() == 0) {
            str = ("app".equals(xzVar.c()) || "harmonyService".equals(xzVar.c())) ? "4" : "2";
            fVar = this.al;
            if (fVar != null) {
                fVar.b();
            }
            if (getRewardAd() != null) {
                a((Integer) 1, getRewardAd().t());
            }
            zh.a();
            if (xzVar.b()) {
            }
            b(xzVar.d());
        }
        b(str);
        fVar = this.al;
        if (fVar != null) {
            fVar.b();
        }
        if (getRewardAd() != null) {
            a((Integer) 1, getRewardAd().t());
        }
        zh.a();
        if (xzVar.b()) {
            b(xzVar.d());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yf
    public void a(Integer num) {
        if (this.f19283f != null) {
            a(Long.valueOf(System.currentTimeMillis() - this.f19283f.d()), Integer.valueOf(this.f19283f.c()), num);
        }
    }

    public void a(Integer num, long j) {
        if (this.f19283f != null) {
            a(Long.valueOf(j), Integer.valueOf(this.f19283f.c()), num);
        }
    }

    public void a(String str) {
        if (getRewardAd() == null || this.f19280c == null || getPopUpView() == null || TextUtils.isEmpty(str)) {
            lw.c(f19270a, "invalid parameter");
        } else {
            PPSRewardPopUpView.a(this.f19280c, str, this.f19285h);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10) {
        com.huawei.openalliance.ad.ppskit.inter.listeners.g gVar;
        lw.b(f19270a, "onSegmentMediaStart:" + dp.a(str));
        ProgressBar progressBar = this.C;
        if (progressBar != null) {
            progressBar.setVisibility(8);
        }
        if (!this.T && (gVar = this.f19282e) != null) {
            gVar.a();
        }
        this.T = true;
        setVideoHasPlay(true);
        this.f19279ah = i10;
        O();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10, int i11) {
        int i12;
        if (B()) {
            return;
        }
        boolean z10 = this.T;
        if (!z10 && this.f19279ah < 0) {
            this.f19279ah = i11;
            this.T = true;
        } else if (z10 && (i12 = this.f19279ah) >= 0) {
            long j = i11 - i12;
            this.aj = j;
            nu nuVar = this.f19283f;
            if (nuVar != null) {
                c(j, nuVar.c());
            }
            if (getRewardPresenter() != null) {
                getRewardPresenter().a(this.f19280c, i11, this.f19276ae);
            }
        }
        if (getRewardPresenter() != null && getRewardPresenter().a(str, i11)) {
            lw.c(f19270a, "play localFile timeout.");
            a(str, i11, -5, -1);
            return;
        }
        int i13 = this.f19276ae;
        if (i11 > i13 && i13 > 0) {
            i11 = i13;
        }
        int i14 = i11 / 1000;
        lw.a(f19270a, "onSegmentProgress: %d, originTime: %d", Integer.valueOf(i14), Integer.valueOf(i11));
        a(i14);
        if (i11 >= this.f19276ae) {
            lw.b(f19270a, "time countdown finish, manually stop");
            if (getRewardVideoView() != null) {
                getRewardVideoView().setVideoFinish(true);
                d(str, i11);
                getRewardVideoView().b();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void a(String str, int i10, int i11, int i12) {
        lw.c(f19270a, "onSegmentMediaError:" + dp.a(str) + ", playTime:" + i10 + ",errorCode:" + i11 + ",extra:" + i12);
        if (b(str, i10, i11)) {
            lw.b(f19270a, "switch to online play.");
            getRewardPresenter().c(str);
            return;
        }
        TextView textView = this.j;
        if (textView != null && i11 != -3) {
            textView.setVisibility(8);
        }
        W();
        this.R = true;
        b(i10);
        com.huawei.openalliance.ad.ppskit.inter.listeners.f fVar = this.al;
        if (fVar != null) {
            fVar.a(i11, i12);
        }
        if (i11 == -3) {
            lw.b(f19270a, "stream cache error.");
            if (getRewardPresenter() != null) {
                getRewardPresenter().d();
                getRewardPresenter().b(i10, i11);
            }
        }
        if (i11 == -2) {
            lw.b(f19270a, "data exceed max limit");
            if (getRewardPresenter() != null) {
                getRewardPresenter().d();
                getRewardPresenter().b(i10, i11);
            }
            if (getRewardVideoView() != null) {
                getRewardVideoView().b();
            }
        }
        if (cf.e(getContext())) {
            return;
        }
        K();
    }

    @Override // com.huawei.openalliance.ad.ppskit.msgnotify.b
    public void a(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            lw.b(f19270a, "msgName or msgData is empty!");
            return;
        }
        lw.a(f19270a, "onMessageNotify msgName:%s", str);
        try {
            String action = intent.getAction();
            lw.a(f19270a, "appRe action: %s", action);
            if (action.equals(com.huawei.openalliance.ad.ppskit.download.app.d.f15301h)) {
                b("4");
            }
        } catch (IllegalStateException e10) {
            lw.c(f19270a, "appRe ".concat(e10.getClass().getSimpleName()));
        } catch (Exception e11) {
            com.applovin.impl.mediation.ads.d.e(e11, "appRe ", f19270a);
        }
    }

    public void a(boolean z10) {
        ProgressBar progressBar;
        ((PPSRewardActivity) getContext()).setRequestedOrientation(this.f19277af);
        setAppDetailViewType(0);
        if (z10) {
            if (y()) {
                a((Integer) 3);
            }
            k();
            return;
        }
        if (C()) {
            setShowLpBeforeEnd(false);
            if (getRewardVideoView() != null) {
                getRewardVideoView().setVisibility(0);
            }
            T();
            PPSRewardWebView pPSRewardWebView = this.f19295s;
            if (pPSRewardWebView != null) {
                pPSRewardWebView.setVisibility(8);
                this.P = false;
            }
            if (!this.R && (getRewardAd() == null || !getRewardAd().C())) {
                X();
            }
            if (!this.T && !this.R && (progressBar = this.C) != null) {
                progressBar.setVisibility(0);
            }
            if (getMuteIcon() != null) {
                getMuteIcon().setVisibility(0);
            }
            q();
            if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) {
                this.H.setVisibility(0);
                this.f19295s.e();
            }
            if (this.f19281d.b(this.f19285h)) {
                this.f19295s.e();
            }
            setBottomViewVisibility(0);
            return;
        }
        if (!cf.e(getContext()) && !J()) {
            k();
            return;
        }
        if (getRewardAd().C()) {
            if (this.P || !(this.W || U())) {
                k();
                return;
            } else {
                p();
                V();
                return;
            }
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h) || !this.P) {
            p();
            M();
            return;
        }
        PPSRewardWebView pPSRewardWebView2 = this.f19295s;
        if (pPSRewardWebView2 != null) {
            pPSRewardWebView2.setVisibility(8);
            this.P = false;
            this.f19295s.e();
        }
        if (getRewardVideoView() != null) {
            getRewardVideoView().setVisibility(0);
        }
        q();
        getMuteIcon().setVisibility(0);
        this.H.setVisibility(0);
        setBottomViewVisibility(0);
        T();
    }

    public void b() {
        if (getRewardPresenter() != null) {
            getRewardPresenter().a();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void b(long j, int i10) {
        if (!this.K) {
            this.K = true;
            if (getRewardPresenter() != null) {
                getRewardPresenter().a(j, i10, B() ? this.ao.getVideoDuration() : getRewardVideoView().getPlayedTime(), B() ? 100 : getRewardVideoView().getPlayedProgress());
            }
        }
        ad();
    }

    public void b(String str) {
        TextView textView;
        if (getRewardAd() == null || TextUtils.isEmpty(str)) {
            lw.c(f19270a, "invalid status");
            return;
        }
        StringBuilder sbB = androidx.appcompat.app.r.b("notifyReward, condition:", str, ", ad condition:");
        sbB.append(getRewardAd().O());
        lw.b(f19270a, sbB.toString());
        if (getRewardAd().C()) {
            return;
        }
        if ("1".equals(str) || str.equals(getRewardAd().O()) || "-1".equals(str)) {
            lw.a(f19270a, "Rewarded");
            com.huawei.openalliance.ad.ppskit.inter.listeners.f fVar = this.al;
            if (fVar != null) {
                fVar.e();
                getRewardAd().e(true);
            }
            if ("-1".equals(str) && (textView = this.j) != null) {
                textView.setVisibility(8);
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.6
                @Override // java.lang.Runnable
                public void run() {
                    PPSRewardView.this.W();
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void b(String str, int i10) {
        lw.b(f19270a, "onSegmentMediaPause:" + dp.a(str));
        b(i10);
    }

    public void b(boolean z10) {
        ProgressBar progressBar;
        setAppDetailViewType(1);
        PPSRewardWebView pPSRewardWebView = this.f19295s;
        if (pPSRewardWebView != null) {
            if (!this.f19275ad) {
                pPSRewardWebView.h();
                this.Q = true;
                this.f19295s.f();
            }
            if (!this.T && (progressBar = this.C) != null) {
                progressBar.setVisibility(8);
            }
            if (z10) {
                b("2");
            }
            getRewardVideoView().setVisibility(4);
            S();
            this.f19295s.setVisibility(0);
            bg bgVar = this.ak;
            if (bgVar != null) {
                bgVar.a(false);
            }
            this.f19295s.setRealOpenTime(System.currentTimeMillis());
            this.P = true;
            this.H.setVisibility(8);
        }
        if ("1".equals(getRewardAd().H()) && tf.g(getRewardAd().G())) {
            getAppDetailView().setVisibility(8);
        }
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) {
            setBottomViewVisibility(8);
            getMuteIcon().setVisibility(8);
            O();
            ((PPSRewardActivity) getContext()).setRequestedOrientation(1);
        }
        if (this.f19281d.b(this.f19285h)) {
            ((PPSRewardActivity) getContext()).setRequestedOrientation(1);
        }
        if (this.ax) {
            this.ax = false;
            Toast.makeText(getContext(), R.string.hiad_third_party_page_hint, 0).show();
        }
        ab();
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void c() {
        this.f19279ah = -1;
        this.T = false;
    }

    public void c(String str) {
        if (!com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) {
            setBottomViewVisibility(0);
        }
        getEndCardView().b();
        this.O = false;
        this.W = false;
        Q();
        if (af.a(this.f19280c).bx(str) && U() && getRewardPresenter() != null) {
            getRewardPresenter().a(20, getClickInfo());
            setClickInfo(null);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void c(String str, int i10) {
        lw.b(f19270a, "onSegmentMediaStop:" + dp.a(str));
        if (B()) {
            return;
        }
        b(i10);
    }

    public void c(boolean z10) {
        if (getAdDialog() != null) {
            getAdDialog().dismiss();
            if (z10) {
                q();
            }
            setAdDialog(null);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nu.a
    public void d() {
        this.J = false;
        this.K = false;
        this.f19281d.a(this);
        if (this.f19295s != null && com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h) && this.Q) {
            this.f19295s.f();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.nn
    public void d(String str, int i10) {
        lw.b(f19270a, "onSegmentMediaCompletion:" + dp.a(str));
        if (B()) {
            return;
        }
        setVideoComplete(true);
        b(i10);
        b("-1");
        V();
        if (getRewardPresenter() != null) {
            long j = i10;
            getRewardPresenter().a(this.f19280c, j, j);
        }
    }

    public void d(boolean z10) {
        AppDownloadButton appDownloadButton;
        bg bgVar;
        if ((z10 && !tf.u(this.f19285h.T())) || z() || (appDownloadButton = getAppDetailView().getAppDownloadButton()) == null || appDownloadButton.h()) {
            return;
        }
        if ((com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h) && this.P) || A() || appDownloadButton.getStatus() != AppStatus.DOWNLOAD) {
            return;
        }
        setConfirmDialogShow(true);
        if (!z10 && (bgVar = this.ak) != null) {
            if (bgVar.a()) {
                return;
            }
            this.ak.a(true);
            setDialogHasShown(true);
        }
        aa();
        getWebPopUpView().setAdPopupData(this.f19285h);
        getWebPopUpView().a();
        if (getRewardPresenter() != null) {
            getRewardPresenter().b(am.bk);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iA = y.a(motionEvent);
            if (iA == 0) {
                setClickInfo(y.a(this, motionEvent));
                if (getEndCardView() != null && getEndCardView().getVisibility() == 0) {
                    getEndCardView().setButtonClickInfo(getClickInfo());
                }
            }
            if (1 == iA) {
                y.a(this, motionEvent, null, getClickInfo());
                if (getEndCardView() != null && getEndCardView().getVisibility() == 0) {
                    getEndCardView().setButtonClickInfo(getClickInfo());
                }
            }
        } catch (Throwable th2) {
            lw.c(f19270a, "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void e() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.11
            @Override // java.lang.Runnable
            public void run() {
                PPSRewardView pPSRewardView = PPSRewardView.this;
                if (pPSRewardView.a(pPSRewardView.getNonwifiDialog())) {
                    lw.a(PPSRewardView.f19270a, "NonWifiDialog already shown.");
                    return;
                }
                lw.b(PPSRewardView.f19270a, "pop up dialog");
                Resources resources = PPSRewardView.this.getResources();
                String string = resources.getString(R.string.hiad_consume_data_to_play_video_no_data_size);
                String string2 = resources.getString(R.string.hiad_reward_close_dialog_continue);
                String string3 = resources.getString(R.string.hiad_reward_close_dialog_close);
                PPSRewardView pPSRewardView2 = PPSRewardView.this;
                pPSRewardView2.setNonwifiDialog(ai.a(pPSRewardView2.getContext(), "", string, string2, string3, new ze(PPSRewardView.this)));
                PPSRewardView.this.getNonwifiDialog().setCancelable(false);
            }
        });
    }

    public void f() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.13
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "manual play()");
                if (PPSRewardView.this.getRewardAd() != null) {
                    PPSRewardView pPSRewardView = PPSRewardView.this;
                    pPSRewardView.a(pPSRewardView.getRewardAd().D());
                }
            }
        });
    }

    public void g() {
        this.al = null;
    }

    public AlertDialog getAdDialog() {
        return this.f19294r;
    }

    public PPSAppDetailView getAppDetailView() {
        return this.f19297v;
    }

    public bf getAppointJs() {
        return this.an;
    }

    public MaterialClickInfo getClickInfo() {
        return this.aw;
    }

    public Dialog getCloseDialog() {
        return this.f19296t;
    }

    public PPSRewardEndCardView getEndCardView() {
        return this.f19300y;
    }

    public ImageView getMuteIcon() {
        return this.f19287k;
    }

    public Dialog getNonwifiDialog() {
        return this.u;
    }

    @Override // com.huawei.openalliance.ad.ppskit.pp
    public View getOpenMeasureView() {
        return this;
    }

    public int getOrientation() {
        return this.f19277af;
    }

    public PPSRewardPopUpView getPopUpView() {
        return this.E;
    }

    public com.huawei.openalliance.ad.ppskit.inter.data.c getRewardAd() {
        return this.f19284g;
    }

    public sr getRewardPresenter() {
        return this.f19281d;
    }

    public RewardVideoView getRewardVideoView() {
        return this.f19286i;
    }

    public ViewGroup getRewardView() {
        return this.f19289m;
    }

    public PPSAppDetailTemplateView getRewardappDetailtemplate() {
        return this.f19290n;
    }

    public PPSRewardPopUpView getWebPopUpView() {
        return this.G;
    }

    public WebSettings getWebViewSettings() {
        PPSRewardWebView pPSRewardWebView = this.f19295s;
        if (pPSRewardWebView != null) {
            return pPSRewardWebView.getSettings();
        }
        return null;
    }

    public int getmInsreTemplate() {
        return this.f19278ag;
    }

    public void h() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.14
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "muteSound");
                PPSRewardView.this.setMute(true);
                if (PPSRewardView.this.getRewardVideoView() != null) {
                    PPSRewardView.this.getRewardVideoView().d();
                    if (PPSRewardView.this.getRewardPresenter() != null) {
                        PPSRewardView.this.getRewardPresenter().b(true);
                    }
                }
            }
        });
    }

    public void i() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.15
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "unmuteSound");
                PPSRewardView.this.setMute(false);
                if (PPSRewardView.this.getRewardVideoView() != null) {
                    PPSRewardView.this.getRewardVideoView().e();
                    if (PPSRewardView.this.getRewardPresenter() != null) {
                        PPSRewardView.this.getRewardPresenter().b(false);
                    }
                }
            }
        });
    }

    public void j() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.3
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "stopView");
                if (PPSRewardView.this.f19295s == null || PPSRewardView.this.f19285h == null || !PPSRewardView.this.Q || !bn.d(PPSRewardView.this.f19285h.x())) {
                    return;
                }
                PPSRewardView.this.f19295s.g();
            }
        });
    }

    public void k() {
        L();
        com.huawei.openalliance.ad.ppskit.inter.listeners.f fVar = this.al;
        if (fVar != null) {
            fVar.d();
        }
        if (getRewardPresenter() != null) {
            getRewardPresenter().a(true);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void l() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.4
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "destroyView");
                if (PPSRewardView.this.getRewardAd() != null && PPSRewardView.this.getRewardAd().y() != null) {
                    com.huawei.openalliance.ad.ppskit.download.local.d.a().b(PPSRewardView.this.getRewardAd().y(), PPSRewardView.this.aB);
                }
                if (PPSRewardView.this.getRewardVideoView() != null) {
                    PPSRewardView.this.getRewardVideoView().b();
                    PPSRewardView.this.getRewardVideoView().l();
                }
                if (PPSRewardView.this.f19295s != null) {
                    PPSRewardView.this.f19295s.k();
                }
                if (PPSRewardView.this.getCloseDialog() != null) {
                    if (PPSRewardView.this.getCloseDialog().isShowing()) {
                        PPSRewardView.this.getCloseDialog().dismiss();
                    }
                    PPSRewardView.this.setCloseDialog(null);
                }
                if (PPSRewardView.this.getAdDialog() != null) {
                    if (PPSRewardView.this.getAdDialog().isShowing() && PPSRewardView.this.getPopUpView() != null) {
                        PPSRewardView.this.getPopUpView().b();
                    }
                    PPSRewardView.this.setAdDialog(null);
                }
                zh.c();
            }
        });
        PersistentMessageCenter.getInstance().b(this.f19280c.getPackageName(), com.huawei.openalliance.ad.ppskit.download.app.d.f15301h, this);
    }

    public void m() {
        if (getMuteIcon() == null) {
            return;
        }
        getMuteIcon().setImageResource(dh.a(getmInsreTemplate(), x()));
        dh.a(getMuteIcon());
    }

    public void n() {
        lw.b(f19270a, "handleMaskingClick, isDownloadAd: %s", Boolean.valueOf(com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h)));
        a((Integer) 14);
        if (com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h) && !H()) {
            b(true);
            if (getRewardPresenter() != null) {
                getRewardPresenter().a(22, getClickInfo());
            }
        } else if (getRewardPresenter() != null) {
            getRewardPresenter().a(this.ap, 22, getClickInfo());
        }
        MaskingView maskingView = this.F;
        if (maskingView != null) {
            maskingView.a();
            removeView(this.F);
        }
        if (getEndCardView() != null) {
            getEndCardView().b();
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19285h)) {
            setBottomViewVisibility(0);
        }
        this.O = false;
        this.W = false;
        setClickInfo(null);
    }

    public boolean o() {
        return com.huawei.openalliance.ad.ppskit.utils.f.a(this.f19280c, this.f19285h) && getAppDetailView() != null && getAppDetailView().getAppDownloadButton().getStatus() == AppStatus.DOWNLOAD;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        lw.a(f19270a, "onAttachedToWindow");
        nu nuVar = this.f19283f;
        if (nuVar != null) {
            nuVar.e();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        lw.b(f19270a, "onDetachedFromWindow");
        nu nuVar = this.f19283f;
        if (nuVar != null) {
            nuVar.f();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        nu nuVar = this.f19283f;
        if (nuVar != null) {
            nuVar.g();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void p() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.2
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "pauseView");
                if (PPSRewardView.this.f19286i != null) {
                    PPSRewardView.this.f19286i.p();
                    PPSRewardView.this.f19286i.a();
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void q() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.16
            @Override // java.lang.Runnable
            public void run() {
                lw.b(PPSRewardView.f19270a, "resumeView");
                PPSRewardView pPSRewardView = PPSRewardView.this;
                if (!pPSRewardView.a(pPSRewardView.getCloseDialog())) {
                    PPSRewardView pPSRewardView2 = PPSRewardView.this;
                    if (!pPSRewardView2.a(pPSRewardView2.getNonwifiDialog())) {
                        PPSRewardView pPSRewardView3 = PPSRewardView.this;
                        if (!pPSRewardView3.a(pPSRewardView3.getAdDialog())) {
                            if (PPSRewardView.this.f19295s != null && PPSRewardView.this.f19295s.getVisibility() == 0) {
                                lw.b(PPSRewardView.f19270a, "do not resume when landing page is showing");
                                return;
                            }
                            if (PPSRewardView.this.getRewardVideoView() == null || PPSRewardView.this.B()) {
                                return;
                            }
                            PPSRewardView.this.getRewardVideoView().q();
                            if (PPSRewardView.this.getRewardAd() != null && PPSRewardView.this.getRewardAd().C()) {
                                PPSRewardView.this.W();
                            }
                            if (PPSRewardView.this.v()) {
                                PPSRewardView.this.getRewardVideoView().a(true, PPSRewardView.this.x());
                                return;
                            }
                            return;
                        }
                    }
                }
                lw.b(PPSRewardView.f19270a, "do not resume when dialog is showing");
            }
        });
    }

    public void r() {
        if (getAdDialog() != null || getPopUpView() == null || getRewardAd().C()) {
            return;
        }
        lw.b(f19270a, "show ad dialog");
        setAdDialog(getPopUpView().getDialog());
        getPopUpView().a();
        a(am.bk);
        p();
        getAdDialog().setOnCancelListener(new yx(this));
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void s() {
        if (lw.a()) {
            lw.a(f19270a, "one second passed");
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.7
            @Override // java.lang.Runnable
            public void run() {
                PPSRewardView.this.O();
                if (PPSRewardView.this.ai >= PPSRewardView.this.f19276ae / 1000) {
                    PPSRewardView.this.V();
                }
            }
        });
    }

    public void setAdDialog(AlertDialog alertDialog) {
        this.f19294r = alertDialog;
    }

    public void setAppDetailView(PPSAppDetailView pPSAppDetailView) {
        this.f19297v = pPSAppDetailView;
    }

    public void setBottomViewVisibility(int i10) {
        if ((this.f19272aa || getRewardAd().y() != null) && getAppDetailView() != null) {
            getAppDetailView().setVisibility(i10);
        }
        PPSLabelView pPSLabelView = this.A;
        if (pPSLabelView != null) {
            pPSLabelView.setVisibility(i10);
        }
        if (this.f19301z != null && !de.a(getRewardAd().j())) {
            this.f19301z.setVisibility(i10);
        }
        ds.a(this.D);
    }

    public void setCanPlay(boolean z10) {
        this.M = z10;
    }

    public void setClickInfo(MaterialClickInfo materialClickInfo) {
        this.aw = materialClickInfo;
    }

    public void setCloseDialog(Dialog dialog) {
        this.f19296t = dialog;
    }

    public void setConfirmDialogShow(boolean z10) {
        this.f19273ab = z10;
    }

    public void setDialogHasShown(boolean z10) {
        this.ay = z10;
    }

    public void setEndCardView(PPSRewardEndCardView pPSRewardEndCardView) {
        this.f19300y = pPSRewardEndCardView;
    }

    public void setMute(boolean z10) {
        this.S = z10;
    }

    public void setMuteIcon(ImageView imageView) {
        this.f19287k = imageView;
    }

    public void setNeedRemindData(boolean z10) {
        this.V = z10;
    }

    public void setNonwifiDialog(Dialog dialog) {
        this.u = dialog;
    }

    public void setOrientation(int i10) {
        if (i10 == 0 || 1 == i10) {
            this.f19277af = i10;
        }
    }

    public void setPopUpView(PPSRewardPopUpView pPSRewardPopUpView) {
        this.E = pPSRewardPopUpView;
    }

    public void setRewardAd(com.huawei.openalliance.ad.ppskit.inter.data.c cVar) {
        this.f19284g = cVar;
    }

    public void setRewardVideoView(RewardVideoView rewardVideoView) {
        this.f19286i = rewardVideoView;
    }

    public void setRewardView(ViewGroup viewGroup) {
        this.f19289m = viewGroup;
    }

    public void setRewardappDetailtemplate(PPSAppDetailTemplateView pPSAppDetailTemplateView) {
        this.f19290n = pPSAppDetailTemplateView;
    }

    public void setShowLpBeforeEnd(boolean z10) {
        this.I = z10;
    }

    public void setVideoComplete(boolean z10) {
        this.L = z10;
    }

    public void setVideoHasPlay(boolean z10) {
        this.N = z10;
    }

    public void setWebPopUpView(PPSRewardPopUpView pPSRewardPopUpView) {
        this.G = pPSRewardPopUpView;
    }

    public void setmInsreTemplate(int i10) {
        this.f19278ag = i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void t() {
        if (lw.a()) {
            lw.a(f19270a, "onRewardTimeGained");
        }
        P();
    }

    @Override // com.huawei.openalliance.ad.ppskit.ym
    public void u() {
        if (lw.a()) {
            lw.a(f19270a, "show close btn");
        }
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSRewardView.8
            @Override // java.lang.Runnable
            public void run() {
                PPSRewardView.this.W();
            }
        });
    }

    public boolean v() {
        return this.M;
    }

    public boolean w() {
        return this.V;
    }

    public boolean x() {
        return this.S;
    }

    public boolean y() {
        return this.N;
    }

    public boolean z() {
        return this.ay;
    }
}
