package wb;

import java.util.LinkedHashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public final class r implements xb.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final r f36230a = new r();

    @Override // xb.b
    public final LinkedHashSet a(int i10, byte[] bArr, int i11) {
        int i12;
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        if (i11 > 0) {
            l lVar = new l(bArr, i10);
            int i13 = i10 + i11;
            while (true) {
                i12 = lVar.f36196c;
                if (i12 >= i13) {
                    break;
                }
                byte[] bArr2 = lVar.f36195b;
                int i14 = i12 + 1;
                lVar.f36196c = i14;
                int i15 = bArr2[i12];
                if ((i15 >> 7) != 0) {
                    int i16 = i12 + 2;
                    lVar.f36196c = i16;
                    i15 = (i15 & 127) | (bArr2[i14] << 7);
                    if ((i15 >> 14) != 0) {
                        int i17 = i15 & 16383;
                        int i18 = i12 + 3;
                        lVar.f36196c = i18;
                        int i19 = i17 | (bArr2[i16] << 14);
                        if ((i19 >> 21) == 0) {
                            i15 = i19;
                        } else {
                            int i20 = i12 + 4;
                            lVar.f36196c = i20;
                            i15 = (bArr2[i18] << 21) | (i19 & 2097151);
                            if ((i15 >> 28) != 0) {
                                lVar.f36196c = i12 + 5;
                                i15 = (268435455 & i15) | (bArr2[i20] << 28);
                            }
                        }
                    }
                }
                linkedHashSet.add(lVar.g(i15));
            }
            if (i12 != i13) {
                throw new IllegalArgumentException("Invalid String set");
            }
        }
        return linkedHashSet;
    }

    @Override // xb.b
    public final byte[] b(Object obj) {
        int i10;
        Set<String> set = (Set) obj;
        if (set.isEmpty()) {
            return new byte[0];
        }
        int size = set.size();
        int[] iArr = new int[size];
        String[] strArr = new String[size];
        int i11 = 0;
        int i12 = 0;
        for (String str : set) {
            if (str == null) {
                i11 += 5;
                iArr[i12] = -1;
            } else {
                int i13 = l.i(str);
                strArr[i12] = str;
                iArr[i12] = i13;
                if ((i13 >> 7) == 0) {
                    i10 = 1;
                } else if ((i13 >> 14) == 0) {
                    i10 = 2;
                } else if ((i13 >> 21) == 0) {
                    i10 = 3;
                } else {
                    i10 = (i13 >> 28) == 0 ? 4 : 5;
                }
                i11 = i10 + i13 + i11;
            }
            i12++;
        }
        l lVar = new l(i11);
        for (int i14 = 0; i14 < size; i14++) {
            int i15 = iArr[i14];
            int i16 = lVar.f36196c;
            int i17 = i15;
            while ((i17 & (-128)) != 0) {
                lVar.f36195b[i16] = (byte) ((i17 & 127) | 128);
                i17 >>>= 7;
                i16++;
            }
            lVar.f36195b[i16] = (byte) i17;
            lVar.f36196c = i16 + 1;
            if (i15 >= 0) {
                lVar.o(strArr[i14]);
            }
        }
        return lVar.f36195b;
    }
}
