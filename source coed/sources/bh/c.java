package bh;

import android.content.SharedPreferences;
import cc.r;
import java.util.LinkedHashMap;
import kg.g3;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends a {
    @Override // bh.a
    public final void b() {
        String string;
        String[] strArr = k.f36809a;
        String strF = ah.a.f(23085449216000L, strArr);
        LinkedHashMap linkedHashMap = this.f4696a;
        Object obj = linkedHashMap.get(strF);
        if (obj == null || (string = obj.toString()) == null) {
            return;
        }
        linkedHashMap.put(ah.a.f(23115513987072L, strArr), string);
        g3.f26686i.getClass();
        SharedPreferences.Editor editorE = g3.a.e();
        ah.a.f(23158463660032L, strArr);
        editorE.putString(ah.a.f(23188528431104L, strArr), string);
        r rVar = r.f5602a;
        editorE.commit();
        g3.a.d();
    }
}
