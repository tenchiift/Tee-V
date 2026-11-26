package j2;

import android.content.pm.PackageInfo;
import android.os.Build;
import java.lang.reflect.InvocationTargetException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j2.a.b f25505a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final j2.a.b f25506b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final j2.a.f f25507c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j2.a.d f25508d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final j2.a.d f25509e;

    public class a extends j2.a.i {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Pattern f25510d;

        public a() {
            super("ALGORITHMIC_DARKENING", "ALGORITHMIC_DARKENING");
            this.f25510d = Pattern.compile("\\A\\d+");
        }

        @Override // j2.a
        public final boolean c() {
            int i10;
            PackageInfo packageInfoB;
            boolean zC = super.c();
            if (!zC || (i10 = Build.VERSION.SDK_INT) >= 29) {
                return zC;
            }
            int i11 = i2.g.f24186a;
            if (i10 >= 26) {
                packageInfoB = f.a();
            } else {
                try {
                    packageInfoB = i2.g.b();
                } catch (ClassNotFoundException | IllegalAccessException | NoSuchMethodException | InvocationTargetException unused) {
                    packageInfoB = null;
                }
            }
            if (packageInfoB == null) {
                return false;
            }
            Matcher matcher = this.f25510d.matcher(packageInfoB.versionName);
            return matcher.find() && Integer.parseInt(packageInfoB.versionName.substring(matcher.start(), matcher.end())) >= 105;
        }
    }

    static {
        new j2.a.b("VISUAL_STATE_CALLBACK", "VISUAL_STATE_CALLBACK");
        new j2.a.b("OFF_SCREEN_PRERASTER", "OFF_SCREEN_PRERASTER");
        new j2.a.e("SAFE_BROWSING_ENABLE", "SAFE_BROWSING_ENABLE");
        new j2.a.c("DISABLED_ACTION_MODE_MENU_ITEMS", "DISABLED_ACTION_MODE_MENU_ITEMS");
        new j2.a.f("START_SAFE_BROWSING", "START_SAFE_BROWSING");
        new j2.a.f("SAFE_BROWSING_WHITELIST", "SAFE_BROWSING_WHITELIST");
        new j2.a.f("SAFE_BROWSING_WHITELIST", "SAFE_BROWSING_ALLOWLIST");
        new j2.a.f("SAFE_BROWSING_ALLOWLIST", "SAFE_BROWSING_WHITELIST");
        new j2.a.f("SAFE_BROWSING_ALLOWLIST", "SAFE_BROWSING_ALLOWLIST");
        new j2.a.f("SAFE_BROWSING_PRIVACY_POLICY_URL", "SAFE_BROWSING_PRIVACY_POLICY_URL");
        new j2.a.c("SERVICE_WORKER_BASIC_USAGE", "SERVICE_WORKER_BASIC_USAGE");
        new j2.a.c("SERVICE_WORKER_CACHE_MODE", "SERVICE_WORKER_CACHE_MODE");
        new j2.a.c("SERVICE_WORKER_CONTENT_ACCESS", "SERVICE_WORKER_CONTENT_ACCESS");
        new j2.a.c("SERVICE_WORKER_FILE_ACCESS", "SERVICE_WORKER_FILE_ACCESS");
        new j2.a.c("SERVICE_WORKER_BLOCK_NETWORK_LOADS", "SERVICE_WORKER_BLOCK_NETWORK_LOADS");
        new j2.a.c("SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST", "SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST");
        new j2.a.b("RECEIVE_WEB_RESOURCE_ERROR", "RECEIVE_WEB_RESOURCE_ERROR");
        new j2.a.b("RECEIVE_HTTP_ERROR", "RECEIVE_HTTP_ERROR");
        new j2.a.c("SHOULD_OVERRIDE_WITH_REDIRECTS", "SHOULD_OVERRIDE_WITH_REDIRECTS");
        new j2.a.f("SAFE_BROWSING_HIT", "SAFE_BROWSING_HIT");
        new j2.a.c("WEB_RESOURCE_REQUEST_IS_REDIRECT", "WEB_RESOURCE_REQUEST_IS_REDIRECT");
        f25505a = new j2.a.b("WEB_RESOURCE_ERROR_GET_DESCRIPTION", "WEB_RESOURCE_ERROR_GET_DESCRIPTION");
        f25506b = new j2.a.b("WEB_RESOURCE_ERROR_GET_CODE", "WEB_RESOURCE_ERROR_GET_CODE");
        new j2.a.f("SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY", "SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY");
        new j2.a.f("SAFE_BROWSING_RESPONSE_PROCEED", "SAFE_BROWSING_RESPONSE_PROCEED");
        f25507c = new j2.a.f("SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL", "SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL");
        new j2.a.b("WEB_MESSAGE_PORT_POST_MESSAGE", "WEB_MESSAGE_PORT_POST_MESSAGE");
        new j2.a.b("WEB_MESSAGE_PORT_CLOSE", "WEB_MESSAGE_PORT_CLOSE");
        f25508d = new j2.a.d("WEB_MESSAGE_GET_MESSAGE_PAYLOAD", "WEB_MESSAGE_GET_MESSAGE_PAYLOAD");
        new j2.a.b("WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK", "WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK");
        new j2.a.b("CREATE_WEB_MESSAGE_CHANNEL", "CREATE_WEB_MESSAGE_CHANNEL");
        new j2.a.b("POST_WEB_MESSAGE", "POST_WEB_MESSAGE");
        new j2.a.b("WEB_MESSAGE_CALLBACK_ON_MESSAGE", "WEB_MESSAGE_CALLBACK_ON_MESSAGE");
        new j2.a.e("GET_WEB_VIEW_CLIENT", "GET_WEB_VIEW_CLIENT");
        new j2.a.e("GET_WEB_CHROME_CLIENT", "GET_WEB_CHROME_CLIENT");
        new j2.a.h("GET_WEB_VIEW_RENDERER", "GET_WEB_VIEW_RENDERER");
        new j2.a.h("WEB_VIEW_RENDERER_TERMINATE", "WEB_VIEW_RENDERER_TERMINATE");
        new j2.a.g("TRACING_CONTROLLER_BASIC_USAGE", "TRACING_CONTROLLER_BASIC_USAGE");
        n.f25499a.add(new n.a());
        new j2.a.h("WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE", "WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE");
        new a();
        new j2.a.d("PROXY_OVERRIDE", "PROXY_OVERRIDE:3");
        new j2.a.d("SUPPRESS_ERROR_PAGE", "SUPPRESS_ERROR_PAGE");
        new j2.a.d("MULTI_PROCESS", "MULTI_PROCESS_QUERY");
        new j2.a.h("FORCE_DARK", "FORCE_DARK");
        new j2.a.d("FORCE_DARK_STRATEGY", "FORCE_DARK_BEHAVIOR");
        f25509e = new j2.a.d("WEB_MESSAGE_LISTENER", "WEB_MESSAGE_LISTENER");
        new j2.a.d("DOCUMENT_START_SCRIPT", "DOCUMENT_START_SCRIPT:1");
        new j2.a.d("PROXY_OVERRIDE_REVERSE_BYPASS", "PROXY_OVERRIDE_REVERSE_BYPASS");
        new j2.a.d("GET_VARIATIONS_HEADER", "GET_VARIATIONS_HEADER");
        new j2.a.d("ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY", "ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY");
        new j2.a.d("GET_COOKIE_INFO", "GET_COOKIE_INFO");
        new j2.a.d("REQUESTED_WITH_HEADER_ALLOW_LIST", "REQUESTED_WITH_HEADER_ALLOW_LIST");
    }

    public static UnsupportedOperationException a() {
        return new UnsupportedOperationException("This method is not supported by the current version of the framework and the current WebView APK");
    }
}
