package com.iab.omid.library.applovin;

import android.content.Context;
import android.webkit.WebSettings;
import com.iab.omid.library.applovin.internal.i;
import com.iab.omid.library.applovin.internal.k;
import com.iab.omid.library.applovin.utils.d;
import com.iab.omid.library.applovin.utils.e;
import com.iab.omid.library.applovin.utils.g;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f20945a;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Context f20946a;

        public a(b bVar, Context context) {
            this.f20946a = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                WebSettings.getDefaultUserAgent(this.f20946a);
            } catch (Throwable unused) {
                d.a("Ignoring failure while retrieving default WebView user agent");
            }
        }
    }

    private void b(Context context) {
        g.a(context, "Application Context cannot be null");
    }

    private void c(Context context) {
        Executors.newSingleThreadExecutor().execute(new a(this, context));
    }

    public String a() {
        return "1.6.2-Applovin";
    }

    public void a(Context context) {
        b(context);
        if (b()) {
            return;
        }
        a(true);
        i.c().a(context);
        com.iab.omid.library.applovin.internal.b.g().a(context);
        com.iab.omid.library.applovin.utils.a.a(context);
        com.iab.omid.library.applovin.utils.c.a(context);
        e.a(context);
        com.iab.omid.library.applovin.internal.g.b().a(context);
        com.iab.omid.library.applovin.internal.a.a().a(context);
        k.b().a(context);
        c(context);
    }

    public void a(boolean z10) {
        this.f20945a = z10;
    }

    public boolean b() {
        return this.f20945a;
    }

    public void c() {
        g.a();
        com.iab.omid.library.applovin.internal.a.a().d();
    }
}
