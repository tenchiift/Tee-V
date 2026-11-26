package wb;

import android.util.Log;
import com.applovin.shadow.okio.Utf8;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes3.dex */
public final class k {
    public static void a(m mVar, l lVar, xb.a aVar, byte b10, String str, int i10) {
        HashMap<String, b> map = mVar.f36204g;
        if (b10 == 1) {
            byte[] bArr = lVar.f36195b;
            int i11 = lVar.f36196c;
            lVar.f36196c = i11 + 1;
            map.put(str, new c(i10, bArr[i11] == 1));
            return;
        }
        if (b10 == 2) {
            int iC = lVar.c();
            if (aVar != null) {
                aVar.e(iC);
            }
            map.put(str, new f(i10, iC));
            return;
        }
        if (b10 == 3) {
            int iC2 = lVar.c();
            if (aVar != null) {
                aVar.e(iC2);
            }
            map.put(str, new e(i10, Float.intBitsToFloat(iC2)));
            return;
        }
        if (b10 != 4) {
            long jE = lVar.e(lVar.f36196c);
            lVar.f36196c += 8;
            if (aVar != null) {
                aVar.f(jE);
            }
            map.put(str, new d(i10, Double.longBitsToDouble(jE)));
            return;
        }
        long jE2 = lVar.e(lVar.f36196c);
        lVar.f36196c += 8;
        if (aVar != null) {
            aVar.f(jE2);
        }
        map.put(str, new g(i10, jE2));
    }

    public static void b(m mVar, l lVar, xb.a aVar, byte b10, String str, int i10, int i11, byte b11) throws Exception {
        Object objD;
        int length;
        l lVar2;
        byte b12 = b10;
        HashMap<String, b> map = mVar.f36204g;
        boolean z10 = b12 == 9 || b12 == 10 || b12 == 11;
        int iC = z10 ? lVar.c() : lVar.f() & 65535;
        int i12 = z10 ? 4 : 2;
        boolean z11 = (b11 & 64) != 0;
        if (z11 && iC != 32) {
            throw new IllegalStateException("name size not match");
        }
        switch (b12) {
            case 9:
                b12 = 6;
                break;
            case 10:
                b12 = 7;
                break;
            case 11:
                b12 = 8;
                break;
        }
        if (b12 == 6) {
            map.put(str, new i(i11, i10 + i12, z11 ? lVar.g(iC) : lVar.h(aVar, iC), iC, z11));
            return;
        }
        if (b12 == 7) {
            if (z11) {
                objD = lVar.g(iC);
            } else {
                lVar.getClass();
                byte[] bArr = new byte[iC];
                System.arraycopy(lVar.f36195b, lVar.f36196c, bArr, 0, iC);
                lVar.f36196c += iC;
                objD = aVar != null ? aVar.d(bArr) : bArr;
            }
            map.put(str, new a(i11, i10 + i12, objD, iC, z11));
            return;
        }
        if (z11) {
            map.put(str, new h(i11, i10 + i12, lVar.g(iC), iC, true));
            return;
        }
        if (aVar == null) {
            lVar2 = mVar.f36206i;
            length = iC;
        } else {
            byte[] bArr2 = new byte[iC];
            l lVar3 = mVar.f36206i;
            System.arraycopy(lVar3.f36195b, lVar3.f36196c, bArr2, 0, iC);
            byte[] bArrD = aVar.d(bArr2);
            l lVar4 = new l(bArrD, 0);
            length = bArrD.length;
            lVar2 = lVar4;
        }
        byte[] bArr3 = lVar2.f36195b;
        int i13 = lVar2.f36196c;
        lVar2.f36196c = i13 + 1;
        int i14 = bArr3[i13] & 255;
        String strG = lVar2.g(i14);
        xb.b bVar = (xb.b) mVar.f36200c.get(strG);
        int i15 = length - (i14 + 1);
        if (i15 < 0) {
            throw new Exception("parse dara failed");
        }
        if (bVar != null) {
            try {
                h hVar = new h(i11, i10 + 2, bVar.a(lVar2.f36196c, lVar2.f36195b, i15), iC, false);
                hVar.f36189f = bVar;
                map.put(str, hVar);
            } catch (Exception e10) {
                Log.e("FastKV", mVar.f36199b, e10);
            }
        } else {
            d7.j.g(mVar, "object with tag: " + strG + " without encoder");
        }
        lVar.f36196c = i10 + i12 + iC;
    }

    public static boolean c(m mVar, boolean z10) {
        int iC;
        m mVar2 = mVar;
        xb.a aVar = mVar2.f36201d;
        boolean z11 = false;
        if (z10 && aVar == null) {
            d7.j.g(mVar2, "miss cipher");
            return false;
        }
        xb.a aVar2 = z10 ? aVar : null;
        l lVar = mVar2.f36206i;
        String str = mVar2.f36199b;
        lVar.f36196c = 12;
        while (true) {
            try {
                int i10 = lVar.f36196c;
                int i11 = mVar2.f36202e;
                boolean z12 = true;
                if (i10 >= i11) {
                    if (i10 != i11) {
                        Log.e("FastKV", str, new Exception("parse dara failed"));
                        return false;
                    }
                    if (!z10 && aVar != null && i11 != 12) {
                        z11 = true;
                    }
                    mVar2.f36209m = z11;
                    return true;
                }
                byte[] bArr = lVar.f36195b;
                int i12 = i10 + 1;
                lVar.f36196c = i12;
                byte b10 = bArr[i10];
                byte b11 = (byte) (b10 & Utf8.REPLACEMENT_BYTE);
                if (b11 < 1 || b11 > 11) {
                    throw new Exception("parse dara failed");
                }
                int i13 = i10 + 2;
                lVar.f36196c = i13;
                int i14 = bArr[i12] & 255;
                if (i14 == 0) {
                    throw new IllegalStateException("invalid key size");
                }
                if (b10 < 0) {
                    lVar.f36196c = i13 + i14;
                    if (b11 <= 5) {
                        iC = m.A[b11];
                    } else {
                        if (b11 != 9 && b11 != 10 && b11 != 11) {
                            z12 = false;
                        }
                        iC = z12 ? lVar.c() : lVar.f() & 65535;
                    }
                    int i15 = lVar.f36196c + iC;
                    lVar.f36196c = i15;
                    mVar2.f36211o = (i15 - i10) + mVar2.f36211o;
                    ArrayList<q> arrayList = mVar2.f36212p;
                    q qVar = new q();
                    qVar.f36228a = i10;
                    qVar.f36229b = i15;
                    arrayList.add(qVar);
                } else {
                    String strH = lVar.h(aVar2, i14);
                    int i16 = lVar.f36196c;
                    if (b11 <= 5) {
                        a(mVar2, lVar, aVar2, b11, strH, i16);
                        mVar2 = mVar;
                    } else {
                        b(mVar2, lVar, aVar2, b11, strH, i16, i10, b10);
                    }
                }
            } catch (Exception e10) {
                Log.e("FastKV", str, e10);
                return false;
            }
        }
    }
}
