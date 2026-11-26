package ne;

import j$.util.DesugarCollections;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<IOException> f28999a;

    public d(ArrayList arrayList) {
        StringBuilder sb2 = new StringBuilder();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            sb2.append(((Exception) it.next()).getMessage());
            if (it.hasNext()) {
                sb2.append(", ");
            }
        }
        super(sb2.toString());
        this.f28999a = DesugarCollections.unmodifiableList(arrayList);
    }

    public static void a(ArrayList arrayList) throws IOException {
        if (arrayList.isEmpty()) {
            return;
        }
        if (arrayList.size() != 1) {
            throw new d(arrayList);
        }
        throw ((IOException) arrayList.get(0));
    }
}
