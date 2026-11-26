package d7;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Iterable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f21486a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f21487b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Set<E> f21488c = Collections.EMPTY_SET;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public List<E> f21489d = Collections.EMPTY_LIST;

    public final int a(com.google.android.exoplayer2.drm.d.a aVar) {
        int iIntValue;
        synchronized (this.f21486a) {
            try {
                iIntValue = this.f21487b.containsKey(aVar) ? ((Integer) this.f21487b.get(aVar)).intValue() : 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public final void b(com.google.android.exoplayer2.drm.d.a aVar) {
        synchronized (this.f21486a) {
            try {
                Integer num = (Integer) this.f21487b.get(aVar);
                if (num == null) {
                    return;
                }
                ArrayList arrayList = new ArrayList(this.f21489d);
                arrayList.remove(aVar);
                this.f21489d = DesugarCollections.unmodifiableList(arrayList);
                if (num.intValue() == 1) {
                    this.f21487b.remove(aVar);
                    HashSet hashSet = new HashSet(this.f21488c);
                    hashSet.remove(aVar);
                    this.f21488c = DesugarCollections.unmodifiableSet(hashSet);
                } else {
                    this.f21487b.put(aVar, Integer.valueOf(num.intValue() - 1));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // java.lang.Iterable
    public final Iterator<E> iterator() {
        Iterator<E> it;
        synchronized (this.f21486a) {
            it = this.f21489d.iterator();
        }
        return it;
    }
}
