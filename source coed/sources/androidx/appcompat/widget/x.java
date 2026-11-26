package androidx.appcompat.widget;

import android.content.ContentResolver;
import android.provider.Settings;
import com.applovin.impl.a3;
import com.applovin.impl.j5;
import com.applovin.shadow.okio.Path;
import com.huawei.hms.ads.ex;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class x implements q.a, com.applovin.impl.sdk.m.d, d7.o.a, c6.a.InterfaceC0052a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2173a;

    public /* synthetic */ x(int i10) {
        this.f2173a = i10;
    }

    public /* synthetic */ x(d5.b.a aVar, f5.e eVar) {
        this.f2173a = 6;
    }

    public static /* synthetic */ int b(int i10) {
        if (i10 == 1) {
            return -1;
        }
        if (i10 == 2) {
            return 1;
        }
        throw null;
    }

    public static String d(Path path, String str) {
        return str + path;
    }

    public static String e(StringBuilder sb2, String str, char c10) {
        sb2.append(str);
        sb2.append(c10);
        return sb2.toString();
    }

    public static void f(int i10, HashMap map, String str, int i11, String str2) {
        map.put(str, Integer.valueOf(i10));
        map.put(str2, Integer.valueOf(i11));
    }

    public static void g(String str, String str2, Throwable th2) {
        ex.I(str2, str.concat(th2.getClass().getSimpleName()));
    }

    public static void h(com.google.android.exoplayer2.drm.c cVar, com.google.android.exoplayer2.drm.c cVar2) {
        if (cVar == cVar2) {
            return;
        }
        if (cVar2 != null) {
            cVar2.a(null);
        }
        if (cVar != null) {
            cVar.b(null);
        }
    }

    @Override // com.applovin.impl.sdk.m.d
    public String a(ContentResolver contentResolver, String str) {
        return Settings.Secure.getString(contentResolver, str);
    }

    @Override // c6.a.InterfaceC0052a
    public boolean a(int i10, int i11, int i12, int i13, int i14) {
        if (i11 == 67 && i12 == 79 && i13 == 77 && (i14 == 77 || i10 == 2)) {
            return true;
        }
        if (i11 == 77 && i12 == 76 && i13 == 76) {
            return i14 == 84 || i10 == 2;
        }
        return false;
    }

    @Override // q.a
    public Object apply(Object obj) {
        return a3.b((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f2173a) {
            case 6:
                bVar.C();
                bVar.t();
                break;
            default:
                bVar.E();
                break;
        }
    }
}
