package l6;

import c5.p0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import g6.a0;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class k implements a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27458a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f27459b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f27460c = -1;

    public k(l lVar, int i10) {
        this.f27459b = lVar;
        this.f27458a = i10;
    }

    @Override // g6.a0
    public final void a() throws IOException {
        int i10 = this.f27460c;
        l lVar = this.f27459b;
        if (i10 == -2) {
            lVar.u();
            TrackGroupArray trackGroupArray = lVar.H;
            throw new m(a0.a.b("Unable to bind a sample queue to TrackGroup with mime type ", trackGroupArray.f9693b[this.f27458a].f9689b[0].f9425l, "."));
        }
        if (i10 == -1) {
            lVar.C();
        } else if (i10 != -3) {
            lVar.C();
            lVar.u[i10].w();
        }
    }

    @Override // g6.a0
    public final int b(p0 p0Var, f5.g gVar, int i10) {
        Format format;
        if (this.f27460c == -3) {
            gVar.c(4);
            return -4;
        }
        if (d()) {
            int i11 = this.f27460c;
            l lVar = this.f27459b;
            ArrayList<i> arrayList = lVar.f27472m;
            if (!lVar.A()) {
                int i12 = 0;
                if (!arrayList.isEmpty()) {
                    int i13 = 0;
                    loop0: while (i13 < arrayList.size() - 1) {
                        int i14 = arrayList.get(i13).f27424k;
                        int length = lVar.u.length;
                        for (int i15 = 0; i15 < length; i15++) {
                            if (lVar.M[i15] && lVar.u[i15].y() == i14) {
                                break loop0;
                            }
                        }
                        i13++;
                    }
                    j0.J(arrayList, 0, i13);
                    i iVar = arrayList.get(0);
                    Format format2 = iVar.f24367d;
                    if (!format2.equals(lVar.F)) {
                        lVar.j.b(lVar.f27461a, format2, iVar.f24368e, iVar.f24369f, iVar.f24370g);
                    }
                    lVar.F = format2;
                }
                if (arrayList.isEmpty() || arrayList.get(0).K) {
                    int iZ = lVar.u[i11].z(p0Var, gVar, i10, lVar.S);
                    if (iZ == -5) {
                        Format formatE = p0Var.f5201b;
                        formatE.getClass();
                        if (i11 == lVar.A) {
                            int iY = lVar.u[i11].y();
                            while (i12 < arrayList.size() && arrayList.get(i12).f27424k != iY) {
                                i12++;
                            }
                            if (i12 < arrayList.size()) {
                                format = arrayList.get(i12).f24367d;
                            } else {
                                format = lVar.E;
                                format.getClass();
                            }
                            formatE = formatE.e(format);
                        }
                        p0Var.f5201b = formatE;
                    }
                    return iZ;
                }
            }
        }
        return -3;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002f  */
    public final void c() {
        d7.a.b(this.f27460c == -1);
        l lVar = this.f27459b;
        lVar.u();
        lVar.J.getClass();
        int[] iArr = lVar.J;
        int i10 = this.f27458a;
        int i11 = iArr[i10];
        if (i11 != -1) {
            boolean[] zArr = lVar.M;
            if (zArr[i11]) {
                i11 = -2;
            } else {
                zArr[i11] = true;
            }
        } else if (lVar.I.contains(lVar.H.f9693b[i10])) {
            i11 = -3;
        } else {
            i11 = -2;
        }
        this.f27460c = i11;
    }

    public final boolean d() {
        int i10 = this.f27460c;
        return (i10 == -1 || i10 == -3 || i10 == -2) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0042  */
    @Override // g6.a0
    public final int e(long j) throws Throwable {
        i next;
        Object objB;
        if (!d()) {
            return 0;
        }
        int i10 = this.f27460c;
        l lVar = this.f27459b;
        if (lVar.A()) {
            return 0;
        }
        l.b bVar = lVar.u[i10];
        int iS = bVar.s(j, lVar.S);
        ArrayList<i> arrayList = lVar.f27472m;
        if (arrayList == null) {
            Iterator<i> it = arrayList.iterator();
            if (it.hasNext()) {
                do {
                    next = it.next();
                } while (it.hasNext());
                objB = next;
            } else {
                objB = null;
            }
        } else if (arrayList.isEmpty()) {
            objB = null;
        } else {
            objB = a9.b.b(1, arrayList);
        }
        i iVar = (i) objB;
        if (iVar != null && !iVar.K) {
            iS = Math.min(iS, iVar.g(i10) - bVar.q());
        }
        bVar.F(iS);
        return iS;
    }

    @Override // g6.a0
    public final boolean isReady() {
        if (this.f27460c == -3) {
            return true;
        }
        if (!d()) {
            return false;
        }
        int i10 = this.f27460c;
        l lVar = this.f27459b;
        return !lVar.A() && lVar.u[i10].u(lVar.S);
    }
}
