package g4;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String[] f23156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int[] f23157b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String[] f23158c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f23159d;

    public /* synthetic */ j(String[] strArr, int[] iArr, String[] strArr2, int i10) {
        this.f23156a = strArr;
        this.f23157b = iArr;
        this.f23158c = strArr2;
        this.f23159d = i10;
    }

    public String a(int i10, int i11, long j, String str) {
        StringBuilder sb2 = new StringBuilder();
        int i12 = 0;
        while (true) {
            String[] strArr = this.f23156a;
            int i13 = this.f23159d;
            if (i12 >= i13) {
                sb2.append(strArr[i13]);
                return sb2.toString();
            }
            sb2.append(strArr[i12]);
            int i14 = this.f23157b[i12];
            if (i14 == 1) {
                sb2.append(str);
            } else {
                String[] strArr2 = this.f23158c;
                if (i14 == 2) {
                    sb2.append(String.format(Locale.US, strArr2[i12], Integer.valueOf(i10)));
                } else if (i14 == 3) {
                    sb2.append(String.format(Locale.US, strArr2[i12], Integer.valueOf(i11)));
                } else if (i14 == 4) {
                    sb2.append(String.format(Locale.US, strArr2[i12], Long.valueOf(j)));
                }
            }
            i12++;
        }
    }

    public String b(int i10, long j, long j10, String str) {
        StringBuilder sb2 = new StringBuilder();
        int i11 = 0;
        while (true) {
            String[] strArr = this.f23156a;
            int i12 = this.f23159d;
            if (i11 >= i12) {
                sb2.append(strArr[i12]);
                return sb2.toString();
            }
            sb2.append(strArr[i11]);
            int i13 = this.f23157b[i11];
            if (i13 == 1) {
                sb2.append(str);
            } else {
                String[] strArr2 = this.f23158c;
                if (i13 == 2) {
                    sb2.append(String.format(Locale.US, strArr2[i11], Long.valueOf(j)));
                } else if (i13 == 3) {
                    sb2.append(String.format(Locale.US, strArr2[i11], Integer.valueOf(i10)));
                } else if (i13 == 4) {
                    sb2.append(String.format(Locale.US, strArr2[i11], Long.valueOf(j10)));
                }
            }
            i11++;
        }
    }
}
