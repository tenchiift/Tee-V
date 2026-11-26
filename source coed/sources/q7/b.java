package q7;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public class b extends DialogFragment {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Dialog f31435a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public DialogInterface.OnCancelListener f31436b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public AlertDialog f31437c;

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        DialogInterface.OnCancelListener onCancelListener = this.f31436b;
        if (onCancelListener != null) {
            onCancelListener.onCancel(dialogInterface);
        }
    }

    @Override // android.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        Dialog dialog = this.f31435a;
        if (dialog != null) {
            return dialog;
        }
        setShowsDialog(false);
        if (this.f31437c == null) {
            Activity activity = getActivity();
            t7.g.f(activity);
            this.f31437c = new AlertDialog.Builder(activity).create();
        }
        return this.f31437c;
    }
}
