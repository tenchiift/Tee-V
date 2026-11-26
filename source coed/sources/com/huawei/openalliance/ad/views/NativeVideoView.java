package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.Toast;
import com.huawei.hms.ads.Cif;
import com.huawei.hms.ads.VideoConfiguration;
import com.huawei.hms.ads.bv;
import com.huawei.hms.ads.ep;
import com.huawei.hms.ads.eq;
import com.huawei.hms.ads.er;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fi;
import com.huawei.hms.ads.fk;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fw;
import com.huawei.hms.ads.gk;
import com.huawei.hms.ads.go;
import com.huawei.hms.ads.ha;
import com.huawei.hms.ads.hy;
import com.huawei.hms.ads.hz;
import com.huawei.hms.ads.is;
import com.huawei.hms.ads.jt;
import com.huawei.hms.ads.jy;
import com.huawei.hms.ads.km;
import com.huawei.hms.ads.nativead.MediaContent;
import com.huawei.hms.ads.nativead.R;
import com.huawei.openalliance.ad.inter.data.k;
import com.huawei.openalliance.ad.inter.data.m;
import com.huawei.openalliance.ad.inter.data.u;
import com.huawei.openalliance.ad.utils.al;
import com.huawei.openalliance.ad.utils.ax;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class NativeVideoView extends NativeMediaView implements gk, jt, km {
    private static final String S = "NativeVideoView";
    private a D;
    private ha F;
    private boolean L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private j f20441a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private is f20442b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private u f20443c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private k f20444d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f20445e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f20446f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f20447g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f20448h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private NativeVideoControlPanel f20449i;
    private VideoView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private jy f20450k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private MediaContent f20451l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private long f20452m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f20453n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f20454o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private fw f20455p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final fg f20456q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final fk f20457r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final fh f20458s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private fi f20459t;
    private fl u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private j.a f20460v;

    public interface a {
        void Code();

        void Code(boolean z10);

        void Code(boolean z10, int i10);

        void I();

        void V();

        void V(boolean z10, int i10);

        void Z();
    }

    public NativeVideoView(Context context) {
        super(context);
        this.F = new go();
        this.L = false;
        this.f20445e = false;
        this.f20446f = 0;
        this.f20447g = false;
        this.f20456q = new fg() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onBufferingStart");
                }
                NativeVideoView.this.f20455p.V();
                NativeVideoView.this.F.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                NativeVideoView.this.F.c();
            }
        };
        this.f20457r = new fk() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                if (NativeVideoView.this.L) {
                    NativeVideoView.this.F.Code(i10);
                    if (NativeVideoView.this.f20442b != null) {
                        NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), i11, NativeVideoView.this.f20443c == null ? 0L : NativeVideoView.this.f20443c.I());
                    }
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onMediaStart: %s", Integer.valueOf(i10));
                }
                if (NativeVideoView.this.L) {
                    return;
                }
                NativeVideoView.this.L = true;
                NativeVideoView.this.f20453n = i10;
                NativeVideoView.this.f20452m = System.currentTimeMillis();
                NativeVideoView.this.i();
                ha haVar = NativeVideoView.this.F;
                if (i10 > 0) {
                    haVar.f();
                    NativeVideoView.this.f20442b.V();
                    return;
                }
                if (haVar != null && NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.F.Code(NativeVideoView.this.f20443c.I(), !"y".equals(NativeVideoView.this.f20443c.a()));
                }
                NativeVideoView.this.f20442b.Code();
                NativeVideoView.this.f20442b.Code(NativeVideoView.this.f20455p.B(), NativeVideoView.this.f20455p.Z(), NativeVideoView.this.f20452m);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView.this.j();
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView.this.k();
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, true);
                NativeVideoView.this.l();
                if (NativeVideoView.this.f20442b != null) {
                    long j = i10;
                    NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), j, j);
                }
            }
        };
        this.f20458s = new fh() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView nativeVideoView = NativeVideoView.this;
                if (((NativeMediaView) nativeVideoView).I || al.Z(nativeVideoView.getContext())) {
                    return;
                }
                Toast toastMakeText = Toast.makeText(NativeVideoView.this.getContext(), R.string.hiad_network_error, 0);
                toastMakeText.setGravity(17, 0, 0);
                toastMakeText.show();
            }
        };
        this.f20459t = new fi() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.4
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                NativeVideoView.this.f20441a.I(i10);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
            }
        };
        this.u = new fl() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V(NativeVideoView.S, "onMute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20443c.Code("n");
                    if (NativeVideoView.this.f20454o || !NativeVideoView.this.L) {
                        NativeVideoView.this.f20454o = false;
                    } else {
                        NativeVideoView.this.f20442b.Code(true);
                    }
                    NativeVideoView.this.F.V(0.0f);
                }
                NativeVideoView.this.f20441a.B(true);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(true);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V(NativeVideoView.S, "onUnmute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20454o = false;
                    NativeVideoView.this.f20443c.Code("y");
                    NativeVideoView.this.f20442b.Code(false);
                    NativeVideoView.this.F.V(1.0f);
                }
                NativeVideoView.this.f20441a.B(false);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(false);
                }
            }
        };
        this.f20460v = new j.a() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.6
            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code() {
                if (NativeVideoView.this.f20450k != null) {
                    NativeVideoView.this.f20450k.Code(5, false);
                }
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10) {
                ex.V(NativeVideoView.S, "doRealPlay, auto:" + z10);
                NativeVideoView.this.f20455p.Code();
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10, int i10) {
                NativeVideoView.this.Code(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void V(boolean z10, int i10) {
                NativeVideoView.this.V(z10, i10);
            }
        };
        Code(context);
    }

    public NativeVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.F = new go();
        this.L = false;
        this.f20445e = false;
        this.f20446f = 0;
        this.f20447g = false;
        this.f20456q = new fg() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onBufferingStart");
                }
                NativeVideoView.this.f20455p.V();
                NativeVideoView.this.F.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i10) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                NativeVideoView.this.F.c();
            }
        };
        this.f20457r = new fk() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i10, int i11) {
                if (NativeVideoView.this.L) {
                    NativeVideoView.this.F.Code(i10);
                    if (NativeVideoView.this.f20442b != null) {
                        NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), i11, NativeVideoView.this.f20443c == null ? 0L : NativeVideoView.this.f20443c.I());
                    }
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10) {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onMediaStart: %s", Integer.valueOf(i10));
                }
                if (NativeVideoView.this.L) {
                    return;
                }
                NativeVideoView.this.L = true;
                NativeVideoView.this.f20453n = i10;
                NativeVideoView.this.f20452m = System.currentTimeMillis();
                NativeVideoView.this.i();
                ha haVar = NativeVideoView.this.F;
                if (i10 > 0) {
                    haVar.f();
                    NativeVideoView.this.f20442b.V();
                    return;
                }
                if (haVar != null && NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.F.Code(NativeVideoView.this.f20443c.I(), !"y".equals(NativeVideoView.this.f20443c.a()));
                }
                NativeVideoView.this.f20442b.Code();
                NativeVideoView.this.f20442b.Code(NativeVideoView.this.f20455p.B(), NativeVideoView.this.f20455p.Z(), NativeVideoView.this.f20452m);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView.this.j();
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView.this.k();
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i10) {
                NativeVideoView.this.Code(i10, true);
                NativeVideoView.this.l();
                if (NativeVideoView.this.f20442b != null) {
                    long j = i10;
                    NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), j, j);
                }
            }
        };
        this.f20458s = new fh() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i10, int i11, int i12) {
                NativeVideoView.this.Code(i10, false);
                NativeVideoView nativeVideoView = NativeVideoView.this;
                if (((NativeMediaView) nativeVideoView).I || al.Z(nativeVideoView.getContext())) {
                    return;
                }
                Toast toastMakeText = Toast.makeText(NativeVideoView.this.getContext(), R.string.hiad_network_error, 0);
                toastMakeText.setGravity(17, 0, 0);
                toastMakeText.show();
            }
        };
        this.f20459t = new fi() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.4
            @Override // com.huawei.hms.ads.fi
            public void Code(int i10) {
                NativeVideoView.this.f20441a.I(i10);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i10) {
            }
        };
        this.u = new fl() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V(NativeVideoView.S, "onMute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20443c.Code("n");
                    if (NativeVideoView.this.f20454o || !NativeVideoView.this.L) {
                        NativeVideoView.this.f20454o = false;
                    } else {
                        NativeVideoView.this.f20442b.Code(true);
                    }
                    NativeVideoView.this.F.V(0.0f);
                }
                NativeVideoView.this.f20441a.B(true);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(true);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V(NativeVideoView.S, "onUnmute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20454o = false;
                    NativeVideoView.this.f20443c.Code("y");
                    NativeVideoView.this.f20442b.Code(false);
                    NativeVideoView.this.F.V(1.0f);
                }
                NativeVideoView.this.f20441a.B(false);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(false);
                }
            }
        };
        this.f20460v = new j.a() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.6
            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code() {
                if (NativeVideoView.this.f20450k != null) {
                    NativeVideoView.this.f20450k.Code(5, false);
                }
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10) {
                ex.V(NativeVideoView.S, "doRealPlay, auto:" + z10);
                NativeVideoView.this.f20455p.Code();
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10, int i10) {
                NativeVideoView.this.Code(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void V(boolean z10, int i10) {
                NativeVideoView.this.V(z10, i10);
            }
        };
        Code(context);
    }

    public NativeVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.F = new go();
        this.L = false;
        this.f20445e = false;
        this.f20446f = 0;
        this.f20447g = false;
        this.f20456q = new fg() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.1
            @Override // com.huawei.hms.ads.fg
            public void Code() {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onBufferingStart");
                }
                NativeVideoView.this.f20455p.V();
                NativeVideoView.this.F.b();
            }

            @Override // com.huawei.hms.ads.fg
            public void Code(int i11) {
            }

            @Override // com.huawei.hms.ads.fg
            public void V() {
                NativeVideoView.this.F.c();
            }
        };
        this.f20457r = new fk() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.2
            @Override // com.huawei.hms.ads.fk
            public void Code(int i11, int i12) {
                if (NativeVideoView.this.L) {
                    NativeVideoView.this.F.Code(i11);
                    if (NativeVideoView.this.f20442b != null) {
                        NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), i12, NativeVideoView.this.f20443c == null ? 0L : NativeVideoView.this.f20443c.I());
                    }
                }
            }

            @Override // com.huawei.hms.ads.fk
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11) {
                if (ex.Code()) {
                    ex.Code(NativeVideoView.S, "onMediaStart: %s", Integer.valueOf(i11));
                }
                if (NativeVideoView.this.L) {
                    return;
                }
                NativeVideoView.this.L = true;
                NativeVideoView.this.f20453n = i11;
                NativeVideoView.this.f20452m = System.currentTimeMillis();
                NativeVideoView.this.i();
                ha haVar = NativeVideoView.this.F;
                if (i11 > 0) {
                    haVar.f();
                    NativeVideoView.this.f20442b.V();
                    return;
                }
                if (haVar != null && NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.F.Code(NativeVideoView.this.f20443c.I(), !"y".equals(NativeVideoView.this.f20443c.a()));
                }
                NativeVideoView.this.f20442b.Code();
                NativeVideoView.this.f20442b.Code(NativeVideoView.this.f20455p.B(), NativeVideoView.this.f20455p.Z(), NativeVideoView.this.f20452m);
            }

            @Override // com.huawei.hms.ads.fk
            public void I(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativeVideoView.this.Code(i11, false);
                NativeVideoView.this.j();
            }

            @Override // com.huawei.hms.ads.fk
            public void V(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativeVideoView.this.Code(i11, false);
                NativeVideoView.this.k();
            }

            @Override // com.huawei.hms.ads.fk
            public void Z(com.huawei.openalliance.ad.media.b bVar, int i11) {
                NativeVideoView.this.Code(i11, true);
                NativeVideoView.this.l();
                if (NativeVideoView.this.f20442b != null) {
                    long j = i11;
                    NativeVideoView.this.f20442b.Code(NativeVideoView.this.getContext(), j, j);
                }
            }
        };
        this.f20458s = new fh() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.3
            @Override // com.huawei.hms.ads.fh
            public void Code(com.huawei.openalliance.ad.media.b bVar, int i11, int i12, int i13) {
                NativeVideoView.this.Code(i11, false);
                NativeVideoView nativeVideoView = NativeVideoView.this;
                if (((NativeMediaView) nativeVideoView).I || al.Z(nativeVideoView.getContext())) {
                    return;
                }
                Toast toastMakeText = Toast.makeText(NativeVideoView.this.getContext(), R.string.hiad_network_error, 0);
                toastMakeText.setGravity(17, 0, 0);
                toastMakeText.show();
            }
        };
        this.f20459t = new fi() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.4
            @Override // com.huawei.hms.ads.fi
            public void Code(int i11) {
                NativeVideoView.this.f20441a.I(i11);
            }

            @Override // com.huawei.hms.ads.fi
            public void V(int i11) {
            }
        };
        this.u = new fl() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.5
            @Override // com.huawei.hms.ads.fl
            public void Code() {
                ex.V(NativeVideoView.S, "onMute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20443c.Code("n");
                    if (NativeVideoView.this.f20454o || !NativeVideoView.this.L) {
                        NativeVideoView.this.f20454o = false;
                    } else {
                        NativeVideoView.this.f20442b.Code(true);
                    }
                    NativeVideoView.this.F.V(0.0f);
                }
                NativeVideoView.this.f20441a.B(true);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(true);
                }
            }

            @Override // com.huawei.hms.ads.fl
            public void V() {
                ex.V(NativeVideoView.S, "onUnmute");
                if (NativeVideoView.this.f20443c != null) {
                    NativeVideoView.this.f20454o = false;
                    NativeVideoView.this.f20443c.Code("y");
                    NativeVideoView.this.f20442b.Code(false);
                    NativeVideoView.this.F.V(1.0f);
                }
                NativeVideoView.this.f20441a.B(false);
                if (NativeVideoView.this.D != null) {
                    NativeVideoView.this.D.Code(false);
                }
            }
        };
        this.f20460v = new j.a() { // from class: com.huawei.openalliance.ad.views.NativeVideoView.6
            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code() {
                if (NativeVideoView.this.f20450k != null) {
                    NativeVideoView.this.f20450k.Code(5, false);
                }
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10) {
                ex.V(NativeVideoView.S, "doRealPlay, auto:" + z10);
                NativeVideoView.this.f20455p.Code();
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void Code(boolean z10, int i11) {
                NativeVideoView.this.Code(z10, i11);
            }

            @Override // com.huawei.openalliance.ad.views.j.a
            public void V(boolean z10, int i11) {
                NativeVideoView.this.V(z10, i11);
            }
        };
        Code(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10, boolean z10) {
        u uVar = this.f20443c;
        if (uVar != null) {
            uVar.Code(z10 ? 0 : i10);
        }
        this.f20455p.I();
        if (this.L) {
            this.L = false;
            if (z10) {
                this.f20442b.Code(this.f20452m, System.currentTimeMillis(), this.f20453n, i10);
                this.F.a();
            } else {
                this.f20442b.V(this.f20452m, System.currentTimeMillis(), this.f20453n, i10);
                this.F.e();
            }
        }
    }

    private void Code(Context context) {
        this.f20442b = new Cif(context, this);
        LayoutInflater.from(context).inflate(R.layout.hiad_native_video_view, this);
        this.j = (VideoView) findViewById(R.id.hiad_id_video_view);
        this.f20449i = (NativeVideoControlPanel) findViewById(R.id.hiad_native_video_ctrl_panel);
        this.j.setStandalone(false);
        this.j.setScreenOnWhilePlaying(true);
        this.j.setAutoScaleResizeLayoutOnVideoSizeChange(false);
        j jVar = new j(this.j, this.f20449i);
        this.f20441a = jVar;
        jVar.Code(this.f20460v);
        this.j.Code(this.f20457r);
        this.j.Code(this.f20456q);
        this.j.Code(this.f20458s);
        this.j.Code(this.u);
        this.j.Code(this.f20459t);
        this.f20455p = new fw(getTAG());
    }

    private void Code(MediaContent mediaContent) {
        this.f20441a.Code(mediaContent.getImage());
        if (mediaContent.getAspectRatio() > 0.0f) {
            setRatio(Float.valueOf(mediaContent.getAspectRatio()));
        }
    }

    private void Code(k kVar) {
        if (kVar.B() > 0) {
            setRatio(Float.valueOf((kVar.C() * 1.0f) / kVar.B()));
        }
        if (c()) {
            return;
        }
        this.f20442b.Code(kVar);
    }

    private void Code(m mVar) {
        if (mVar.B() != null) {
            this.F.Code(hz.Code(0.0f, m(), hy.STANDALONE));
        }
    }

    private void Code(u uVar) {
        ep epVarCode = eq.Code();
        if (epVarCode == null || uVar == null) {
            return;
        }
        int iCode = epVarCode.Code();
        uVar.Code(iCode);
        ex.V(S, "obtain progress from linked view " + iCode);
        n();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(boolean z10, int i10) {
        a aVar = this.D;
        if (aVar != null) {
            aVar.Code(z10, i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(boolean z10, int i10) {
        a aVar = this.D;
        if (aVar != null) {
            aVar.V(z10, i10);
        }
    }

    private void b() {
        ex.V(S, "setInnerListener");
        this.j.Code(this.f20458s);
        this.j.Code(this.u);
        this.f20441a.Z(!g());
    }

    private boolean c() {
        m mVar = ((NativeMediaView) this).B;
        return (mVar == null || mVar.aj() != null) ? false : false;
    }

    private void d() {
        m mVar = ((NativeMediaView) this).B;
        if (mVar == null) {
            return;
        }
        this.f20443c = mVar.B();
        if (((NativeMediaView) this).B.aj() != null) {
            VideoConfiguration videoConfiguration = ((NativeMediaView) this).B.aj().getVideoConfiguration();
            if (videoConfiguration != null) {
                Code(videoConfiguration.isStartMuted());
                setAudioFocusType(videoConfiguration.getAudioFocusType());
            } else {
                Code(true);
            }
        }
        if (this.f20443c == null) {
            this.f20441a.B();
            return;
        }
        this.f20441a.Code(this.j);
        this.f20446f = ((NativeMediaView) this).B.ap();
        this.f20441a.Code(this.f20443c);
        Float fG = this.f20443c.g();
        if (fG == null) {
            fG = Float.valueOf(1.7777778f);
        }
        setRatio(fG);
        this.f20441a.B(this.f20446f);
        this.f20441a.Z(!g());
        this.f20441a.V(getContinuePlayTime());
        this.f20441a.I(this.f20443c.I());
        this.f20441a.Z(this.f20443c.f());
        this.f20442b.Code(this.f20443c);
        this.f20449i.setNonWifiAlertMsg(this.f20443c.Z() > 0 ? getResources().getString(R.string.hiad_consume_data_to_play_video, ax.Code(getContext(), this.f20443c.Z())) : getResources().getString(R.string.hiad_consume_data_to_play_video_no_data_size));
    }

    private void e() {
        if (((NativeMediaView) this).B == null) {
            return;
        }
        MediaContent mediaContent = this.f20451l;
        if (mediaContent != null && mediaContent.getImage() != null) {
            MediaContent mediaContent2 = this.f20451l;
            if (!(mediaContent2 instanceof bv)) {
                Code(mediaContent2);
                return;
            }
        }
        List<k> listZ = ((NativeMediaView) this).B.Z();
        if (listZ == null || listZ.size() <= 0) {
            return;
        }
        k kVar = listZ.get(0);
        this.f20444d = kVar;
        if (kVar != null) {
            MediaContent mediaContent3 = this.f20451l;
            if (mediaContent3 == null || mediaContent3.getImage() == null) {
                Code(this.f20444d);
                return;
            }
            MediaContent mediaContent4 = this.f20451l;
            if (!(mediaContent4 instanceof bv)) {
                Code(mediaContent4);
            } else if (((bv) mediaContent4).Code(this.f20444d.Z())) {
                Code(this.f20451l);
            } else {
                Code(this.f20444d);
            }
        }
    }

    private void f() {
        this.f20445e = false;
        this.f20441a.S(true);
    }

    private boolean g() {
        u uVar = this.f20443c;
        return uVar != null && TextUtils.equals(uVar.a(), "y");
    }

    private int getContinuePlayTime() {
        u uVar = this.f20443c;
        if (uVar == null) {
            ex.Code(S, "getContinuePlayTime other");
            return 0;
        }
        int iL = uVar.L();
        if (iL >= 5000) {
            return iL;
        }
        return 0;
    }

    private String getTAG() {
        return S + "_" + hashCode();
    }

    private boolean h() {
        u uVar = this.f20443c;
        if (uVar == null) {
            return false;
        }
        if (uVar.L() < this.f20443c.I()) {
            return TextUtils.equals(this.f20443c.B(), "y");
        }
        this.f20443c.Code(0);
        ex.V(S, "play progress bigger than video duration, skip autoPlay.");
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        a aVar = this.D;
        if (aVar != null) {
            aVar.Code();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        a aVar = this.D;
        if (aVar != null) {
            aVar.Z();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        a aVar = this.D;
        if (aVar != null) {
            aVar.V();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l() {
        a aVar = this.D;
        if (aVar != null) {
            aVar.I();
        }
    }

    private boolean m() {
        if (this.f20443c == null || !al.Z(getContext()) || !h()) {
            return false;
        }
        if (this.f20443c.f() == 1) {
            return true;
        }
        return this.f20443c.f() == 0 && al.I(getContext());
    }

    private void n() {
        eq.Code(null);
        er.Code(getContext()).V();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public void B() {
        ex.V(S, "onViewShownBetweenFullAndPartial");
        this.f20441a.C(true);
        b();
    }

    public void C() {
        this.j.b();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public void Code() {
        super.Code();
        this.j.setNeedPauseOnSurfaceDestory(true);
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(long j) {
        this.f20442b.Code(j);
    }

    public void Code(ha haVar, m mVar) {
        this.F = haVar;
        Code(mVar);
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(k kVar, Drawable drawable) {
        k kVar2 = this.f20444d;
        if (kVar2 == null || kVar == null || !TextUtils.equals(kVar2.Z(), kVar.Z())) {
            return;
        }
        com.huawei.hms.ads.u uVar = new com.huawei.hms.ads.u(this.f20444d, false);
        uVar.Code(drawable);
        this.f20451l = new bv(uVar);
        this.f20441a.Code(drawable);
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(u uVar, boolean z10) {
        u uVar2;
        String str = S;
        ex.V(str, "onCheckVideoResult: %s", Boolean.valueOf(z10));
        if (!z10 || (uVar2 = this.f20443c) == null || uVar == null || !TextUtils.equals(uVar2.V(), uVar.V())) {
            return;
        }
        this.f20445e = true;
        this.f20441a.Code(uVar.V());
        if (((NativeMediaView) this).V) {
            this.f20441a.V(getContinuePlayTime());
            boolean zH = h();
            ex.V(str, "onCheckVideoResult - full shown, autoPlay: %s", Boolean.valueOf(zH));
            this.f20441a.I(zH);
            if (m()) {
                long jS = ((long) uVar.S()) - (System.currentTimeMillis() - this.f20448h);
                if (jS < 0) {
                    jS = 0;
                }
                this.f20441a.Code(jS);
            }
        }
    }

    @Override // com.huawei.hms.ads.jt
    public void Code(String str) {
        this.f20442b.Code(str);
    }

    public void Code(boolean z10) {
        ex.V(S, "customToggleVideoMute, customMuteState is " + z10);
        u uVar = this.f20443c;
        if (uVar != null) {
            uVar.Code(z10 ? "n" : "y");
        }
    }

    public void D() {
        this.f20441a.V(false);
    }

    public void F() {
        this.j.c();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public void I() {
        ex.V(S, "onViewPartialHidden");
        this.f20447g = false;
        this.j.V(this.f20458s);
        this.j.V(this.u);
        if (this.f20443c != null) {
            this.f20441a.C(false);
            this.f20441a.I(false);
            this.f20441a.C();
            this.f20441a.S();
        }
    }

    public void L() {
        this.f20441a.D();
    }

    @Override // com.huawei.hms.ads.jt
    public void S() {
        this.f20441a.S();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public void V() {
        this.f20448h = System.currentTimeMillis();
        this.f20441a.C(true);
        Code(this.f20443c);
        b();
        String str = S;
        ex.V(str, "onViewFullShown hashCheckSuccess: %s", Boolean.valueOf(this.f20445e));
        if (this.f20445e) {
            boolean zH = h();
            ex.V(str, "onViewFullShown autoplay: %s", Boolean.valueOf(zH));
            this.f20441a.I(zH);
            this.f20441a.V(getContinuePlayTime());
            if (m()) {
                this.f20441a.Code(this.f20443c.S());
            }
        }
    }

    @Override // com.huawei.hms.ads.km
    public void destroyView() {
        this.j.destroyView();
        this.f20451l = null;
        this.F.I();
    }

    public float getAspectRatio() {
        Float fG;
        u uVar = this.f20443c;
        if (uVar == null || (fG = uVar.g()) == null) {
            return 0.0f;
        }
        return fG.floatValue();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public int getAutoPlayAreaPercentageThresshold() {
        u uVar = this.f20443c;
        return uVar != null ? uVar.c() : super.getAutoPlayAreaPercentageThresshold();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView
    public int getHiddenAreaPercentageThreshhold() {
        u uVar = this.f20443c;
        return uVar != null ? Math.max(100 - uVar.d(), 0) : super.getHiddenAreaPercentageThreshhold();
    }

    public MediaContent getMediaContent() {
        return this.f20451l;
    }

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    public ImageView getPreviewImageView() {
        return this.f20449i.S();
    }

    public VideoView getVideoView() {
        return this.j;
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView, android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView, android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.F.I();
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
        this.f20441a.L();
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
        this.f20441a.a();
        ex.V(S, "resumeView");
        b();
        ((NativeMediaView) this).V = false;
        ((NativeMediaView) this).C.onGlobalLayout();
        this.j.setNeedPauseOnSurfaceDestory(true);
    }

    public void setAudioFocusType(int i10) {
        this.j.setAudioFocusType(i10);
    }

    public void setCoverClickListener(View.OnClickListener onClickListener) {
        this.f20441a.Code(onClickListener);
    }

    public void setMediaContent(MediaContent mediaContent) {
        this.f20451l = mediaContent;
    }

    @Override // com.huawei.openalliance.ad.views.NativeMediaView, com.huawei.hms.ads.jt
    public void setNativeAd(com.huawei.openalliance.ad.inter.data.g gVar) {
        String str = S;
        StringBuilder sb2 = new StringBuilder("setNativeAd ");
        sb2.append(gVar != null ? gVar.L() : "null");
        ex.V(str, sb2.toString());
        if (gVar == null) {
            this.f20451l = null;
        }
        com.huawei.openalliance.ad.media.c currentState = this.j.getCurrentState();
        if (((NativeMediaView) this).B == gVar && currentState.V(com.huawei.openalliance.ad.media.e.IDLE) && currentState.V(com.huawei.openalliance.ad.media.e.ERROR)) {
            ex.V(str, "setNativeAd - has the same ad");
            return;
        }
        super.setNativeAd(gVar);
        f();
        this.f20442b.Code(((NativeMediaView) this).B);
        if (((NativeMediaView) this).B != null) {
            e();
            d();
            this.f20441a.C(false);
        } else {
            this.f20441a.Z(true);
            this.f20443c = null;
            this.f20451l = null;
        }
        if (!h() || g()) {
            return;
        }
        this.f20454o = true;
    }

    public void setNotShowDataUsageAlert(boolean z10) {
        this.f20441a.F(z10);
    }

    @Override // com.huawei.hms.ads.jt
    public void setPpsNativeView(jy jyVar) {
        this.f20450k = jyVar;
    }

    public void setVideoEventListener(a aVar) {
        this.D = aVar;
    }
}
