package tg;

import ag.g0;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.widget.VideoView;
import c4.l;
import cc.n;
import cc.o;
import com.google.android.exoplayer.MediaFormat;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends h implements SurfaceHolder.Callback {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public rg.a f34445h;

    @Override // tg.h
    public final void a() {
    }

    @Override // tg.h
    public final void b() {
        SurfaceHolder holder;
        rg.a aVar = this.f34445h;
        if (aVar == null) {
            return;
        }
        aVar.j = null;
        aVar.y(true);
        rg.a aVar2 = this.f34445h;
        if (aVar2 != null) {
            aVar2.z();
        }
        SurfaceView surfaceView = this.f34463c;
        if (surfaceView != null && (holder = surfaceView.getHolder()) != null) {
            holder.removeCallback(this);
        }
        this.f34445h = null;
    }

    @Override // tg.h
    public final Integer c() {
        rg.a aVar = this.f34445h;
        if (aVar == null) {
            return null;
        }
        MediaFormat[] mediaFormatArr = aVar.f32142c.f4813d[1];
        return Integer.valueOf(mediaFormatArr != null ? mediaFormatArr.length : 0);
    }

    @Override // tg.h
    public final void d() {
        b();
    }

    @Override // tg.h
    public final void e() {
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            aVar.B(false);
        }
    }

    @Override // tg.h
    public final void f() {
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            aVar.B(true);
        }
    }

    @Override // tg.h
    public final o<Integer, Integer, Double> g() {
        MediaFormat mediaFormat;
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            l lVar = aVar.f32142c;
            int i10 = lVar.f4814e[0];
            if (aVar != null && (mediaFormat = lVar.f4813d[0][i10]) != null) {
                return new o(Integer.valueOf(mediaFormat.f9392h), Integer.valueOf(mediaFormat.f9393i), null);
            }
        }
        return null;
    }

    @Override // tg.h
    public final void i(String str, ng.e eVar) {
        SurfaceHolder holder;
        n nVar = g0.f588c;
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.setVisibility(8);
        }
        rg.a aVar = new rg.a(rg.b.d(this.f34461a, str, null, eVar, null, 244), new dh.g(this, 15));
        if (this.f34465e) {
            aVar.A(0.0f);
        }
        aVar.x();
        SurfaceView surfaceView = this.f34463c;
        if (surfaceView != null && (holder = surfaceView.getHolder()) != null) {
            holder.addCallback(this);
            aVar.j = holder.getSurface();
            aVar.y(false);
        }
        aVar.B(true);
        this.f34445h = aVar;
    }

    @Override // tg.h
    public final void j() {
        b();
    }

    @Override // tg.h
    public final void l() {
        rg.a aVar = this.f34445h;
        if (aVar == null) {
            return;
        }
        float f10 = aVar.f32143d;
        if (f10 > 0.01f) {
            aVar.A(0.0f);
        } else {
            aVar.A(f10 <= 0.01f ? 1.0f : 0.0f);
        }
    }

    @Override // tg.h
    public final void m(float f10) {
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            aVar.A(f10);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceChanged(SurfaceHolder surfaceHolder, int i10, int i11, int i12) {
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceCreated(SurfaceHolder surfaceHolder) {
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            aVar.j = surfaceHolder.getSurface();
            aVar.y(false);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        rg.a aVar = this.f34445h;
        if (aVar != null) {
            aVar.j = null;
            aVar.y(true);
        }
    }
}
