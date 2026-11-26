package s3;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c extends i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f32385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte[] f32386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p3.c f32387c;

    public c(String str, byte[] bArr, p3.c cVar) {
        this.f32385a = str;
        this.f32386b = bArr;
        this.f32387c = cVar;
    }

    @Override // s3.i
    public final String a() {
        return this.f32385a;
    }

    @Override // s3.i
    public final byte[] b() {
        return this.f32386b;
    }

    @Override // s3.i
    public final p3.c c() {
        return this.f32387c;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        if (this.f32385a.equals(iVar.a())) {
            return Arrays.equals(this.f32386b, iVar instanceof c ? ((c) iVar).f32386b : iVar.b()) && this.f32387c.equals(iVar.c());
        }
        return false;
    }

    public final int hashCode() {
        return ((((this.f32385a.hashCode() ^ 1000003) * 1000003) ^ Arrays.hashCode(this.f32386b)) * 1000003) ^ this.f32387c.hashCode();
    }
}
