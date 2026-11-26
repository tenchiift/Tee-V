package kg;

import android.app.Activity;
import com.applovin.impl.v8;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class z2 extends z0 {

    @ic.e(c = "studio.scillarium.ottnavigator.config.ConfigWallpaper$17$openInput$1$1$result$1", f = "ConfigWallpaper.kt", l = {78}, m = "invokeSuspend")
    public static final class a extends ic.i implements pc.p<zc.c0, gc.d<? super h3.h>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f27009a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f27010b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h3.g f27011c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Activity activity, h3.g gVar, gc.d<? super a> dVar) {
            super(2, dVar);
            this.f27010b = activity;
            this.f27011c = gVar;
        }

        @Override // ic.a
        public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
            return new a(this.f27010b, this.f27011c, dVar);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((zc.c0) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f27009a;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
                return obj;
            }
            cc.l.a(obj);
            y2.d dVarA = y2.a.a(this.f27010b);
            this.f27009a = 1;
            Object objC = dVarA.c(this.f27011c, this);
            hc.a aVar = hc.a.f23978a;
            return objC == aVar ? aVar : objC;
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ sh.x f27012a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h3.h f27013b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f27014c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f27015d;

        public b(sh.x xVar, h3.h hVar, Activity activity, String str) {
            this.f27012a = xVar;
            this.f27013b = hVar;
            this.f27014c = activity;
            this.f27015d = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f27012a.b();
                boolean z10 = this.f27013b instanceof h3.e;
                Activity activity = this.f27014c;
                if (z10) {
                    boolean z11 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_occurred), null);
                    z2.b(activity);
                    return;
                }
                f3.D.e(this.f27015d);
                boolean z12 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = vh.m1.o(activity);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.V(cVarO);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final void b(Activity activity) {
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.a3 a3Var = new sh.a3(v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.wallpaper), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_url), ")"), false, null, 14);
        sh.a3.p(a3Var, f3.D.c(), 2);
        a3Var.q(activity, null, new jg.w(activity, 1));
    }
}
