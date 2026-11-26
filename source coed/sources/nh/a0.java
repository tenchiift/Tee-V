package nh;

import ag.g0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile ArrayList<a> f29094a = new ArrayList<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final fg.c f29095a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f29096b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f29097c;

        public a(fg.c cVar, long j) {
            this.f29095a = cVar;
            this.f29096b = j;
            cc.n nVar = g0.f588c;
            this.f29097c = System.currentTimeMillis() + g0.f586a;
        }
    }

    public static void a(a aVar, pc.a aVar2) {
        String str = aVar.f29095a.f22876i;
        ArrayList<a> arrayList = f29094a;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            a aVar3 = arrayList.get(i10);
            i10++;
            a aVar4 = aVar3;
            if (kotlin.jvm.internal.l.a(aVar4.f29095a.f22876i, str)) {
                aVar4.f29097c = 0L;
            }
        }
        aVar2.invoke();
    }
}
