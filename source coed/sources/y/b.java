package y;

import androidx.appcompat.app.q;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class b implements d.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f36937d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public f f36934a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f36935b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<f> f36936c = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f36938e = false;

    public interface a {
        boolean a(f fVar);

        float b(f fVar, boolean z10);

        void c(f fVar, float f10, boolean z10);

        void clear();

        float d(b bVar, boolean z10);

        f e(int i10);

        void f();

        float g(f fVar);

        int h();

        float i(int i10);

        void j(f fVar, float f10);

        void k(float f10);
    }

    public b() {
    }

    public b(c cVar) {
        this.f36937d = new y.a(this, cVar);
    }

    @Override // y.d.a
    public f a(boolean[] zArr) {
        return f(zArr, null);
    }

    public final void b(d dVar, int i10) {
        this.f36937d.j(dVar.j(i10), 1.0f);
        this.f36937d.j(dVar.j(i10), -1.0f);
    }

    public final void c(f fVar, f fVar2, f fVar3, int i10) {
        boolean z10 = false;
        if (i10 != 0) {
            if (i10 < 0) {
                i10 *= -1;
                z10 = true;
            }
            this.f36935b = i10;
        }
        if (z10) {
            this.f36937d.j(fVar, 1.0f);
            this.f36937d.j(fVar2, -1.0f);
            this.f36937d.j(fVar3, -1.0f);
        } else {
            this.f36937d.j(fVar, -1.0f);
            this.f36937d.j(fVar2, 1.0f);
            this.f36937d.j(fVar3, 1.0f);
        }
    }

    public final void d(f fVar, f fVar2, f fVar3, int i10) {
        boolean z10 = false;
        if (i10 != 0) {
            if (i10 < 0) {
                i10 *= -1;
                z10 = true;
            }
            this.f36935b = i10;
        }
        if (z10) {
            this.f36937d.j(fVar, 1.0f);
            this.f36937d.j(fVar2, -1.0f);
            this.f36937d.j(fVar3, 1.0f);
        } else {
            this.f36937d.j(fVar, -1.0f);
            this.f36937d.j(fVar2, 1.0f);
            this.f36937d.j(fVar3, -1.0f);
        }
    }

    public boolean e() {
        return this.f36934a == null && this.f36935b == 0.0f && this.f36937d.h() == 0;
    }

    public final f f(boolean[] zArr, f fVar) {
        f.a aVar;
        int iH = this.f36937d.h();
        f fVar2 = null;
        float f10 = 0.0f;
        for (int i10 = 0; i10 < iH; i10++) {
            float fI = this.f36937d.i(i10);
            if (fI < 0.0f) {
                f fVarE = this.f36937d.e(i10);
                if ((zArr == null || !zArr[fVarE.f36965b]) && fVarE != fVar && (((aVar = fVarE.f36972i) == f.a.f36976b || aVar == f.a.f36977c) && fI < f10)) {
                    f10 = fI;
                    fVar2 = fVarE;
                }
            }
        }
        return fVar2;
    }

    public final void g(f fVar) {
        f fVar2 = this.f36934a;
        if (fVar2 != null) {
            this.f36937d.j(fVar2, -1.0f);
            this.f36934a.f36966c = -1;
            this.f36934a = null;
        }
        float fB = this.f36937d.b(fVar, true) * (-1.0f);
        this.f36934a = fVar;
        if (fB == 1.0f) {
            return;
        }
        this.f36935b /= fB;
        this.f36937d.k(fB);
    }

    public final void h(d dVar, f fVar, boolean z10) {
        if (fVar.f36969f) {
            float fG = this.f36937d.g(fVar);
            this.f36935b = (fVar.f36968e * fG) + this.f36935b;
            this.f36937d.b(fVar, z10);
            if (z10) {
                fVar.b(this);
            }
            if (this.f36937d.h() == 0) {
                this.f36938e = true;
                dVar.f36944b = true;
            }
        }
    }

    public void i(d dVar, b bVar, boolean z10) {
        float fD = this.f36937d.d(bVar, z10);
        this.f36935b = (bVar.f36935b * fD) + this.f36935b;
        if (z10) {
            bVar.f36934a.b(this);
        }
        if (this.f36934a == null || this.f36937d.h() != 0) {
            return;
        }
        this.f36938e = true;
        dVar.f36944b = true;
    }

    public String toString() {
        boolean z10;
        String strD = a9.a.d(this.f36934a == null ? "0" : "" + this.f36934a, " = ");
        if (this.f36935b != 0.0f) {
            StringBuilder sbD = q.d(strD);
            sbD.append(this.f36935b);
            strD = sbD.toString();
            z10 = true;
        } else {
            z10 = false;
        }
        int iH = this.f36937d.h();
        for (int i10 = 0; i10 < iH; i10++) {
            f fVarE = this.f36937d.e(i10);
            if (fVarE != null) {
                float fI = this.f36937d.i(i10);
                if (fI != 0.0f) {
                    String string = fVarE.toString();
                    if (z10) {
                        if (fI > 0.0f) {
                            strD = a9.a.d(strD, " + ");
                        } else {
                            strD = a9.a.d(strD, " - ");
                            fI *= -1.0f;
                        }
                    } else if (fI < 0.0f) {
                        strD = a9.a.d(strD, "- ");
                        fI *= -1.0f;
                    }
                    strD = fI == 1.0f ? a9.a.d(strD, string) : strD + fI + " " + string;
                    z10 = true;
                }
            }
        }
        return !z10 ? a9.a.d(strD, "0.0") : strD;
    }
}
