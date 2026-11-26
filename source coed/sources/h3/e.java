package h3;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class e extends h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Drawable f23736a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f23737b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Throwable f23738c;

    public e(Drawable drawable, g gVar, Throwable th2) {
        this.f23736a = drawable;
        this.f23737b = gVar;
        this.f23738c = th2;
    }

    @Override // h3.h
    public final Drawable a() {
        return this.f23736a;
    }

    @Override // h3.h
    public final g b() {
        return this.f23737b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return kotlin.jvm.internal.l.a(this.f23736a, eVar.f23736a) && kotlin.jvm.internal.l.a(this.f23737b, eVar.f23737b) && kotlin.jvm.internal.l.a(this.f23738c, eVar.f23738c);
    }

    public final int hashCode() {
        Drawable drawable = this.f23736a;
        return this.f23738c.hashCode() + ((this.f23737b.hashCode() + ((drawable != null ? drawable.hashCode() : 0) * 31)) * 31);
    }
}
