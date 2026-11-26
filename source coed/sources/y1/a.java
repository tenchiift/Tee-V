package y1;

import android.os.Bundle;
import androidx.appcompat.widget.y;
import androidx.lifecycle.k;
import androidx.lifecycle.p;
import androidx.lifecycle.r;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class a implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f36981a;

    /* JADX INFO: renamed from: y1.a$a, reason: collision with other inner class name */
    public static final class C0393a implements c.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final LinkedHashSet f36982a = new LinkedHashSet();

        public C0393a(c cVar) {
            cVar.c("androidx.savedstate.Restarter", this);
        }

        @Override // y1.c.b
        public final Bundle a() {
            Bundle bundle = new Bundle();
            bundle.putStringArrayList("classes_to_restore", new ArrayList<>(this.f36982a));
            return bundle;
        }
    }

    public a(e eVar) {
        this.f36981a = eVar;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        if (aVar != k.a.ON_CREATE) {
            throw new AssertionError("Next event must be ON_CREATE");
        }
        rVar.getLifecycle().c(this);
        e eVar = this.f36981a;
        Bundle bundleA = eVar.getSavedStateRegistry().a("androidx.savedstate.Restarter");
        if (bundleA == null) {
            return;
        }
        ArrayList<String> stringArrayList = bundleA.getStringArrayList("classes_to_restore");
        if (stringArrayList == null) {
            throw new IllegalStateException("Bundle with restored state for the component \"androidx.savedstate.Restarter\" must contain list of strings by the key \"classes_to_restore\"");
        }
        int size = stringArrayList.size();
        int i10 = 0;
        while (i10 < size) {
            String str = stringArrayList.get(i10);
            i10++;
            String str2 = str;
            try {
                Class<? extends U> clsAsSubclass = Class.forName(str2, false, a.class.getClassLoader()).asSubclass(c.a.class);
                try {
                    Constructor declaredConstructor = clsAsSubclass.getDeclaredConstructor(null);
                    declaredConstructor.setAccessible(true);
                    try {
                        ((c.a) declaredConstructor.newInstance(null)).a(eVar);
                    } catch (Exception e10) {
                        throw new RuntimeException(y.e("Failed to instantiate ", str2), e10);
                    }
                } catch (NoSuchMethodException e11) {
                    throw new IllegalStateException("Class " + clsAsSubclass.getSimpleName() + " must have default constructor in order to be automatically recreated", e11);
                }
            } catch (ClassNotFoundException e12) {
                throw new RuntimeException(a0.a.b("Class ", str2, " wasn't found"), e12);
            }
        }
    }
}
