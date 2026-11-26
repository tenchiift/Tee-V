package z4;

import android.text.TextUtils;
import android.util.Log;
import b5.m;
import c4.b0;
import java.util.ArrayList;
import java.util.regex.Matcher;

/* JADX INFO: loaded from: classes.dex */
public final class d implements u4.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f37364a = new c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f37365b = new m();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b.C0404b f37366c = new b.C0404b();

    @Override // u4.f
    public final boolean a(String str) {
        return "text/vtt".equals(str);
    }

    @Override // u4.f
    public final u4.e b(int i10, byte[] bArr) throws b0 {
        Matcher matcherB;
        StringBuilder sb2;
        m mVar = this.f37365b;
        mVar.u(i10, bArr);
        mVar.w(0);
        b.C0404b c0404b = this.f37366c;
        c0404b.b();
        e.c(mVar);
        while (!TextUtils.isEmpty(mVar.f())) {
        }
        ArrayList arrayList = new ArrayList();
        while (true) {
            c cVar = this.f37364a;
            cVar.getClass();
            while (true) {
                matcherB = c.b(mVar);
                if (matcherB == null) {
                    return new f(arrayList);
                }
                sb2 = cVar.f37361a;
                try {
                    c0404b.f37349a = e.b(matcherB.group(1));
                    c0404b.f37350b = e.b(matcherB.group(2));
                } catch (NumberFormatException unused) {
                    Log.w("WebvttCueParser", "Skipping cue with bad header: " + matcherB.group());
                }
            }
            c.c(matcherB.group(3), c0404b);
            sb2.setLength(0);
            while (true) {
                String strF = mVar.f();
                if (strF == null || strF.isEmpty()) {
                    break;
                }
                if (sb2.length() > 0) {
                    sb2.append("\n");
                }
                sb2.append(strF.trim());
            }
            c.d(sb2.toString(), c0404b);
            arrayList.add(c0404b.a());
            c0404b.b();
        }
    }
}
