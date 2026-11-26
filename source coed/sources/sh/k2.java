package sh;

import android.view.SurfaceView;

/* JADX INFO: loaded from: classes4.dex */
public final class k2 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ h2 f32942a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f32943b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ng.e f32944c;

    public k2(h2 h2Var, String str, ng.e eVar) {
        this.f32942a = h2Var;
        this.f32943b = str;
        this.f32944c = eVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        h2 h2Var = this.f32942a;
        try {
            if (h2Var.f32873h == null) {
                h2.a aVar = h2Var.f32872g;
                String[] strArr = xa.k.f36809a;
                if (aVar == null) {
                    ah.a.f(141124035411968L, strArr);
                    aVar = null;
                }
                tg.b bVar = new tg.b(aVar.f32874a, true);
                bVar.f34467g = new j2(h2Var);
                bVar.f34465e = false;
                h2.a aVar2 = h2Var.f32872g;
                if (aVar2 == null) {
                    ah.a.f(141132625346560L, strArr);
                    aVar2 = null;
                }
                SurfaceView surfaceView = aVar2.j;
                if (surfaceView == null) {
                    ah.a.f(143099720368128L, strArr);
                    surfaceView = null;
                }
                bVar.f34463c = surfaceView;
                bVar.a();
                h2Var.f32873h = bVar;
            }
            tg.b bVar2 = h2Var.f32873h;
            if (bVar2 != null) {
                bVar2.j();
            }
            tg.b bVar3 = h2Var.f32873h;
            if (bVar3 != null) {
                bVar3.i(this.f32943b, this.f32944c);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
