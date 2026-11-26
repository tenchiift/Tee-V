package a1;

import java.io.File;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class x extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ r<Object> f245a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(r<Object> rVar) {
        super(0);
        this.f245a = rVar;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [kotlin.jvm.internal.m, pc.a] */
    @Override // pc.a
    public final Object invoke() {
        File file = (File) this.f245a.f215a.invoke();
        String absolutePath = file.getAbsolutePath();
        synchronized (r.f214k) {
            LinkedHashSet linkedHashSet = r.j;
            if (linkedHashSet.contains(absolutePath)) {
                throw new IllegalStateException(("There are multiple DataStores active for the same file: " + file + ". You should either maintain your DataStore as a singleton or confirm that there is no two DataStore's active on the same file (by confirming that the scope is cancelled).").toString());
            }
            linkedHashSet.add(absolutePath);
        }
        return file;
    }
}
