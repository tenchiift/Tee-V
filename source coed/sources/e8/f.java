package e8;

import android.content.Context;
import android.util.Log;
import android.webkit.WebView;
import com.google.android.gms.appset.AppSetIdInfo;
import com.google.android.gms.tasks.TaskCompletionSource;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22439a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22440b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f22441c;

    public /* synthetic */ f(i iVar, TaskCompletionSource taskCompletionSource) {
        this.f22440b = iVar;
        this.f22441c = taskCompletionSource;
    }

    public f(qa.g gVar, WebView webView, String str) {
        this.f22440b = webView;
        this.f22441c = str;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f22439a) {
            case 0:
                i iVar = (i) this.f22440b;
                TaskCompletionSource taskCompletionSource = (TaskCompletionSource) this.f22441c;
                Context context = iVar.f22445a;
                String string = i.a(context).getString("app_set_id", null);
                long j = i.a(context).getLong("app_set_id_last_used_time", -1L);
                long j10 = j != -1 ? 33696000000L + j : -1L;
                if (string != null && System.currentTimeMillis() <= j10) {
                    try {
                        i.b(context);
                    } catch (h e10) {
                        taskCompletionSource.setException(e10);
                        return;
                    }
                    break;
                } else {
                    string = UUID.randomUUID().toString();
                    try {
                        if (!context.getSharedPreferences("app_set_id_storage", 0).edit().putString("app_set_id", string).commit()) {
                            String strValueOf = String.valueOf(context.getPackageName());
                            Log.e("AppSet", strValueOf.length() != 0 ? "Failed to store app set ID generated for App ".concat(strValueOf) : new String("Failed to store app set ID generated for App "));
                            throw new h("Failed to store the app set ID.");
                        }
                        i.b(context);
                        if (!context.getSharedPreferences("app_set_id_storage", 0).edit().putLong("app_set_id_creation_time", System.currentTimeMillis()).commit()) {
                            String strValueOf2 = String.valueOf(context.getPackageName());
                            Log.e("AppSet", strValueOf2.length() != 0 ? "Failed to store app set ID creation time for App ".concat(strValueOf2) : new String("Failed to store app set ID creation time for App "));
                            throw new h("Failed to store the app set ID creation time.");
                        }
                    } catch (h e11) {
                        taskCompletionSource.setException(e11);
                        return;
                    }
                }
                taskCompletionSource.setResult(new AppSetIdInfo(string, 1));
                return;
            default:
                qa.g.b((WebView) this.f22440b, (String) this.f22441c);
                return;
        }
    }
}
