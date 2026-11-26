package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fg;
import com.huawei.hms.ads.fh;
import com.huawei.hms.ads.fj;
import com.huawei.hms.ads.fl;
import com.huawei.hms.ads.fm;
import com.huawei.hms.ads.fn;
import com.huawei.hms.ads.gk;
import com.huawei.hms.ads.kg;
import com.huawei.hms.ads.km;
import com.huawei.openalliance.ad.inter.data.o;
import com.huawei.openalliance.ad.inter.data.q;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PlacementMediaView extends AutoScaleSizeRelativeLayout implements gk, kg, km {
    protected boolean B;
    protected boolean C;
    protected o Code;
    protected String I;
    protected boolean S;
    protected String V;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private q f20692b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Set<fn> f20693c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f20694d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f20695e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f20696f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f20697g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f20698h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f20699i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Handler f20700k;

    public PlacementMediaView(Context context) {
        super(context);
        this.f20693c = new CopyOnWriteArraySet();
        this.f20694d = 0;
        this.f20695e = 0L;
        this.f20696f = 0L;
        this.f20697g = 0L;
        this.f20699i = false;
        this.j = false;
        this.B = false;
        this.C = false;
        this.S = false;
        this.f20700k = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PlacementMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        PlacementMediaView.this.f20694d = (int) ((w.Code() - PlacementMediaView.this.f20695e) - PlacementMediaView.this.f20698h);
                        if (PlacementMediaView.this.e()) {
                            PlacementMediaView.this.d();
                            return;
                        }
                        PlacementMediaView.this.b();
                        PlacementMediaView.this.f20700k.removeMessages(1);
                        PlacementMediaView.this.f20700k.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    ex.I("PlacementMediaView", "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    x.g("handleMessage ", "PlacementMediaView", th2);
                }
            }
        };
    }

    public PlacementMediaView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20693c = new CopyOnWriteArraySet();
        this.f20694d = 0;
        this.f20695e = 0L;
        this.f20696f = 0L;
        this.f20697g = 0L;
        this.f20699i = false;
        this.j = false;
        this.B = false;
        this.C = false;
        this.S = false;
        this.f20700k = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PlacementMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        PlacementMediaView.this.f20694d = (int) ((w.Code() - PlacementMediaView.this.f20695e) - PlacementMediaView.this.f20698h);
                        if (PlacementMediaView.this.e()) {
                            PlacementMediaView.this.d();
                            return;
                        }
                        PlacementMediaView.this.b();
                        PlacementMediaView.this.f20700k.removeMessages(1);
                        PlacementMediaView.this.f20700k.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    ex.I("PlacementMediaView", "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    x.g("handleMessage ", "PlacementMediaView", th2);
                }
            }
        };
    }

    public PlacementMediaView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20693c = new CopyOnWriteArraySet();
        this.f20694d = 0;
        this.f20695e = 0L;
        this.f20696f = 0L;
        this.f20697g = 0L;
        this.f20699i = false;
        this.j = false;
        this.B = false;
        this.C = false;
        this.S = false;
        this.f20700k = new Handler(Looper.myLooper()) { // from class: com.huawei.openalliance.ad.views.PlacementMediaView.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    if (1 == message.what) {
                        PlacementMediaView.this.f20694d = (int) ((w.Code() - PlacementMediaView.this.f20695e) - PlacementMediaView.this.f20698h);
                        if (PlacementMediaView.this.e()) {
                            PlacementMediaView.this.d();
                            return;
                        }
                        PlacementMediaView.this.b();
                        PlacementMediaView.this.f20700k.removeMessages(1);
                        PlacementMediaView.this.f20700k.sendEmptyMessageDelayed(1, 100L);
                    }
                } catch (IllegalStateException unused) {
                    ex.I("PlacementMediaView", "handleMessage IllegalStateException");
                } catch (Throwable th2) {
                    x.g("handleMessage ", "PlacementMediaView", th2);
                }
            }
        };
    }

    private void L() {
        this.f20694d = 0;
        this.f20695e = 0L;
        this.f20697g = 0L;
        this.f20696f = 0L;
        this.f20698h = 0L;
        this.f20699i = false;
        this.j = false;
        this.C = false;
        this.B = false;
        this.S = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a() {
        if (this.f20699i) {
            return;
        }
        this.f20699i = true;
        Iterator<fn> it = this.f20693c.iterator();
        while (it.hasNext()) {
            it.next().Code(this.I, this.V, this.f20694d);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (this.f20696f <= 0 || this.j) {
            return;
        }
        for (fn fnVar : this.f20693c) {
            String str = this.I;
            String str2 = this.V;
            int i10 = this.f20694d;
            fnVar.Code(str, str2, (int) (((long) i10) / this.f20696f), i10);
        }
    }

    private void c() {
        Iterator<fn> it = this.f20693c.iterator();
        while (it.hasNext()) {
            it.next().V(this.I, this.V, this.f20694d);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        this.f20699i = false;
        Iterator<fn> it = this.f20693c.iterator();
        while (it.hasNext()) {
            it.next().Z(this.I, this.V, this.f20694d);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean e() {
        return ((long) this.f20694d) >= this.f20696f;
    }

    public void B() {
    }

    public void C() {
        this.f20700k.removeMessages(1);
        this.f20697g = w.Code();
        c();
    }

    public abstract void Code();

    public abstract void Code(int i10);

    public void Code(long j) {
    }

    public void Code(fg fgVar) {
    }

    public void Code(fh fhVar) {
    }

    public void Code(fl flVar) {
    }

    public void Code(fm fmVar) {
    }

    public void Code(fn fnVar) {
        if (fnVar != null) {
            this.f20693c.add(fnVar);
        }
    }

    public void Code(String str) {
    }

    public void Code(boolean z10, boolean z11) {
        ex.V("PlacementMediaView", "play, mediaCached: %s, mediaAvalible: %s", Boolean.valueOf(this.B), Boolean.valueOf(this.C));
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.views.PlacementMediaView.2
            @Override // java.lang.Runnable
            public void run() {
                PlacementMediaView placementMediaView = PlacementMediaView.this;
                if (!placementMediaView.B) {
                    placementMediaView.S = true;
                    return;
                }
                if (!placementMediaView.C) {
                    placementMediaView.D();
                    return;
                }
                placementMediaView.f20700k.removeMessages(1);
                PlacementMediaView.this.f20700k.sendEmptyMessage(1);
                PlacementMediaView.this.a();
                if (0 == PlacementMediaView.this.f20695e) {
                    PlacementMediaView.this.f20695e = w.Code();
                }
                if (PlacementMediaView.this.f20697g != 0) {
                    PlacementMediaView placementMediaView2 = PlacementMediaView.this;
                    placementMediaView2.f20698h = (w.Code() - PlacementMediaView.this.f20697g) + placementMediaView2.f20698h;
                }
            }
        }, 1L);
    }

    public void D() {
        this.f20699i = false;
        this.j = true;
        Iterator<fn> it = this.f20693c.iterator();
        while (it.hasNext()) {
            it.next().Code(this.I, this.V, 0, -1, -1);
        }
    }

    public boolean F() {
        return false;
    }

    public void I() {
    }

    public void I(fn fnVar) {
    }

    public void S() {
    }

    public abstract void V();

    public void V(fl flVar) {
    }

    public void destroyView() {
        this.f20700k.removeMessages(1);
        this.f20693c.clear();
        Code();
    }

    public long getDuration() {
        q qVarS;
        o oVar = this.Code;
        if (oVar == null || (qVarS = oVar.S()) == null) {
            return 0L;
        }
        return qVarS.d();
    }

    public abstract ImageView getLastFrame();

    public abstract com.huawei.openalliance.ad.media.c getMediaState();

    @Override // com.huawei.hms.ads.gk
    public View getOpenMeasureView() {
        return this;
    }

    public com.huawei.openalliance.ad.inter.data.h getPlacementAd() {
        return this.Code;
    }

    @Override // com.huawei.hms.ads.km
    public void pauseView() {
    }

    @Override // com.huawei.hms.ads.km
    public void resumeView() {
    }

    public void setAudioFocusType(int i10) {
    }

    public abstract void setMediaPlayerReleaseListener(fj fjVar);

    public void setPlacementAd(com.huawei.openalliance.ad.inter.data.h hVar) {
        String strL;
        L();
        if (hVar instanceof o) {
            o oVar = (o) hVar;
            this.Code = oVar;
            q qVarS = oVar.S();
            this.f20692b = qVarS;
            this.f20696f = qVarS.d();
            this.V = this.f20692b.Z();
            strL = hVar.L();
        } else {
            this.Code = null;
            this.f20692b = null;
            this.f20700k.removeMessages(1);
            strL = "";
            this.V = "";
        }
        this.I = strL;
    }

    public void setSoundVolume(float f10) {
    }
}
