package rh;

import ag.g0;
import ag.h0;
import java.util.List;
import java.util.concurrent.Semaphore;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.jvm.internal.a0;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import vh.b0;

/* JADX INFO: loaded from: classes4.dex */
public final class t implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Object f32247a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f32248b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ShowDescriptionView f32249c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ a0 f32250d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ a0 f32251e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ a0 f32252f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ a0 f32253g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f32254h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a0 f32255i;
    public final /* synthetic */ a0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f32256k;

    public t(Object obj, int i10, ShowDescriptionView showDescriptionView, a0 a0Var, a0 a0Var2, a0 a0Var3, a0 a0Var4, a0 a0Var5, a0 a0Var6, a0 a0Var7, boolean z10) {
        this.f32247a = obj;
        this.f32248b = i10;
        this.f32249c = showDescriptionView;
        this.f32250d = a0Var;
        this.f32251e = a0Var2;
        this.f32252f = a0Var3;
        this.f32253g = a0Var4;
        this.f32254h = a0Var5;
        this.f32255i = a0Var6;
        this.j = a0Var7;
        this.f32256k = z10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.Runnable
    public final void run() {
        String str;
        String strE;
        T t10;
        try {
            Object obj = this.f32247a;
            boolean z10 = obj instanceof ng.c;
            int i10 = this.f32248b;
            ShowDescriptionView showDescriptionView = this.f32249c;
            if (z10 && !(obj instanceof ng.i)) {
                if (i10 == showDescriptionView.f33814h.get()) {
                    showDescriptionView.c(false);
                    return;
                }
                return;
            }
            boolean z11 = jg.d.f25667a;
            a0 a0Var = this.f32252f;
            a0 a0Var2 = this.f32250d;
            a0 a0Var3 = this.f32251e;
            if (z11) {
                cc.n nVar = b0.f35783a;
                strE = b0.a(b0.c(uc.j.t(sc.d.f32657a, new uc.f(12, 120, 1)), 2));
            } else if (!showDescriptionView.getShowVodPath() || (t10 = a0Var2.f27018a) == 0) {
                ng.h hVar = (ng.h) a0Var.f27018a;
                if (hVar != null) {
                    str = hVar.f29068e;
                    if (str == null) {
                        str = "";
                    }
                } else {
                    str = null;
                }
                strE = h0.E(str);
                if (strE == null) {
                    fg.c cVar = (fg.c) a0Var3.f27018a;
                    strE = h0.E(cVar != null ? cVar.i() : null);
                }
            } else {
                String strH0 = dc.s.h0(((jh.j) t10).l(), "/", null, null, s.f32246a, 30);
                fg.c cVar2 = (fg.c) a0Var3.f27018a;
                String strE2 = h0.E(cVar2 != null ? cVar2.i() : null);
                if (strE2 == null) {
                    strE2 = "";
                }
                strE = strH0 + "\n" + strE2;
            }
            AtomicInteger atomicInteger = showDescriptionView.f33814h;
            Semaphore semaphore = showDescriptionView.f33813g;
            if (i10 == atomicInteger.get() && semaphore.tryAcquire()) {
                try {
                    showDescriptionView.d();
                    ShowDescriptionView.a(this.f32249c, (String) this.f32253g.f27018a, (fg.c) a0Var3.f27018a, (ng.h) a0Var.f27018a, (List) this.f32254h.f27018a, (List) this.f32255i.f27018a, (ng.e) this.j.f27018a, (jh.j) a0Var2.f27018a, strE == null ? "" : strE, this.f32248b, this.f32256k);
                } finally {
                    showDescriptionView.f33813g.release();
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
