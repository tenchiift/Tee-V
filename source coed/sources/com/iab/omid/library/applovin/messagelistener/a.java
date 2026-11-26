package com.iab.omid.library.applovin.messagelistener;

import ag.w;
import android.net.Uri;
import android.webkit.WebView;
import com.iab.omid.library.applovin.utils.i;
import i2.d;
import i2.g;
import java.util.Arrays;
import java.util.HashSet;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final i f21001c = new i();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final WebView f21002a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final b f21003b;

    /* JADX INFO: renamed from: com.iab.omid.library.applovin.messagelistener.a$a, reason: collision with other inner class name */
    public class C0188a implements g.b {
        public C0188a() {
        }

        @Override // i2.g.b
        public void onPostMessage(WebView webView, d dVar, Uri uri, boolean z10, i2.a aVar) {
            a.this.a(dVar.f24185b);
        }
    }

    public a(WebView webView, b bVar) {
        com.iab.omid.library.applovin.utils.g.a(webView, "WebView is null");
        this.f21002a = webView;
        this.f21003b = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        try {
            JSONObject jSONObject = new JSONObject(str);
            this.f21003b.onMessageReceived(jSONObject.getString("method"), jSONObject.getJSONObject("data"));
        } catch (JSONException e10) {
            com.iab.omid.library.applovin.utils.d.a("Error parsing JS message", e10);
        }
    }

    public void a() {
        try {
            if (!w.h("WEB_MESSAGE_LISTENER")) {
                this.f21003b.onWebMessageListenerUnsupported();
                return;
            }
            try {
                b();
                f21001c.a(this.f21002a, this.f21003b.getListenerName(), new HashSet(Arrays.asList("*")), new C0188a());
                return;
            } catch (Exception e10) {
                com.iab.omid.library.applovin.utils.d.a("Error adding WebView listener", e10);
            }
        } catch (NoClassDefFoundError unused) {
        }
        this.f21003b.onWebMessageListenerUnsupported();
    }

    public void b() {
        f21001c.a(this.f21002a, this.f21003b.getListenerName());
    }
}
