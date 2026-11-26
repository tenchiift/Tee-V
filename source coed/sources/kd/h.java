package kd;

import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.net.URL;

/* JADX INFO: loaded from: classes3.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f26451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public InetAddress f26452b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f26453c;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final BufferedInputStream f26454a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final BufferedOutputStream f26455b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Socket f26456c;

        public a(Socket socket) {
            this.f26456c = socket;
            this.f26454a = new BufferedInputStream(socket.getInputStream());
            this.f26455b = new BufferedOutputStream(socket.getOutputStream());
        }
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.a<String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ l f26457a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ k f26458b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(l lVar, k kVar) {
            super(0);
            this.f26457a = lVar;
            this.f26458b = kVar;
        }

        @Override // pc.a
        public final Object invoke() {
            return "request:\n" + this.f26458b + "\nresponse:\n" + this.f26457a;
        }
    }

    public h(boolean z10) {
        this.f26453c = z10;
    }

    public final void a() {
        a aVar = this.f26451a;
        if (aVar != null) {
            try {
                aVar.f26456c.close();
            } catch (IOException unused) {
            }
        }
        this.f26451a = null;
    }

    public final l b(URL url) throws IOException {
        k.a aVar = new k.a(0);
        k kVar = new k(aVar, new nd.c(aVar, null));
        aVar.f26464a = "GET";
        kVar.c(url);
        kVar.setHeader("User-Agent", n.f26474a);
        kVar.setHeader("Connection", this.f26453c ? "keep-alive" : "close");
        l lVarD = d(kVar, 0);
        l.b bVar = lVarD.f26468a;
        nd.c cVar = lVarD.f26469b;
        if (bVar.f26470a == g.a.f26446d && cVar.c() != null) {
            return lVarD;
        }
        new b(lVarD, kVar);
        throw new IOException(cVar.f28987d.b());
    }

    public final a c(k kVar) throws IOException {
        Socket socket = new Socket();
        InetAddress inetAddress = kVar.f26460a;
        if (inetAddress == null) {
            throw new IllegalStateException("address must be set");
        }
        InetSocketAddress inetSocketAddress = new InetSocketAddress(inetAddress, kVar.f26461b);
        int i10 = n.f26475b;
        socket.connect(inetSocketAddress, i10);
        socket.setSoTimeout(i10);
        this.f26452b = socket.getLocalAddress();
        a aVar = new a(socket);
        this.f26451a = aVar;
        return aVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0021  */
    public final l d(k kVar, int i10) throws IOException {
        l lVarA;
        String strB;
        a aVar = this.f26451a;
        if (aVar != null) {
            Socket socket = aVar.f26456c;
            if (!socket.isConnected() || !kotlin.jvm.internal.l.a(socket.getInetAddress(), kVar.f26460a) || socket.getPort() != kVar.f26461b) {
                a();
            }
        } else {
            a();
        }
        try {
            a aVar2 = this.f26451a;
            if (aVar2 == null) {
                a aVarC = c(kVar);
                kVar.a(aVarC.f26455b);
                l.a aVar3 = l.f26467c;
                BufferedInputStream bufferedInputStream = aVarC.f26454a;
                aVar3.getClass();
                lVarA = l.a.a();
                lVarA.f26469b.f(bufferedInputStream);
            } else {
                try {
                    kVar.a(aVar2.f26455b);
                    l.a aVar4 = l.f26467c;
                    BufferedInputStream bufferedInputStream2 = aVar2.f26454a;
                    aVar4.getClass();
                    lVarA = l.a.a();
                    lVarA.f26469b.f(bufferedInputStream2);
                } catch (IOException e10) {
                    new i(e10);
                    this.f26453c = false;
                    a();
                    a aVarC2 = c(kVar);
                    kVar.a(aVarC2.f26455b);
                    l.a aVar5 = l.f26467c;
                    BufferedInputStream bufferedInputStream3 = aVarC2.f26454a;
                    aVar5.getClass();
                    lVarA = l.a.a();
                    lVarA.f26469b.f(bufferedInputStream3);
                }
            }
            if (!this.f26453c || !lVarA.f26469b.e()) {
                a();
            }
            int iOrdinal = lVarA.f26468a.f26470a.ordinal();
            if (iOrdinal != 16) {
                switch (iOrdinal) {
                    case 11:
                    case 12:
                    case 13:
                        break;
                    default:
                        return lVarA;
                }
            }
            if (i10 >= 2 || (strB = lVarA.b("LOCATION")) == null || strB.length() == 0) {
                return lVarA;
            }
            k.a aVar6 = kVar.f26462c;
            k.a aVar7 = new k.a(aVar6.f26464a, aVar6.f26465b, aVar6.f26466c);
            k kVar2 = new k(aVar7, new nd.c(aVar7, kVar.f26463d));
            kVar2.f26460a = kVar.f26460a;
            kVar2.f26461b = kVar.f26461b;
            kVar2.c(new URL(strB));
            kVar2.setHeader("Connection", "close");
            return new h(false).d(kVar2, i10 + 1);
        } catch (IOException e11) {
            a();
            throw e11;
        }
    }
}
