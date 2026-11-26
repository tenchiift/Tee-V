package n2;

import android.content.Context;
import android.content.Intent;
import androidx.work.impl.background.systemalarm.SystemAlarmService;
import k2.k;
import t2.p;

/* JADX INFO: loaded from: classes.dex */
public final class f implements l2.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28606a;

    static {
        k.e("SystemAlarmScheduler");
    }

    public f(Context context) {
        this.f28606a = context.getApplicationContext();
    }

    @Override // l2.d
    public final void a(String str) {
        String str2 = b.f28575d;
        Context context = this.f28606a;
        Intent intent = new Intent(context, (Class<?>) SystemAlarmService.class);
        intent.setAction("ACTION_STOP_WORK");
        intent.putExtra("KEY_WORKSPEC_ID", str);
        context.startService(intent);
    }

    @Override // l2.d
    public final boolean c() {
        return true;
    }

    @Override // l2.d
    public final void f(p... pVarArr) {
        for (p pVar : pVarArr) {
            k kVarC = k.c();
            String str = pVar.f34066a;
            kVarC.a(new Throwable[0]);
            String str2 = pVar.f34066a;
            Context context = this.f28606a;
            context.startService(b.b(context, str2));
        }
    }
}
