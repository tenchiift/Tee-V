package a9;

import android.media.AudioFocusRequest;
import d7.i;
import d7.o;
import g6.z;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements o.a, o.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f469a;

    public static /* bridge */ /* synthetic */ AudioFocusRequest c(Object obj) {
        return (AudioFocusRequest) obj;
    }

    public static String d(String str, String str2) {
        return str + str2;
    }

    public static String e(String str, String str2, String str3, String str4) {
        return str + str2 + str3 + str4;
    }

    @Override // d7.o.b
    public void a(Object obj, i iVar) {
    }

    public void b(Object obj) {
        ((z.b) obj).f23374b.release();
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f469a) {
            case 4:
                bVar.n0();
                break;
            default:
                bVar.I();
                break;
        }
    }
}
