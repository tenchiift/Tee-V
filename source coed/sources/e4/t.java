package e4;

import com.google.android.exoplayer.MediaFormat;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class t extends b {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MediaFormat f22126m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public volatile int f22127n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile boolean f22128o;

    public t(a5.l lVar, a5.g gVar, o oVar, long j, long j10, int i10, MediaFormat mediaFormat, int i11) {
        super(lVar, gVar, 1, oVar, j, j10, i10, true, i11);
        this.f22126m = mediaFormat;
    }

    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        try {
            this.f22036f.a(b5.r.j(this.f22034d, this.f22127n));
            int i10 = 0;
            while (i10 != -1) {
                this.f22127n += i10;
                i4.c cVar = this.f22029k;
                a5.e eVar = this.f22036f;
                i4.k kVar = cVar.f24219a;
                int iC = kVar.c(NetworkUtil.UNAVAILABLE);
                a5.a aVar = kVar.f24274i;
                int i11 = eVar.read(aVar.f327a, aVar.f328b + kVar.j, iC);
                if (i11 == -1) {
                    i10 = -1;
                } else {
                    kVar.j += i11;
                    kVar.f24273h += (long) i11;
                    i10 = i11;
                }
            }
            this.f22029k.g(this.f22123g, 1, this.f22127n, 0, null);
        } finally {
            b5.r.d(this.f22036f);
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f22128o = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f22128o;
    }

    @Override // e4.c
    public final long e() {
        return this.f22127n;
    }

    @Override // e4.b
    public final h4.a k() {
        return null;
    }

    @Override // e4.b
    public final MediaFormat l() {
        return this.f22126m;
    }
}
