package xg;

import ag.g0;
import cc.r;
import dc.s;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import og.h0;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CopyOnWriteArrayList<a> f36859a = new CopyOnWriteArrayList<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f36860a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f36861b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final List<e> f36862c;

        public a(long j, long j10, List<e> list) {
            this.f36860a = j;
            this.f36861b = j10;
            this.f36862c = list;
        }
    }

    public b(String str) {
        g0.d(new h0(14, this, str));
    }

    public final ArrayList a(long j) {
        CopyOnWriteArrayList<a> copyOnWriteArrayList = this.f36859a;
        if (copyOnWriteArrayList.isEmpty()) {
            return null;
        }
        int size = copyOnWriteArrayList.size() - 1;
        int i10 = 0;
        int i11 = -1;
        while (i10 <= size) {
            int i12 = ((size - i10) / 2) + i10;
            a aVar = copyOnWriteArrayList.get(i12);
            if (j < aVar.f36860a) {
                size = i12 - 1;
            } else if (j > aVar.f36861b) {
                i10 = i12 + 1;
            } else {
                size = i12 - 1;
                i11 = i12;
            }
        }
        if (i11 == -1) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        while (i11 > 0 && copyOnWriteArrayList.get(i11 - 1).f36861b >= j) {
            i11--;
        }
        while (i11 < copyOnWriteArrayList.size()) {
            a aVar2 = copyOnWriteArrayList.get(i11);
            long j10 = aVar2.f36860a;
            if (j10 > j) {
                break;
            }
            if (j <= aVar2.f36861b && j10 <= j) {
                arrayList.addAll(aVar2.f36862c);
            }
            i11++;
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return arrayList;
    }

    public final void b(String str) {
        f gVar;
        List<String> listS0 = s.s0(n.M(str), 10);
        Iterator it = Arrays.asList(new j(), new g()).iterator();
        do {
            if (!it.hasNext()) {
                gVar = new g();
                break;
            }
            gVar = (f) it.next();
        } while (!gVar.b(listS0));
        ArrayList arrayList = new ArrayList();
        StringReader stringReader = new StringReader(str);
        try {
            gVar.a(stringReader, new xg.a(arrayList));
            r rVar = r.f5602a;
            stringReader.close();
            this.f36859a.addAll(arrayList);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(stringReader, th2);
                throw th3;
            }
        }
    }
}
