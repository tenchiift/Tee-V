package m7;

import android.util.Log;
import android.view.View;
import i7.c0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class c implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f28259a;

    public c(b bVar) {
        this.f28259a = bVar;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0033  */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        boolean z10;
        j7.c cVarC = j7.b.c(this.f28259a.f28252a.getApplicationContext()).b().c();
        if (cVarC == null || !cVarC.c()) {
            return;
        }
        try {
            t7.g.b("Must be called from the main thread.");
            c0 c0Var = cVarC.f25588h;
            if (c0Var != null) {
                c0Var.g();
                if (c0Var.f24439v) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            } else {
                z10 = false;
            }
            cVarC.j(!z10);
        } catch (IOException | IllegalArgumentException e10) {
            o7.b bVar = b.f28251h;
            Log.e(bVar.f29671a, bVar.d("Unable to call CastSession.setMute(boolean).", e10));
        }
    }
}
