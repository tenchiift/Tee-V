package com.huawei.openalliance.ad.views;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.AdFeedbackListener;
import com.huawei.hms.ads.ChoicesView;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.cf;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.dh;
import com.huawei.hms.ads.dynamic.ObjectWrapper;
import com.huawei.hms.ads.er;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.ft;
import com.huawei.hms.ads.fu;
import com.huawei.hms.ads.gk;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.hk;
import com.huawei.hms.ads.hl;
import com.huawei.hms.ads.hw;
import com.huawei.hms.ads.ie;
import com.huawei.hms.ads.ir;
import com.huawei.hms.ads.je;
import com.huawei.hms.ads.jf;
import com.huawei.hms.ads.jr;
import com.huawei.hms.ads.js;
import com.huawei.hms.ads.jt;
import com.huawei.hms.ads.ju;
import com.huawei.hms.ads.jy;
import com.huawei.hms.ads.kn;
import com.huawei.hms.ads.nativead.DislikeAdListener;
import com.huawei.hms.ads.nativead.R;
import com.huawei.hms.ads.uiengine.IRemoteCreator;
import com.huawei.hms.ads.whythisad.CusWhyThisAdView;
import com.huawei.openalliance.ad.activity.ComplianceActivity;
import com.huawei.openalliance.ad.activity.FeedbackActivity;
import com.huawei.openalliance.ad.constant.bk;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.download.app.k;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.p;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class PPSNativeView extends RelativeLayout implements ft, gk, jy {
    public static final /* synthetic */ int A = 0;
    private ir B;
    private fu C;
    protected ha Code;
    private ChoicesView D;
    private View F;
    private boolean I;
    private int L;
    private m S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private CusWhyThisAdView f20566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f20567b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b f20568c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private d f20569d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private e f20570e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private c f20571f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private jt f20572g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ju f20573h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private js f20574i;
    private List<View> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f20575k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final String f20576l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f20577m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f20578n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private DislikeAdListener f20579o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f20580p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private String f20581q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private MaterialClickInfo f20582r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private CusWhyThisAdView.a f20583s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private hl f20584t;
    private AdFeedbackListener u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private IRemoteCreator f20585v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private cf f20586w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private View f20587x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private ImageView f20588y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private View.OnClickListener f20589z;

    public static class a implements AdFeedbackListener {
        private final WeakReference<PPSNativeView> Code;

        public a(PPSNativeView pPSNativeView) {
            this.Code = new WeakReference<>(pPSNativeView);
        }

        @Override // com.huawei.hms.ads.AdFeedbackListener
        public void onAdDisliked() {
            PPSNativeView pPSNativeView = this.Code.get();
            if (pPSNativeView != null) {
                pPSNativeView.o();
            }
        }

        @Override // com.huawei.hms.ads.AdFeedbackListener
        public void onAdFeedbackShowFailed() {
        }

        @Override // com.huawei.hms.ads.AdFeedbackListener
        public void onAdLiked() {
        }
    }

    public interface b {
        void Code(View view);
    }

    public interface c {
        void Code();
    }

    public interface d {
        void Code();
    }

    public interface e {
        void B();

        void I();

        void V();

        void Z();
    }

    public PPSNativeView(Context context) {
        super(context);
        this.I = true;
        this.Code = new go();
        this.f20575k = false;
        this.f20576l = w.f13326ah + hashCode();
        this.f20577m = false;
        this.f20583s = CusWhyThisAdView.a.NONE;
        this.f20589z = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSNativeView.this.Code(view, 7);
            }
        };
        Code(context);
    }

    public PPSNativeView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.I = true;
        this.Code = new go();
        this.f20575k = false;
        this.f20576l = w.f13326ah + hashCode();
        this.f20577m = false;
        this.f20583s = CusWhyThisAdView.a.NONE;
        this.f20589z = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSNativeView.this.Code(view, 7);
            }
        };
        Code(context);
    }

    public PPSNativeView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.I = true;
        this.Code = new go();
        this.f20575k = false;
        this.f20576l = w.f13326ah + hashCode();
        this.f20577m = false;
        this.f20583s = CusWhyThisAdView.a.NONE;
        this.f20589z = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSNativeView.this.Code(view, 7);
            }
        };
        Code(context);
    }

    @SuppressLint({"NewApi"})
    public PPSNativeView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.I = true;
        this.Code = new go();
        this.f20575k = false;
        this.f20576l = w.f13326ah + hashCode();
        this.f20577m = false;
        this.f20583s = CusWhyThisAdView.a.NONE;
        this.f20589z = new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSNativeView.this.Code(view, 7);
            }
        };
    }

    private void Code(Context context) {
        this.B = new ie(context, this);
        this.C = new fu(this, this);
        boolean zV = cl.Code(context).V();
        this.f20567b = zV;
        if (zV) {
            return;
        }
        L();
    }

    private void Code(View view) {
        ViewGroup viewGroup;
        if (view == null || (viewGroup = (ViewGroup) view.getParent()) == null) {
            return;
        }
        viewGroup.removeView(view);
    }

    private void Code(ha haVar, m mVar) {
        jt jtVar = this.f20572g;
        if (jtVar instanceof NativeVideoView) {
            ((NativeVideoView) jtVar).Code(haVar, mVar);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        m mVar = this.S;
        if (mVar == null) {
            return;
        }
        boolean zCode = com.huawei.openalliance.ad.utils.c.Code(mVar.b_(), num2);
        if (!this.S.aa() || (zCode && !this.S.U())) {
            this.B.Code(l10, num, num2, z10);
            if (zCode) {
                this.S.Z(true);
            }
            if (this.S.aa()) {
                return;
            }
            this.S.B(true);
            e eVar = this.f20570e;
            if (eVar != null) {
                eVar.B();
            }
            ha haVar = this.Code;
            if (haVar != null) {
                haVar.D();
            }
            c cVar = this.f20571f;
            if (cVar != null) {
                cVar.Code();
            }
        }
    }

    private void L() {
        ex.Code("PPSNativeView", "initChoicesView start");
        if (this.D == null) {
            View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.hiad_choices_wrapper, (ViewGroup) null);
            this.F = viewInflate;
            this.D = (ChoicesView) viewInflate.findViewById(R.id.hiad_choices_icon);
            this.f20588y = (ImageView) this.F.findViewById(R.id.compliance_icon);
            addView(this.F);
            View view = this.F;
            if (view != null) {
                view.setVisibility(8);
            }
        }
        setChoiceViewPosition(1);
        this.D.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (PPSNativeView.this.Code() || PPSNativeView.this.S == null) {
                    return;
                }
                if (PPSNativeView.this.S.m() == null) {
                    ex.V("PPSNativeView", "adInfo is null");
                } else if (ad.Code(PPSNativeView.this.S.m().aK())) {
                    com.huawei.openalliance.ad.utils.d.Code(PPSNativeView.this.getContext(), PPSNativeView.this.S);
                } else {
                    ComplianceActivity.Code(PPSNativeView.this.getContext(), view2, PPSNativeView.this.S.m(), true);
                }
            }
        });
        this.f20588y.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (PPSNativeView.this.f20578n || PPSNativeView.this.S == null) {
                    return;
                }
                ComplianceActivity.Code(PPSNativeView.this.getContext(), view2, PPSNativeView.this.S.m(), false);
            }
        });
    }

    private void V(Context context) {
        ex.V("PPSNativeView", "showV3Ad");
        IRemoteCreator iRemoteCreatorCode = com.huawei.hms.ads.g.Code(getContext().getApplicationContext());
        this.f20585v = iRemoteCreatorCode;
        if (iRemoteCreatorCode == null) {
            ex.V("PPSNativeView", "Creator is null");
            return;
        }
        this.f20586w = new cf(context, this, this.S);
        String strV = aa.V(this.S.m());
        Bundle bundle = new Bundle();
        bundle.putBinder(bk.f.f13267o, (IBinder) ObjectWrapper.wrap(getContext()));
        bundle.putString("content", strV);
        bundle.putInt(bk.f.Code, com.huawei.hms.ads.base.a.B);
        boolean zF = bb.f(getContext().getApplicationContext());
        if (ex.Code()) {
            ex.Code("PPSNativeView", "emui9 dark %s", Boolean.valueOf(zF));
        }
        bundle.putBoolean(bk.f.f13269q, zF);
        try {
            View view = (View) ObjectWrapper.unwrap(this.f20585v.newNativeTemplateView(bundle, this.f20586w));
            this.f20587x = view;
            if (view == null) {
                ex.I("PPSNativeView", "templateView is null");
                return;
            }
            this.Code = null;
            removeAllViews();
            addView(this.f20587x);
            this.f20585v.bindData(ObjectWrapper.wrap(this.f20587x), strV);
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "create newNativeTemplateView err: %s", th2.getClass().getSimpleName());
        }
    }

    private void V(View view) {
        if (view == null || view.getVisibility() != 0) {
            return;
        }
        view.bringToFront();
    }

    private void V(View view, int i10) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i11 = 0; i11 < viewGroup.getChildCount(); i11++) {
                viewGroup.getChildAt(i11).setVisibility(i10);
            }
        }
    }

    private void V(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : list) {
            if (view instanceof NativeVideoView) {
                ((NativeVideoView) view).setCoverClickListener(this.f20589z);
            } else if (view != null) {
                view.setOnClickListener(this.f20589z);
            }
        }
    }

    private void a() {
        ex.Code("PPSNativeView", "update choiceView start.");
        if (this.D == null) {
            ex.Code("PPSNativeView", "do not need update choiceView");
            return;
        }
        if (this.f20566a == null) {
            Z();
        }
        if (!this.f20578n && this.f20566a != null) {
            ex.Code("PPSNativeView", "cusWhyView is not null, set choiceView as close.");
            this.D.V();
        } else {
            if (TextUtils.isEmpty(this.f20580p)) {
                return;
            }
            ex.Code("PPSNativeView", "update choiceView.");
            if (TextUtils.isEmpty(this.f20581q)) {
                this.D.I();
            } else {
                this.D.setAdChoiceIcon(this.f20581q);
            }
        }
    }

    private boolean b() {
        if (this.S.ao() == null || 3 != this.S.ao().intValue()) {
            return false;
        }
        V(getContext());
        return true;
    }

    private boolean c() {
        m mVar;
        return (this.f20588y == null || this.f20578n || (mVar = this.S) == null || mVar.m() == null || ad.Code(this.S.m().aK())) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        CusWhyThisAdView cusWhyThisAdView = this.f20566a;
        if (cusWhyThisAdView != null) {
            ViewGroup viewGroup = (ViewGroup) cusWhyThisAdView.getParent();
            if (viewGroup != null) {
                V(viewGroup, 4);
            }
            this.f20566a.setVisibility(0);
            setBackgroundColor(getResources().getColor(R.color.hiad_whythisad_root_bg));
        }
    }

    private void e() {
        Code(this.L);
        V(this.D);
        if (this.f20567b || !f()) {
            return;
        }
        setWhyAdViewStatus(CusWhyThisAdView.a.NONE);
        this.I = true;
        V(this, 0);
    }

    private boolean f() {
        return getWhyAdViewStatus() != CusWhyThisAdView.a.NONE && getWhyAdViewStatus() == CusWhyThisAdView.a.INIT;
    }

    private void g() {
        View view;
        IRemoteCreator iRemoteCreator = this.f20585v;
        if (iRemoteCreator != null && (view = this.f20587x) != null) {
            try {
                iRemoteCreator.destroyView(ObjectWrapper.wrap(view));
            } catch (Throwable th2) {
                ex.V("PPSNativeView", "destory remote view err: %s", th2.getClass().getSimpleName());
            }
        }
        this.f20585v = null;
        this.f20587x = null;
        this.f20586w = null;
    }

    private CusWhyThisAdView.a getWhyAdViewStatus() {
        return this.f20583s;
    }

    private void h() {
        er.Code(getContext()).V();
        this.C.V();
        jt jtVar = this.f20572g;
        if (jtVar != null) {
            jtVar.S();
            jt jtVar2 = this.f20572g;
        }
        this.f20572g = null;
        this.f20579o = null;
        this.u = null;
        k();
    }

    @AllApi
    public static void hideFeedback(Context context) {
        if (context != null) {
            com.huawei.openalliance.ad.msgnotify.b.Code(context, "feedback_receive", new Intent("com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"));
        }
    }

    private void i() {
        js jsVar = this.f20574i;
        if (jsVar != null) {
            jsVar.setClickActionListener(new kn() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.5
                @Override // com.huawei.hms.ads.kn
                public void Code(AppDownloadButton appDownloadButton) {
                    PPSNativeView.this.B.Code((MaterialClickInfo) null, (Integer) null);
                }

                @Override // com.huawei.hms.ads.kn
                public void I(AppDownloadButton appDownloadButton) {
                    if (PPSNativeView.this.f20570e != null) {
                        PPSNativeView.this.f20570e.V();
                        PPSNativeView.this.f20570e.I();
                    }
                }

                @Override // com.huawei.hms.ads.kn
                public void V(AppDownloadButton appDownloadButton) {
                }
            });
        }
    }

    private void j() {
        m mVar;
        if (!C() || (mVar = this.S) == null || mVar.ab()) {
            return;
        }
        ex.V("PPSNativeView", " maybe report show start.");
        I();
    }

    private void k() {
        List<View> list = this.j;
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View view : this.j) {
            if (view != null) {
                view.setOnClickListener(null);
            }
        }
        setOnClickListener(null);
    }

    private void l() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this);
        this.j = arrayList;
        V(arrayList);
    }

    private void m() {
        n();
        Code((Integer) 3, false);
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.d();
            this.Code.I();
        }
        jt jtVar = this.f20572g;
        if (jtVar != null) {
            jtVar.S();
        }
        if (this.f20579o != null) {
        }
        h();
    }

    private void n() {
        if (this.f20574i != null) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.9
                @Override // java.lang.Runnable
                public void run() {
                    PPSNativeView.this.f20574i.cancel();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void o() {
        n();
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.d();
            this.Code.I();
        }
        jt jtVar = this.f20572g;
        if (jtVar != null) {
            jtVar.S();
        }
        if (this.f20579o != null) {
        }
        h();
    }

    private void setNativeVideoViewClickable(jt jtVar) {
        if (jtVar instanceof NativeVideoView) {
            ArrayList arrayList = new ArrayList();
            arrayList.add((NativeVideoView) jtVar);
            V(arrayList);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setWhyAdViewStatus(CusWhyThisAdView.a aVar) {
        this.f20583s = aVar;
    }

    private void setWindowImageViewClickable(ju juVar) {
        if (juVar instanceof NativeWindowImageView) {
            ArrayList arrayList = new ArrayList();
            arrayList.add((NativeWindowImageView) juVar);
            V(arrayList);
        }
    }

    public void B() {
        h();
        er.Code(getContext()).V();
        if (!this.f20567b) {
            Code(this.F);
            this.F = null;
            this.D = null;
            Code(this.f20566a);
            this.f20566a = null;
        }
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.I();
        }
        g();
    }

    public boolean C() {
        fu fuVar = this.C;
        if (fuVar != null) {
            return fuVar.d();
        }
        return false;
    }

    public void Code(int i10) {
        ex.Code("PPSNativeView", "changeChoiceViewPosition option = " + i10);
        if (this.f20567b) {
            ex.I("PPSNativeView", "china rom should not call this method");
            return;
        }
        if (this.F == null) {
            ex.Code("PPSNativeView", "choicesView is null, error");
            return;
        }
        if (c()) {
            this.f20588y.setVisibility(0);
        }
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.F.getLayoutParams());
        int dimensionPixelOffset = getResources().getDimensionPixelOffset(R.dimen.hiad_10_dp);
        if (i10 != 0) {
            if (i10 != 2) {
                if (i10 == 3) {
                    layoutParams.addRule(12);
                } else if (i10 != 4) {
                    layoutParams.addRule(10);
                } else if (this.f20578n) {
                    ex.Code("PPSNativeView", "ADCHOICES_INVISIBLE is called and not default feedback!");
                    V(this.F, 8);
                    return;
                }
                this.F.setVisibility(0);
                this.F.setLayoutParams(layoutParams);
                this.F.bringToFront();
            }
            layoutParams.addRule(12);
            layoutParams.addRule(21);
            layoutParams.setMargins(0, 0, dimensionPixelOffset, 0);
            layoutParams.setMarginEnd(dimensionPixelOffset);
            this.F.setVisibility(0);
            this.F.setLayoutParams(layoutParams);
            this.F.bringToFront();
        }
        layoutParams.addRule(10);
        layoutParams.addRule(20);
        layoutParams.setMargins(dimensionPixelOffset, 0, 0, 0);
        layoutParams.setMarginStart(dimensionPixelOffset);
        this.F.setScaleX(-1.0f);
        this.D.setScaleX(-1.0f);
        this.F.setVisibility(0);
        this.F.setLayoutParams(layoutParams);
        this.F.bringToFront();
    }

    @Override // com.huawei.hms.ads.ft
    public void Code(long j, int i10) {
        bd.Code(this.f20576l);
        if (!this.C.Code(j) || this.f20575k) {
            return;
        }
        this.f20575k = true;
        Code(Long.valueOf(j), Integer.valueOf(i10), null, false);
    }

    public void Code(View view, int i10) {
        m mVar;
        if (this.I) {
            this.I = false;
            ex.V("PPSNativeView", "onClick");
            this.f20577m = true;
            b bVar = this.f20568c;
            if (bVar != null) {
                bVar.Code(view);
            }
            er.Code(getContext()).Code();
            Code((Integer) 1, true);
            p.V();
            if (this.B.Code(this.f20582r, Integer.valueOf(i10))) {
                ha haVar = this.Code;
                if (haVar != null) {
                    haVar.Code(hw.CLICK);
                }
            } else {
                js jsVar = this.f20574i;
                if (jsVar instanceof AppDownloadButton) {
                    if (k.DOWNLOAD == ((AppDownloadButton) jsVar).getStatus() && (mVar = this.S) != null && mVar.l_() && jf.I(this.S.A())) {
                        ex.V("PPSNativeView", "download app directly");
                        ((AppDownloadButton) this.f20574i).performClick();
                    }
                }
            }
            this.f20582r = null;
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.8
                @Override // java.lang.Runnable
                public void run() {
                    PPSNativeView.this.I = true;
                }
            }, 500L);
        }
    }

    public void Code(com.huawei.openalliance.ad.inter.data.d dVar) {
        ha haVar;
        if (dVar instanceof m) {
            m mVar = (m) dVar;
            AdContentData adContentDataM = mVar.m();
            if (adContentDataM.aE() == 3 || (haVar = this.Code) == null) {
                return;
            }
            haVar.Code(getContext(), adContentDataM, this, true);
            this.Code.Code(false);
            this.Code.Z();
            hl hlVarV = this.Code.V();
            this.f20584t = hlVarV;
            if (hlVarV != null) {
                ChoicesView choicesView = this.D;
                hk hkVar = hk.OTHER;
                hlVarV.Code(choicesView, hkVar, null);
                this.f20584t.Code(this.f20566a, hkVar, null);
                this.f20584t.Code(this.F, hkVar, null);
            }
            Code(this.Code, mVar);
        }
    }

    public void Code(com.huawei.openalliance.ad.inter.data.g gVar) {
        this.I = true;
        if (gVar == null) {
            return;
        }
        ex.Code("PPSNativeView", "register nativeAd");
        this.S = (m) gVar;
        e();
        if (!b()) {
            this.f20580p = gVar.i();
            this.f20581q = gVar.j();
            a();
        }
        this.C.V(this.S.s(), this.S.t());
        this.B.Code(this.S);
        this.B.V();
        Code((com.huawei.openalliance.ad.inter.data.d) gVar);
        j();
        l();
    }

    public void Code(com.huawei.openalliance.ad.inter.data.g gVar, List<View> list) {
        this.I = true;
        if (gVar == null) {
            return;
        }
        ex.Code("PPSNativeView", "register nativeAd");
        this.S = (m) gVar;
        e();
        if (!b()) {
            this.f20580p = gVar.i();
            this.f20581q = gVar.j();
            a();
        }
        this.C.V(this.S.s(), this.S.t());
        this.B.Code(this.S);
        this.B.V();
        j();
        this.j = list;
        V(list);
        Code((com.huawei.openalliance.ad.inter.data.d) gVar);
    }

    public void Code(com.huawei.openalliance.ad.inter.data.g gVar, List<View> list, jt jtVar) {
        this.f20572g = jtVar;
        Code(gVar);
        if (jtVar != null) {
            setNativeVideoViewClickable(jtVar);
        }
        this.j = list;
        V(list);
    }

    public void Code(com.huawei.openalliance.ad.inter.data.g gVar, List<View> list, ju juVar) {
        Code(gVar);
        this.f20573h = juVar;
        if (juVar != null) {
            setWindowImageViewClickable(this.f20573h);
        }
        this.j = list;
        V(list);
    }

    @Override // com.huawei.hms.ads.jy
    public void Code(Integer num, boolean z10) {
        Code(Long.valueOf(System.currentTimeMillis() - this.C.Z()), Integer.valueOf(this.C.I()), num, z10);
    }

    public void Code(List<String> list) {
        ex.V("PPSNativeView", "onClose keyWords");
        this.B.Code(list);
        m();
    }

    public boolean Code() {
        if (this.f20578n || this.f20566a == null) {
            return false;
        }
        setWhyAdViewStatus(CusWhyThisAdView.a.SHOWN);
        d();
        this.f20566a.V();
        k();
        this.I = false;
        return true;
    }

    public boolean Code(js jsVar) {
        boolean zCode;
        if (this.S == null) {
            throw new IllegalStateException("Register INativeAd first");
        }
        this.f20574i = jsVar;
        if (jsVar != null) {
            zCode = jsVar.Code(this.S);
            i();
        } else {
            zCode = false;
        }
        if (ex.Code()) {
            ex.Code("PPSNativeView", "register downloadbutton, succ:" + zCode);
        }
        return zCode;
    }

    @Override // com.huawei.hms.ads.jy
    public void D() {
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.Code(hw.CLICK);
        }
    }

    public void F() {
        ex.V("PPSNativeView", "onClose");
        Code((List<String>) null);
    }

    @Override // com.huawei.hms.ads.ft
    public void I() {
        e eVar;
        this.f20575k = false;
        long jCode = com.huawei.openalliance.ad.utils.w.Code();
        String strValueOf = String.valueOf(jCode);
        m mVar = this.S;
        if (mVar == null) {
            ex.V("PPSNativeView", "nativeAd is null, please register first");
            return;
        }
        mVar.B(false);
        this.S.Z(false);
        this.S.C(true);
        this.S.B(strValueOf);
        this.S.V(jCode);
        if (this.f20577m && (eVar = this.f20570e) != null) {
            this.f20577m = false;
            eVar.Z();
        }
        if (!this.S.Y()) {
            this.S.V(true);
            if (this.f20569d != null) {
                bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.6
                    @Override // java.lang.Runnable
                    public void run() {
                        if (PPSNativeView.this.f20569d != null) {
                            PPSNativeView.this.f20569d.Code();
                        }
                    }
                });
            }
        }
        this.B.Code(strValueOf);
        this.B.Code(jCode);
        jt jtVar = this.f20572g;
        if (jtVar != null) {
            jtVar.Code(strValueOf);
            this.f20572g.Code(jCode);
        }
        js jsVar = this.f20574i;
        if (jsVar != null) {
            jsVar.Z(strValueOf);
            this.f20574i.Code(jCode);
        }
        cf cfVar = this.f20586w;
        if (cfVar != null) {
            cfVar.Code(strValueOf);
            this.f20586w.Code(jCode);
        }
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.L();
        }
        this.B.Code();
        cf cfVar2 = this.f20586w;
        if (cfVar2 != null) {
            cfVar2.Code("attachToWindow", (Bundle) null);
        }
    }

    public void S() {
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.I();
        }
    }

    @Override // com.huawei.hms.ads.ft
    public void V(long j, int i10) {
        bd.Code(this.f20576l);
        m mVar = this.S;
        if (mVar != null) {
            mVar.C(false);
        }
        this.B.Code(j, i10);
    }

    public void V(js jsVar) {
        if (jsVar == null || jsVar != this.f20574i) {
            return;
        }
        this.f20574i.Code((com.huawei.openalliance.ad.inter.data.g) null);
        this.f20574i = null;
    }

    public void Z() {
        if (this.f20566a == null || getWhyAdViewStatus() != CusWhyThisAdView.a.INIT) {
            View view = this.f20566a;
            if (view != null) {
                Code(view);
                this.f20566a = null;
            }
            setWhyAdViewStatus(CusWhyThisAdView.a.INIT);
            CusWhyThisAdView cusWhyThisAdView = new CusWhyThisAdView(getContext(), this);
            this.f20566a = cusWhyThisAdView;
            addView(cusWhyThisAdView);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(this.f20566a.getLayoutParams());
            layoutParams.addRule(13);
            this.f20566a.setLayoutParams(layoutParams);
        }
        this.f20566a.setOnCloseCallBack(new com.huawei.hms.ads.whythisad.b() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.3
            @Override // com.huawei.hms.ads.whythisad.b
            public void Code() {
                PPSNativeView.this.d();
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public void Code(String str) {
                PPSNativeView.this.d();
                ArrayList arrayList = new ArrayList();
                if (str == null || str.isEmpty()) {
                    arrayList = null;
                } else {
                    arrayList.add(str);
                }
                PPSNativeView.this.setWhyAdViewStatus(CusWhyThisAdView.a.DISLIKED);
                PPSNativeView.this.Code(arrayList);
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public List<String> I() {
                if (PPSNativeView.this.S != null) {
                    return PPSNativeView.this.S.l();
                }
                ex.I("PPSNativeView", "getKeyWords nativaAd is null");
                return null;
            }

            @Override // com.huawei.hms.ads.whythisad.b
            public void V() {
                if (PPSNativeView.this.S != null) {
                    com.huawei.openalliance.ad.utils.d.Code(PPSNativeView.this.getContext(), PPSNativeView.this.S);
                } else {
                    ex.I("PPSNativeView", "processWhyThisAdEvent nativaAd is null");
                }
            }
        });
    }

    @Override // com.huawei.hms.ads.ft
    public void a_() {
        m mVar = this.S;
        if (mVar != null) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PPSNativeView.4
                @Override // java.lang.Runnable
                public void run() {
                    m mVar2 = PPSNativeView.this.S;
                    if (mVar2 != null) {
                        PPSNativeView.this.Code(Long.valueOf(mVar2.s()), Integer.valueOf(PPSNativeView.this.C.I()), null, false);
                    }
                }
            }, this.f20576l, mVar.s());
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        try {
            int iCode = jr.Code(motionEvent);
            if (iCode == 0) {
                MaterialClickInfo materialClickInfoCode = jr.Code(this, motionEvent);
                this.f20582r = materialClickInfoCode;
                js jsVar = this.f20574i;
                if (jsVar != null) {
                    ((AppDownloadButton) jsVar).setClickInfo(materialClickInfoCode);
                }
            }
            if (1 == iCode) {
                jr.Code(this, motionEvent, null, this.f20582r);
                js jsVar2 = this.f20574i;
                if (jsVar2 != null) {
                    ((AppDownloadButton) jsVar2).setClickInfo(this.f20582r);
                }
            }
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public hl getAdSessionAgent() {
        return this.f20584t;
    }

    @AllApi
    public View getFeedBackView() {
        try {
            com.huawei.hms.ads.uiengine.d dVarV = com.huawei.hms.ads.g.V();
            View view = this.f20587x;
            if (view == null || dVarV == null) {
                return null;
            }
            return (View) ObjectWrapper.unwrap(dVarV.Code(ObjectWrapper.wrap(view)));
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "get anchor view err: %s", th2.getClass().getSimpleName());
            return null;
        }
    }

    public m getNativeAd() {
        return this.S;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    @AllApi
    public void gotoWhyThisAdPage() {
        if (this.S != null) {
            com.huawei.openalliance.ad.utils.d.Code(getContext(), this.S);
        } else {
            ex.I("PPSNativeView", "skipWhyThisAdPage nativaAd is null");
        }
    }

    @AllApi
    public void hideAdvertiserInfoDialog() {
        hideFeedback(getContext());
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        fu fuVar = this.C;
        if (fuVar != null) {
            fuVar.D();
        }
        m mVar = this.S;
        if (mVar != null) {
            Code((com.huawei.openalliance.ad.inter.data.d) mVar);
        }
        je.Code(getContext()).V(getContext());
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ex.V("PPSNativeView", "onDetechedFromWindow");
        fu fuVar = this.C;
        if (fuVar != null) {
            fuVar.L();
        }
        ha haVar = this.Code;
        if (haVar != null) {
            haVar.I();
        }
    }

    public void onViewUpdate() {
        if (ex.Code()) {
            ex.Code("PPSNativeView", "manual updateView");
        }
        this.C.onGlobalLayout();
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        fu fuVar = this.C;
        if (fuVar != null) {
            fuVar.a();
        }
    }

    @AllApi
    public void pause() {
        try {
            com.huawei.hms.ads.uiengine.d dVarV = com.huawei.hms.ads.g.V();
            View view = this.f20587x;
            if (view == null || dVarV == null) {
                return;
            }
            dVarV.Code(ObjectWrapper.wrap(view), (Bundle) null);
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "pauseVideo err: %s", th2.getClass().getSimpleName());
        }
    }

    @AllApi
    public void resume() {
        try {
            com.huawei.hms.ads.uiengine.d dVarV = com.huawei.hms.ads.g.V();
            View view = this.f20587x;
            if (view == null || dVarV == null) {
                return;
            }
            dVarV.V(ObjectWrapper.wrap(view), (Bundle) null);
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "resumeVideo err: %s", th2.getClass().getSimpleName());
        }
    }

    public void setAdContainerSizeMatched(String str) {
        this.B.V(str);
    }

    @AllApi
    public void setAdFeedbackListener(AdFeedbackListener adFeedbackListener) {
        this.u = adFeedbackListener;
    }

    public void setChoiceViewPosition(int i10) {
        ex.Code("PPSNativeView", "setChoiceViewPosition option = " + i10);
        if (this.S == null) {
            this.L = i10;
        } else {
            Code(i10);
        }
    }

    public void setDislikeAdListener(DislikeAdListener dislikeAdListener) {
        if (this.f20567b) {
            ex.I("PPSNativeView", "china rom should not call setChoiceViewPosition method");
        } else {
            this.f20579o = dislikeAdListener;
        }
    }

    public void setIsCustomDislikeThisAdEnabled(boolean z10) {
        if (this.f20567b) {
            ex.I("PPSNativeView", "china rom should not call this method and isCustomDislikeThisAdEnabled = " + z10);
            return;
        }
        this.f20578n = z10;
        if (z10) {
            ex.Code("PPSNativeView", "dont like default feedback!");
            return;
        }
        ex.Code("PPSNativeView", "like default feedback!");
        ChoicesView choicesView = this.D;
        if (choicesView != null) {
            choicesView.V();
            ex.Code("PPSNativeView", "setCustomLikeBackgroundResource");
        }
        Z();
    }

    public void setMaterialClickInfo(MaterialClickInfo materialClickInfo) {
        this.f20582r = materialClickInfo;
    }

    public void setOnNativeAdClickListener(b bVar) {
        this.f20568c = bVar;
    }

    public void setOnNativeAdImpressionListener(c cVar) {
        this.f20571f = cVar;
    }

    public void setOnNativeAdStatusChangedListener(d dVar) {
        this.f20569d = dVar;
    }

    public void setOnNativeAdStatusTrackingListener(e eVar) {
        this.f20570e = eVar;
        this.B.Code(eVar);
    }

    @AllApi
    public void showAdvertiserInfoDialog(View view, boolean z10) {
        String str;
        if (view == null) {
            ex.I("PPSNativeView", "anchorView is null");
        }
        try {
            m mVar = this.S;
            if (mVar == null) {
                str = "adInfo is null";
            } else {
                AdContentData adContentDataM = mVar.m();
                if (!ad.Code(adContentDataM.aK())) {
                    ComplianceActivity.Code(getContext(), view, adContentDataM, z10);
                    return;
                }
                str = "advertiser Info is null";
            }
            ex.I("PPSNativeView", str);
        } catch (Throwable th2) {
            ex.I("PPSNativeView", "showAdvertiserInfoDialog has exception %s", th2.getClass().getSimpleName());
        }
    }

    @AllApi
    public void showFeedback(View view) {
        com.huawei.openalliance.ad.feedback.a aVar = new com.huawei.openalliance.ad.feedback.a();
        aVar.Code(view);
        aVar.V(this.u);
        aVar.Code(new a(this));
        dh.Code(this.S);
        FeedbackActivity.Code(getContext(), aVar);
    }
}
