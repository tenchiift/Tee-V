package com.google.android.gms.common.api.internal;

import com.google.android.gms.tasks.OnCompleteListener;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class p implements OnCompleteListener, r6.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f10771a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f10772b;

    public p(q qVar, TaskCompletionSource taskCompletionSource) {
        this.f10772b = qVar;
        this.f10771a = taskCompletionSource;
    }

    public p(ArrayList arrayList, ArrayList arrayList2) {
        this.f10771a = arrayList;
        this.f10772b = arrayList2;
    }

    @Override // r6.d
    public int a(long j) {
        int i10;
        ArrayList arrayList = (ArrayList) this.f10772b;
        Long lValueOf = Long.valueOf(j);
        int i11 = d7.j0.f21513a;
        int iBinarySearch = Collections.binarySearch(arrayList, lValueOf);
        if (iBinarySearch < 0) {
            i10 = ~iBinarySearch;
        } else {
            int size = arrayList.size();
            do {
                iBinarySearch++;
                if (iBinarySearch >= size) {
                    break;
                }
            } while (((Comparable) arrayList.get(iBinarySearch)).compareTo(lValueOf) == 0);
            i10 = iBinarySearch;
        }
        if (i10 < arrayList.size()) {
            return i10;
        }
        return -1;
    }

    @Override // r6.d
    public List b(long j) {
        int iE = d7.j0.e((ArrayList) this.f10772b, Long.valueOf(j), false);
        return iE == -1 ? Collections.EMPTY_LIST : (List) ((ArrayList) this.f10771a).get(iE);
    }

    @Override // r6.d
    public long d(int i10) {
        ArrayList arrayList = (ArrayList) this.f10772b;
        d7.a.b(i10 >= 0);
        d7.a.b(i10 < arrayList.size());
        return ((Long) arrayList.get(i10)).longValue();
    }

    @Override // r6.d
    public int e() {
        return ((ArrayList) this.f10772b).size();
    }

    @Override // com.google.android.gms.tasks.OnCompleteListener
    public void onComplete(Task task) {
        ((q) this.f10772b).f10776b.remove((TaskCompletionSource) this.f10771a);
    }
}
