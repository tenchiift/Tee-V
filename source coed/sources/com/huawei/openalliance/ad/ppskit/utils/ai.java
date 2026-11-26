package com.huawei.openalliance.ad.ppskit.utils;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import android.view.View;
import android.view.Window;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;

/* JADX INFO: loaded from: classes3.dex */
public abstract class ai {

    public static class a implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final d f18247a;

        public a(d dVar) {
            this.f18247a = dVar;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i10) {
            d dVar = this.f18247a;
            if (dVar != null) {
                dVar.a();
            }
        }
    }

    public static class b implements DialogInterface.OnCancelListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final d f18248a;

        public b(d dVar) {
            this.f18248a = dVar;
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            d dVar = this.f18248a;
            if (dVar != null) {
                dVar.b();
            }
        }
    }

    public static class c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final d f18249a;

        public c(d dVar) {
            this.f18249a = dVar;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i10) {
            d dVar = this.f18249a;
            if (dVar != null) {
                dVar.b();
            }
        }
    }

    public interface d {
        void a();

        void b();
    }

    public static AlertDialog.Builder a(Context context) {
        if (com.huawei.openalliance.ad.ppskit.s.c(context)) {
            return new AlertDialog.Builder(context);
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 < 22 || !ay.e(context)) {
            return i10 >= 22 ? new AlertDialog.Builder(context, R.style.Theme.DeviceDefault.Light.Dialog.Alert) : new AlertDialog.Builder(context, R.style.Theme.Material.Light.Dialog.Alert);
        }
        return new AlertDialog.Builder(context, R.style.Theme.DeviceDefault.Dialog.Alert);
    }

    private static Dialog a(Context context, AlertDialog.Builder builder, String str, String str2, String str3, d dVar) {
        Window window;
        if (str != null) {
            builder.setTitle(str);
        }
        builder.setPositiveButton(str2, new a(dVar));
        builder.setNegativeButton(str3, new c(dVar));
        AlertDialog alertDialogCreate = builder.create();
        alertDialogCreate.setOnCancelListener(new b(dVar));
        if ((context instanceof Activity) || (window = alertDialogCreate.getWindow()) == null) {
            return alertDialogCreate;
        }
        window.setType(Build.VERSION.SDK_INT >= 26 ? 2038 : 2003);
        return alertDialogCreate;
    }

    public static Dialog a(Context context, ContentRecord contentRecord, com.huawei.openalliance.ad.ppskit.download.app.c.b bVar) {
        com.huawei.openalliance.ad.ppskit.download.app.c cVar = new com.huawei.openalliance.ad.ppskit.download.app.c(context, contentRecord, bVar);
        cVar.show();
        return cVar;
    }

    public static Dialog a(Context context, String str, View view, String str2, String str3, d dVar) {
        AlertDialog.Builder builderA = a(context);
        if (view != null) {
            builderA.setView(view);
        }
        Dialog dialogA = a(context, builderA, str, str2, str3, dVar);
        dialogA.show();
        return dialogA;
    }

    public static Dialog a(Context context, String str, String str2, String str3, String str4, d dVar) {
        AlertDialog.Builder builderA = a(context);
        if (str2 != null) {
            builderA.setMessage(str2);
        }
        Dialog dialogA = a(context, builderA, str, str3, str4, dVar);
        dialogA.show();
        return dialogA;
    }
}
