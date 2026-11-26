package eb;

import androidx.appcompat.widget.z;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f22466a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f22467b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f22468c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f22469d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22470e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22471f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22472g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f22473h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f22474i;

    public b(int i10, int i11) {
        this.f22466a = i10;
        this.f22467b = i11;
        int[] iArr = new int[i10];
        for (int i12 = 0; i12 < i10; i12++) {
            iArr[i12] = -1;
        }
        this.f22473h = iArr;
        int i13 = this.f22466a + 1;
        int[] iArr2 = new int[i13];
        for (int i14 = 0; i14 < i13; i14++) {
            iArr2[i14] = 0;
        }
        this.f22474i = iArr2;
        c(this.f22467b);
    }

    public final void a(b bVar) {
        int i10 = bVar.f22468c;
        int[] iArr = bVar.f22474i;
        this.f22468c = i10;
        this.f22469d = bVar.f22469d;
        this.f22470e = bVar.f22470e;
        this.f22471f = bVar.f22471f;
        this.f22472g = bVar.f22472g;
        int i11 = 0;
        while (true) {
            int[] iArr2 = this.f22474i;
            int i12 = this.f22466a;
            if (i11 >= i12) {
                iArr2[i12] = iArr[i12];
                return;
            }
            this.f22473h[i11] = bVar.f22473h[i11];
            iArr2[i11] = iArr[i11];
            i11++;
        }
    }

    public final void b(int i10) {
        this.f22471f = i10;
        this.f22472g = i10;
        for (int i11 = 0; i11 < this.f22466a; i11++) {
            this.f22473h[i11] = -1;
        }
        this.f22470e = 0;
        this.f22468c = -1;
        this.f22469d = -1;
    }

    public final void c(int i10) {
        int i11;
        this.f22467b = i10;
        int[] iArr = this.f22474i;
        int i12 = 0;
        iArr[0] = 0;
        int i13 = this.f22466a;
        int i14 = i10 / i13;
        int i15 = i10 % i13;
        if (1 > i13) {
            return;
        }
        int i16 = 0;
        int i17 = 1;
        while (true) {
            i12 += i15;
            if (i12 <= 0 || i13 - i12 >= i15) {
                i11 = i14;
            } else {
                i11 = i14 + 1;
                i12 -= i13;
            }
            i16 += i11;
            iArr[i17] = i16;
            if (i17 == i13) {
                return;
            } else {
                i17++;
            }
        }
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        int i10 = bVar.f22466a;
        int i11 = this.f22466a;
        if (i11 == i10 && this.f22467b == bVar.f22467b) {
            for (int i12 = 0; i12 < i11; i12++) {
                if (this.f22473h[i12] != bVar.f22473h[i12]) {
                    return false;
                }
            }
            if (this.f22468c == bVar.f22468c && this.f22469d == bVar.f22469d && this.f22471f == bVar.f22471f && this.f22470e == bVar.f22470e) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f22473h) + (((((((((((this.f22466a * 31) + this.f22467b) * 31) + this.f22468c) * 31) + this.f22469d) * 31) + this.f22470e) * 31) + this.f22471f) * 31);
    }

    public final String toString() {
        int i10 = this.f22468c;
        int i11 = this.f22469d;
        int i12 = this.f22470e;
        int i13 = this.f22471f;
        int i14 = this.f22472g;
        String string = Arrays.toString(this.f22473h);
        StringBuilder sbF = z.f("GridRow(startIndex=", i10, ", endIndex=", i11, ", height=");
        sbF.append(i12);
        sbF.append(", startOffset=");
        sbF.append(i13);
        sbF.append(", endOffset=");
        sbF.append(i14);
        sbF.append(", positions=");
        sbF.append(string);
        sbF.append(")");
        return sbF.toString();
    }
}
