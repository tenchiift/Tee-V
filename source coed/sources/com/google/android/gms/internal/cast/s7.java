package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class s7 implements g7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i7 f11171a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11172b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object[] f11173c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11174d;

    public s7(i7 i7Var, String str, Object[] objArr) {
        this.f11171a = i7Var;
        this.f11172b = str;
        this.f11173c = objArr;
        char cCharAt = str.charAt(0);
        if (cCharAt < 55296) {
            this.f11174d = cCharAt;
            return;
        }
        int i10 = cCharAt & 8191;
        int i11 = 13;
        int i12 = 1;
        while (true) {
            int i13 = i12 + 1;
            char cCharAt2 = str.charAt(i12);
            if (cCharAt2 < 55296) {
                this.f11174d = i10 | (cCharAt2 << i11);
                return;
            } else {
                i10 |= (cCharAt2 & 8191) << i11;
                i11 += 13;
                i12 = i13;
            }
        }
    }

    @Override // com.google.android.gms.internal.cast.g7
    public final boolean a0() {
        return (this.f11174d & 2) == 2;
    }

    @Override // com.google.android.gms.internal.cast.g7
    public final i7 b0() {
        return this.f11171a;
    }

    @Override // com.google.android.gms.internal.cast.g7
    public final int zzc() {
        return (this.f11174d & 1) == 1 ? 1 : 2;
    }
}
