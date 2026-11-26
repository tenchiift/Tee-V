package f7;

import d7.j0;
import d7.w;
import d7.x;
import java.util.ArrayList;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes.dex */
public final class e {
    /* JADX WARN: Code duplicated, block: B:29:0x0065  */
    /* JADX WARN: Multi-variable type inference failed */
    public static ArrayList<d.a> a(x xVar) {
        ArrayList<d.a> arrayList;
        int i10;
        Object aVar;
        x xVar2 = xVar;
        ArrayList<d.a> arrayList2 = null;
        arrayList2 = null;
        arrayList2 = null;
        if (xVar2.q() == 0) {
            xVar2.B(7);
            int iD = xVar2.d();
            if (iD == 1684433976) {
                x xVar3 = new x();
                Inflater inflater = new Inflater(true);
                try {
                    if (!j0.C(xVar2, xVar3, inflater)) {
                        inflater.end();
                        return null;
                    }
                    inflater.end();
                    xVar2 = xVar3;
                } catch (Throwable th2) {
                    inflater.end();
                    throw th2;
                }
            } else if (iD == 1918990112) {
            }
            ArrayList<d.a> arrayList3 = new ArrayList<>();
            int i11 = xVar2.f21582b;
            int i12 = xVar2.f21583c;
            while (i11 < i12) {
                int iD2 = xVar2.d() + i11;
                if (iD2 > i11 && iD2 <= i12) {
                    if (xVar2.d() == 1835365224) {
                        int iD3 = xVar2.d();
                        if (iD3 > 10000) {
                            ArrayList<d.a> arrayList4 = arrayList2;
                            arrayList = arrayList4;
                            i10 = i12;
                            aVar = arrayList4;
                        } else {
                            float[] fArr = new float[iD3];
                            for (int i13 = 0; i13 < iD3; i13++) {
                                fArr[i13] = Float.intBitsToFloat(xVar2.d());
                            }
                            int iD4 = xVar2.d();
                            if (iD4 > 32000) {
                                ArrayList<d.a> arrayList5 = arrayList2;
                                arrayList = arrayList5;
                                i10 = i12;
                                aVar = arrayList5;
                            } else {
                                double dLog = Math.log(2.0d);
                                ArrayList<d.a> arrayList6 = arrayList2;
                                int iCeil = (int) Math.ceil(Math.log(((double) iD3) * 2.0d) / dLog);
                                byte[] bArr = xVar2.f21581a;
                                w wVar = new w(bArr, bArr.length);
                                wVar.j(xVar2.f21582b * 8);
                                float[] fArr2 = new float[iD4 * 5];
                                int i14 = 5;
                                int[] iArr = new int[5];
                                ArrayList<d.a> arrayList7 = arrayList6;
                                int i15 = 0;
                                int i16 = 0;
                                while (true) {
                                    if (i15 < iD4) {
                                        int i17 = 0;
                                        while (true) {
                                            if (i17 < i14) {
                                                int i18 = iArr[i17];
                                                int iF = wVar.f(iCeil);
                                                int i19 = ((iF >> 1) ^ (-(iF & 1))) + i18;
                                                if (i19 < iD3 && i19 >= 0) {
                                                    fArr2[i16] = fArr[i19];
                                                    iArr[i17] = i19;
                                                    i17++;
                                                    i16++;
                                                    i14 = 5;
                                                }
                                            } else {
                                                i15++;
                                                i14 = 5;
                                            }
                                        }
                                    } else {
                                        wVar.j(((wVar.f21578b * 8) + wVar.f21579c + 7) & (-8));
                                        int i20 = 32;
                                        int iF2 = wVar.f(32);
                                        d.b[] bVarArr = new d.b[iF2];
                                        int i21 = 0;
                                        while (true) {
                                            if (i21 < iF2) {
                                                int iF3 = wVar.f(8);
                                                int iF4 = wVar.f(8);
                                                int iF5 = wVar.f(i20);
                                                if (iF5 <= 128000) {
                                                    int i22 = iF2;
                                                    float[] fArr3 = fArr2;
                                                    int iCeil2 = (int) Math.ceil(Math.log(((double) iD4) * 2.0d) / dLog);
                                                    float[] fArr4 = new float[iF5 * 3];
                                                    float[] fArr5 = new float[iF5 * 2];
                                                    i10 = i12;
                                                    int i23 = 0;
                                                    int i24 = 0;
                                                    while (true) {
                                                        if (i23 < iF5) {
                                                            int iF6 = wVar.f(iCeil2);
                                                            w wVar2 = wVar;
                                                            int i25 = ((iF6 >> 1) ^ (-(iF6 & 1))) + i24;
                                                            if (i25 >= 0 && i25 < iD4) {
                                                                int i26 = i23 * 3;
                                                                int i27 = i25 * 5;
                                                                fArr4[i26] = fArr3[i27];
                                                                fArr4[i26 + 1] = fArr3[i27 + 1];
                                                                fArr4[i26 + 2] = fArr3[i27 + 2];
                                                                int i28 = i23 * 2;
                                                                fArr5[i28] = fArr3[i27 + 3];
                                                                fArr5[i28 + 1] = fArr3[i27 + 4];
                                                                i23++;
                                                                i24 = i25;
                                                                wVar = wVar2;
                                                            }
                                                        } else {
                                                            bVarArr[i21] = new d.b(iF3, fArr4, fArr5, iF4);
                                                            i21++;
                                                            iF2 = i22;
                                                            fArr2 = fArr3;
                                                            i12 = i10;
                                                            wVar = wVar;
                                                            i20 = 32;
                                                        }
                                                    }
                                                }
                                                aVar = arrayList7;
                                                arrayList = arrayList7;
                                            } else {
                                                i10 = i12;
                                                aVar = new d.a(bVarArr);
                                                arrayList = arrayList7;
                                            }
                                        }
                                    }
                                    i10 = i12;
                                    aVar = arrayList7;
                                    arrayList = arrayList7;
                                }
                            }
                        }
                        if (aVar == null) {
                            return arrayList;
                        }
                        arrayList3.add(aVar);
                    } else {
                        arrayList = arrayList2;
                        i10 = i12;
                    }
                    xVar2.A(iD2);
                    i11 = iD2;
                    arrayList2 = arrayList;
                    i12 = i10;
                }
            }
            return arrayList3;
        }
        return arrayList2;
    }
}
