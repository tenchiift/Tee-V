package u5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import d7.x;
import java.io.IOException;
import l5.e;
import l5.h;
import l5.i;
import l5.j;
import l5.t;
import l5.u;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Format f34682a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public w f34684c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f34686e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f34687f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f34688g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f34689h;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f34683b = new x(9);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34685d = 0;

    public a(Format format) {
        this.f34682a = format;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.f34685d = 0;
    }

    @Override // l5.h
    public final void e(j jVar) {
        jVar.a(new u.b(-9223372036854775807L));
        w wVarB = jVar.b(0, 3);
        this.f34684c = wVarB;
        wVarB.b(this.f34682a);
        jVar.e();
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        x xVar = this.f34683b;
        xVar.x(8);
        ((e) iVar).b(xVar.f21581a, 0, 8, false);
        return xVar.d() == 1380139777;
    }

    @Override // l5.h
    public final int i(i iVar, t tVar) throws IOException {
        d7.a.e(this.f34684c);
        while (true) {
            int i10 = this.f34685d;
            x xVar = this.f34683b;
            if (i10 == 0) {
                xVar.x(8);
                if (!iVar.e(xVar.f21581a, 0, 8, true)) {
                    return -1;
                }
                if (xVar.d() != 1380139777) {
                    throw new IOException("Input not RawCC");
                }
                this.f34686e = xVar.q();
                this.f34685d = 1;
            } else {
                if (i10 != 1) {
                    if (i10 != 2) {
                        throw new IllegalStateException();
                    }
                    while (this.f34688g > 0) {
                        xVar.x(3);
                        iVar.readFully(xVar.f21581a, 0, 3);
                        this.f34684c.a(3, xVar);
                        this.f34689h += 3;
                        this.f34688g--;
                    }
                    int i11 = this.f34689h;
                    if (i11 > 0) {
                        this.f34684c.d(this.f34687f, 1, i11, 0, null);
                    }
                    this.f34685d = 1;
                    return 0;
                }
                int i12 = this.f34686e;
                if (i12 == 0) {
                    xVar.x(5);
                    if (!iVar.e(xVar.f21581a, 0, 5, true)) {
                        this.f34685d = 0;
                        return -1;
                    }
                    this.f34687f = (xVar.r() * 1000) / 45;
                    this.f34688g = xVar.q();
                    this.f34689h = 0;
                    this.f34685d = 2;
                } else {
                    if (i12 != 1) {
                        throw c1.a(null, "Unsupported version number: " + this.f34686e);
                    }
                    xVar.x(9);
                    if (!iVar.e(xVar.f21581a, 0, 9, true)) {
                        this.f34685d = 0;
                        return -1;
                    }
                    this.f34687f = xVar.k();
                    this.f34688g = xVar.q();
                    this.f34689h = 0;
                    this.f34685d = 2;
                }
            }
        }
    }

    @Override // l5.h
    public final void release() {
    }
}
