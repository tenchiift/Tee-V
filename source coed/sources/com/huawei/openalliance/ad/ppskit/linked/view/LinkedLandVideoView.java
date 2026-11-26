package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.huawei.openalliance.ad.ppskit.activity.PPSActivity;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.inter.data.ImageInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo;
import com.huawei.openalliance.ad.ppskit.ll;
import com.huawei.openalliance.ad.ppskit.lm;
import com.huawei.openalliance.ad.ppskit.ln;
import com.huawei.openalliance.ad.ppskit.lo;
import com.huawei.openalliance.ad.ppskit.lp;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mh;
import com.huawei.openalliance.ad.ppskit.mi;
import com.huawei.openalliance.ad.ppskit.nh;
import com.huawei.openalliance.ad.ppskit.ni;
import com.huawei.openalliance.ad.ppskit.nj;
import com.huawei.openalliance.ad.ppskit.nk;
import com.huawei.openalliance.ad.ppskit.nl;
import com.huawei.openalliance.ad.ppskit.nv;
import com.huawei.openalliance.ad.ppskit.utils.cf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.views.VideoView;
import com.huawei.openalliance.ad.ppskit.yp;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LinkedLandVideoView extends LinkedMediaView implements b, yp {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f16578g = "LinkedLandVideoView";
    private long A;
    private long B;
    private final nk C;
    private nh D;
    private final ni E;
    private d F;
    private LinkedAppDetailView G;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public View f16579a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private a f16580h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private LinkedLandView.a f16581i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private e f16582k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private ll f16583l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private lo f16584m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private VideoInfo f16585n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ImageInfo f16586o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f16587p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private long f16588q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private LinkedNativeViewControlPanel f16589r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private VideoView f16590s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.linked.view.a f16591t;
    private Context u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f16592v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private nv f16593w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private final nj f16594x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private final nl f16595y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private final e.a f16596z;

    public interface a {
        void a();

        void a(boolean z10);

        void a(boolean z10, int i10);

        void b();

        void b(boolean z10, int i10);

        void c();

        void d();
    }

    public LinkedLandVideoView(Context context) {
        super(context);
        this.j = false;
        this.f16587p = false;
        this.f16592v = false;
        this.f16594x = new nj() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i10) {
                LinkedLandVideoView.this.f16582k.c(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i10) {
            }
        };
        this.f16595y = new nl() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                lw.b(LinkedLandVideoView.f16578g, "onMute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("n");
                    LinkedLandVideoView.this.f16584m.a(true);
                }
                LinkedLandVideoView.this.f16582k.e(true);
                if (LinkedLandVideoView.this.f16580h != null) {
                    LinkedLandVideoView.this.f16580h.a(true);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                lw.b(LinkedLandVideoView.f16578g, "onUnmute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("y");
                    LinkedLandVideoView.this.f16584m.a(false);
                }
                LinkedLandVideoView.this.f16582k.e(false);
            }
        };
        this.f16596z = new e.a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.c();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10) {
                lw.b(LinkedLandVideoView.f16578g, "doRealPlay, auto:" + z10);
                LinkedLandVideoView.this.f16593w.a();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10, int i10) {
                LinkedLandVideoView.this.a(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.d();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b(boolean z10, int i10) {
                LinkedLandVideoView.this.b(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void c() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            LinkedLandVideoView.this.f16584m.c(LinkedLandVideoView.this.A, System.currentTimeMillis(), LinkedLandVideoView.this.B, LinkedLandVideoView.this.f16590s.getCurrentPosition());
                        }
                    });
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void d() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.e();
                }
            }
        };
        this.C = new nk() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, i11, LinkedLandVideoView.this.f16585n == null ? 0L : LinkedLandVideoView.this.f16585n.getVideoDuration());
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onMediaStart: %s", Integer.valueOf(i10));
                }
                LinkedLandVideoView.this.f16592v = true;
                if (LinkedLandVideoView.this.j) {
                    return;
                }
                LinkedLandVideoView.this.j = true;
                LinkedLandVideoView.this.B = i10;
                LinkedLandVideoView.this.A = System.currentTimeMillis();
                LinkedLandVideoView.this.y();
                lo loVar = LinkedLandVideoView.this.f16584m;
                if (i10 > 0) {
                    loVar.b();
                } else {
                    loVar.a();
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.f16593w.e(), LinkedLandVideoView.this.f16593w.d(), LinkedLandVideoView.this.A);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, false);
                LinkedLandVideoView.this.A();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, false);
                LinkedLandVideoView.this.z();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, true);
                LinkedLandVideoView.this.B();
                if (LinkedLandVideoView.this.f16584m != null) {
                    long j = i10;
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, j, j);
                }
            }
        };
        this.D = new nh() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onBufferingStart");
                }
                LinkedLandVideoView.this.f16593w.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
            }
        };
        this.E = new ni() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                LinkedLandVideoView.this.a(i10, false);
                if (LinkedLandVideoView.this.f16581i != null) {
                    LinkedLandVideoView.this.f16581i.a(mhVar, i10, i11, i12);
                }
                LinkedLandVideoView linkedLandVideoView = LinkedLandVideoView.this;
                if (((LinkedMediaView) linkedLandVideoView).f16621e || cf.e(linkedLandVideoView.getContext())) {
                    return;
                }
                LinkedLandVideoView.this.f16582k.k();
            }
        };
        this.F = new d();
        a(context);
    }

    public LinkedLandVideoView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.j = false;
        this.f16587p = false;
        this.f16592v = false;
        this.f16594x = new nj() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i10) {
                LinkedLandVideoView.this.f16582k.c(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i10) {
            }
        };
        this.f16595y = new nl() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                lw.b(LinkedLandVideoView.f16578g, "onMute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("n");
                    LinkedLandVideoView.this.f16584m.a(true);
                }
                LinkedLandVideoView.this.f16582k.e(true);
                if (LinkedLandVideoView.this.f16580h != null) {
                    LinkedLandVideoView.this.f16580h.a(true);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                lw.b(LinkedLandVideoView.f16578g, "onUnmute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("y");
                    LinkedLandVideoView.this.f16584m.a(false);
                }
                LinkedLandVideoView.this.f16582k.e(false);
            }
        };
        this.f16596z = new e.a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.c();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10) {
                lw.b(LinkedLandVideoView.f16578g, "doRealPlay, auto:" + z10);
                LinkedLandVideoView.this.f16593w.a();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10, int i10) {
                LinkedLandVideoView.this.a(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.d();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b(boolean z10, int i10) {
                LinkedLandVideoView.this.b(z10, i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void c() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            LinkedLandVideoView.this.f16584m.c(LinkedLandVideoView.this.A, System.currentTimeMillis(), LinkedLandVideoView.this.B, LinkedLandVideoView.this.f16590s.getCurrentPosition());
                        }
                    });
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void d() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.e();
                }
            }
        };
        this.C = new nk() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i10, int i11) {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, i11, LinkedLandVideoView.this.f16585n == null ? 0L : LinkedLandVideoView.this.f16585n.getVideoDuration());
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i10) {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onMediaStart: %s", Integer.valueOf(i10));
                }
                LinkedLandVideoView.this.f16592v = true;
                if (LinkedLandVideoView.this.j) {
                    return;
                }
                LinkedLandVideoView.this.j = true;
                LinkedLandVideoView.this.B = i10;
                LinkedLandVideoView.this.A = System.currentTimeMillis();
                LinkedLandVideoView.this.y();
                lo loVar = LinkedLandVideoView.this.f16584m;
                if (i10 > 0) {
                    loVar.b();
                } else {
                    loVar.a();
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.f16593w.e(), LinkedLandVideoView.this.f16593w.d(), LinkedLandVideoView.this.A);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, false);
                LinkedLandVideoView.this.A();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, false);
                LinkedLandVideoView.this.z();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i10) {
                LinkedLandVideoView.this.a(i10, true);
                LinkedLandVideoView.this.B();
                if (LinkedLandVideoView.this.f16584m != null) {
                    long j = i10;
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, j, j);
                }
            }
        };
        this.D = new nh() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onBufferingStart");
                }
                LinkedLandVideoView.this.f16593w.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i10) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
            }
        };
        this.E = new ni() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i10, int i11, int i12) {
                LinkedLandVideoView.this.a(i10, false);
                if (LinkedLandVideoView.this.f16581i != null) {
                    LinkedLandVideoView.this.f16581i.a(mhVar, i10, i11, i12);
                }
                LinkedLandVideoView linkedLandVideoView = LinkedLandVideoView.this;
                if (((LinkedMediaView) linkedLandVideoView).f16621e || cf.e(linkedLandVideoView.getContext())) {
                    return;
                }
                LinkedLandVideoView.this.f16582k.k();
            }
        };
        this.F = new d();
        a(context);
    }

    public LinkedLandVideoView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.j = false;
        this.f16587p = false;
        this.f16592v = false;
        this.f16594x = new nj() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.1
            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void a(int i11) {
                LinkedLandVideoView.this.f16582k.c(i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nj
            public void b(int i11) {
            }
        };
        this.f16595y = new nl() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.2
            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void a() {
                lw.b(LinkedLandVideoView.f16578g, "onMute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("n");
                    LinkedLandVideoView.this.f16584m.a(true);
                }
                LinkedLandVideoView.this.f16582k.e(true);
                if (LinkedLandVideoView.this.f16580h != null) {
                    LinkedLandVideoView.this.f16580h.a(true);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nl
            public void b() {
                lw.b(LinkedLandVideoView.f16578g, "onUnmute");
                if (LinkedLandVideoView.this.f16585n != null) {
                    LinkedLandVideoView.this.f16585n.e("y");
                    LinkedLandVideoView.this.f16584m.a(false);
                }
                LinkedLandVideoView.this.f16582k.e(false);
            }
        };
        this.f16596z = new e.a() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3
            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.c();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10) {
                lw.b(LinkedLandVideoView.f16578g, "doRealPlay, auto:" + z10);
                LinkedLandVideoView.this.f16593w.a();
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void a(boolean z10, int i11) {
                LinkedLandVideoView.this.a(z10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.d();
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void b(boolean z10, int i11) {
                LinkedLandVideoView.this.b(z10, i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void c() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    r.f(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            LinkedLandVideoView.this.f16584m.c(LinkedLandVideoView.this.A, System.currentTimeMillis(), LinkedLandVideoView.this.B, LinkedLandVideoView.this.f16590s.getCurrentPosition());
                        }
                    });
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.linked.view.e.a
            public void d() {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.e();
                }
            }
        };
        this.C = new nk() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.4
            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(int i11, int i12) {
                if (LinkedLandVideoView.this.f16584m != null) {
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, i12, LinkedLandVideoView.this.f16585n == null ? 0L : LinkedLandVideoView.this.f16585n.getVideoDuration());
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void a(mh mhVar, int i11) {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onMediaStart: %s", Integer.valueOf(i11));
                }
                LinkedLandVideoView.this.f16592v = true;
                if (LinkedLandVideoView.this.j) {
                    return;
                }
                LinkedLandVideoView.this.j = true;
                LinkedLandVideoView.this.B = i11;
                LinkedLandVideoView.this.A = System.currentTimeMillis();
                LinkedLandVideoView.this.y();
                lo loVar = LinkedLandVideoView.this.f16584m;
                if (i11 > 0) {
                    loVar.b();
                } else {
                    loVar.a();
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.f16593w.e(), LinkedLandVideoView.this.f16593w.d(), LinkedLandVideoView.this.A);
                }
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void b(mh mhVar, int i11) {
                LinkedLandVideoView.this.a(i11, false);
                LinkedLandVideoView.this.A();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void c(mh mhVar, int i11) {
                LinkedLandVideoView.this.a(i11, false);
                LinkedLandVideoView.this.z();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nk
            public void d(mh mhVar, int i11) {
                LinkedLandVideoView.this.a(i11, true);
                LinkedLandVideoView.this.B();
                if (LinkedLandVideoView.this.f16584m != null) {
                    long j = i11;
                    LinkedLandVideoView.this.f16584m.a(LinkedLandVideoView.this.u, j, j);
                }
            }
        };
        this.D = new nh() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.5
            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a() {
                if (lw.a()) {
                    lw.a(LinkedLandVideoView.f16578g, "onBufferingStart");
                }
                LinkedLandVideoView.this.f16593w.b();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void a(int i11) {
            }

            @Override // com.huawei.openalliance.ad.ppskit.nh
            public void b() {
            }
        };
        this.E = new ni() { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.6
            @Override // com.huawei.openalliance.ad.ppskit.ni
            public void a(mh mhVar, int i11, int i12, int i13) {
                LinkedLandVideoView.this.a(i11, false);
                if (LinkedLandVideoView.this.f16581i != null) {
                    LinkedLandVideoView.this.f16581i.a(mhVar, i11, i12, i13);
                }
                LinkedLandVideoView linkedLandVideoView = LinkedLandVideoView.this;
                if (((LinkedMediaView) linkedLandVideoView).f16621e || cf.e(linkedLandVideoView.getContext())) {
                    return;
                }
                LinkedLandVideoView.this.f16582k.k();
            }
        };
        this.F = new d();
        a(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A() {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void B() {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.c();
        }
        LinkedLandView.a aVar2 = this.f16581i;
        if (aVar2 != null) {
            aVar2.a();
        }
    }

    private boolean C() {
        ll llVar;
        VideoInfo videoInfo = this.f16585n;
        if (videoInfo == null) {
            return false;
        }
        if (videoInfo.getVideoPlayMode() == 1 && (llVar = this.f16583l) != null && !TextUtils.isEmpty(llVar.S())) {
            lw.a(f16578g, "realMediaPath is valid");
            return true;
        }
        if (!cf.e(getContext()) || !x()) {
            return false;
        }
        if (this.f16585n.getAutoPlayNetwork() == 1) {
            return true;
        }
        return this.f16585n.getAutoPlayNetwork() == 0 && cf.c(getContext());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, boolean z10) {
        VideoInfo videoInfo = this.f16585n;
        if (videoInfo != null) {
            videoInfo.e(z10 ? 0 : i10);
        }
        this.f16593w.c();
        if (this.j) {
            this.j = false;
            if (z10) {
                this.f16584m.a(this.A, System.currentTimeMillis(), this.B, i10);
            } else {
                this.f16584m.b(this.A, System.currentTimeMillis(), this.B, i10);
            }
        }
    }

    private void a(Context context) {
        String str;
        String str2;
        try {
            this.u = context;
            if (lw.a()) {
                lw.a(f16578g, "init LinkedLandVideoView");
            }
            this.f16593w = new nv(f16578g);
            this.f16584m = new ln(context, this);
            this.f16579a = LayoutInflater.from(context).inflate(R.layout.hiad_linked_native_video_view, this);
            this.f16590s = (VideoView) findViewById(R.id.hiad_id_video_view);
            this.f16589r = (LinkedNativeViewControlPanel) findViewById(R.id.hiad_link_native_video_ctrl_panel);
            this.G = (LinkedAppDetailView) findViewById(R.id.hiad_link_app_detail);
            this.f16590s.setStandalone(true);
            this.f16590s.setScreenOnWhilePlaying(true);
            this.f16590s.setAutoScaleResizeLayoutOnVideoSizeChange(false);
            e eVar = new e(context, this.f16590s, this.f16589r);
            this.f16582k = eVar;
            eVar.a(this.F);
            this.f16582k.a(this.f16596z);
            this.f16590s.a(this.C);
            this.f16590s.a(this.D);
            this.f16590s.a(this.E);
            this.f16590s.a(this.f16595y);
            this.f16590s.a(this.f16594x);
        } catch (RuntimeException unused) {
            str = f16578g;
            str2 = "init RuntimeException";
            lw.c(str, str2);
        } catch (Exception unused2) {
            str = f16578g;
            str2 = "init error";
            lw.c(str, str2);
        }
    }

    private void a(ImageInfo imageInfo) {
        if (imageInfo.getHeight() > 0) {
            setRatio(Float.valueOf((imageInfo.getWidth() * 1.0f) / imageInfo.getHeight()));
        }
        this.f16584m.a(imageInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10, int i10) {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.a(z10, i10);
        }
    }

    private boolean a(VideoInfo videoInfo) {
        if (this.f16585n == null || videoInfo == null || videoInfo.getVideoDownloadUrl() == null) {
            return false;
        }
        return videoInfo.getVideoDownloadUrl().startsWith(et.f14877g) || TextUtils.equals(this.f16585n.getVideoDownloadUrl(), videoInfo.getVideoDownloadUrl());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(boolean z10, int i10) {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.b(z10, i10);
        }
    }

    private void s() {
        lw.b(f16578g, "setInnerListener");
        this.f16590s.a(this.E);
        this.f16590s.a(this.f16595y);
        this.f16582k.d(!w());
    }

    private void t() {
        List<ImageInfo> listL;
        ll llVar = this.f16583l;
        if (llVar == null || (listL = llVar.L()) == null || listL.size() <= 0) {
            return;
        }
        ImageInfo imageInfo = listL.get(0);
        this.f16586o = imageInfo;
        if (imageInfo != null) {
            a(imageInfo);
        }
    }

    private void u() {
        ll llVar = this.f16583l;
        if (llVar == null) {
            return;
        }
        VideoInfo videoInfoF = llVar.F();
        this.f16585n = videoInfoF;
        if (videoInfoF == null) {
            this.f16582k.c();
            return;
        }
        b(videoInfoF.getSoundSwitch());
        Float videoRatio = this.f16585n.getVideoRatio();
        if (videoRatio == null) {
            videoRatio = Float.valueOf(1.7777778f);
        }
        setRatio(videoRatio);
        this.f16582k.a(new lp(this.u, this.f16590s, this.f16585n, this.f16583l));
        this.f16582k.i(this.f16585n.getVideoPlayMode());
        this.f16582k.d(!w());
        this.f16582k.b(getContinuePlayTime());
        this.f16582k.d(this.f16585n.getVideoDuration());
        this.f16582k.g(this.f16585n.getAutoPlayNetwork());
        this.f16582k.i(true);
        if (TextUtils.isEmpty(im.a(this.u, aw.hr).c(this.u, this.f16583l.S()))) {
            int videoFileSize = this.f16585n.getVideoFileSize();
            this.f16582k.e(videoFileSize);
            this.f16589r.setNonWifiAlertMsg(videoFileSize > 0 ? getResources().getString(R.string.hiad_consume_data_to_play_video, de.a(getContext(), this.f16585n.getVideoFileSize())) : getResources().getString(R.string.hiad_consume_data_to_play_video_no_data_size));
        } else {
            this.f16585n.a(this.f16583l.S());
        }
        this.f16584m.a(this.f16585n);
    }

    private void v() {
        this.f16587p = false;
        this.f16582k.g(true);
    }

    private boolean w() {
        VideoInfo videoInfo = this.f16585n;
        return videoInfo != null && TextUtils.equals(videoInfo.getSoundSwitch(), "y");
    }

    private boolean x() {
        VideoInfo videoInfo = this.f16585n;
        return videoInfo != null && TextUtils.equals(videoInfo.getVideoAutoPlay(), "y");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void y() {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.a();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z() {
        a aVar = this.f16580h;
        if (aVar != null) {
            aVar.d();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void a() {
        this.f16582k.g();
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void a(ImageInfo imageInfo, Bitmap bitmap) {
        ImageInfo imageInfo2 = this.f16586o;
        if (imageInfo2 == null || imageInfo == null || !TextUtils.equals(imageInfo2.getUrl(), imageInfo.getUrl())) {
            return;
        }
        this.f16582k.a(bitmap);
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void a(ImageInfo imageInfo, Drawable drawable) {
        ImageInfo imageInfo2 = this.f16586o;
        if (imageInfo2 == null || imageInfo == null || !TextUtils.equals(imageInfo2.getUrl(), imageInfo.getUrl())) {
            return;
        }
        this.f16582k.a(drawable);
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void a(VideoInfo videoInfo, boolean z10) {
        ll llVar;
        String str = f16578g;
        lw.b(str, "onCheckVideoResult: %s", Boolean.valueOf(z10));
        if (!z10 && (llVar = this.f16583l) != null && llVar.o() != null && this.f16583l.o().ap() != null && videoInfo != null && de.i(videoInfo.getVideoDownloadUrl()) && (this.f16583l.o().ap().intValue() == 3 || this.f16583l.o().ap().intValue() == 5)) {
            lw.a(str, "jssdk request type allow play http link video url when video mode is CACHE_MODE");
            z10 = true;
        }
        if (!z10 || !a(videoInfo)) {
            LinkedLandView.a aVar = this.f16581i;
            if (aVar != null) {
                aVar.a(null, 0, 0, 0);
                return;
            }
            return;
        }
        this.f16587p = true;
        this.f16582k.a(videoInfo.getVideoDownloadUrl());
        if (((LinkedMediaView) this).f16620d) {
            this.f16582k.b(getContinuePlayTime());
            boolean zX = x();
            lw.b(str, "onCheckVideoResult - full shown, autoPlay: %s", Boolean.valueOf(zX));
            this.f16582k.c(zX);
            long timeBeforeVideoAutoPlay = ((long) videoInfo.getTimeBeforeVideoAutoPlay()) - (System.currentTimeMillis() - this.f16588q);
            if (timeBeforeVideoAutoPlay < 0) {
                timeBeforeVideoAutoPlay = 0;
            }
            this.f16582k.a(timeBeforeVideoAutoPlay);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void a(String str) {
        this.f16584m.a(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public LinkedAppDetailView b() {
        return this.G;
    }

    public void b(String str) {
        lw.a(f16578g, "customToggleVideoMute %s", str);
        VideoInfo videoInfo = this.f16585n;
        if (videoInfo != null) {
            videoInfo.e(str);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public VideoView c() {
        return this.f16590s;
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public LinkedNativeViewControlPanel d() {
        return this.f16589r;
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void e() {
        View view = this.f16579a;
        if (view == null) {
            return;
        }
        if (view.getParent() != null) {
            lw.a(f16578g, "removeSelf removeView");
            ((ViewGroup) this.f16579a.getParent()).removeView(this.f16579a);
        } else {
            lw.a(f16578g, "removeSelf GONE");
            this.f16579a.setVisibility(8);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public void f() {
        if (this.F.d()) {
            this.f16582k.A();
            return;
        }
        this.f16588q = System.currentTimeMillis();
        this.f16582k.f(true);
        s();
        String str = f16578g;
        lw.b(str, "onViewFullShown hashCheckSuccess: %s", Boolean.valueOf(this.f16587p));
        if (this.f16587p) {
            boolean zX = x();
            lw.b(str, "onViewFullShown autoplay: %s", Boolean.valueOf(zX));
            this.f16582k.c(zX);
            this.f16582k.b(getContinuePlayTime());
            this.f16582k.a(this.f16585n.getTimeBeforeVideoAutoPlay());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public void g() {
        lw.b(f16578g, "onViewPartialHidden");
        if (this.f16585n != null) {
            this.f16582k.f(false);
            this.f16582k.c(false);
            this.f16582k.f();
            this.f16582k.o();
            this.f16582k.b(getContinuePlayTime());
        }
    }

    public float getAspectRatio() {
        Float videoRatio;
        VideoInfo videoInfo = this.f16585n;
        if (videoInfo == null || (videoRatio = videoInfo.getVideoRatio()) == null) {
            return 0.0f;
        }
        return videoRatio.floatValue();
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public int getAutoPlayAreaPercentageThresshold() {
        VideoInfo videoInfo = this.f16585n;
        return videoInfo != null ? videoInfo.getAutoPlayAreaRatio() : super.getAutoPlayAreaPercentageThresshold();
    }

    public int getContinuePlayTime() {
        VideoInfo videoInfo = this.f16585n;
        if (videoInfo == null) {
            return 0;
        }
        int iB = videoInfo.b();
        lw.a(f16578g, "getContinuePlayTime %s", Integer.valueOf(iB));
        return iB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public int getHiddenAreaPercentageThreshhold() {
        VideoInfo videoInfo = this.f16585n;
        return videoInfo != null ? Math.max(100 - videoInfo.getAutoStopPlayAreaRatio(), 0) : super.getHiddenAreaPercentageThreshhold();
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public lm getLinkedNativeAd() {
        return this.f16583l;
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public ImageView getPreviewImageView() {
        return this.f16589r.m();
    }

    public String getSoundSwtich() {
        VideoInfo videoInfo = this.f16585n;
        return videoInfo != null ? videoInfo.getSoundSwitch() : "n";
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public void h() {
        if (this.F.d()) {
            this.f16582k.f(false);
            return;
        }
        lw.b(f16578g, "onViewShownBetweenFullAndPartial");
        this.f16582k.b(getContinuePlayTime());
        this.f16582k.f(true);
        s();
    }

    public void i() {
        this.f16590s.e();
    }

    public void j() {
        this.f16590s.f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView
    public void k() {
        super.k();
        this.f16590s.setNeedPauseOnSurfaceDestory(true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void l() {
        this.f16590s.b(this.E);
        this.f16590s.b(this.f16595y);
        this.f16590s.l();
    }

    public void m() {
        this.f16582k.a(false);
    }

    public void n() {
        VideoInfo videoInfo;
        if (this.F == null || (videoInfo = this.f16585n) == null || !((LinkedMediaView) this).f16620d) {
            return;
        }
        this.f16582k.a(videoInfo.getTimeBeforeVideoAutoPlay());
    }

    public void o() {
        this.f16582k.o();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void p() {
        this.f16582k.p();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yp
    public void q() {
        this.f16582k.q();
        lw.b(f16578g, "resumeView");
        s();
        ((LinkedMediaView) this).f16620d = false;
        this.f16622f.onGlobalLayout();
        this.f16590s.setNeedPauseOnSurfaceDestory(true);
    }

    public void setAudioFocusType(int i10) {
        this.f16590s.setAudioFocusType(i10);
    }

    public void setCoverClickListener(View.OnClickListener onClickListener) {
        this.f16582k.a(onClickListener);
        this.G.setVideoCoverClickListener(onClickListener);
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.b
    public void setLinkedLandView(com.huawei.openalliance.ad.ppskit.linked.view.a aVar) {
        this.f16591t = aVar;
        this.F.a(this.G);
    }

    @Override // com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView, com.huawei.openalliance.ad.ppskit.linked.view.b
    public void setLinkedNativeAd(ll llVar) {
        this.f16583l = llVar;
        this.F.a(llVar);
        mi currentState = this.f16590s.getCurrentState();
        if (this.f16583l == llVar && currentState.b(mi.a.IDLE) && currentState.b(mi.a.ERROR)) {
            lw.a(f16578g, "setLinkedNativeAd - has the same ad");
            return;
        }
        this.f16582k.a(llVar);
        super.setLinkedNativeAd(llVar);
        v();
        this.f16584m.a(llVar);
        if (this.f16583l == null) {
            this.f16582k.d(true);
            this.f16585n = null;
        } else {
            t();
            u();
            this.f16582k.f(false);
        }
    }

    public void setNotShowDataUsageAlert(boolean z10) {
        this.f16582k.h(z10);
    }

    public void setPlayModeChangeListener(PPSActivity.c cVar) {
        e eVar = this.f16582k;
        if (eVar != null) {
            eVar.a(cVar);
        }
    }

    public void setVideoEventListener(a aVar) {
        this.f16580h = aVar;
    }

    public void setVideoReleaseListener(LinkedLandView.a aVar) {
        this.f16581i = aVar;
    }
}
