package bh;

import android.content.SharedPreferences;
import cc.r;
import kg.g3;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class d extends a {
    @Override // bh.a
    public final void b() {
        String string;
        String[] strArr = k.f36809a;
        this.f4697b.add(ah.a.f(22939420327936L, strArr));
        Object obj = this.f4696a.get(ah.a.f(22965190131712L, strArr));
        if (obj == null || (string = obj.toString()) == null || string.equals(ah.a.f(22995254902784L, strArr))) {
            return;
        }
        g3.f26686i.getClass();
        SharedPreferences.Editor editorE = g3.a.e();
        ah.a.f(23016729739264L, strArr);
        editorE.putString(ah.a.f(23046794510336L, strArr), string);
        r rVar = r.f5602a;
        editorE.commit();
        g3.a.d();
    }
}
