package q7;

import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
public class j extends j1.a {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public Dialog f31446l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public DialogInterface.OnCancelListener f31447m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public AlertDialog f31448n0;

    @Override // j1.a
    public final Dialog Q() {
        Dialog dialog = this.f31446l0;
        if (dialog != null) {
            return dialog;
        }
        this.f25439c0 = false;
        if (this.f31448n0 == null) {
            Context contextJ = j();
            t7.g.f(contextJ);
            this.f31448n0 = new AlertDialog.Builder(contextJ).create();
        }
        return this.f31448n0;
    }

    @Override // j1.a, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        DialogInterface.OnCancelListener onCancelListener = this.f31447m0;
        if (onCancelListener != null) {
            onCancelListener.onCancel(dialogInterface);
        }
    }
}
