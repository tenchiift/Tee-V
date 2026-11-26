package q7;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class k extends f8.f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f31449a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c f31450b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(c cVar, Context context) {
        super(Looper.myLooper() == null ? Looper.getMainLooper() : Looper.myLooper());
        this.f31450b = cVar;
        this.f31449a = context.getApplicationContext();
    }

    @Override // android.os.Handler
    public final void handleMessage(Message message) {
        int i10 = message.what;
        if (i10 != 1) {
            StringBuilder sb2 = new StringBuilder(50);
            sb2.append("Don't know how to handle this message: ");
            sb2.append(i10);
            Log.w("GoogleApiAvailability", sb2.toString());
            return;
        }
        int i11 = d.f31440a;
        c cVar = this.f31450b;
        Context context = this.f31449a;
        int iB = cVar.b(i11, context);
        AtomicBoolean atomicBoolean = h.f31443a;
        if (iB == 1 || iB == 2 || iB == 3 || iB == 9) {
            Intent intentA = cVar.a(context, iB, "n");
            cVar.g(context, iB, intentA == null ? null : PendingIntent.getActivity(context, 0, intentA, g8.d.f23377a | 134217728));
        }
    }
}
