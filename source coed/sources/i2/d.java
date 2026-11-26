package i2;

import j$.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e[] f24184a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f24185b;

    public d(String str, e[] eVarArr) {
        this.f24185b = str;
        this.f24184a = eVarArr;
    }

    public d(byte[] bArr, e[] eVarArr) {
        Objects.requireNonNull(bArr);
        this.f24185b = null;
        this.f24184a = eVarArr;
    }
}
