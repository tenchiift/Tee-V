package j1;

import android.os.Bundle;
import android.util.Log;
import androidx.fragment.app.FragmentManager;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<androidx.fragment.app.c> f25480a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap<String, androidx.fragment.app.f> f25481b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap<String, Bundle> f25482c = new HashMap<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public q f25483d;

    public final void a(androidx.fragment.app.c cVar) {
        if (this.f25480a.contains(cVar)) {
            throw new IllegalStateException("Fragment already added: " + cVar);
        }
        synchronized (this.f25480a) {
            this.f25480a.add(cVar);
        }
        cVar.f2813k = true;
    }

    public final androidx.fragment.app.c b(String str) {
        androidx.fragment.app.f fVar = this.f25481b.get(str);
        if (fVar != null) {
            return fVar.f2851c;
        }
        return null;
    }

    public final androidx.fragment.app.c c(String str) {
        for (androidx.fragment.app.f fVar : this.f25481b.values()) {
            if (fVar != null) {
                androidx.fragment.app.c cVarC = fVar.f2851c;
                if (!str.equals(cVarC.f2808e)) {
                    cVarC = cVarC.f2823v.f2724c.c(str);
                }
                if (cVarC != null) {
                    return cVarC;
                }
            }
        }
        return null;
    }

    public final ArrayList d() {
        ArrayList arrayList = new ArrayList();
        for (androidx.fragment.app.f fVar : this.f25481b.values()) {
            if (fVar != null) {
                arrayList.add(fVar);
            }
        }
        return arrayList;
    }

    public final ArrayList e() {
        ArrayList arrayList = new ArrayList();
        for (androidx.fragment.app.f fVar : this.f25481b.values()) {
            if (fVar != null) {
                arrayList.add(fVar.f2851c);
            } else {
                arrayList.add(null);
            }
        }
        return arrayList;
    }

    public final List<androidx.fragment.app.c> f() {
        ArrayList arrayList;
        if (this.f25480a.isEmpty()) {
            return Collections.EMPTY_LIST;
        }
        synchronized (this.f25480a) {
            arrayList = new ArrayList(this.f25480a);
        }
        return arrayList;
    }

    public final void g(androidx.fragment.app.f fVar) {
        androidx.fragment.app.c cVar = fVar.f2851c;
        String str = cVar.f2808e;
        HashMap<String, androidx.fragment.app.f> map = this.f25481b;
        if (map.get(str) != null) {
            return;
        }
        map.put(cVar.f2808e, fVar);
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Added fragment to active set " + cVar);
        }
    }

    public final void h(androidx.fragment.app.f fVar) {
        androidx.fragment.app.c cVar = fVar.f2851c;
        if (cVar.C) {
            this.f25483d.e(cVar);
        }
        String str = cVar.f2808e;
        HashMap<String, androidx.fragment.app.f> map = this.f25481b;
        if (map.get(str) == fVar && map.put(cVar.f2808e, null) != null && FragmentManager.L(2)) {
            Log.v("FragmentManager", "Removed fragment from active set " + cVar);
        }
    }

    public final Bundle i(Bundle bundle, String str) {
        HashMap<String, Bundle> map = this.f25482c;
        return bundle != null ? map.put(str, bundle) : map.remove(str);
    }
}
