package wc;

import dc.u;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import sh.s1;

/* JADX INFO: loaded from: classes3.dex */
public class q extends m {
    /* JADX WARN: Multi-variable type inference failed */
    public static h A(dc.r rVar, int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Requested element count ", " is less than zero.").toString());
        }
        if (i10 == 0) {
            return rVar;
        }
        return rVar instanceof d ? ((d) rVar).a(i10) : new c(rVar, i10);
    }

    public static f B(h hVar, pc.l lVar) {
        return new f(hVar, true, lVar);
    }

    public static String C(h hVar, String str) throws IOException {
        StringBuilder sb2 = new StringBuilder();
        sb2.append((CharSequence) "");
        int i10 = 0;
        for (Object obj : hVar) {
            i10++;
            if (i10 > 1) {
                sb2.append((CharSequence) str);
            }
            h3.k.a(sb2, obj, null);
        }
        sb2.append((CharSequence) "");
        return sb2.toString();
    }

    public static f D(h hVar, pc.l lVar) {
        return new f(new t(hVar, lVar), false, new s1(4));
    }

    public static <T> h<T> E(h<? extends T> hVar, int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException(androidx.appcompat.widget.q.d(i10, "Requested element count ", " is less than zero.").toString());
        }
        if (i10 == 0) {
            return e.f36238a;
        }
        return hVar instanceof d ? ((d) hVar).b(i10) : new s(hVar, i10);
    }

    public static <T> List<T> F(h<? extends T> hVar) {
        Iterator<T> it = hVar.iterator();
        if (!it.hasNext()) {
            return u.f21755a;
        }
        T next = it.next();
        if (!it.hasNext()) {
            return Collections.singletonList(next);
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(next);
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
        return arrayList;
    }

    public static final ArrayList G(h hVar) {
        ArrayList arrayList = new ArrayList();
        Iterator it = hVar.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
        return arrayList;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0024 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:17:0x0026 A[RETURN] */
    public static <T> boolean z(h<? extends T> hVar, T t10) {
        int i10 = 0;
        for (T t11 : hVar) {
            if (i10 < 0) {
                dc.l.N();
                throw null;
            }
            if (kotlin.jvm.internal.l.a(t10, t11)) {
                if (i10 >= 0) {
                    return true;
                }
                return false;
            }
            i10++;
        }
        i10 = -1;
        if (i10 >= 0) {
            return true;
        }
        return false;
    }
}
