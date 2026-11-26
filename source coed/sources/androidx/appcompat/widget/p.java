package androidx.appcompat.widget;

import com.applovin.impl.a3;
import com.applovin.impl.j5;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements q.a, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2111a = 1;

    public /* synthetic */ p() {
    }

    public /* synthetic */ p(d5.b.a aVar) {
    }

    public /* synthetic */ p(d5.b.a aVar, c5.u0 u0Var) {
    }

    public static String a(int i10, String str, int i11, String str2) {
        return str + i10 + str2 + i11;
    }

    public static StringBuilder b(int i10, String str, String str2) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(i10);
        sb2.append(str2);
        return sb2;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return a3.e((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f2111a) {
            case 4:
                bVar.N();
                break;
            default:
                bVar.p0();
                break;
        }
    }
}
