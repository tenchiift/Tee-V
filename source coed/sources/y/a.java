package y;

import androidx.appcompat.app.q;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a implements b.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f36926b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f36927c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36925a = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f36928d = 8;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f36929e = new int[8];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f36930f = new int[8];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float[] f36931g = new float[8];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f36932h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f36933i = -1;
    public boolean j = false;

    public a(b bVar, c cVar) {
        this.f36926b = bVar;
        this.f36927c = cVar;
    }

    @Override // y.b.a
    public final boolean a(f fVar) {
        int i10 = this.f36932h;
        if (i10 != -1) {
            for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
                if (this.f36929e[i10] == fVar.f36965b) {
                    return true;
                }
                i10 = this.f36930f[i10];
            }
        }
        return false;
    }

    @Override // y.b.a
    public final float b(f fVar, boolean z10) {
        int i10 = this.f36932h;
        if (i10 == -1) {
            return 0.0f;
        }
        int i11 = 0;
        int i12 = -1;
        while (i10 != -1 && i11 < this.f36925a) {
            if (this.f36929e[i10] == fVar.f36965b) {
                if (i10 == this.f36932h) {
                    this.f36932h = this.f36930f[i10];
                } else {
                    int[] iArr = this.f36930f;
                    iArr[i12] = iArr[i10];
                }
                if (z10) {
                    fVar.b(this.f36926b);
                }
                fVar.f36974l--;
                this.f36925a--;
                this.f36929e[i10] = -1;
                if (this.j) {
                    this.f36933i = i10;
                }
                return this.f36931g[i10];
            }
            i11++;
            i12 = i10;
            i10 = this.f36930f[i10];
        }
        return 0.0f;
    }

    @Override // y.b.a
    public final void c(f fVar, float f10, boolean z10) {
        if (f10 <= -0.001f || f10 >= 0.001f) {
            int i10 = this.f36932h;
            b bVar = this.f36926b;
            if (i10 == -1) {
                this.f36932h = 0;
                this.f36931g[0] = f10;
                this.f36929e[0] = fVar.f36965b;
                this.f36930f[0] = -1;
                fVar.f36974l++;
                fVar.a(bVar);
                this.f36925a++;
                if (this.j) {
                    return;
                }
                int i11 = this.f36933i + 1;
                this.f36933i = i11;
                int[] iArr = this.f36929e;
                if (i11 >= iArr.length) {
                    this.j = true;
                    this.f36933i = iArr.length - 1;
                    return;
                }
                return;
            }
            int i12 = -1;
            for (int i13 = 0; i10 != -1 && i13 < this.f36925a; i13++) {
                int i14 = this.f36929e[i10];
                int i15 = fVar.f36965b;
                if (i14 == i15) {
                    float[] fArr = this.f36931g;
                    float f11 = fArr[i10] + f10;
                    if (f11 > -0.001f && f11 < 0.001f) {
                        f11 = 0.0f;
                    }
                    fArr[i10] = f11;
                    if (f11 == 0.0f) {
                        if (i10 == this.f36932h) {
                            this.f36932h = this.f36930f[i10];
                        } else {
                            int[] iArr2 = this.f36930f;
                            iArr2[i12] = iArr2[i10];
                        }
                        if (z10) {
                            fVar.b(bVar);
                        }
                        if (this.j) {
                            this.f36933i = i10;
                        }
                        fVar.f36974l--;
                        this.f36925a--;
                        return;
                    }
                    return;
                }
                if (i14 < i15) {
                    i12 = i10;
                }
                i10 = this.f36930f[i10];
            }
            int length = this.f36933i;
            int i16 = length + 1;
            if (this.j) {
                int[] iArr3 = this.f36929e;
                if (iArr3[length] != -1) {
                    length = iArr3.length;
                }
            } else {
                length = i16;
            }
            int[] iArr4 = this.f36929e;
            if (length >= iArr4.length && this.f36925a < iArr4.length) {
                int i17 = 0;
                while (true) {
                    int[] iArr5 = this.f36929e;
                    if (i17 >= iArr5.length) {
                        break;
                    }
                    if (iArr5[i17] == -1) {
                        length = i17;
                        break;
                    }
                    i17++;
                }
            }
            int[] iArr6 = this.f36929e;
            if (length >= iArr6.length) {
                length = iArr6.length;
                int i18 = this.f36928d * 2;
                this.f36928d = i18;
                this.j = false;
                this.f36933i = length - 1;
                this.f36931g = Arrays.copyOf(this.f36931g, i18);
                this.f36929e = Arrays.copyOf(this.f36929e, this.f36928d);
                this.f36930f = Arrays.copyOf(this.f36930f, this.f36928d);
            }
            this.f36929e[length] = fVar.f36965b;
            this.f36931g[length] = f10;
            if (i12 != -1) {
                int[] iArr7 = this.f36930f;
                iArr7[length] = iArr7[i12];
                iArr7[i12] = length;
            } else {
                this.f36930f[length] = this.f36932h;
                this.f36932h = length;
            }
            fVar.f36974l++;
            fVar.a(bVar);
            this.f36925a++;
            if (!this.j) {
                this.f36933i++;
            }
            int i19 = this.f36933i;
            int[] iArr8 = this.f36929e;
            if (i19 >= iArr8.length) {
                this.j = true;
                this.f36933i = iArr8.length - 1;
            }
        }
    }

    @Override // y.b.a
    public final void clear() {
        int i10 = this.f36932h;
        for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
            f fVar = this.f36927c.f36941c[this.f36929e[i10]];
            if (fVar != null) {
                fVar.b(this.f36926b);
            }
            i10 = this.f36930f[i10];
        }
        this.f36932h = -1;
        this.f36933i = -1;
        this.j = false;
        this.f36925a = 0;
    }

    @Override // y.b.a
    public final float d(b bVar, boolean z10) {
        float fG = g(bVar.f36934a);
        b(bVar.f36934a, z10);
        b.a aVar = bVar.f36937d;
        int iH = aVar.h();
        for (int i10 = 0; i10 < iH; i10++) {
            f fVarE = aVar.e(i10);
            c(fVarE, aVar.g(fVarE) * fG, z10);
        }
        return fG;
    }

    @Override // y.b.a
    public final f e(int i10) {
        int i11 = this.f36932h;
        for (int i12 = 0; i11 != -1 && i12 < this.f36925a; i12++) {
            if (i12 == i10) {
                return this.f36927c.f36941c[this.f36929e[i11]];
            }
            i11 = this.f36930f[i11];
        }
        return null;
    }

    @Override // y.b.a
    public final void f() {
        int i10 = this.f36932h;
        for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
            float[] fArr = this.f36931g;
            fArr[i10] = fArr[i10] * (-1.0f);
            i10 = this.f36930f[i10];
        }
    }

    @Override // y.b.a
    public final float g(f fVar) {
        int i10 = this.f36932h;
        for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
            if (this.f36929e[i10] == fVar.f36965b) {
                return this.f36931g[i10];
            }
            i10 = this.f36930f[i10];
        }
        return 0.0f;
    }

    @Override // y.b.a
    public final int h() {
        return this.f36925a;
    }

    @Override // y.b.a
    public final float i(int i10) {
        int i11 = this.f36932h;
        for (int i12 = 0; i11 != -1 && i12 < this.f36925a; i12++) {
            if (i12 == i10) {
                return this.f36931g[i11];
            }
            i11 = this.f36930f[i11];
        }
        return 0.0f;
    }

    @Override // y.b.a
    public final void j(f fVar, float f10) {
        if (f10 == 0.0f) {
            b(fVar, true);
            return;
        }
        int i10 = this.f36932h;
        b bVar = this.f36926b;
        if (i10 == -1) {
            this.f36932h = 0;
            this.f36931g[0] = f10;
            this.f36929e[0] = fVar.f36965b;
            this.f36930f[0] = -1;
            fVar.f36974l++;
            fVar.a(bVar);
            this.f36925a++;
            if (this.j) {
                return;
            }
            int i11 = this.f36933i + 1;
            this.f36933i = i11;
            int[] iArr = this.f36929e;
            if (i11 >= iArr.length) {
                this.j = true;
                this.f36933i = iArr.length - 1;
                return;
            }
            return;
        }
        int i12 = -1;
        for (int i13 = 0; i10 != -1 && i13 < this.f36925a; i13++) {
            int i14 = this.f36929e[i10];
            int i15 = fVar.f36965b;
            if (i14 == i15) {
                this.f36931g[i10] = f10;
                return;
            }
            if (i14 < i15) {
                i12 = i10;
            }
            i10 = this.f36930f[i10];
        }
        int length = this.f36933i;
        int i16 = length + 1;
        if (this.j) {
            int[] iArr2 = this.f36929e;
            if (iArr2[length] != -1) {
                length = iArr2.length;
            }
        } else {
            length = i16;
        }
        int[] iArr3 = this.f36929e;
        if (length >= iArr3.length && this.f36925a < iArr3.length) {
            int i17 = 0;
            while (true) {
                int[] iArr4 = this.f36929e;
                if (i17 >= iArr4.length) {
                    break;
                }
                if (iArr4[i17] == -1) {
                    length = i17;
                    break;
                }
                i17++;
            }
        }
        int[] iArr5 = this.f36929e;
        if (length >= iArr5.length) {
            length = iArr5.length;
            int i18 = this.f36928d * 2;
            this.f36928d = i18;
            this.j = false;
            this.f36933i = length - 1;
            this.f36931g = Arrays.copyOf(this.f36931g, i18);
            this.f36929e = Arrays.copyOf(this.f36929e, this.f36928d);
            this.f36930f = Arrays.copyOf(this.f36930f, this.f36928d);
        }
        this.f36929e[length] = fVar.f36965b;
        this.f36931g[length] = f10;
        if (i12 != -1) {
            int[] iArr6 = this.f36930f;
            iArr6[length] = iArr6[i12];
            iArr6[i12] = length;
        } else {
            this.f36930f[length] = this.f36932h;
            this.f36932h = length;
        }
        fVar.f36974l++;
        fVar.a(bVar);
        int i19 = this.f36925a + 1;
        this.f36925a = i19;
        if (!this.j) {
            this.f36933i++;
        }
        int[] iArr7 = this.f36929e;
        if (i19 >= iArr7.length) {
            this.j = true;
        }
        if (this.f36933i >= iArr7.length) {
            this.j = true;
            this.f36933i = iArr7.length - 1;
        }
    }

    @Override // y.b.a
    public final void k(float f10) {
        int i10 = this.f36932h;
        for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
            float[] fArr = this.f36931g;
            fArr[i10] = fArr[i10] / f10;
            i10 = this.f36930f[i10];
        }
    }

    public final String toString() {
        int i10 = this.f36932h;
        String string = "";
        for (int i11 = 0; i10 != -1 && i11 < this.f36925a; i11++) {
            StringBuilder sbD = q.d(a9.a.d(string, " -> "));
            sbD.append(this.f36931g[i10]);
            sbD.append(" : ");
            StringBuilder sbD2 = q.d(sbD.toString());
            sbD2.append(this.f36927c.f36941c[this.f36929e[i10]]);
            string = sbD2.toString();
            i10 = this.f36930f[i10];
        }
        return string;
    }
}
