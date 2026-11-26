package q9;

import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public class s<K, V> extends u<K, V> {

    public static final class a<K, V> extends u.a<K, V> {
        public a() {
            this.f31596a = l.k();
        }

        public final s<K, V> a() {
            Collection collectionEntrySet = this.f31596a.entrySet();
            if (((AbstractCollection) collectionEntrySet).isEmpty()) {
                return o.f31570e;
            }
            l.a aVar = (l.a) collectionEntrySet;
            Object[] objArrCopyOf = new Object[l.this.f31530h * 2];
            int size = 0;
            int i10 = 0;
            for (Map.Entry<K, V> entry : aVar) {
                K key = entry.getKey();
                r rVarH = r.H((Collection) entry.getValue());
                if (!rVarH.isEmpty()) {
                    int i11 = i10 + 1;
                    int i12 = i11 * 2;
                    if (i12 > objArrCopyOf.length) {
                        objArrCopyOf = Arrays.copyOf(objArrCopyOf, p.b.a(objArrCopyOf.length, i12));
                    }
                    a4.b.f(key, rVarH);
                    int i13 = i10 * 2;
                    objArrCopyOf[i13] = key;
                    objArrCopyOf[i13 + 1] = rVarH;
                    size = rVarH.size() + size;
                    i10 = i11;
                }
            }
            return new s<>(m0.r(i10, objArrCopyOf), size);
        }

        public final void b(String str, Object... objArr) {
            List listAsList = Arrays.asList(objArr);
            l lVar = this.f31596a;
            Collection collection = (Collection) lVar.get(str);
            if (collection != null) {
                for (Object obj : listAsList) {
                    a4.b.f(str, obj);
                    collection.add(obj);
                }
                return;
            }
            Iterator it = listAsList.iterator();
            if (it.hasNext()) {
                ArrayList arrayList = new ArrayList();
                while (it.hasNext()) {
                    Object next = it.next();
                    a4.b.f(str, next);
                    arrayList.add(next);
                }
                lVar.put(str, arrayList);
            }
        }
    }

    public final r b(@NullableDecl String str) {
        r rVar = (r) this.f31595d.get(str);
        if (rVar != null) {
            return rVar;
        }
        r.b bVar = r.f31581b;
        return l0.f31543e;
    }
}
