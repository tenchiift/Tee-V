package q7;

import android.R;
import android.annotation.TargetApi;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.FragmentManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Resources;
import android.util.Log;
import android.util.TypedValue;
import androidx.fragment.app.FragmentActivity;
import com.google.android.gms.common.api.GoogleApiActivity;
import com.unity3d.services.UnityAdsConstants;

/* JADX INFO: loaded from: classes.dex */
public final class c extends d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f31438c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final c f31439d = new c();

    public static AlertDialog e(Activity activity, int i10, t7.o oVar, DialogInterface.OnCancelListener onCancelListener) {
        String string;
        if (i10 == 0) {
            return null;
        }
        TypedValue typedValue = new TypedValue();
        activity.getTheme().resolveAttribute(R.attr.alertDialogTheme, typedValue, true);
        AlertDialog.Builder builder = "Theme.Dialog.Alert".equals(activity.getResources().getResourceEntryName(typedValue.resourceId)) ? new AlertDialog.Builder(activity, 5) : null;
        if (builder == null) {
            builder = new AlertDialog.Builder(activity);
        }
        builder.setMessage(t7.l.b(i10, activity));
        if (onCancelListener != null) {
            builder.setOnCancelListener(onCancelListener);
        }
        Resources resources = activity.getResources();
        if (i10 == 1) {
            string = resources.getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_install_button);
        } else if (i10 != 2) {
            string = i10 != 3 ? resources.getString(R.string.ok) : resources.getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_enable_button);
        } else {
            string = resources.getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_update_button);
        }
        if (string != null) {
            builder.setPositiveButton(string, oVar);
        }
        String strC = t7.l.c(i10, activity);
        if (strC != null) {
            builder.setTitle(strC);
        }
        Log.w("GoogleApiAvailability", androidx.appcompat.view.menu.r.f(i10, "Creating dialog for Google Play services availability issue. ConnectionResult="), new IllegalArgumentException());
        return builder.create();
    }

    public static void f(Activity activity, AlertDialog alertDialog, String str, DialogInterface.OnCancelListener onCancelListener) {
        try {
            if (activity instanceof FragmentActivity) {
                j1.p pVarG = ((FragmentActivity) activity).g();
                j jVar = new j();
                t7.g.g(alertDialog, "Cannot display null dialog");
                alertDialog.setOnCancelListener(null);
                alertDialog.setOnDismissListener(null);
                jVar.f31446l0 = alertDialog;
                if (onCancelListener != null) {
                    jVar.f31447m0 = onCancelListener;
                }
                jVar.f25445i0 = false;
                jVar.f25446j0 = true;
                pVarG.getClass();
                androidx.fragment.app.a aVar = new androidx.fragment.app.a(pVarG);
                aVar.f2868o = true;
                aVar.c(0, jVar, str, 1);
                aVar.f(false);
                return;
            }
        } catch (NoClassDefFoundError unused) {
        }
        FragmentManager fragmentManager = activity.getFragmentManager();
        b bVar = new b();
        t7.g.g(alertDialog, "Cannot display null dialog");
        alertDialog.setOnCancelListener(null);
        alertDialog.setOnDismissListener(null);
        bVar.f31435a = alertDialog;
        if (onCancelListener != null) {
            bVar.f31436b = onCancelListener;
        }
        bVar.show(fragmentManager, str);
    }

    public final void d(GoogleApiActivity googleApiActivity, int i10, GoogleApiActivity googleApiActivity2) {
        AlertDialog alertDialogE = e(googleApiActivity, i10, new t7.m(super.a(googleApiActivity, i10, "d"), googleApiActivity), googleApiActivity2);
        if (alertDialogE == null) {
            return;
        }
        f(googleApiActivity, alertDialogE, "GooglePlayServicesErrorDialog", googleApiActivity2);
    }

    @TargetApi(20)
    public final void g(Context context, int i10, PendingIntent pendingIntent) {
        int i11;
        Log.w("GoogleApiAvailability", androidx.appcompat.widget.q.d(i10, "GMS core API Availability. ConnectionResult=", ", tag=null"), new IllegalArgumentException());
        if (i10 == 18) {
            new k(this, context).sendEmptyMessageDelayed(1, UnityAdsConstants.Timeout.INIT_TIMEOUT_MS);
            return;
        }
        if (pendingIntent == null) {
            if (i10 == 6) {
                Log.w("GoogleApiAvailability", "Missing resolution for ConnectionResult.RESOLUTION_REQUIRED. Call GoogleApiAvailability#showErrorNotification(Context, ConnectionResult) instead.");
                return;
            }
            return;
        }
        String strE = i10 == 6 ? t7.l.e(context, "common_google_play_services_resolution_required_title") : t7.l.c(i10, context);
        if (strE == null) {
            strE = context.getResources().getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_notification_ticker);
        }
        String strD = (i10 == 6 || i10 == 19) ? t7.l.d(context, "common_google_play_services_resolution_required_text", t7.l.a(context)) : t7.l.b(i10, context);
        Resources resources = context.getResources();
        Object systemService = context.getSystemService("notification");
        t7.g.f(systemService);
        NotificationManager notificationManager = (NotificationManager) systemService;
        h0.m mVar = new h0.m(context, null);
        mVar.f23641n = true;
        mVar.c(16, true);
        mVar.f23633e = h0.m.b(strE);
        h0.l lVar = new h0.l();
        lVar.f23628b = h0.m.b(strD);
        mVar.e(lVar);
        if (x7.a.a(context)) {
            mVar.f23648v.icon = context.getApplicationInfo().icon;
            mVar.f23637i = 2;
            if (x7.a.b(context)) {
                mVar.f23630b.add(new h0.k(studio.scillarium.ottnavigator.R.drawable.common_full_open_on_phone, resources.getString(studio.scillarium.ottnavigator.R.string.common_open_on_phone), pendingIntent));
            } else {
                mVar.f23635g = pendingIntent;
            }
        } else {
            mVar.f23648v.icon = R.drawable.stat_sys_warning;
            mVar.f23648v.tickerText = h0.m.b(resources.getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_notification_ticker));
            mVar.f23648v.when = System.currentTimeMillis();
            mVar.f23635g = pendingIntent;
            mVar.f23634f = h0.m.b(strD);
        }
        if (x7.c.a()) {
            if (!x7.c.a()) {
                throw new IllegalStateException();
            }
            synchronized (f31438c) {
            }
            NotificationChannel notificationChannel = notificationManager.getNotificationChannel("com.google.android.gms.availability");
            String string = context.getResources().getString(studio.scillarium.ottnavigator.R.string.common_google_play_services_notification_channel_name);
            if (notificationChannel == null) {
                notificationManager.createNotificationChannel(new NotificationChannel("com.google.android.gms.availability", string, 4));
            } else if (!string.contentEquals(notificationChannel.getName())) {
                notificationChannel.setName(string);
                notificationManager.createNotificationChannel(notificationChannel);
            }
            mVar.f23646s = "com.google.android.gms.availability";
        }
        Notification notificationA = mVar.a();
        if (i10 == 1 || i10 == 2 || i10 == 3) {
            h.f31443a.set(false);
            i11 = 10436;
        } else {
            i11 = 39789;
        }
        notificationManager.notify(i11, notificationA);
    }

    public final void h(Activity activity, com.google.android.gms.common.api.internal.g gVar, int i10, DialogInterface.OnCancelListener onCancelListener) {
        AlertDialog alertDialogE = e(activity, i10, new t7.n(super.a(activity, i10, "d"), gVar), onCancelListener);
        if (alertDialogE == null) {
            return;
        }
        f(activity, alertDialogE, "GooglePlayServicesErrorDialog", onCancelListener);
    }
}
