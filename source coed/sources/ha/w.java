package ha;

import android.content.ContentResolver;
import android.content.Context;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes3.dex */
public final class w implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23929a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23930b;

    public /* synthetic */ w(Object obj, int i10) {
        this.f23929a = i10;
        this.f23930b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        ContentResolver contentResolver;
        int i10 = this.f23929a;
        Object obj = this.f23930b;
        switch (i10) {
            case 0:
                try {
                    lw.a("OaidSettingsUtil", "write NIL_UUID");
                    Context context = (Context) obj;
                    if (context != null && (contentResolver = context.getContentResolver()) != null) {
                        v.e(contentResolver, aw.ex, Boolean.TRUE.toString());
                    }
                } catch (Throwable th2) {
                    androidx.appcompat.widget.q.e("exception happen ", "OaidSettingsUtil", th2);
                    return;
                }
                break;
            case 1:
                n7.g gVar = (n7.g) obj;
                ExpandedControllerActivity expandedControllerActivity = gVar.f28922b;
                k7.d dVar = gVar.f28921a;
                int i11 = ExpandedControllerActivity.V;
                expandedControllerActivity.m(dVar);
                break;
            default:
                ua.c cVar = ((ua.a) obj).f34732f;
                t3.h hVar = cVar.f34744b;
                va.c cVar2 = new va.c(cVar);
                cVar2.f35369a = hVar;
                ((ArrayDeque) hVar.f34107b).add(cVar2);
                if (((va.b) hVar.f34108c) == null) {
                    hVar.a();
                }
                break;
        }
    }
}
