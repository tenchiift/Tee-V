package com.huawei.openalliance.ad.ppskit.download.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.PermissionEntity;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.tt;
import com.huawei.openalliance.ad.ppskit.utils.ai;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f15373a = "AppPermissionsDialog";

    public interface a {
        void a();
    }

    private static void a(Context context, AlertDialog alertDialog) {
        Window window;
        if (!(context instanceof Activity) && (window = alertDialog.getWindow()) != null) {
            window.setType(Build.VERSION.SDK_INT >= 26 ? 2038 : 2003);
        }
        alertDialog.show();
    }

    public static void a(Context context, AppInfo appInfo) {
        a(context, appInfo, null);
    }

    public static void a(Context context, AppInfo appInfo, a aVar) {
        lw.b(f15373a, "show, context:" + context);
        if (!br.a(appInfo.getPermissions())) {
            d(context, appInfo, aVar);
        } else {
            lw.b(f15373a, "permissions is empty");
            c(context, appInfo, aVar);
        }
    }

    private static void c(final Context context, final AppInfo appInfo, final a aVar) {
        AlertDialog.Builder builderA = ai.a(context);
        builderA.setView(LayoutInflater.from(context).inflate(R.layout.hiad_loading_dialog_content, (ViewGroup) null));
        final AlertDialog alertDialogCreate = builderA.create();
        a(context, alertDialogCreate);
        new tt(context, new tt.a() { // from class: com.huawei.openalliance.ad.ppskit.download.app.k.1
            @Override // com.huawei.openalliance.ad.ppskit.tt.a
            public void a(final List<PermissionEntity> list) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.download.app.k.1.1
                    @Override // java.lang.Runnable
                    public void run() {
                        alertDialogCreate.dismiss();
                        if (br.a(list)) {
                            Toast.makeText(context, R.string.hiad_net_error, 0).show();
                        } else {
                            AnonymousClass1 anonymousClass1 = AnonymousClass1.this;
                            k.d(context, appInfo, aVar);
                        }
                    }
                });
            }
        }).a(appInfo);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void d(Context context, AppInfo appInfo, final a aVar) {
        int i10;
        AlertDialog.Builder builderA = ai.a(context);
        builderA.setTitle("");
        if (aVar != null) {
            builderA.setPositiveButton(R.string.hiad_dialog_accept, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.download.app.k.2
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i11) {
                    aVar.a();
                }
            });
            i10 = R.string.hiad_dialog_cancel;
        } else {
            i10 = R.string.hiad_dialog_close;
        }
        builderA.setNeutralButton(i10, (DialogInterface.OnClickListener) null);
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.hiad_adscore_permission_dialog_cotent, (ViewGroup) null);
        ((TextView) viewInflate.findViewById(R.id.hiad_permissions_dialog_content_title_tv)).setText(context.getResources().getString(R.string.hiad_permission_dialog_title, appInfo.getAppName()));
        ((ListView) viewInflate.findViewById(R.id.hiad_permissions_dialog_content_lv)).setAdapter((ListAdapter) new j(context, appInfo.getPermissions()));
        builderA.setView(viewInflate);
        AlertDialog alertDialogCreate = builderA.create();
        lw.a(f15373a, "show, time:%s", Long.valueOf(System.currentTimeMillis()));
        a(context, alertDialogCreate);
    }
}
