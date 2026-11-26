package fh;

import android.app.Activity;
import android.net.Uri;
import java.text.SimpleDateFormat;
import java.util.Locale;
import kg.m2;
import kg.v0;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class z implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23035a;

    public /* synthetic */ z(int i10) {
        this.f23035a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int i10 = this.f23035a;
        String[] strArr = xa.k.f36809a;
        int iA = 0;
        switch (i10) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                }
                return new SimpleDateFormat("HH", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
            case 1:
                i0.b bVar2 = (i0.b) obj;
                String str2 = (String) obj2;
                if (str2 != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str2);
                }
                return new SimpleDateFormat("yyyy", Locale.getDefault()).format(Long.valueOf(((long) (bVar2.f22985c + iA)) * 1000));
            case 2:
                ah.a.f(113640539684864L, strArr);
                ah.a.f(113696374259712L, strArr);
                ((studio.scillarium.ottnavigator.c) obj2).a0();
                return cc.r.f5602a;
            case 3:
                Activity activity = (Activity) obj;
                ah.a.f(115079353729024L, strArr);
                ah.a.f(115096533598208L, strArr);
                if (v0.a.f26948l) {
                    String strC = n.f23014b.c();
                    n.a aVarA = strC == null ? null : n.a(ag.k.j(strC));
                    if (aVarA != null) {
                        String str3 = aVarA.f23019e;
                        if (str3 != null) {
                            bg.f.d(str3, new m2(21));
                        }
                        boolean z10 = m1.f35931a;
                        Uri uri = Uri.parse(aVarA.f23018d);
                        ah.a.f(115152368173056L, strArr);
                        m1.u(uri, activity);
                    }
                }
                return cc.r.f5602a;
            default:
                studio.scillarium.ottnavigator.c.k0((studio.scillarium.ottnavigator.c) obj2, false, true, 5);
                return cc.r.f5602a;
        }
    }
}
