package fh;

import java.text.SimpleDateFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d0 implements pc.p {
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        i0.b bVar = (i0.b) obj;
        String str = (String) obj2;
        if (str != null) {
            i0.f22972e.getClass();
            iA = i0.a.a(str);
        } else {
            iA = 0;
        }
        return new SimpleDateFormat("ss", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
    }
}
