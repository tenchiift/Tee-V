package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class r5 extends t5 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11150d;

    public r5(byte[] bArr) {
        super(bArr);
        u5.B(bArr.length);
        this.f11150d = 47;
    }

    @Override // com.google.android.gms.internal.cast.t5, com.google.android.gms.internal.cast.u5
    public final byte a(int i10) {
        int i11 = this.f11150d;
        if (((i11 - (i10 + 1)) | i10) >= 0) {
            return this.f11182c[i10];
        }
        if (i10 < 0) {
            StringBuilder sb2 = new StringBuilder(22);
            sb2.append("Index < 0: ");
            sb2.append(i10);
            throw new ArrayIndexOutOfBoundsException(sb2.toString());
        }
        StringBuilder sb3 = new StringBuilder(40);
        sb3.append("Index > length: ");
        sb3.append(i10);
        sb3.append(", ");
        sb3.append(i11);
        throw new ArrayIndexOutOfBoundsException(sb3.toString());
    }

    @Override // com.google.android.gms.internal.cast.t5, com.google.android.gms.internal.cast.u5
    public final byte b(int i10) {
        return this.f11182c[i10];
    }

    @Override // com.google.android.gms.internal.cast.t5, com.google.android.gms.internal.cast.u5
    public final int u() {
        return this.f11150d;
    }
}
