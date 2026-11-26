package s3;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f32380a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p3.a f32382c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final p3.b f32384e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f32381b = "CAST_SENDER_SDK";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j7.k f32383d = j7.k.f25607a;

    public b(c cVar, p3.a aVar, p3.b bVar) {
        this.f32380a = cVar;
        this.f32382c = aVar;
        this.f32384e = bVar;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f32380a.equals(bVar.f32380a) && this.f32381b.equals(bVar.f32381b) && this.f32382c.equals(bVar.f32382c) && this.f32383d.equals(bVar.f32383d) && this.f32384e.equals(bVar.f32384e);
    }

    public final int hashCode() {
        return ((((((((this.f32380a.hashCode() ^ 1000003) * 1000003) ^ this.f32381b.hashCode()) * 1000003) ^ this.f32382c.hashCode()) * 1000003) ^ this.f32383d.hashCode()) * 1000003) ^ this.f32384e.hashCode();
    }

    public final String toString() {
        return "SendRequest{transportContext=" + this.f32380a + ", transportName=" + this.f32381b + ", event=" + this.f32382c + ", transformer=" + this.f32383d + ", encoding=" + this.f32384e + "}";
    }
}
