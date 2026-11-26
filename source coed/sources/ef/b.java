package ef;

import androidx.appcompat.widget.y;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22592a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22593b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22594c;

    public b(String str, String str2, int i10) {
        this.f22592a = str;
        this.f22593b = str2;
        this.f22594c = i10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return l.a(this.f22592a, bVar.f22592a) && l.a(this.f22593b, bVar.f22593b) && this.f22594c == bVar.f22594c;
    }

    public final int hashCode() {
        return a0.a.a(this.f22592a.hashCode() * 31, 31, this.f22593b) + this.f22594c;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("DropRecord(event='");
        sb2.append(this.f22592a);
        sb2.append("', reason='");
        sb2.append(this.f22593b);
        sb2.append("', count=");
        return y.f(sb2, this.f22594c, ')');
    }
}
