package qa;

import android.annotation.SuppressLint;
import android.view.View;
import j$.util.DesugarCollections;
import java.util.Iterator;
import oa.l;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @SuppressLint({"StaticFieldLeak"})
    public static final b f31610d = new b();

    @Override // qa.d
    public final void a(boolean z10) {
        Iterator it = DesugarCollections.unmodifiableCollection(c.f31611c.f31612a).iterator();
        while (it.hasNext()) {
            sa.a aVar = ((l) it.next()).f29791e;
            if (aVar.f32635b.get() != 0) {
                g.f31619a.a(aVar.f(), "setState", z10 ? "foregrounded" : "backgrounded", aVar.f32634a);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // qa.d
    public final boolean b() {
        Iterator it = DesugarCollections.unmodifiableCollection(c.f31611c.f31613b).iterator();
        while (it.hasNext()) {
            View view = (View) ((l) it.next()).f29790d.get();
            if (view != null && view.hasWindowFocus()) {
                return true;
            }
        }
        return false;
    }
}
