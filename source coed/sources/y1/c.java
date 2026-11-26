package y1;

import android.os.Bundle;
import androidx.lifecycle.i;
import java.util.Iterator;
import java.util.Map;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f36985b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Bundle f36986c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f36987d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public y1.a.C0393a f36988e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final p.b<String, b> f36984a = new p.b<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f36989f = true;

    public interface a {
        void a(e eVar);
    }

    public interface b {
        Bundle a();
    }

    public final Bundle a(String str) {
        if (!this.f36987d) {
            throw new IllegalStateException("You can consumeRestoredStateForKey only after super.onCreate of corresponding component");
        }
        Bundle bundle = this.f36986c;
        if (bundle == null) {
            return null;
        }
        Bundle bundle2 = bundle.getBundle(str);
        Bundle bundle3 = this.f36986c;
        if (bundle3 != null) {
            bundle3.remove(str);
        }
        Bundle bundle4 = this.f36986c;
        if (bundle4 != null && !bundle4.isEmpty()) {
            return bundle2;
        }
        this.f36986c = null;
        return bundle2;
    }

    public final b b() {
        String str;
        b bVar;
        Iterator<Map.Entry<String, b>> it = this.f36984a.iterator();
        do {
            p.b.e eVar = (p.b.e) it;
            if (!eVar.hasNext()) {
                return null;
            }
            Map.Entry entry = (Map.Entry) eVar.next();
            str = (String) entry.getKey();
            bVar = (b) entry.getValue();
        } while (!l.a(str, "androidx.lifecycle.internal.SavedStateHandlesProvider"));
        return bVar;
    }

    public final void c(String str, b bVar) {
        b bVar2;
        p.b<String, b> bVar3 = this.f36984a;
        p.b.c<String, b> cVarA = bVar3.a(str);
        if (cVarA != null) {
            bVar2 = cVarA.f30748b;
        } else {
            p.b.c<K, V> cVar = new p.b.c<>(str, bVar);
            bVar3.f30746d++;
            p.b.c cVar2 = bVar3.f30744b;
            if (cVar2 == null) {
                bVar3.f30743a = cVar;
                bVar3.f30744b = cVar;
            } else {
                cVar2.f30749c = cVar;
                cVar.f30750d = cVar2;
                bVar3.f30744b = cVar;
            }
            bVar2 = null;
        }
        if (bVar2 != null) {
            throw new IllegalArgumentException("SavedStateProvider with the given key is already registered");
        }
    }

    public final void d() {
        if (!this.f36989f) {
            throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
        }
        y1.a.C0393a c0393a = this.f36988e;
        if (c0393a == null) {
            c0393a = new y1.a.C0393a(this);
        }
        this.f36988e = c0393a;
        try {
            i.a.class.getDeclaredConstructor(null);
            y1.a.C0393a c0393a2 = this.f36988e;
            if (c0393a2 != null) {
                c0393a2.f36982a.add(i.a.class.getName());
            }
        } catch (NoSuchMethodException e10) {
            throw new IllegalArgumentException("Class " + i.a.class.getSimpleName() + " must have default constructor in order to be automatically recreated", e10);
        }
    }
}
