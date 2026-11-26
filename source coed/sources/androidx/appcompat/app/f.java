package androidx.appcompat.app;

import android.content.DialogInterface;
import android.view.View;
import android.widget.AdapterView;

/* JADX INFO: loaded from: classes.dex */
public final class f implements AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ AlertController f1416a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ AlertController.b f1417b;

    public f(AlertController.b bVar, AlertController alertController) {
        this.f1417b = bVar;
        this.f1416a = alertController;
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView<?> adapterView, View view, int i10, long j) {
        AlertController.b bVar = this.f1417b;
        DialogInterface.OnClickListener onClickListener = bVar.f1295m;
        AlertController alertController = this.f1416a;
        onClickListener.onClick(alertController.f1258b, i10);
        if (bVar.f1297o) {
            return;
        }
        alertController.f1258b.dismiss();
    }
}
