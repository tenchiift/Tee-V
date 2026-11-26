package y;

import androidx.appcompat.app.q;
import androidx.appcompat.app.t;
import java.util.Arrays;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class e extends y.b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public f[] f36958f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public f[] f36959g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f36960h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public b f36961i;

    public class a implements Comparator<f> {
        @Override // java.util.Comparator
        public final int compare(f fVar, f fVar2) {
            return fVar.f36965b - fVar2.f36965b;
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public f f36962a;

        public b() {
        }

        public final String toString() {
            String string = "[ ";
            if (this.f36962a != null) {
                for (int i10 = 0; i10 < 9; i10++) {
                    StringBuilder sbD = q.d(string);
                    sbD.append(this.f36962a.f36971h[i10]);
                    sbD.append(" ");
                    string = sbD.toString();
                }
            }
            StringBuilder sbF = t.f(string, "] ");
            sbF.append(this.f36962a);
            return sbF.toString();
        }
    }

    @Override // y.b, y.d.a
    public final f a(boolean[] zArr) {
        int i10 = -1;
        for (int i11 = 0; i11 < this.f36960h; i11++) {
            f[] fVarArr = this.f36958f;
            f fVar = fVarArr[i11];
            if (!zArr[fVar.f36965b]) {
                b bVar = this.f36961i;
                bVar.f36962a = fVar;
                int i12 = 8;
                if (i10 != -1) {
                    f fVar2 = fVarArr[i10];
                    while (i12 >= 0) {
                        float f10 = fVar2.f36971h[i12];
                        float f11 = bVar.f36962a.f36971h[i12];
                        if (f11 != f10) {
                            if (f11 >= f10) {
                                break;
                            }
                            i10 = i11;
                            break;
                            break;
                        }
                        i12--;
                    }
                } else {
                    while (i12 >= 0) {
                        float f12 = bVar.f36962a.f36971h[i12];
                        if (f12 > 0.0f) {
                            break;
                        }
                        if (f12 < 0.0f) {
                            i10 = i11;
                            break;
                        }
                        i12--;
                    }
                }
            }
        }
        if (i10 == -1) {
            return null;
        }
        return this.f36958f[i10];
    }

    @Override // y.b
    public final boolean e() {
        return this.f36960h == 0;
    }

    @Override // y.b
    public final void i(d dVar, y.b bVar, boolean z10) {
        f fVar = bVar.f36934a;
        if (fVar == null) {
            return;
        }
        float[] fArr = fVar.f36971h;
        y.b.a aVar = bVar.f36937d;
        int iH = aVar.h();
        for (int i10 = 0; i10 < iH; i10++) {
            f fVarE = aVar.e(i10);
            float fI = aVar.i(i10);
            b bVar2 = this.f36961i;
            bVar2.f36962a = fVarE;
            if (fVarE.f36964a) {
                boolean z11 = true;
                for (int i11 = 0; i11 < 9; i11++) {
                    float[] fArr2 = bVar2.f36962a.f36971h;
                    float f10 = (fArr[i11] * fI) + fArr2[i11];
                    fArr2[i11] = f10;
                    if (Math.abs(f10) < 1.0E-4f) {
                        bVar2.f36962a.f36971h[i11] = 0.0f;
                    } else {
                        z11 = false;
                    }
                }
                if (z11) {
                    e.this.k(bVar2.f36962a);
                }
            } else {
                for (int i12 = 0; i12 < 9; i12++) {
                    float f11 = fArr[i12];
                    if (f11 != 0.0f) {
                        float f12 = f11 * fI;
                        if (Math.abs(f12) < 1.0E-4f) {
                            f12 = 0.0f;
                        }
                        bVar2.f36962a.f36971h[i12] = f12;
                    } else {
                        bVar2.f36962a.f36971h[i12] = 0.0f;
                    }
                }
                j(fVarE);
            }
            this.f36935b = (bVar.f36935b * fI) + this.f36935b;
        }
        k(fVar);
    }

    public final void j(f fVar) {
        int i10;
        int i11 = this.f36960h + 1;
        f[] fVarArr = this.f36958f;
        if (i11 > fVarArr.length) {
            f[] fVarArr2 = (f[]) Arrays.copyOf(fVarArr, fVarArr.length * 2);
            this.f36958f = fVarArr2;
            this.f36959g = (f[]) Arrays.copyOf(fVarArr2, fVarArr2.length * 2);
        }
        f[] fVarArr3 = this.f36958f;
        int i12 = this.f36960h;
        fVarArr3[i12] = fVar;
        int i13 = i12 + 1;
        this.f36960h = i13;
        if (i13 > 1 && fVarArr3[i12].f36965b > fVar.f36965b) {
            int i14 = 0;
            while (true) {
                i10 = this.f36960h;
                if (i14 >= i10) {
                    break;
                }
                this.f36959g[i14] = this.f36958f[i14];
                i14++;
            }
            Arrays.sort(this.f36959g, 0, i10, new a());
            for (int i15 = 0; i15 < this.f36960h; i15++) {
                this.f36958f[i15] = this.f36959g[i15];
            }
        }
        fVar.f36964a = true;
        fVar.a(this);
    }

    public final void k(f fVar) {
        int i10 = 0;
        while (i10 < this.f36960h) {
            if (this.f36958f[i10] == fVar) {
                while (true) {
                    int i11 = this.f36960h;
                    if (i10 >= i11 - 1) {
                        this.f36960h = i11 - 1;
                        fVar.f36964a = false;
                        return;
                    } else {
                        f[] fVarArr = this.f36958f;
                        int i12 = i10 + 1;
                        fVarArr[i10] = fVarArr[i12];
                        i10 = i12;
                    }
                }
            } else {
                i10++;
            }
        }
    }

    @Override // y.b
    public final String toString() {
        b bVar = this.f36961i;
        String str = " goal -> (" + this.f36935b + ") : ";
        for (int i10 = 0; i10 < this.f36960h; i10++) {
            bVar.f36962a = this.f36958f[i10];
            str = str + bVar + " ";
        }
        return str;
    }
}
