package androidx.appcompat.widget;

import android.media.MediaRoute2Info;
import com.applovin.impl.a3;
import com.applovin.impl.j5;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q implements q.a, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f2112a = 2;

    public /* synthetic */ q() {
    }

    public /* synthetic */ q(d5.b.a aVar) {
    }

    public /* synthetic */ q(d5.b.a aVar, Exception exc) {
    }

    public /* synthetic */ q(d5.b.a aVar, boolean z10) {
    }

    public static /* synthetic */ boolean a(int i10) {
        if (i10 == 1) {
            return true;
        }
        if (i10 == 2) {
            return false;
        }
        if (i10 == 3 || i10 == 4) {
            return true;
        }
        throw null;
    }

    public static /* synthetic */ boolean b(int i10) {
        if (i10 == 1) {
            return false;
        }
        if (i10 == 2 || i10 == 3 || i10 == 4) {
            return true;
        }
        throw null;
    }

    public static /* bridge */ /* synthetic */ MediaRoute2Info c(Object obj) {
        return (MediaRoute2Info) obj;
    }

    public static String d(int i10, String str, String str2) {
        return str + i10 + str2;
    }

    public static void e(String str, String str2, Throwable th2) {
        lw.c(str2, str.concat(th2.getClass().getSimpleName()));
    }

    public static /* synthetic */ int f(String str) {
        if (str == null) {
            throw new NullPointerException("Name is null");
        }
        if (str.equals("CRASH")) {
            return 1;
        }
        if (str.equals("NON_FATAL")) {
            return 2;
        }
        if (str.equals("FATAL")) {
            return 3;
        }
        if (str.equals("ERROR")) {
            return 4;
        }
        if (str.equals("WARNING")) {
            return 5;
        }
        if (str.equals("NOTICE")) {
            return 6;
        }
        if (str.equals("INFO")) {
            return 7;
        }
        if (str.equals("DEBUG")) {
            return 8;
        }
        if (str.equals("MINIDUMP")) {
            return 9;
        }
        if (str.equals("ANR")) {
            return 10;
        }
        throw new IllegalArgumentException("No enum constant ru.ok.tracer.crash.report.ReportType.".concat(str));
    }

    @Override // q.a
    public Object apply(Object obj) {
        return a3.d((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f2112a) {
            case 4:
                bVar.d0();
                break;
            case 5:
                bVar.x();
                bVar.z();
                break;
            default:
                bVar.T();
                break;
        }
    }
}
