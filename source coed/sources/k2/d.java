package k2;

import android.net.Uri;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashSet f26158a = new HashSet();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f26159a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f26160b;

        public a(boolean z10, Uri uri) {
            this.f26159a = uri;
            this.f26160b = z10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && a.class == obj.getClass()) {
                a aVar = (a) obj;
                if (this.f26160b == aVar.f26160b && this.f26159a.equals(aVar.f26159a)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return (this.f26159a.hashCode() * 31) + (this.f26160b ? 1 : 0);
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || d.class != obj.getClass()) {
            return false;
        }
        return this.f26158a.equals(((d) obj).f26158a);
    }

    public final int hashCode() {
        return this.f26158a.hashCode();
    }
}
