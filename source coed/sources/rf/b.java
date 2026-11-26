package rf;

import android.content.Context;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final AtomicReference<Context> f32139a = new AtomicReference<>();

    public static void a(ArrayList arrayList, Class cls) {
        if (!arrayList.isEmpty()) {
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                if (((a) obj).getClass() == cls) {
                    return;
                }
            }
        }
        a aVar = (a) cls.newInstance();
        Iterator<Class<? extends a<?>>> it = aVar.dependencies().iterator();
        while (it.hasNext()) {
            a(arrayList, it.next());
        }
        arrayList.add(aVar);
    }
}
