package t3;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class c extends g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f34098a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a4.a f34099b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a4.a f34100c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f34101d;

    public c(Context context, a4.a aVar, a4.a aVar2, String str) {
        if (context == null) {
            throw new NullPointerException("Null applicationContext");
        }
        this.f34098a = context;
        if (aVar == null) {
            throw new NullPointerException("Null wallClock");
        }
        this.f34099b = aVar;
        if (aVar2 == null) {
            throw new NullPointerException("Null monotonicClock");
        }
        this.f34100c = aVar2;
        if (str == null) {
            throw new NullPointerException("Null backendName");
        }
        this.f34101d = str;
    }

    @Override // t3.g
    public final Context a() {
        return this.f34098a;
    }

    @Override // t3.g
    public final String b() {
        return this.f34101d;
    }

    @Override // t3.g
    public final a4.a c() {
        return this.f34100c;
    }

    @Override // t3.g
    public final a4.a d() {
        return this.f34099b;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return this.f34098a.equals(gVar.a()) && this.f34099b.equals(gVar.d()) && this.f34100c.equals(gVar.c()) && this.f34101d.equals(gVar.b());
    }

    public final int hashCode() {
        return ((((((this.f34098a.hashCode() ^ 1000003) * 1000003) ^ this.f34099b.hashCode()) * 1000003) ^ this.f34100c.hashCode()) * 1000003) ^ this.f34101d.hashCode();
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("CreationContext{applicationContext=");
        sb2.append(this.f34098a);
        sb2.append(", wallClock=");
        sb2.append(this.f34099b);
        sb2.append(", monotonicClock=");
        sb2.append(this.f34100c);
        sb2.append(", backendName=");
        return a0.a.c(sb2, this.f34101d, "}");
    }
}
