package xg;

import ag.h0;
import dc.m;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import jg.n1;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.z;
import xc.k;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class g implements f {
    public static long c(String str) {
        List listW = n.W(str, new char[]{','}, 6);
        ArrayList arrayList = new ArrayList(m.O(listW));
        Iterator it = listW.iterator();
        while (it.hasNext()) {
            arrayList.add(n.l0((String) it.next()).toString());
        }
        String str2 = (String) arrayList.get(0);
        String str3 = (String) arrayList.get(1);
        List listW2 = n.W(str2, new char[]{':'}, 6);
        ArrayList arrayList2 = new ArrayList(m.O(listW2));
        Iterator it2 = listW2.iterator();
        while (it2.hasNext()) {
            arrayList2.add(n.l0((String) it2.next()).toString());
        }
        return h0.t(Integer.valueOf(h0.A(0, (String) arrayList2.get(1)))) + h0.s(Integer.valueOf(h0.A(0, (String) arrayList2.get(0)))) + ((long) (Integer.valueOf(h0.A(0, (String) arrayList2.get(2))).doubleValue() * 1000)) + ((long) h0.A(0, str3));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static ArrayList d(ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList(m.O(arrayList));
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            cc.j jVar = (cc.j) obj;
            arrayList2.add(new e((CharSequence) jVar.f5588a, (Integer) jVar.f5589b, 6));
        }
        return arrayList2;
    }

    @Override // xg.f
    public final void a(StringReader stringReader, a aVar) throws IOException {
        w wVar = new w();
        w wVar2 = new w();
        ArrayList arrayList = new ArrayList();
        z zVar = new z();
        z zVar2 = new z();
        nc.f.a(stringReader, new n1(arrayList, this, aVar, zVar, zVar2, wVar, wVar2));
        if (arrayList.isEmpty()) {
            return;
        }
        aVar.invoke(Long.valueOf(zVar.f27030a), Long.valueOf(zVar2.f27030a), d(arrayList));
    }

    @Override // xg.f
    public final boolean b(List<String> list) {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String string = n.l0(it.next()).toString();
            if (l.w(string, "WEBVTT", false)) {
                return false;
            }
            if (n.y(string, "-->", false)) {
                return n.y(string, ",", false);
            }
            if (k.n(10, string) != null) {
                return true;
            }
        }
        return true;
    }
}
