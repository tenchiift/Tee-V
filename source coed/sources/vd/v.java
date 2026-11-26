package vd;

import java.io.IOException;
import java.io.InputStream;
import java.net.Socket;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes3.dex */
public final class v {
    public static final g0 a(Socket socket) throws IOException {
        Logger logger = w.f35454a;
        h0 h0Var = new h0(socket);
        return h0Var.sink(new y(socket.getOutputStream(), h0Var));
    }

    public static final r b(InputStream inputStream) {
        Logger logger = w.f35454a;
        return new r(inputStream, new j0());
    }

    public static final i0 c(Socket socket) throws IOException {
        Logger logger = w.f35454a;
        h0 h0Var = new h0(socket);
        return h0Var.source(new r(socket.getInputStream(), h0Var));
    }
}
