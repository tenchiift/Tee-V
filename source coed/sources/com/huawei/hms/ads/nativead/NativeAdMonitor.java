package com.huawei.hms.ads.nativead;

import android.view.View;
import android.view.ViewGroup;
import com.huawei.hms.ads.VideoOperator;
import com.huawei.hms.ads.annotation.GlobalApi;
import com.huawei.hms.ads.bw;
import com.huawei.hms.ads.by;
import com.huawei.hms.ads.bz;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.ft;
import com.huawei.hms.ads.fu;
import com.huawei.hms.ads.jt;
import com.huawei.hms.ads.ju;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.g;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.views.NativeVideoView;
import com.huawei.openalliance.ad.views.NativeWindowImageView;
import com.huawei.openalliance.ad.views.PPSNativeView;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes3.dex */
public final class NativeAdMonitor implements View.OnAttachStateChangeListener, ft {
    private static final String Code = "NativeAdMonitor";
    private static WeakHashMap<View, NativeAdMonitor> V = new WeakHashMap<>();
    private View B;
    private by C;
    private ju D;
    private jt F;
    private List<View> I;
    private m L;
    private fu S;
    private List<View> Z;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private PPSNativeView.b f12898f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSNativeView.e f12899g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private DislikeAdListener f12900h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f12893a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f12894b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f12895c = w.f13326ah + hashCode();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f12896d = w.ai + hashCode();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f12897e = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private View.OnClickListener f12901i = new View.OnClickListener() { // from class: com.huawei.hms.ads.nativead.NativeAdMonitor.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (NativeAdMonitor.this.f12893a) {
                NativeAdMonitor.this.f12893a = false;
                ex.V(NativeAdMonitor.Code, "onClick");
                NativeAdMonitor.this.f12897e = true;
                if (NativeAdMonitor.this.f12898f != null) {
                    NativeAdMonitor.this.f12898f.Code(view);
                }
                NativeAdMonitor.this.C.V();
                NativeAdMonitor.this.Code((Integer) 1, true);
                bd.Code(new Runnable() { // from class: com.huawei.hms.ads.nativead.NativeAdMonitor.2.1
                    @Override // java.lang.Runnable
                    public void run() {
                        NativeAdMonitor.this.f12893a = true;
                    }
                }, 500L);
            }
        }
    };
    private View.OnClickListener j = new View.OnClickListener() { // from class: com.huawei.hms.ads.nativead.NativeAdMonitor.3
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
        }
    };

    @GlobalApi
    public NativeAdMonitor(View view, Map<String, View> map, Map<String, View> map2) {
        this.I = new ArrayList();
        this.Z = new ArrayList();
        if (view instanceof NativeView) {
            ex.I(Code, "containerView can't be an instance of NativeView class or NativeView subclass");
            return;
        }
        if (view == null) {
            ex.I(Code, "containerView can't be null");
            return;
        }
        if (V.get(view) != null) {
            ex.I(Code, "containerView has been existed in other NativeAdMonitor object.");
            return;
        }
        V.put(view, this);
        this.B = view;
        this.C = new bz(view.getContext(), this.B);
        this.S = new fu(view, this);
        this.B.addOnAttachStateChangeListener(this);
        if (map != null) {
            this.I = new ArrayList(map.values());
        }
        if (map2 != null) {
            this.Z = new ArrayList(map2.values());
        }
    }

    private void C() {
        m mVar = this.L;
        if (this.B == null || mVar == null) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.hms.ads.nativead.NativeAdMonitor.1
            @Override // java.lang.Runnable
            public void run() {
                m mVar2 = NativeAdMonitor.this.L;
                if (NativeAdMonitor.this.B == null || mVar2 == null) {
                    return;
                }
                NativeAdMonitor.this.S.a();
            }
        }, this.f12896d, mVar.s() / 2);
    }

    private MediaView Code(View view) {
        LinkedList linkedList = new LinkedList();
        if (view instanceof ViewGroup) {
            linkedList.add(view);
        }
        while (linkedList.size() > 0) {
            View view2 = (View) linkedList.poll();
            if (view2 instanceof MediaView) {
                return (MediaView) view2;
            }
            if (view2 instanceof ViewGroup) {
                int i10 = 0;
                while (true) {
                    ViewGroup viewGroup = (ViewGroup) view2;
                    if (i10 < viewGroup.getChildCount()) {
                        linkedList.offer(viewGroup.getChildAt(i10));
                        i10++;
                    }
                }
            }
        }
        return null;
    }

    private void Code(NativeAd nativeAd) {
        View view = this.B;
        if (view == null || V.get(view) == null) {
            ex.V(Code, "container view is null, please add a container view first.");
            return;
        }
        if (nativeAd instanceof bw) {
            g gVarCode = ((bw) nativeAd).Code();
            if (gVarCode instanceof m) {
                m mVar = (m) gVarCode;
                this.L = mVar;
                this.S.V(mVar.s(), this.L.t());
                this.C.Code(this.L);
                this.B.setOnClickListener(this.f12901i);
                MediaView mediaViewCode = Code(this.B);
                if (mediaViewCode != null) {
                    b mediaViewAdapter = mediaViewCode.getMediaViewAdapter();
                    mediaViewAdapter.Code(nativeAd);
                    VideoOperator videoOperator = nativeAd.getVideoOperator();
                    if (videoOperator instanceof c) {
                        ((c) videoOperator).Code(mediaViewCode);
                    }
                    View viewB = mediaViewAdapter.B();
                    if (viewB instanceof NativeVideoView) {
                        NativeVideoView nativeVideoView = (NativeVideoView) viewB;
                        this.F = nativeVideoView;
                        nativeVideoView.setCoverClickListener(this.j);
                        jt jtVar = this.F;
                    }
                    if (viewB instanceof NativeWindowImageView) {
                        this.D = (NativeWindowImageView) viewB;
                        this.D.setDisplayView(this.B);
                    }
                }
                V(this.I);
                I(this.Z);
            }
        }
        S();
        C();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(Long l10, Integer num, Integer num2, boolean z10) {
        m mVar = this.L;
        if (mVar == null) {
            return;
        }
        boolean zCode = com.huawei.openalliance.ad.utils.c.Code(mVar.b_(), num2);
        if (!this.L.aa() || (zCode && !this.L.U())) {
            this.C.Code(l10, num, num2, z10);
            if (zCode) {
                this.L.Z(true);
            }
            if (this.L.aa()) {
                return;
            }
            this.L.B(true);
            PPSNativeView.e eVar = this.f12899g;
            if (eVar != null) {
                eVar.B();
            }
        }
    }

    private void D() {
        if (ad.Code(this.Z)) {
            return;
        }
        for (View view : this.Z) {
            if (view != null) {
                view.setClickable(true);
            }
        }
    }

    private void F() {
        if (ad.Code(this.I)) {
            return;
        }
        for (View view : this.I) {
            if (view != null) {
                view.setOnClickListener(null);
            }
        }
    }

    private void I(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View previewImageView : list) {
            if (previewImageView instanceof MediaView) {
                NativeVideoView videoView = ((MediaView) previewImageView).getVideoView();
                if (videoView != null) {
                    videoView.setCoverClickListener(this.j);
                    previewImageView = videoView.getPreviewImageView();
                    previewImageView.setOnClickListener(null);
                }
            } else if (previewImageView != null) {
                previewImageView.setClickable(false);
                previewImageView.setOnClickListener(null);
            }
        }
    }

    private void S() {
        m mVar;
        if (!Code() || (mVar = this.L) == null || mVar.ab()) {
            return;
        }
        ex.V(Code, " maybe report show start.");
        I();
    }

    private void V(List<View> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        for (View previewImageView : list) {
            if (previewImageView instanceof MediaView) {
                NativeVideoView videoView = ((MediaView) previewImageView).getVideoView();
                if (videoView != null) {
                    videoView.setCoverClickListener(this.f12901i);
                    previewImageView = videoView.getPreviewImageView();
                    previewImageView.setOnClickListener(this.f12901i);
                }
            } else if (previewImageView != null) {
                previewImageView.setOnClickListener(this.f12901i);
            }
        }
    }

    @Override // com.huawei.hms.ads.ft
    public void Code(long j, int i10) {
        bd.Code(this.f12895c);
        if (!this.S.Code(j) || this.f12894b) {
            return;
        }
        this.f12894b = true;
        Code(Long.valueOf(j), Integer.valueOf(i10), null, false);
    }

    public void Code(DislikeAdListener dislikeAdListener) {
        this.f12900h = dislikeAdListener;
    }

    public void Code(PPSNativeView.b bVar) {
        this.f12898f = bVar;
    }

    public void Code(PPSNativeView.e eVar) {
        this.f12899g = eVar;
        this.C.Code(eVar);
    }

    public void Code(Integer num, boolean z10) {
        Code(Long.valueOf(System.currentTimeMillis() - this.S.Z()), Integer.valueOf(this.S.I()), num, z10);
    }

    public void Code(List<String> list) {
        ex.V(Code, "onClose keyWords");
        this.C.Code(list);
        Code((Integer) 3, false);
        jt jtVar = this.F;
        if (jtVar != null) {
            jtVar.S();
        }
        if (this.f12900h != null) {
        }
        unregister();
    }

    public boolean Code() {
        fu fuVar = this.S;
        if (fuVar != null) {
            return fuVar.d();
        }
        return false;
    }

    @Override // com.huawei.hms.ads.ft
    public void I() {
        PPSNativeView.e eVar;
        this.f12894b = false;
        String strValueOf = String.valueOf(com.huawei.openalliance.ad.utils.w.Code());
        m mVar = this.L;
        if (mVar == null) {
            ex.V(Code, "nativeAd is null, please register first");
            return;
        }
        mVar.B(false);
        this.L.Z(false);
        this.L.C(true);
        if (this.f12897e && (eVar = this.f12899g) != null) {
            this.f12897e = false;
            eVar.Z();
        }
        if (!this.L.Y()) {
            this.L.V(true);
        }
        this.C.Code(strValueOf);
        jt jtVar = this.F;
        if (jtVar != null) {
            jtVar.Code(strValueOf);
        }
        this.C.Code();
    }

    @Override // com.huawei.hms.ads.ft
    public void V(long j, int i10) {
        bd.Code(this.f12895c);
        m mVar = this.L;
        if (mVar != null) {
            mVar.C(false);
        }
        this.C.Code(j, i10);
    }

    public void Z() {
        ex.V(Code, "onClose");
        Code((List<String>) null);
    }

    @Override // com.huawei.hms.ads.ft
    public void a_() {
        m mVar = this.L;
        if (mVar != null) {
            bd.Code(new Runnable() { // from class: com.huawei.hms.ads.nativead.NativeAdMonitor.4
                @Override // java.lang.Runnable
                public void run() {
                    m mVar2 = NativeAdMonitor.this.L;
                    if (mVar2 != null) {
                        NativeAdMonitor.this.Code(Long.valueOf(mVar2.s()), Integer.valueOf(NativeAdMonitor.this.S.I()), null, false);
                    }
                }
            }, this.f12895c, mVar.s());
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
        fu fuVar = this.S;
        if (fuVar != null) {
            fuVar.D();
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        ex.V(Code, "onDetachedFromWindow");
        fu fuVar = this.S;
        if (fuVar != null) {
            fuVar.L();
        }
    }

    @GlobalApi
    public void setNativeAd(NativeAd nativeAd) {
        bd.Code(this.f12896d);
        bd.Code(this.f12895c);
        if (nativeAd == null) {
            ex.V(Code, "nativeAd is null, can't set the nativeAd now.");
            return;
        }
        if (nativeAd instanceof bw) {
            ((bw) nativeAd).Code(this);
        }
        Code(nativeAd);
    }

    @GlobalApi
    public void unregister() {
        bd.Code(this.f12896d);
        bd.Code(this.f12895c);
        m mVar = this.L;
        if (mVar != null) {
            mVar.C(false);
        }
        View view = this.B;
        if (view != null) {
            view.setOnClickListener(null);
        }
        this.L = null;
        this.S.V();
        this.C.Code((m) null);
        this.f12900h = null;
        F();
        D();
        if (this.F != null) {
        }
        this.F = null;
    }
}
