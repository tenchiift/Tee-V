package h0;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.PorterDuff;
import android.os.Build;
import android.os.Bundle;
import androidx.core.graphics.drawable.IconCompat;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23629a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CharSequence f23633e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public CharSequence f23634f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public PendingIntent f23635g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public IconCompat f23636h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23637i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f23638k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public o f23639l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f23640m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f23642o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f23643p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Bundle f23644q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public String f23646s;
    public final boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Notification f23648v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    @Deprecated
    public final ArrayList<String> f23649w;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<k> f23630b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<t> f23631c = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList<k> f23632d = new ArrayList<>();
    public boolean j = true;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f23641n = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f23645r = 0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f23647t = 0;

    public m(Context context, String str) {
        Notification notification = new Notification();
        this.f23648v = notification;
        this.f23629a = context;
        this.f23646s = str;
        notification.when = System.currentTimeMillis();
        notification.audioStreamType = -1;
        this.f23637i = 0;
        this.f23649w = new ArrayList<>();
        this.u = true;
    }

    public static CharSequence b(CharSequence charSequence) {
        return (charSequence != null && charSequence.length() > 5120) ? charSequence.subSequence(0, 5120) : charSequence;
    }

    public final Notification a() {
        Notification notificationBuild;
        Bundle bundle;
        String strB;
        p pVar = new p(this);
        m mVar = pVar.f23652b;
        o oVar = mVar.f23639l;
        if (oVar != null) {
            oVar.a(pVar);
        }
        int i10 = Build.VERSION.SDK_INT;
        Notification.Builder builder = pVar.f23651a;
        if (i10 < 26 && i10 < 24) {
            builder.setExtras(pVar.f23653c);
            notificationBuild = builder.build();
        } else {
            notificationBuild = builder.build();
        }
        if (oVar != null) {
            mVar.f23639l.getClass();
        }
        if (oVar != null && (bundle = notificationBuild.extras) != null && (strB = oVar.b()) != null) {
            bundle.putString("androidx.core.app.extra.COMPAT_TEMPLATE", strB);
        }
        return notificationBuild;
    }

    public final void c(int i10, boolean z10) {
        Notification notification = this.f23648v;
        if (z10) {
            notification.flags = i10 | notification.flags;
        } else {
            notification.flags = (~i10) & notification.flags;
        }
    }

    public final void d(Bitmap bitmap) {
        IconCompat iconCompat;
        if (bitmap == null) {
            iconCompat = null;
        } else {
            if (Build.VERSION.SDK_INT < 27) {
                Resources resources = this.f23629a.getResources();
                int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.compat_notification_large_icon_max_width);
                int dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.compat_notification_large_icon_max_height);
                if (bitmap.getWidth() > dimensionPixelSize || bitmap.getHeight() > dimensionPixelSize2) {
                    double dMin = Math.min(((double) dimensionPixelSize) / ((double) Math.max(1, bitmap.getWidth())), ((double) dimensionPixelSize2) / ((double) Math.max(1, bitmap.getHeight())));
                    bitmap = Bitmap.createScaledBitmap(bitmap, (int) Math.ceil(((double) bitmap.getWidth()) * dMin), (int) Math.ceil(((double) bitmap.getHeight()) * dMin), true);
                }
            }
            PorterDuff.Mode mode = IconCompat.f2572k;
            bitmap.getClass();
            IconCompat iconCompat2 = new IconCompat(1);
            iconCompat2.f2574b = bitmap;
            iconCompat = iconCompat2;
        }
        this.f23636h = iconCompat;
    }

    public final void e(o oVar) {
        if (this.f23639l != oVar) {
            this.f23639l = oVar;
            if (oVar == null || oVar.f23650a == this) {
                return;
            }
            oVar.f23650a = this;
            e(oVar);
        }
    }
}
