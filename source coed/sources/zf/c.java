package zf;

import ag.g0;
import java.io.IOException;
import java.net.ConnectException;
import java.net.NoRouteToHostException;
import java.net.ProtocolException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import javax.net.ssl.SSLException;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ p f37642a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ IOException f37643b;

    public c(p pVar, e eVar, IOException iOException) {
        this.f37642a = pVar;
        this.f37643b = iOException;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i10;
        IOException iOException = this.f37643b;
        try {
            p pVar = this.f37642a;
            if (iOException instanceof SocketTimeoutException) {
                i10 = 504;
            } else if (iOException instanceof UnknownHostException) {
                i10 = 502;
            } else if (iOException instanceof ConnectException) {
                i10 = 503;
            } else if (iOException instanceof SSLException) {
                i10 = 495;
            } else if (iOException instanceof NoRouteToHostException) {
                i10 = 502;
            } else {
                i10 = iOException instanceof ProtocolException ? 400 : -1;
            }
            Integer numValueOf = Integer.valueOf(i10);
            String message = iOException.getMessage();
            if (message == null) {
                message = "";
            }
            pVar.invoke(numValueOf, message);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
