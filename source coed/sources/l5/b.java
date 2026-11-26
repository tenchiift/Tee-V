package l5;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static void a(long j, d7.x xVar, w[] wVarArr) {
        int i10;
        int iQ;
        while (true) {
            if (xVar.a() <= 1) {
                return;
            }
            int i11 = 0;
            while (true) {
                if (xVar.a() == 0) {
                    i10 = -1;
                    break;
                }
                int iQ2 = xVar.q();
                i11 += iQ2;
                if (iQ2 != 255) {
                    i10 = i11;
                    break;
                }
            }
            int i12 = 0;
            do {
                if (xVar.a() == 0) {
                    i12 = -1;
                    break;
                } else {
                    iQ = xVar.q();
                    i12 += iQ;
                }
            } while (iQ == 255);
            int i13 = xVar.f21582b + i12;
            if (i12 == -1 || i12 > xVar.a()) {
                d7.p.f("CeaUtil", "Skipping remainder of malformed SEI NAL unit.");
                i13 = xVar.f21583c;
            } else if (i10 == 4 && i12 >= 8) {
                int iQ3 = xVar.q();
                int iV = xVar.v();
                int iD = iV == 49 ? xVar.d() : 0;
                int iQ4 = xVar.q();
                if (iV == 47) {
                    xVar.B(1);
                }
                boolean z10 = iQ3 == 181 && (iV == 49 || iV == 47) && iQ4 == 3;
                if (iV == 49) {
                    z10 &= iD == 1195456820;
                }
                if (z10) {
                    b(j, xVar, wVarArr);
                }
            }
            xVar.A(i13);
        }
    }

    public static void b(long j, d7.x xVar, w[] wVarArr) {
        long j10;
        int iQ = xVar.q();
        if ((iQ & 64) != 0) {
            xVar.B(1);
            int i10 = (iQ & 31) * 3;
            int i11 = xVar.f21582b;
            int length = wVarArr.length;
            int i12 = 0;
            while (i12 < length) {
                w wVar = wVarArr[i12];
                xVar.A(i11);
                wVar.a(i10, xVar);
                if (j != -9223372036854775807L) {
                    j10 = j;
                    wVar.d(j10, 1, i10, 0, null);
                } else {
                    j10 = j;
                }
                i12++;
                j = j10;
            }
        }
    }
}
