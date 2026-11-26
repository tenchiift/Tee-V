package androidx.mediarouter.media;

import android.os.Bundle;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class v {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final v f3534c = new v(new Bundle(), null);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bundle f3535a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public List<String> f3536b;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public ArrayList<String> f3537a;

        public a(v vVar) {
            if (vVar == null) {
                throw new IllegalArgumentException("selector must not be null");
            }
            vVar.a();
            if (vVar.f3536b.isEmpty()) {
                return;
            }
            this.f3537a = new ArrayList<>(vVar.f3536b);
        }

        public final void a(Collection collection) {
            if (collection == null) {
                throw new IllegalArgumentException("categories must not be null");
            }
            if (collection.isEmpty()) {
                return;
            }
            Iterator it = collection.iterator();
            while (it.hasNext()) {
                String str = (String) it.next();
                if (str == null) {
                    throw new IllegalArgumentException("category must not be null");
                }
                if (this.f3537a == null) {
                    this.f3537a = new ArrayList<>();
                }
                if (!this.f3537a.contains(str)) {
                    this.f3537a.add(str);
                }
            }
        }

        public final void b(v vVar) {
            if (vVar == null) {
                throw new IllegalArgumentException("selector must not be null");
            }
            vVar.a();
            a(vVar.f3536b);
        }

        public final v c() {
            if (this.f3537a == null) {
                return v.f3534c;
            }
            Bundle bundle = new Bundle();
            bundle.putStringArrayList("controlCategories", this.f3537a);
            return new v(bundle, this.f3537a);
        }
    }

    public v(Bundle bundle, ArrayList arrayList) {
        this.f3535a = bundle;
        this.f3536b = arrayList;
    }

    public static v b(Bundle bundle) {
        if (bundle != null) {
            return new v(bundle, null);
        }
        return null;
    }

    public final void a() {
        if (this.f3536b == null) {
            ArrayList<String> stringArrayList = this.f3535a.getStringArrayList("controlCategories");
            this.f3536b = stringArrayList;
            if (stringArrayList == null || stringArrayList.isEmpty()) {
                this.f3536b = Collections.EMPTY_LIST;
            }
        }
    }

    public final boolean c() {
        a();
        return this.f3536b.isEmpty();
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof v)) {
            return false;
        }
        v vVar = (v) obj;
        a();
        vVar.a();
        return this.f3536b.equals(vVar.f3536b);
    }

    public final int hashCode() {
        a();
        return this.f3536b.hashCode();
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("MediaRouteSelector{ controlCategories=");
        a();
        sb2.append(Arrays.toString(this.f3536b.toArray()));
        sb2.append(" }");
        return sb2.toString();
    }
}
