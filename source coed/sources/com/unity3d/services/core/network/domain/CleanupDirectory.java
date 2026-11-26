package com.unity3d.services.core.network.domain;

import ag.w;
import cc.j;
import com.google.android.gms.common.api.internal.n;
import com.unity3d.ads.core.log.Logger;
import dc.r;
import dc.u;
import java.io.File;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import nc.b;
import nc.c;
import wc.f;
import wc.i;
import wc.o;
import wc.p;
import wc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class CleanupDirectory {
    private final Logger logger;

    public CleanupDirectory(Logger logger) {
        this.logger = logger;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v4, types: [com.unity3d.services.core.network.domain.CleanupDirectory$invoke$$inlined$sortedBy$1] */
    public final void invoke(File file, int i10, long j) {
        List list;
        if (!file.exists() || !file.isDirectory()) {
            this.logger.debug("Directory does not exist or is not a directory: " + file + ", nothing to clean up.");
            return;
        }
        f fVarB = q.B(new b(file, c.f28972a), CleanupDirectory$invoke$cachedFiles$1.INSTANCE);
        f.a aVar = new f.a(fVarB);
        long length = 0;
        long length2 = 0;
        while (aVar.hasNext()) {
            length2 += ((File) aVar.next()).length();
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        f.a aVar2 = new f.a(fVarB);
        while (aVar2.hasNext()) {
            Object next = aVar2.next();
            if (((File) next).lastModified() + j < jCurrentTimeMillis) {
                arrayList.add(next);
            } else {
                arrayList2.add(next);
            }
        }
        int size = arrayList.size();
        int i11 = 0;
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayList.get(i12);
            i12++;
            length += ((File) obj).length();
        }
        long j10 = length2 - length;
        int size2 = arrayList.size();
        while (i11 < size2) {
            Object obj2 = arrayList.get(i11);
            i11++;
            ((File) obj2).delete();
        }
        long j11 = i10 * 1048576;
        if (j10 > j11) {
            Object obj3 = null;
            i iVarI = w.i(new o(new j(Long.valueOf(j10), u.f21755a), new p(new r(arrayList2), new Comparator() { // from class: com.unity3d.services.core.network.domain.CleanupDirectory$invoke$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return n.b(Long.valueOf(((File) t10).lastModified()), Long.valueOf(((File) t11).lastModified()));
                }
            }), CleanupDirectory$invoke$additionalFiles$2.INSTANCE, null));
            while (iVarI.hasNext()) {
                Object next2 = iVarI.next();
                if (((Number) ((j) next2).f5588a).longValue() <= j11) {
                    obj3 = next2;
                    break;
                }
            }
            j jVar = (j) obj3;
            List list2 = arrayList2;
            if (jVar != null && (list = (List) jVar.f5589b) != null) {
                list2 = arrayList2;
                list2 = list;
            }
            list2 = arrayList2;
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                ((File) it.next()).delete();
            }
        }
    }
}
