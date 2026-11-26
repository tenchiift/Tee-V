package fh;

import android.app.Activity;
import java.text.SimpleDateFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class y implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23034a;

    public /* synthetic */ y(int i10) {
        this.f23034a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        int iA2;
        switch (this.f23034a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("HH", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22984b + iA)) * 1000));
            case 1:
                i0.b bVar2 = (i0.b) obj;
                String str2 = (String) obj2;
                if (str2 != null) {
                    i0.f22972e.getClass();
                    iA2 = i0.a.a(str2);
                } else {
                    iA2 = 0;
                }
                return new SimpleDateFormat("yyyy", Locale.getDefault()).format(Long.valueOf(((long) (bVar2.f22984b + iA2)) * 1000));
            default:
                String[] strArr = xa.k.f36809a;
                ah.a.f(115349936668672L, strArr);
                ah.a.f(115367116537856L, strArr);
                ((studio.scillarium.ottnavigator.c) obj2).e0((Activity) obj);
                return cc.r.f5602a;
        }
    }
}
