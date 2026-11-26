package yg;

import ag.g0;
import android.content.Context;
import android.content.Intent;
import kg.g3;
import og.b0;
import studio.scillarium.ottnavigator.MainActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ag.c f37207c;

    public a(ag.c cVar) {
        super("android.intent.action.SCREEN_ON");
        this.f37207c = cVar;
    }

    @Override // yg.b
    public final boolean a() {
        return kg.a.f26501h && g3.f26701k3.l(true);
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (action != null && action.hashCode() == -1454123155 && action.equals("android.intent.action.SCREEN_ON") && g3.f26701k3.l(true) && this.f37207c.f568a <= 0 && kg.a.f26501h) {
            try {
                b0.a("run_screen_on", new Object[0]);
                context.startActivity(new Intent(context, (Class<?>) MainActivity.class).addFlags(268435456));
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }
}
