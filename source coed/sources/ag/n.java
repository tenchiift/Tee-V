package ag;

import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final oe.i f611a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final oe.i f612b;

    public n(oe.i iVar) {
        this.f611a = iVar;
        this.f612b = iVar;
    }

    public final void a(List<String> list) throws IOException {
        List<String> list2 = list;
        oe.i iVar = this.f611a;
        if (list2 == null || list2.isEmpty()) {
            iVar.q();
            return;
        }
        iVar.h(list.size());
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            e((String) it.next());
        }
    }

    public final void b(Map<String, String> map) throws IOException {
        oe.i iVar = this.f611a;
        if (map == null || map.isEmpty()) {
            iVar.q();
            return;
        }
        iVar.p(map.size());
        for (Map.Entry<String, String> entry : map.entrySet()) {
            String key = entry.getKey();
            String value = entry.getValue();
            iVar.u(key);
            e(value);
        }
    }

    public final void c(byte b10) throws IOException {
        this.f611a.k(b10);
    }

    public final void d(int i10) throws IOException {
        this.f611a.m(i10);
    }

    public final void e(String str) throws IOException {
        oe.i iVar = this.f611a;
        if (str == null || str.length() == 0) {
            iVar.q();
            return;
        }
        byte[] bytes = str.getBytes(xc.a.f36811b);
        iVar.i(bytes.length);
        iVar.a(bytes);
    }
}
