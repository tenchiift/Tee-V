package i7;

import android.os.Bundle;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.ApplicationMetadata;
import com.google.android.gms.cast.CastDevice;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Set;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f24416a = 0;

    /* JADX INFO: renamed from: i7.a$a, reason: collision with other inner class name */
    public interface InterfaceC0246a extends r7.h {
        boolean a();

        @RecentlyNullable
        String c();

        @RecentlyNullable
        ApplicationMetadata e();

        @RecentlyNullable
        String getSessionId();
    }

    public static final class b implements r7.a.c {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final CastDevice f24417b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final j7.e0 f24418c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Bundle f24419d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f24420e = UUID.randomUUID().toString();

        /* JADX INFO: renamed from: i7.a$b$a, reason: collision with other inner class name */
        public static final class C0247a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public CastDevice f24421a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public j7.e0 f24422b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public Bundle f24423c;
        }

        public /* synthetic */ b(C0247a c0247a) {
            this.f24417b = c0247a.f24421a;
            this.f24418c = c0247a.f24422b;
            this.f24419d = c0247a.f24423c;
        }

        /* JADX WARN: Code duplicated, block: B:28:0x0063 A[RETURN] */
        public final boolean equals(Object obj) {
            String next;
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof b)) {
                return false;
            }
            b bVar = (b) obj;
            if (t7.f.a(this.f24417b, bVar.f24417b)) {
                Bundle bundle = bVar.f24419d;
                Bundle bundle2 = this.f24419d;
                if (bundle2 == null || bundle == null) {
                    if (bundle2 == bundle) {
                        if (t7.f.a(this.f24420e, bVar.f24420e)) {
                            return true;
                        }
                    }
                } else if (bundle2.size() == bundle.size()) {
                    Set<String> setKeySet = bundle2.keySet();
                    if (setKeySet.containsAll(bundle.keySet())) {
                        Iterator<String> it = setKeySet.iterator();
                        do {
                            if (it.hasNext()) {
                                next = it.next();
                            } else if (t7.f.a(this.f24420e, bVar.f24420e)) {
                                return true;
                            }
                        } while (t7.f.a(bundle2.get(next), bundle.get(next)));
                    }
                }
            }
            return false;
        }

        public final int hashCode() {
            return Arrays.hashCode(new Object[]{this.f24417b, this.f24419d, 0, this.f24420e});
        }
    }

    public static class c {
        public void a(int i10) {
        }

        public void b(int i10) {
        }

        public void c(ApplicationMetadata applicationMetadata) {
        }

        public void d() {
        }

        public void e(int i10) {
        }

        public void f() {
        }
    }

    public interface d {
        void a(@RecentlyNonNull String str);
    }

    static {
        new v0();
        r7.a.f<o7.h0> fVar = o7.i.f29689a;
    }
}
