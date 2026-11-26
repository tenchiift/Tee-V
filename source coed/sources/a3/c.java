package a3;

import android.app.Activity;
import com.applovin.impl.j5;
import com.applovin.impl.z4;
import com.google.android.gms.internal.cast.x5;
import com.google.android.material.textfield.TextInputLayout;
import d7.o;
import java.util.concurrent.TimeUnit;
import vh.m1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements androidx.transition.g.InterfaceC0040g, q.a, TextInputLayout.f, o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f286a;

    public /* synthetic */ c(int i10) {
        this.f286a = i10;
    }

    public static int a(int i10, int i11, int i12) {
        return (x5.f(i10) * i11) + i12;
    }

    public static z4 b(String str, long j, TimeUnit timeUnit) {
        return z4.a(str, Long.valueOf(timeUnit.toMillis(j)));
    }

    public static String d(char c10, String str, String str2) {
        return str + str2 + c10;
    }

    public static void e(int i10, Activity activity, Number number) {
        m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(i10), number);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return com.applovin.impl.sdk.ad.b.h((j5) obj);
    }

    @Override // androidx.transition.g.InterfaceC0040g
    public void c(androidx.transition.g.f fVar, androidx.transition.g gVar, boolean z10) {
        fVar.a();
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f286a) {
            case 8:
                bVar.G();
                bVar.y();
                bVar.p();
                break;
            case 9:
                bVar.e0();
                break;
            default:
                bVar.o();
                break;
        }
    }
}
