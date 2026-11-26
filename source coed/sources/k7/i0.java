package k7;

import android.app.AlertDialog;
import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
public final class i0 implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ e f26359a;

    public i0(e eVar) {
        this.f26359a = eVar;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i10) {
        e eVar = this.f26359a;
        AlertDialog alertDialog = eVar.f26347p0;
        if (alertDialog != null) {
            alertDialog.cancel();
            eVar.f26347p0 = null;
        }
    }
}
