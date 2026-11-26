package com.unity3d.ads.core.domain.work;

import cc.l;
import cc.r;
import cd.f;
import cd.g0;
import cd.t0;
import com.google.android.gms.common.api.internal.n;
import ic.c;
import ic.e;
import ic.i;
import id.a;
import id.d;
import java.util.Comparator;
import java.util.PriorityQueue;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class DownloadPriorityQueue {
    private final a mutex = new d();
    private final g0<PriorityItem> nextTurn = t0.a(null);
    private final PriorityQueue<PriorityItem> queue = new PriorityQueue<>(50, new Comparator() { // from class: com.unity3d.ads.core.domain.work.DownloadPriorityQueue$special$$inlined$compareBy$1
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return n.b(Integer.valueOf(((DownloadPriorityQueue.PriorityItem) t10).getPriority()), Integer.valueOf(((DownloadPriorityQueue.PriorityItem) t11).getPriority()));
        }
    });

    public static final class PriorityItem {
        private final int priority;

        public PriorityItem(int i10) {
            this.priority = i10;
        }

        public final int getPriority() {
            return this.priority;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.work.DownloadPriorityQueue$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.work.DownloadPriorityQueue", f = "DownloadPriorityQueue.kt", l = {47, 28, 31, 57}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(gc.d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DownloadPriorityQueue.this.invoke(0, null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.work.DownloadPriorityQueue$invoke$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.work.DownloadPriorityQueue$invoke$3", f = "DownloadPriorityQueue.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements p<PriorityItem, gc.d<? super Boolean>, Object> {
        final /* synthetic */ PriorityItem $priorityItem;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass3(PriorityItem priorityItem, gc.d<? super AnonymousClass3> dVar) {
            super(2, dVar);
            this.$priorityItem = priorityItem;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$priorityItem, dVar);
            anonymousClass3.L$0 = obj;
            return anonymousClass3;
        }

        @Override // pc.p
        public final Object invoke(PriorityItem priorityItem, gc.d<? super Boolean> dVar) {
            return ((AnonymousClass3) create(priorityItem, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return Boolean.valueOf(((PriorityItem) this.L$0) == this.$priorityItem);
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0052 A[PHI: r1 r11
      0x0052: PHI (r1v6 com.unity3d.ads.core.domain.work.DownloadPriorityQueue) = 
      (r1v5 com.unity3d.ads.core.domain.work.DownloadPriorityQueue)
      (r1v11 com.unity3d.ads.core.domain.work.DownloadPriorityQueue)
     binds: [B:31:0x00d7, B:17:0x0046] A[DONT_GENERATE, DONT_INLINE]
      0x0052: PHI (r11v6 com.unity3d.ads.core.domain.work.DownloadPriorityQueue$PriorityItem) = 
      (r11v5 com.unity3d.ads.core.domain.work.DownloadPriorityQueue$PriorityItem)
      (r11v16 com.unity3d.ads.core.domain.work.DownloadPriorityQueue$PriorityItem)
     binds: [B:31:0x00d7, B:17:0x0046] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:36:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object invoke(int i10, pc.l<? super gc.d<? super r>, ? extends Object> lVar, gc.d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        DownloadPriorityQueue downloadPriorityQueue;
        pc.l<? super gc.d<? super r>, ? extends Object> lVar2;
        a aVar;
        PriorityItem priorityItem;
        pc.l<? super gc.d<? super r>, ? extends Object> lVar3;
        DownloadPriorityQueue downloadPriorityQueue2;
        PriorityItem priorityItem2;
        a aVar2;
        DownloadPriorityQueue downloadPriorityQueue3;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i11 = anonymousClass1.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i11 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object obj = anonymousClass1.result;
        int i12 = anonymousClass1.label;
        hc.a aVar3 = hc.a.f23978a;
        try {
            if (i12 == 0) {
                l.a(obj);
                PriorityItem priorityItem3 = new PriorityItem(i10);
                a aVar4 = this.mutex;
                anonymousClass1.L$0 = this;
                anonymousClass1.L$1 = lVar;
                anonymousClass1.L$2 = priorityItem3;
                anonymousClass1.L$3 = aVar4;
                anonymousClass1.label = 1;
                if (aVar4.c(anonymousClass1) != aVar3) {
                    downloadPriorityQueue = this;
                    lVar2 = lVar;
                    aVar = aVar4;
                    priorityItem = priorityItem3;
                }
                return aVar3;
            }
            if (i12 == 1) {
                a aVar5 = (a) anonymousClass1.L$3;
                PriorityItem priorityItem4 = (PriorityItem) anonymousClass1.L$2;
                lVar2 = (pc.l) anonymousClass1.L$1;
                downloadPriorityQueue = (DownloadPriorityQueue) anonymousClass1.L$0;
                l.a(obj);
                aVar = aVar5;
                priorityItem = priorityItem4;
            } else {
                if (i12 == 2) {
                    priorityItem = (PriorityItem) anonymousClass1.L$2;
                    lVar3 = (pc.l) anonymousClass1.L$1;
                    downloadPriorityQueue2 = (DownloadPriorityQueue) anonymousClass1.L$0;
                    l.a(obj);
                    anonymousClass1.L$0 = downloadPriorityQueue2;
                    anonymousClass1.L$1 = priorityItem;
                    anonymousClass1.L$2 = null;
                    anonymousClass1.label = 3;
                    if (lVar3.invoke(anonymousClass1) != aVar3) {
                        priorityItem2 = priorityItem;
                        aVar2 = downloadPriorityQueue2.mutex;
                        anonymousClass1.L$0 = downloadPriorityQueue2;
                        anonymousClass1.L$1 = priorityItem2;
                        anonymousClass1.L$2 = aVar2;
                        anonymousClass1.label = 4;
                        if (aVar2.c(anonymousClass1) != aVar3) {
                            downloadPriorityQueue3 = downloadPriorityQueue2;
                        }
                    }
                    return aVar3;
                }
                if (i12 == 3) {
                    priorityItem = (PriorityItem) anonymousClass1.L$1;
                    DownloadPriorityQueue downloadPriorityQueue4 = (DownloadPriorityQueue) anonymousClass1.L$0;
                    l.a(obj);
                    downloadPriorityQueue2 = downloadPriorityQueue4;
                    priorityItem2 = priorityItem;
                    aVar2 = downloadPriorityQueue2.mutex;
                    anonymousClass1.L$0 = downloadPriorityQueue2;
                    anonymousClass1.L$1 = priorityItem2;
                    anonymousClass1.L$2 = aVar2;
                    anonymousClass1.label = 4;
                    if (aVar2.c(anonymousClass1) != aVar3) {
                        downloadPriorityQueue3 = downloadPriorityQueue2;
                    }
                    return aVar3;
                }
                if (i12 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                aVar2 = (a) anonymousClass1.L$2;
                priorityItem2 = (PriorityItem) anonymousClass1.L$1;
                downloadPriorityQueue3 = (DownloadPriorityQueue) anonymousClass1.L$0;
                l.a(obj);
            }
            try {
                downloadPriorityQueue3.queue.remove(priorityItem2);
                downloadPriorityQueue3.nextTurn.setValue(downloadPriorityQueue3.queue.peek());
                r rVar = r.f5602a;
                return r.f5602a;
            } finally {
                aVar2.b(null);
            }
            downloadPriorityQueue.queue.offer(priorityItem);
            downloadPriorityQueue.nextTurn.setValue(downloadPriorityQueue.queue.peek());
            r rVar2 = r.f5602a;
            aVar.b(null);
            g0<PriorityItem> g0Var = downloadPriorityQueue.nextTurn;
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(priorityItem, null);
            anonymousClass1.L$0 = downloadPriorityQueue;
            anonymousClass1.L$1 = lVar2;
            anonymousClass1.L$2 = priorityItem;
            anonymousClass1.L$3 = null;
            anonymousClass1.label = 2;
            if (f.l(g0Var, anonymousClass3, anonymousClass1) != aVar3) {
                lVar3 = lVar2;
                downloadPriorityQueue2 = downloadPriorityQueue;
                anonymousClass1.L$0 = downloadPriorityQueue2;
                anonymousClass1.L$1 = priorityItem;
                anonymousClass1.L$2 = null;
                anonymousClass1.label = 3;
                if (lVar3.invoke(anonymousClass1) != aVar3) {
                    priorityItem2 = priorityItem;
                    aVar2 = downloadPriorityQueue2.mutex;
                    anonymousClass1.L$0 = downloadPriorityQueue2;
                    anonymousClass1.L$1 = priorityItem2;
                    anonymousClass1.L$2 = aVar2;
                    anonymousClass1.label = 4;
                    if (aVar2.c(anonymousClass1) != aVar3) {
                        downloadPriorityQueue3 = downloadPriorityQueue2;
                        downloadPriorityQueue3.queue.remove(priorityItem2);
                        downloadPriorityQueue3.nextTurn.setValue(downloadPriorityQueue3.queue.peek());
                        r rVar3 = r.f5602a;
                        return r.f5602a;
                    }
                }
            }
            return aVar3;
        } catch (Throwable th2) {
            aVar.b(null);
            throw th2;
        }
    }
}
