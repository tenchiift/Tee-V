package s3;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p3.b f32394a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f32395b;

    public e(p3.b bVar, byte[] bArr) {
        if (bVar == null) {
            throw new NullPointerException("encoding is null");
        }
        if (bArr == null) {
            throw new NullPointerException("bytes is null");
        }
        this.f32394a = bVar;
        this.f32395b = bArr;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        if (this.f32394a.equals(eVar.f32394a)) {
            return Arrays.equals(this.f32395b, eVar.f32395b);
        }
        return false;
    }

    public final int hashCode() {
        return ((this.f32394a.hashCode() ^ 1000003) * 1000003) ^ Arrays.hashCode(this.f32395b);
    }

    public final String toString() {
        return "EncodedPayload{encoding=" + this.f32394a + ", bytes=[...]}";
    }
}
