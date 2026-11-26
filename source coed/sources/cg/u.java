package cg;

import java.io.IOException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class u extends r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<dg.a> f5909b;

    public u(List<dg.a> list) {
        super(r.a.f5902f);
        this.f5909b = list;
    }

    @Override // cg.r
    public final void a(oe.a aVar) throws IOException {
        List<dg.a> list = this.f5909b;
        aVar.h(list.size());
        for (dg.a aVar2 : list) {
            aVar.m(aVar2.f21823a);
            aVar.u(aVar2.f21824b);
            aVar.v(aVar2.f21825c ? (byte) -61 : (byte) -62);
            String str = aVar2.f21826d;
            if (str == null || str.length() == 0) {
                aVar.q();
            } else {
                aVar.u(str);
            }
            String str2 = aVar2.f21827e;
            if (str2 == null || str2.length() == 0) {
                aVar.q();
            } else {
                aVar.u(str2);
            }
        }
    }
}
