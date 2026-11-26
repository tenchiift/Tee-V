package ah;

import java.util.AbstractCollection;
import java.util.TreeSet;
import java.util.concurrent.ArrayBlockingQueue;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f821a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f822b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ AbstractCollection f823c;

    public /* synthetic */ i(int i10, TreeSet treeSet) {
        this.f822b = i10;
        this.f823c = treeSet;
    }

    public /* synthetic */ i(ArrayBlockingQueue arrayBlockingQueue, int i10) {
        this.f823c = arrayBlockingQueue;
        this.f822b = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f821a;
        int i11 = 1;
        AbstractCollection abstractCollection = this.f823c;
        int i12 = this.f822b;
        switch (i10) {
            case 0:
                ArrayBlockingQueue arrayBlockingQueue = (ArrayBlockingQueue) abstractCollection;
                ng.h hVar = new ng.h((fg.c) obj);
                if (hVar.f29070g != i12) {
                    hVar = null;
                }
                if (hVar != null && !arrayBlockingQueue.offer(hVar)) {
                    cc.n nVar = ag.g0.f588c;
                    i11 = 2;
                }
                return Integer.valueOf(i11);
            default:
                TreeSet treeSet = (TreeSet) abstractCollection;
                ng.h hVar2 = new ng.h((fg.c) obj);
                if (hVar2.f29070g == i12) {
                    treeSet.add(hVar2);
                }
                return 1;
        }
    }
}
