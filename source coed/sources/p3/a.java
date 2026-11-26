package p3;

import com.google.android.gms.internal.cast.x2;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Integer f30775a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x2 f30776b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f30777c;

    public a(Integer num, x2 x2Var, c cVar) {
        this.f30775a = num;
        this.f30776b = x2Var;
        this.f30777c = cVar;
    }

    public final Integer a() {
        return this.f30775a;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        Integer num = this.f30775a;
        if (num == null) {
            if (aVar.a() != null) {
                return false;
            }
        } else if (!num.equals(aVar.a())) {
            return false;
        }
        return this.f30776b.equals(aVar.f30776b) && this.f30777c.equals(aVar.f30777c);
    }

    public final int hashCode() {
        Integer num = this.f30775a;
        return (((((num == null ? 0 : num.hashCode()) ^ 1000003) * 1000003) ^ this.f30776b.hashCode()) * 1000003) ^ this.f30777c.hashCode();
    }

    public final String toString() {
        return "Event{code=" + this.f30775a + ", payload=" + this.f30776b + ", priority=" + this.f30777c + "}";
    }
}
