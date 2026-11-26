package cb;

/* JADX INFO: loaded from: classes3.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ab.c f5581a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f5582b = -1;

    public i(ab.c cVar) {
        this.f5581a = cVar;
    }

    public static boolean b(int i10, int i11, boolean z10) {
        if (i10 <= i11 || !z10) {
            return i10 < 0 && !z10;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x0063  */
    public final int a(int i10, za.h hVar, boolean z10, int i11, boolean z11) {
        ab.c cVar = this.f5581a;
        int i12 = cVar.f493b;
        if (i12 != 1) {
            int i13 = z10 ? 1 : -1;
            if (hVar != za.h.f37410e) {
                int iA = hVar.a(i10, i12);
                byte b10 = z10 != z11 ? (byte) 1 : (byte) -1;
                int i14 = (z11 ? b10 <= 0 : b10 > 0) ? 1 : -1;
                int i15 = !z11 ? 0 : cVar.f493b - 1;
                int i16 = i10;
                do {
                    i16 += i13;
                    if (b(i16, i11, z10) || (iA = iA + i14) < 0) {
                        break;
                    }
                } while (iA <= cVar.f493b - 1);
                if (b(i16, i11, z10)) {
                    i16 = -1;
                } else {
                    int iA2 = hVar.a(i16, cVar.f493b);
                    while (iA2 != i15 && iA2 > 0 && iA2 < cVar.f493b) {
                        int i17 = i16 + i13;
                        if (b(i17, i11, z10)) {
                            break;
                        }
                        iA2 += i14;
                        i16 = i17;
                    }
                    if (b(i16, i11, z10)) {
                        i16 = -1;
                    }
                }
                if (i16 != -1) {
                    if (this.f5582b != -1 && 1 != cVar.f493b) {
                        if (!z10 && !z11) {
                            i13 *= -1;
                        }
                        for (int i18 = i16; !b(i18, i11, z10) && i18 != i10; i18 += i13) {
                            int iA3 = hVar.a(i18, cVar.f493b);
                            if (z11) {
                                if (iA3 <= this.f5582b) {
                                    return i18;
                                }
                            } else {
                                if (iA3 >= this.f5582b) {
                                    return i18;
                                }
                            }
                        }
                    }
                    return i16;
                }
            } else if (hVar.b(i10, i12) != hVar.b(i11, cVar.f493b)) {
                int i19 = (cVar.f493b * i13) + i10;
                return ((i19 < i11 || i13 >= 0) && (i19 > i11 || i13 <= 0)) ? i11 : i19;
            }
        }
        return -1;
    }

    public final void c(int i10, za.h hVar) {
        ab.c cVar = this.f5581a;
        int i11 = cVar.f493b;
        if (i11 == 1 || hVar == za.h.f37410e) {
            return;
        }
        int iA = hVar.a(i10, i11);
        if (1 == cVar.f493b) {
            return;
        }
        this.f5582b = iA;
    }
}
