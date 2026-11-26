package ab;

import ag.g0;
import android.graphics.SurfaceTexture;
import android.view.Surface;
import c5.n1;
import cc.n;
import com.applovin.impl.c2;
import com.applovin.impl.n4;
import com.applovin.impl.o5;
import com.google.android.exoplayer2.video.spherical.SphericalGLSurfaceView;
import java.util.Iterator;
import ng.g;
import studio.scillarium.ottnavigator.f;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f513a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f514b;

    public /* synthetic */ d(Object obj, int i10) {
        this.f513a = i10;
        this.f514b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10 = this.f513a;
        Object obj = this.f514b;
        switch (i10) {
            case 0:
                ((e) obj).f515a.A0();
                break;
            case 1:
                ((c2) obj).L();
                break;
            case 2:
                ((n4) obj).u();
                break;
            case 3:
                ((o5) obj).e();
                break;
            case 4:
                SphericalGLSurfaceView sphericalGLSurfaceView = (SphericalGLSurfaceView) obj;
                Surface surface = sphericalGLSurfaceView.f10293h;
                if (surface != null) {
                    Iterator<SphericalGLSurfaceView.b> it = sphericalGLSurfaceView.f10286a.iterator();
                    while (it.hasNext()) {
                        it.next().c();
                    }
                }
                SurfaceTexture surfaceTexture = sphericalGLSurfaceView.f10292g;
                if (surfaceTexture != null) {
                    surfaceTexture.release();
                }
                if (surface != null) {
                    surface.release();
                }
                sphericalGLSurfaceView.f10292g = null;
                sphericalGLSurfaceView.f10293h = null;
                break;
            default:
                f fVar = (f) obj;
                ng.f fVar2 = fVar.f33546i;
                if (fVar2 != null) {
                    long j = fVar2.f29063b + 1000;
                    n nVar = g0.f588c;
                    if (j < System.currentTimeMillis() + g0.f586a) {
                        n1 n1Var = fVar.f33542e;
                        if (n1Var != null) {
                            n1Var.s(g.a(fVar2) + fVar.c());
                        }
                        fVar.f33546i = null;
                        fVar.f33545h = false;
                        fVar.g(true);
                    }
                }
                break;
        }
    }
}
