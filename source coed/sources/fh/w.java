package fh;

import ah.b3;
import android.app.Activity;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23032a;

    public /* synthetic */ w(int i10) {
        this.f23032a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f23032a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("dd", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22984b + iA)) * 1000));
            case 1:
                i0.b bVar2 = (i0.b) obj;
                return String.valueOf(bVar2.f22985c - bVar2.f22984b);
            default:
                String[] strArr = xa.k.f36809a;
                ah.a.f(113743618899968L, strArr);
                ah.a.f(113760798769152L, strArr);
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                b3.h((Activity) obj, null);
                return cc.r.f5602a;
        }
    }
}
