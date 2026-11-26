package e8;

import android.content.Context;
import com.google.android.gms.appset.AppSetIdClient;
import com.google.android.gms.appset.AppSetIdInfo;
import com.google.android.gms.appset.zze;
import com.google.android.gms.common.Feature;
import com.google.android.gms.common.api.Status;
import com.google.android.gms.tasks.Task;
import com.google.android.gms.tasks.Tasks;

/* JADX INFO: loaded from: classes.dex */
public final class l extends r7.c implements AppSetIdClient {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final r7.a<r7.a.c.C0330c> f22449l = new r7.a<>("AppSet.API", new j(), new r7.a.f());
    public final Context j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final q7.d f22450k;

    public l(Context context, q7.d dVar) {
        super(context, f22449l, r7.a.c.f32101a, r7.c.a.f32112c);
        this.j = context;
        this.f22450k = dVar;
    }

    @Override // com.google.android.gms.appset.AppSetIdClient
    public final Task<AppSetIdInfo> getAppSetIdInfo() {
        if (this.f22450k.b(212800000, this.j) != 0) {
            return Tasks.forException(new r7.b(new Status(17, null)));
        }
        com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
        aVarA.f10765c = new Feature[]{zze.zza};
        aVarA.f10763a = new b5.i(this);
        aVarA.f10764b = false;
        aVarA.f10766d = 27601;
        return c(0, aVarA.a());
    }
}
