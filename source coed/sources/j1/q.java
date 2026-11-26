package j1;

import android.util.Log;
import androidx.fragment.app.FragmentManager;
import androidx.lifecycle.p0;
import androidx.lifecycle.s0;
import androidx.lifecycle.w0;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class q extends p0 {
    public static final a j = new a();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f25477g;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap<String, androidx.fragment.app.c> f25474d = new HashMap<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap<String, q> f25475e = new HashMap<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final HashMap<String, w0> f25476f = new HashMap<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f25478h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25479i = false;

    public class a implements s0 {
        @Override // androidx.lifecycle.s0
        public final p0 a(Class cls, m1.b bVar) {
            return b(cls);
        }

        @Override // androidx.lifecycle.s0
        public final <T extends p0> T b(Class<T> cls) {
            return new q(true);
        }
    }

    public q(boolean z10) {
        this.f25477g = z10;
    }

    @Override // androidx.lifecycle.p0
    public final void b() {
        if (FragmentManager.L(3)) {
            toString();
        }
        this.f25478h = true;
    }

    public final void c(String str, boolean z10) {
        FragmentManager.L(3);
        d(str, z10);
    }

    public final void d(String str, boolean z10) {
        HashMap<String, q> map = this.f25475e;
        q qVar = map.get(str);
        if (qVar != null) {
            if (z10) {
                ArrayList arrayList = new ArrayList();
                arrayList.addAll(qVar.f25475e.keySet());
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj = arrayList.get(i10);
                    i10++;
                    qVar.c((String) obj, true);
                }
            }
            qVar.b();
            map.remove(str);
        }
        HashMap<String, w0> map2 = this.f25476f;
        w0 w0Var = map2.get(str);
        if (w0Var != null) {
            w0Var.a();
            map2.remove(str);
        }
    }

    public final void e(androidx.fragment.app.c cVar) {
        if (this.f25479i) {
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Ignoring removeRetainedFragment as the state is already saved");
            }
        } else {
            if (this.f25474d.remove(cVar.f2808e) == null || !FragmentManager.L(2)) {
                return;
            }
            Log.v("FragmentManager", "Updating retained Fragments: Removed " + cVar);
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && q.class == obj.getClass()) {
            q qVar = (q) obj;
            if (this.f25474d.equals(qVar.f25474d) && this.f25475e.equals(qVar.f25475e) && this.f25476f.equals(qVar.f25476f)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f25476f.hashCode() + ((this.f25475e.hashCode() + (this.f25474d.hashCode() * 31)) * 31);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("FragmentManagerViewModel{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("} Fragments (");
        Iterator<androidx.fragment.app.c> it = this.f25474d.values().iterator();
        while (it.hasNext()) {
            sb2.append(it.next());
            if (it.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(") Child Non Config (");
        Iterator<String> it2 = this.f25475e.keySet().iterator();
        while (it2.hasNext()) {
            sb2.append(it2.next());
            if (it2.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(") ViewModelStores (");
        Iterator<String> it3 = this.f25476f.keySet().iterator();
        while (it3.hasNext()) {
            sb2.append(it3.next());
            if (it3.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(')');
        return sb2.toString();
    }
}
