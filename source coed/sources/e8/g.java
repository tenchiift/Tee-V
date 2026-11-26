package e8;

import android.content.Context;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class g implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22442a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22443b;

    public /* synthetic */ g(Object obj, int i10) {
        this.f22442a = i10;
        this.f22443b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f22442a) {
            case 0:
                Context context = ((i) this.f22443b).f22445a;
                long j = i.a(context).getLong("app_set_id_last_used_time", -1L);
                long j10 = j != -1 ? j + 33696000000L : -1L;
                if (j10 != -1 && System.currentTimeMillis() > j10) {
                    if (!i.a(context).edit().remove("app_set_id").commit()) {
                        String strValueOf = String.valueOf(context.getPackageName());
                        Log.e("AppSet", strValueOf.length() != 0 ? "Failed to clear app set ID generated for App ".concat(strValueOf) : new String("Failed to clear app set ID generated for App "));
                    }
                    if (!context.getSharedPreferences("app_set_id_storage", 0).edit().remove("app_set_id_last_used_time").commit()) {
                        String strValueOf2 = String.valueOf(context.getPackageName());
                        Log.e("AppSet", strValueOf2.length() != 0 ? "Failed to clear app set ID last used time for App ".concat(strValueOf2) : new String("Failed to clear app set ID last used time for App "));
                    }
                    break;
                }
                break;
            default:
                ((sb.a) this.f22443b).a(null);
                break;
        }
    }
}
