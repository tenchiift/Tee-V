package j2;

import android.webkit.SafeBrowsingResponse;
import android.webkit.WebMessagePort;
import android.webkit.WebResourceError;
import java.lang.reflect.InvocationHandler;
import org.chromium.support_lib_boundary.WebkitToCompatConverterBoundaryInterface;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WebkitToCompatConverterBoundaryInterface f25513a;

    public u(WebkitToCompatConverterBoundaryInterface webkitToCompatConverterBoundaryInterface) {
        this.f25513a = webkitToCompatConverterBoundaryInterface;
    }

    public final SafeBrowsingResponse a(InvocationHandler invocationHandler) {
        return (SafeBrowsingResponse) this.f25513a.convertSafeBrowsingResponse(invocationHandler);
    }

    public final WebMessagePort b(InvocationHandler invocationHandler) {
        return (WebMessagePort) this.f25513a.convertWebMessagePort(invocationHandler);
    }

    public final WebResourceError c(InvocationHandler invocationHandler) {
        return (WebResourceError) this.f25513a.convertWebResourceError(invocationHandler);
    }
}
