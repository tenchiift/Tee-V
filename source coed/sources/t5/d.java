package t5;

import d7.x;
import java.io.EOFException;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f34207a = new e();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f34208b = new x(new byte[65025], 0);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f34209c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f34210d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f34211e;

    public final int a(int i10) {
        int i11;
        int i12 = 0;
        this.f34210d = 0;
        do {
            int i13 = this.f34210d;
            int i14 = i10 + i13;
            e eVar = this.f34207a;
            if (i14 >= eVar.f34214c) {
                break;
            }
            int[] iArr = eVar.f34217f;
            this.f34210d = i13 + 1;
            i11 = iArr[i14];
            i12 += i11;
        } while (i11 == 255);
        return i12;
    }

    public final boolean b(l5.i iVar) throws IOException {
        int i10;
        d7.a.d(iVar != null);
        boolean z10 = this.f34211e;
        x xVar = this.f34208b;
        if (z10) {
            this.f34211e = false;
            xVar.x(0);
        }
        while (!this.f34211e) {
            int i11 = this.f34209c;
            e eVar = this.f34207a;
            if (i11 < 0) {
                if (eVar.b(iVar, -1L) && eVar.a(iVar, true)) {
                    int iA = eVar.f34215d;
                    if ((eVar.f34212a & 1) == 1 && xVar.f21583c == 0) {
                        iA += a(0);
                        i10 = this.f34210d;
                    } else {
                        i10 = 0;
                    }
                    try {
                        iVar.n(iA);
                        this.f34209c = i10;
                    } catch (EOFException unused) {
                    }
                }
                return false;
            }
            int iA2 = a(this.f34209c);
            int i12 = this.f34209c + this.f34210d;
            if (iA2 > 0) {
                xVar.b(xVar.f21583c + iA2);
                try {
                    iVar.readFully(xVar.f21581a, xVar.f21583c, iA2);
                    xVar.z(xVar.f21583c + iA2);
                    this.f34211e = eVar.f34217f[i12 + (-1)] != 255;
                } catch (EOFException unused2) {
                    return false;
                }
            }
            if (i12 == eVar.f34214c) {
                i12 = -1;
            }
            this.f34209c = i12;
        }
        return true;
    }
}
