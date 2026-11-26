package k7;

import android.util.Log;
import android.util.SparseIntArray;
import com.google.android.gms.cast.MediaQueueItem;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends d.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f26316a;

    public a1(b bVar) {
        this.f26316a = bVar;
    }

    @Override // k7.d.a
    public final void d() {
        b bVar = this.f26316a;
        long jD = bVar.d();
        if (jD != bVar.f26318b) {
            bVar.f26318b = jD;
            bVar.b();
            if (bVar.f26318b != 0) {
                bVar.c();
            }
        }
    }

    @Override // k7.d.a
    public final void e(int[] iArr) {
        ArrayList arrayListC = o7.a.c(iArr);
        b bVar = this.f26316a;
        if (bVar.f26320d.equals(arrayListC)) {
            return;
        }
        bVar.f();
        bVar.f26322f.evictAll();
        bVar.f26323g.clear();
        bVar.f26320d = arrayListC;
        b.a(bVar);
        Iterator it = bVar.f26328m.iterator();
        while (it.hasNext()) {
            ((b.a) it.next()).getClass();
        }
        bVar.e();
    }

    @Override // k7.d.a
    public final void l(int i10, int[] iArr) {
        int size;
        b bVar = this.f26316a;
        if (i10 == 0) {
            size = bVar.f26320d.size();
        } else {
            size = bVar.f26321e.get(i10, -1);
            if (size == -1) {
                bVar.c();
                return;
            }
        }
        bVar.f();
        bVar.f26320d.addAll(size, o7.a.c(iArr));
        b.a(bVar);
        Iterator it = bVar.f26328m.iterator();
        while (it.hasNext()) {
            ((b.a) it.next()).getClass();
        }
        bVar.e();
    }

    @Override // k7.d.a
    public final void n(MediaQueueItem[] mediaQueueItemArr) {
        HashSet hashSet = new HashSet();
        b bVar = this.f26316a;
        SparseIntArray sparseIntArray = bVar.f26321e;
        ArrayList arrayList = bVar.f26323g;
        arrayList.clear();
        int i10 = 0;
        for (MediaQueueItem mediaQueueItem : mediaQueueItemArr) {
            int i11 = mediaQueueItem.f10454b;
            bVar.f26322f.put(Integer.valueOf(i11), mediaQueueItem);
            int i12 = sparseIntArray.get(i11, -1);
            if (i12 == -1) {
                bVar.c();
                return;
            }
            hashSet.add(Integer.valueOf(i12));
        }
        int size = arrayList.size();
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            int i13 = sparseIntArray.get(((Integer) obj).intValue(), -1);
            if (i13 != -1) {
                hashSet.add(Integer.valueOf(i13));
            }
        }
        arrayList.clear();
        ArrayList arrayList2 = new ArrayList(hashSet);
        Collections.sort(arrayList2);
        bVar.f();
        o7.a.e(arrayList2);
        Iterator it = bVar.f26328m.iterator();
        while (it.hasNext()) {
            ((b.a) it.next()).getClass();
        }
        bVar.e();
    }

    @Override // k7.d.a
    public final void p(int[] iArr) {
        b bVar = this.f26316a;
        SparseIntArray sparseIntArray = bVar.f26321e;
        ArrayList arrayList = new ArrayList();
        for (int i10 : iArr) {
            bVar.f26322f.remove(Integer.valueOf(i10));
            int i11 = sparseIntArray.get(i10, -1);
            if (i11 == -1) {
                bVar.c();
                return;
            } else {
                sparseIntArray.delete(i10);
                arrayList.add(Integer.valueOf(i11));
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        Collections.sort(arrayList);
        bVar.f();
        bVar.f26320d.removeAll(o7.a.c(iArr));
        b.a(bVar);
        o7.a.e(arrayList);
        Iterator it = bVar.f26328m.iterator();
        while (it.hasNext()) {
            ((b.a) it.next()).getClass();
        }
        bVar.e();
    }

    @Override // k7.d.a
    public final void q(int i10, ArrayList arrayList, ArrayList arrayList2) {
        b bVar = this.f26316a;
        SparseIntArray sparseIntArray = bVar.f26321e;
        ArrayList arrayList3 = new ArrayList();
        int i11 = 0;
        if (i10 == 0) {
            bVar.f26320d.size();
        } else if (arrayList2.isEmpty()) {
            o7.b bVar2 = bVar.f26317a;
            Log.w(bVar2.f29671a, bVar2.d("Received a Queue Reordered message with an empty reordered items IDs list.", new Object[0]));
        } else if (sparseIntArray.get(i10, -1) == -1) {
            sparseIntArray.get(((Integer) arrayList2.get(0)).intValue(), -1);
        }
        int size = arrayList2.size();
        while (i11 < size) {
            Object obj = arrayList2.get(i11);
            i11++;
            int i12 = sparseIntArray.get(((Integer) obj).intValue(), -1);
            if (i12 == -1) {
                bVar.c();
                return;
            }
            arrayList3.add(Integer.valueOf(i12));
        }
        bVar.f();
        bVar.f26320d = arrayList;
        b.a(bVar);
        Iterator it = bVar.f26328m.iterator();
        while (it.hasNext()) {
            ((b.a) it.next()).getClass();
        }
        bVar.e();
    }

    @Override // k7.d.a
    public final void r(int[] iArr) {
        ArrayList arrayList = new ArrayList();
        int length = iArr.length;
        int i10 = 0;
        while (true) {
            b bVar = this.f26316a;
            if (i10 >= length) {
                Collections.sort(arrayList);
                bVar.f();
                o7.a.e(arrayList);
                Iterator it = bVar.f26328m.iterator();
                while (it.hasNext()) {
                    ((b.a) it.next()).getClass();
                }
                bVar.e();
                return;
            }
            int i11 = iArr[i10];
            bVar.f26322f.remove(Integer.valueOf(i11));
            int i12 = bVar.f26321e.get(i11, -1);
            if (i12 == -1) {
                bVar.c();
                return;
            } else {
                arrayList.add(Integer.valueOf(i12));
                i10++;
            }
        }
    }

    @Override // k7.d.a
    public final void s() {
        this.f26316a.c();
    }
}
