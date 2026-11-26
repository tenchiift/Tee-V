package com.google.android.gms.internal.cast;

import java.io.IOException;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public class t5 extends u5 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f11182c;

    public t5(byte[] bArr) {
        bArr.getClass();
        this.f11182c = bArr;
    }

    @Override // com.google.android.gms.internal.cast.u5
    public final boolean A() {
        int iU = u();
        r8.f11154a.getClass();
        return c1.a(iU, this.f11182c);
    }

    @Override // com.google.android.gms.internal.cast.u5
    public byte a(int i10) {
        return this.f11182c[i10];
    }

    @Override // com.google.android.gms.internal.cast.u5
    public byte b(int i10) {
        return this.f11182c[i10];
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if ((obj instanceof u5) && u() == ((u5) obj).u()) {
            if (u() == 0) {
                return true;
            }
            if (!(obj instanceof t5)) {
                return obj.equals(this);
            }
            t5 t5Var = (t5) obj;
            int i10 = this.f11200a;
            int i11 = t5Var.f11200a;
            if (i10 == 0 || i11 == 0 || i10 == i11) {
                int iU = u();
                if (iU > t5Var.u()) {
                    int iU2 = u();
                    StringBuilder sb2 = new StringBuilder(40);
                    sb2.append("Length too large: ");
                    sb2.append(iU);
                    sb2.append(iU2);
                    throw new IllegalArgumentException(sb2.toString());
                }
                if (iU > t5Var.u()) {
                    int iU3 = t5Var.u();
                    StringBuilder sb3 = new StringBuilder(59);
                    sb3.append("Ran off end of other: 0, ");
                    sb3.append(iU);
                    sb3.append(", ");
                    sb3.append(iU3);
                    throw new IllegalArgumentException(sb3.toString());
                }
                byte[] bArr = t5Var.f11182c;
                int i12 = 0;
                int i13 = 0;
                while (i12 < iU) {
                    if (this.f11182c[i12] == bArr[i13]) {
                        i12++;
                        i13++;
                    }
                }
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.gms.internal.cast.u5
    public int u() {
        return this.f11182c.length;
    }

    @Override // com.google.android.gms.internal.cast.u5
    public final int v(int i10, int i11) {
        Charset charset = p6.f11107a;
        for (int i12 = 0; i12 < i11; i12++) {
            i10 = (i10 * 31) + this.f11182c[i12];
        }
        return i10;
    }

    @Override // com.google.android.gms.internal.cast.u5
    public final t5 x() {
        u5.B(u());
        return new r5(this.f11182c);
    }

    @Override // com.google.android.gms.internal.cast.u5
    public final String y(Charset charset) {
        return new String(this.f11182c, 0, u(), charset);
    }

    @Override // com.google.android.gms.internal.cast.u5
    public final void z(x5 x5Var) throws IOException {
        ((v5) x5Var).h(u(), this.f11182c);
    }
}
