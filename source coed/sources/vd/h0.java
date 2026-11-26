package vd;

import java.io.IOException;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes3.dex */
public final class h0 extends c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Socket f35418a;

    public h0(Socket socket) {
        this.f35418a = socket;
    }

    @Override // vd.c
    public final IOException newTimeoutException(IOException iOException) {
        SocketTimeoutException socketTimeoutException = new SocketTimeoutException("timeout");
        if (iOException != null) {
            socketTimeoutException.initCause(iOException);
        }
        return socketTimeoutException;
    }

    @Override // vd.c
    public final void timedOut() {
        Socket socket = this.f35418a;
        try {
            socket.close();
        } catch (AssertionError e10) {
            Logger logger = w.f35454a;
            boolean z10 = false;
            if (e10.getCause() != null) {
                String message = e10.getMessage();
                if (message != null ? xc.n.y(message, "getsockname failed", false) : false) {
                    z10 = true;
                }
            }
            if (!z10) {
                throw e10;
            }
            w.f35454a.log(Level.WARNING, "Failed to close timed out socket " + socket, (Throwable) e10);
        } catch (Exception e11) {
            w.f35454a.log(Level.WARNING, "Failed to close timed out socket " + socket, (Throwable) e11);
        }
    }
}
