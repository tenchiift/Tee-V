package j2;

import android.net.Uri;
import android.webkit.WebView;
import java.lang.reflect.InvocationHandler;
import org.chromium.support_lib_boundary.JsReplyProxyBoundaryInterface;
import org.chromium.support_lib_boundary.WebMessageBoundaryInterface;
import org.chromium.support_lib_boundary.WebMessageListenerBoundaryInterface;
import org.chromium.support_lib_boundary.WebMessagePayloadBoundaryInterface;
import org.chromium.support_lib_boundary.WebMessagePortBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
public final class o implements WebMessageListenerBoundaryInterface {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public i2.g.b f25500a;

    @Override // org.chromium.support_lib_boundary.FeatureFlagHolderBoundaryInterface
    public final String[] getSupportedFeatures() {
        return new String[]{"WEB_MESSAGE_LISTENER"};
    }

    /* JADX WARN: Code duplicated, block: B:18:0x006a  */
    /* JADX WARN: Code duplicated, block: B:21:? A[RETURN, SYNTHETIC] */
    @Override // org.chromium.support_lib_boundary.WebMessageListenerBoundaryInterface
    public final void onPostMessage(WebView webView, InvocationHandler invocationHandler, Uri uri, boolean z10, InvocationHandler invocationHandler2) {
        i2.d dVar;
        i2.d dVar2;
        WebMessageBoundaryInterface webMessageBoundaryInterface = (WebMessageBoundaryInterface) xd.a.a(WebMessageBoundaryInterface.class, invocationHandler);
        InvocationHandler[] ports = webMessageBoundaryInterface.getPorts();
        i2.e[] eVarArr = new i2.e[ports.length];
        for (int i10 = 0; i10 < ports.length; i10++) {
            InvocationHandler invocationHandler3 = ports[i10];
            p pVar = new p();
            pVar.f25502b = (WebMessagePortBoundaryInterface) xd.a.a(WebMessagePortBoundaryInterface.class, invocationHandler3);
            eVarArr[i10] = pVar;
        }
        if (r.f25508d.c()) {
            WebMessagePayloadBoundaryInterface webMessagePayloadBoundaryInterface = (WebMessagePayloadBoundaryInterface) xd.a.a(WebMessagePayloadBoundaryInterface.class, webMessageBoundaryInterface.getMessagePayload());
            int type = webMessagePayloadBoundaryInterface.getType();
            if (type != 0) {
                if (type != 1) {
                    dVar2 = null;
                } else {
                    dVar = new i2.d(webMessagePayloadBoundaryInterface.getAsArrayBuffer(), eVarArr);
                }
                if (dVar2 != null) {
                    JsReplyProxyBoundaryInterface jsReplyProxyBoundaryInterface = (JsReplyProxyBoundaryInterface) xd.a.a(JsReplyProxyBoundaryInterface.class, invocationHandler2);
                    this.f25500a.onPostMessage(webView, dVar2, uri, z10, (l) jsReplyProxyBoundaryInterface.getOrCreatePeer(new k(jsReplyProxyBoundaryInterface)));
                }
            }
            dVar = new i2.d(webMessagePayloadBoundaryInterface.getAsString(), eVarArr);
        } else {
            dVar = new i2.d(webMessageBoundaryInterface.getData(), eVarArr);
        }
        dVar2 = dVar;
        if (dVar2 != null) {
            JsReplyProxyBoundaryInterface jsReplyProxyBoundaryInterface2 = (JsReplyProxyBoundaryInterface) xd.a.a(JsReplyProxyBoundaryInterface.class, invocationHandler2);
            this.f25500a.onPostMessage(webView, dVar2, uri, z10, (l) jsReplyProxyBoundaryInterface2.getOrCreatePeer(new k(jsReplyProxyBoundaryInterface2)));
        }
    }
}
