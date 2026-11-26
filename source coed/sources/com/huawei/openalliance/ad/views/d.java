package com.huawei.openalliance.ad.views;

import android.graphics.SurfaceTexture;
import android.view.Surface;
import com.huawei.hms.ads.dw;
import com.huawei.hms.ads.ea;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.kl;
import com.huawei.openalliance.ad.utils.t;
import java.lang.ref.WeakReference;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class d {
    private ea B;
    private SurfaceTexture C;
    private final Set<WeakReference<kl>> D;
    private Surface F;
    private dw I;
    private SurfaceTexture.OnFrameAvailableListener L;
    private int S;
    private final t V;
    private com.huawei.openalliance.ad.media.b Z;

    public synchronized SurfaceTexture B() {
        return this.C;
    }

    public synchronized ea C() {
        return this.B;
    }

    public synchronized void Code() {
        try {
            if (this.B != null) {
                return;
            }
            ea eaVar = new ea();
            this.B = eaVar;
            this.S = eaVar.V();
            SurfaceTexture surfaceTexture = new SurfaceTexture(this.S);
            this.C = surfaceTexture;
            surfaceTexture.setOnFrameAvailableListener(this.L);
            Surface surface = new Surface(this.C);
            this.F = surface;
            this.Z.Code(surface);
        } catch (Throwable th2) {
            ex.Code(5, "MultiSurfacesVideoMixer", "init texture", th2);
        }
    }

    public void Code(Runnable runnable) {
        this.V.Code(runnable);
    }

    public void D() {
        ea eaVar = this.B;
        if (eaVar != null) {
            eaVar.Code();
            this.B = null;
        }
        dw dwVar = this.I;
        if (dwVar != null) {
            dwVar.V();
            this.I.Code();
            this.I = null;
        }
        SurfaceTexture surfaceTexture = this.C;
        if (surfaceTexture != null) {
            surfaceTexture.release();
        }
    }

    public synchronized Surface I() {
        return this.F;
    }

    public synchronized dw S() {
        return this.I;
    }

    public synchronized void V() {
        if (this.I != null) {
            return;
        }
        this.I = new dw();
    }

    public void V(kl klVar) {
        WeakReference<kl> weakReference = null;
        for (WeakReference<kl> weakReference2 : this.D) {
            if (weakReference2.get() == klVar) {
                weakReference = weakReference2;
            }
        }
        if (weakReference != null) {
            this.D.remove(weakReference);
        }
    }

    public synchronized int Z() {
        return this.S;
    }

    public void finalize() throws Throwable {
        super.finalize();
        this.V.V();
    }
}
