package e7;

import c5.c1;
import d7.t;
import d7.x;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f22352a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22353b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22354c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f22355d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f22356e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f22357f;

    public a(ArrayList arrayList, int i10, int i11, int i12, float f10, String str) {
        this.f22352a = arrayList;
        this.f22353b = i10;
        this.f22354c = i11;
        this.f22355d = i12;
        this.f22356e = f10;
        this.f22357f = str;
    }

    public static a a(x xVar) throws c1 {
        byte[] bArr;
        String strA;
        int i10;
        int i11;
        float f10;
        try {
            xVar.B(4);
            int iQ = (xVar.q() & 3) + 1;
            if (iQ == 3) {
                throw new IllegalStateException();
            }
            ArrayList arrayList = new ArrayList();
            int iQ2 = xVar.q() & 31;
            int i12 = 0;
            while (true) {
                bArr = d7.c.f21471a;
                if (i12 >= iQ2) {
                    break;
                }
                int iV = xVar.v();
                int i13 = xVar.f21582b;
                xVar.B(iV);
                byte[] bArr2 = xVar.f21581a;
                byte[] bArr3 = new byte[iV + 4];
                System.arraycopy(bArr, 0, bArr3, 0, 4);
                System.arraycopy(bArr2, i13, bArr3, 4, iV);
                arrayList.add(bArr3);
                i12++;
            }
            int iQ3 = xVar.q();
            for (int i14 = 0; i14 < iQ3; i14++) {
                int iV2 = xVar.v();
                int i15 = xVar.f21582b;
                xVar.B(iV2);
                byte[] bArr4 = xVar.f21581a;
                byte[] bArr5 = new byte[iV2 + 4];
                System.arraycopy(bArr, 0, bArr5, 0, 4);
                System.arraycopy(bArr4, i15, bArr5, 4, iV2);
                arrayList.add(bArr5);
            }
            if (iQ2 > 0) {
                t.b bVarC = t.c(iQ, (byte[]) arrayList.get(0), ((byte[]) arrayList.get(0)).length);
                int i16 = bVarC.f21562e;
                int i17 = bVarC.f21563f;
                float f11 = bVarC.f21564g;
                strA = d7.c.a(bVarC.f21558a, bVarC.f21559b, bVarC.f21560c);
                i10 = i16;
                i11 = i17;
                f10 = f11;
            } else {
                strA = null;
                i10 = -1;
                i11 = -1;
                f10 = 1.0f;
            }
            return new a(arrayList, iQ, i10, i11, f10, strA);
        } catch (ArrayIndexOutOfBoundsException e10) {
            throw c1.a(e10, "Error parsing AVC config");
        }
    }
}
