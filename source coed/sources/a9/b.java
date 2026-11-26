package a9;

import com.huawei.openalliance.ad.ppskit.lw;
import d7.o;
import d7.p;
import f5.e;
import java.util.ArrayList;
import java.util.List;
import x5.g;
import x5.i;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements o.a, g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f470a = 14;

    public /* synthetic */ b() {
    }

    public /* synthetic */ b(d5.b.a aVar, int i10) {
    }

    public /* synthetic */ b(d5.b.a aVar, e eVar) {
    }

    public /* synthetic */ b(d5.b.a aVar, boolean z10) {
    }

    public static Object b(int i10, ArrayList arrayList) {
        return arrayList.get(arrayList.size() - i10);
    }

    public static String c(String str, String str2, String str3) {
        return str + str2 + str3;
    }

    public static /* synthetic */ String d(CharSequence[] charSequenceArr) {
        StringBuilder sb2 = new StringBuilder();
        if (charSequenceArr.length > 0) {
            sb2.append(charSequenceArr[0]);
            for (int i10 = 1; i10 < charSequenceArr.length; i10++) {
                sb2.append((CharSequence) ",");
                sb2.append(charSequenceArr[i10]);
            }
        }
        return sb2.toString();
    }

    public static void e(int i10, String str, String str2) {
        p.f(str2, str + i10);
    }

    public static void f(String str, String str2, Throwable th2) {
        lw.d(str2, str.concat(th2.getClass().getSimpleName()));
    }

    @Override // x5.g
    public List a(String str, boolean z10, boolean z11) {
        return i.d(str, z10, z11);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f470a) {
            case 7:
                bVar.m();
                bVar.j();
                break;
            case 8:
                bVar.P();
                break;
            default:
                bVar.n();
                break;
        }
    }
}
