package w9;

import android.content.Context;
import android.database.ContentObserver;
import android.net.Uri;
import android.provider.Settings;
import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class b extends ContentObserver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f36182a;

    public b(Context context) {
        super(null);
        this.f36182a = context;
    }

    @Override // android.database.ContentObserver
    public final void onChange(boolean z10, Uri uri) {
        String string;
        Context context = this.f36182a;
        super.onChange(z10, uri);
        if (uri.equals(Settings.Secure.getUriFor("appgallery_service_homecountry"))) {
            try {
                string = Settings.Secure.getString(context.getContentResolver(), "appgallery_service_homecountry");
            } catch (Exception unused) {
                Log.e("HomeCountryImpl", "getHomeCountryBySettings exception");
                string = null;
            }
            z9.a.a(context).d(string);
        }
    }
}
