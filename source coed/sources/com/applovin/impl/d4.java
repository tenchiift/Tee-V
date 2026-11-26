package com.applovin.impl;

import android.os.Process;
import android.os.SystemClock;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.URL;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.BlockingQueue;
import java.util.concurrent.Executor;
import java.util.concurrent.PriorityBlockingQueue;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class d4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final PriorityBlockingQueue f6423a = new PriorityBlockingQueue();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6424b;

    public static class b extends Thread {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final BlockingQueue f6425a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final com.applovin.impl.sdk.l f6426b;

        private b(BlockingQueue blockingQueue, int i10, com.applovin.impl.sdk.l lVar) {
            super("AppLovinSdk:network");
            if (blockingQueue == null) {
                throw new IllegalArgumentException("No request queue specified");
            }
            if (lVar == null) {
                throw new IllegalArgumentException("No sdk specified");
            }
            this.f6425a = blockingQueue;
            this.f6426b = lVar;
            setPriority(((Integer) lVar.a(z4.S)).intValue());
        }

        private HttpURLConnection a(c cVar) throws ProtocolException {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(cVar.f6428a).openConnection();
            httpURLConnection.setRequestMethod(cVar.f6429b);
            httpURLConnection.setConnectTimeout(cVar.f6432e);
            httpURLConnection.setReadTimeout(cVar.f6432e);
            httpURLConnection.setDefaultUseCaches(false);
            httpURLConnection.setAllowUserInteraction(false);
            httpURLConnection.setUseCaches(false);
            httpURLConnection.setInstanceFollowRedirects(true);
            httpURLConnection.setDoInput(true);
            if (!cVar.f6430c.isEmpty()) {
                for (Map.Entry entry : cVar.f6430c.entrySet()) {
                    httpURLConnection.setRequestProperty((String) entry.getKey(), (String) entry.getValue());
                }
            }
            return httpURLConnection;
        }

        private void a() {
            b((c) this.f6425a.take());
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static /* synthetic */ void a(c cVar, d dVar) {
            cVar.f6433f.accept(dVar);
        }

        /* JADX WARN: Code duplicated, block: B:113:0x0116 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:117:0x010a A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:62:0x00f9 A[Catch: all -> 0x0105, TRY_LEAVE, TryCatch #1 {all -> 0x0105, blocks: (B:60:0x00e1, B:62:0x00f9, B:87:0x0140), top: B:96:0x00e1 }] */
        /* JADX WARN: Code duplicated, block: B:89:0x0173  */
        private void b(c cVar) {
            int i10;
            HttpURLConnection httpURLConnectionA;
            byte[] bArrA;
            Throwable th2;
            long jElapsedRealtime;
            byte[] bArr;
            Throwable th3;
            byte[] bArr2;
            int responseCode;
            long jElapsedRealtime2;
            byte[] bArr3;
            long jElapsedRealtime3;
            InputStream errorStream;
            long jElapsedRealtime4 = SystemClock.elapsedRealtime();
            try {
                httpURLConnectionA = a(cVar);
                try {
                    if (cVar.f6431d != null && cVar.f6431d.length > 0) {
                        httpURLConnectionA.setDoOutput(true);
                        httpURLConnectionA.setFixedLengthStreamingMode(cVar.f6431d.length);
                        try {
                            OutputStream outputStream = httpURLConnectionA.getOutputStream();
                            try {
                                outputStream.write(cVar.f6431d);
                                outputStream.close();
                            } catch (Throwable th4) {
                                if (outputStream == null) {
                                    throw th4;
                                }
                                try {
                                    outputStream.close();
                                    throw th4;
                                } catch (Throwable th5) {
                                    th4.addSuppressed(th5);
                                    throw th4;
                                }
                            }
                        } catch (Throwable th6) {
                            HashMap map = new HashMap();
                            CollectionUtils.putStringIfValid("details", "outputStream", map);
                            CollectionUtils.putStringIfValid("url", cVar.f6428a, map);
                            CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(0), map);
                            this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th6, map);
                            throw th6;
                        }
                    }
                    jElapsedRealtime3 = SystemClock.elapsedRealtime();
                    responseCode = httpURLConnectionA.getResponseCode();
                    try {
                        jElapsedRealtime2 = SystemClock.elapsedRealtime();
                        if (responseCode > 0) {
                            try {
                                InputStream inputStream = httpURLConnectionA.getInputStream();
                                try {
                                    bArrA = s0.a(inputStream, this.f6426b);
                                    if (inputStream != null) {
                                        try {
                                            inputStream.close();
                                        } catch (Throwable th7) {
                                            th = th7;
                                            try {
                                                HashMap map2 = new HashMap();
                                                CollectionUtils.putStringIfValid("details", "responseDataInputStream", map2);
                                                CollectionUtils.putStringIfValid("url", cVar.f6428a, map2);
                                                CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(responseCode), map2);
                                                this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th, map2);
                                                throw th;
                                            } catch (Throwable th8) {
                                                th = th8;
                                                i10 = responseCode;
                                                jElapsedRealtime4 = jElapsedRealtime3;
                                                th2 = th;
                                                try {
                                                    jElapsedRealtime = SystemClock.elapsedRealtime();
                                                    this.f6426b.Q().a("NetworkCommunicationThread", th2);
                                                    this.f6426b.Q();
                                                    if (com.applovin.impl.sdk.p.a()) {
                                                        this.f6426b.Q().d("NetworkCommunicationThread", "Failed to make HTTP request", th2);
                                                    }
                                                    if (httpURLConnectionA != null) {
                                                        try {
                                                            errorStream = httpURLConnectionA.getErrorStream();
                                                            try {
                                                                byte[] bArrA2 = s0.a(errorStream, this.f6426b);
                                                                if (errorStream != null) {
                                                                    try {
                                                                        errorStream.close();
                                                                    } catch (Throwable th9) {
                                                                        th = th9;
                                                                        jElapsedRealtime4 = jElapsedRealtime4;
                                                                        bArr = bArrA2;
                                                                        this.f6426b.Q().a("NetworkCommunicationThread", th2);
                                                                        HashMap map3 = new HashMap();
                                                                        CollectionUtils.putStringIfValid("details", "responseErrorDataInputStream", map3);
                                                                        CollectionUtils.putStringIfValid("url", cVar.f6428a, map3);
                                                                        CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(i10), map3);
                                                                        this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th, map3);
                                                                        th3 = th2;
                                                                        bArr2 = bArr;
                                                                        responseCode = i10;
                                                                        httpURLConnectionA = httpURLConnectionA;
                                                                        jElapsedRealtime2 = jElapsedRealtime;
                                                                        bArr3 = bArrA;
                                                                        jElapsedRealtime3 = jElapsedRealtime4;
                                                                    }
                                                                }
                                                                th3 = th2;
                                                                jElapsedRealtime3 = jElapsedRealtime4;
                                                                responseCode = i10;
                                                                httpURLConnectionA = httpURLConnectionA;
                                                                jElapsedRealtime2 = jElapsedRealtime;
                                                                bArr3 = bArrA;
                                                                bArr2 = bArrA2;
                                                            } catch (Throwable th10) {
                                                                if (errorStream == null) {
                                                                    throw th10;
                                                                }
                                                                try {
                                                                    try {
                                                                        errorStream.close();
                                                                        throw th10;
                                                                    } catch (Throwable th11) {
                                                                        th10.addSuppressed(th11);
                                                                        throw th10;
                                                                    }
                                                                } catch (Throwable th12) {
                                                                    th = th12;
                                                                    bArr = null;
                                                                    this.f6426b.Q().a("NetworkCommunicationThread", th2);
                                                                    HashMap map4 = new HashMap();
                                                                    CollectionUtils.putStringIfValid("details", "responseErrorDataInputStream", map4);
                                                                    CollectionUtils.putStringIfValid("url", cVar.f6428a, map4);
                                                                    CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(i10), map4);
                                                                    this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th, map4);
                                                                    th3 = th2;
                                                                    bArr2 = bArr;
                                                                    responseCode = i10;
                                                                    httpURLConnectionA = httpURLConnectionA;
                                                                    jElapsedRealtime2 = jElapsedRealtime;
                                                                    bArr3 = bArrA;
                                                                    jElapsedRealtime3 = jElapsedRealtime4;
                                                                    q7.a(httpURLConnectionA, this.f6426b);
                                                                    cVar.f6434g.execute(new z8(0, cVar, d.a().a(responseCode).a(bArr3).b(bArr2).a(jElapsedRealtime2 - jElapsedRealtime3).a(th3).a()));
                                                                }
                                                                th = th12;
                                                                bArr = null;
                                                                this.f6426b.Q().a("NetworkCommunicationThread", th2);
                                                                HashMap map5 = new HashMap();
                                                                CollectionUtils.putStringIfValid("details", "responseErrorDataInputStream", map5);
                                                                CollectionUtils.putStringIfValid("url", cVar.f6428a, map5);
                                                                CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(i10), map5);
                                                                this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th, map5);
                                                                th3 = th2;
                                                                bArr2 = bArr;
                                                                responseCode = i10;
                                                                httpURLConnectionA = httpURLConnectionA;
                                                                jElapsedRealtime2 = jElapsedRealtime;
                                                                bArr3 = bArrA;
                                                                jElapsedRealtime3 = jElapsedRealtime4;
                                                                q7.a(httpURLConnectionA, this.f6426b);
                                                                cVar.f6434g.execute(new z8(0, cVar, d.a().a(responseCode).a(bArr3).b(bArr2).a(jElapsedRealtime2 - jElapsedRealtime3).a(th3).a()));
                                                            }
                                                        } catch (Throwable th13) {
                                                            th = th13;
                                                        }
                                                    } else {
                                                        th3 = th2;
                                                        responseCode = i10;
                                                        httpURLConnectionA = httpURLConnectionA;
                                                        jElapsedRealtime2 = jElapsedRealtime;
                                                        bArr3 = bArrA;
                                                        jElapsedRealtime3 = jElapsedRealtime4;
                                                        bArr2 = null;
                                                    }
                                                    q7.a(httpURLConnectionA, this.f6426b);
                                                    cVar.f6434g.execute(new z8(0, cVar, d.a().a(responseCode).a(bArr3).b(bArr2).a(jElapsedRealtime2 - jElapsedRealtime3).a(th3).a()));
                                                } catch (Throwable th14) {
                                                    q7.a(httpURLConnectionA, this.f6426b);
                                                    throw th14;
                                                }
                                            }
                                        }
                                    }
                                    bArr3 = bArrA;
                                    bArr2 = null;
                                    th3 = null;
                                } catch (Throwable th15) {
                                    if (inputStream == null) {
                                        throw th15;
                                    }
                                    try {
                                        inputStream.close();
                                        throw th15;
                                    } catch (Throwable th16) {
                                        th15.addSuppressed(th16);
                                        throw th15;
                                    }
                                }
                            } catch (Throwable th17) {
                                th = th17;
                                bArrA = null;
                                HashMap map6 = new HashMap();
                                CollectionUtils.putStringIfValid("details", "responseDataInputStream", map6);
                                CollectionUtils.putStringIfValid("url", cVar.f6428a, map6);
                                CollectionUtils.putStringIfValid(Constant.CALLBACK_KEY_CODE, Integer.toString(responseCode), map6);
                                this.f6426b.E().a("NetworkCommunicationThread", "processRequest", th, map6);
                                throw th;
                            }
                        } else {
                            bArr2 = null;
                            th3 = null;
                            bArr3 = null;
                        }
                    } catch (Throwable th18) {
                        th = th18;
                        bArrA = null;
                    }
                } catch (Throwable th19) {
                    th = th19;
                    httpURLConnectionA = httpURLConnectionA;
                    i10 = 0;
                    bArrA = null;
                    th2 = th;
                    jElapsedRealtime = SystemClock.elapsedRealtime();
                    this.f6426b.Q().a("NetworkCommunicationThread", th2);
                    this.f6426b.Q();
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f6426b.Q().d("NetworkCommunicationThread", "Failed to make HTTP request", th2);
                    }
                    if (httpURLConnectionA != null) {
                        errorStream = httpURLConnectionA.getErrorStream();
                        byte[] bArrA3 = s0.a(errorStream, this.f6426b);
                        if (errorStream != null) {
                            errorStream.close();
                        }
                        th3 = th2;
                        jElapsedRealtime3 = jElapsedRealtime4;
                        responseCode = i10;
                        httpURLConnectionA = httpURLConnectionA;
                        jElapsedRealtime2 = jElapsedRealtime;
                        bArr3 = bArrA;
                        bArr2 = bArrA3;
                    } else {
                        th3 = th2;
                        responseCode = i10;
                        httpURLConnectionA = httpURLConnectionA;
                        jElapsedRealtime2 = jElapsedRealtime;
                        bArr3 = bArrA;
                        jElapsedRealtime3 = jElapsedRealtime4;
                        bArr2 = null;
                    }
                    q7.a(httpURLConnectionA, this.f6426b);
                    cVar.f6434g.execute(new z8(0, cVar, d.a().a(responseCode).a(bArr3).b(bArr2).a(jElapsedRealtime2 - jElapsedRealtime3).a(th3).a()));
                }
            } catch (Throwable th20) {
                th = th20;
                i10 = 0;
                httpURLConnectionA = null;
            }
            q7.a(httpURLConnectionA, this.f6426b);
            cVar.f6434g.execute(new z8(0, cVar, d.a().a(responseCode).a(bArr3).b(bArr2).a(jElapsedRealtime2 - jElapsedRealtime3).a(th3).a()));
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            Process.setThreadPriority(10);
            while (true) {
                try {
                    a();
                } catch (InterruptedException unused) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    public static class c implements Comparable {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private static final AtomicInteger f6427i = new AtomicInteger();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f6428a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f6429b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Map f6430c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final byte[] f6431d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int f6432e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final s0.b f6433f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final Executor f6434g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final int f6435h;

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private String f6436a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private String f6437b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private Map f6438c = new HashMap();

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            private byte[] f6439d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            private int f6440e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            private s0.b f6441f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            private Executor f6442g;

            public a a(int i10) {
                this.f6440e = i10;
                return this;
            }

            public a a(String str) {
                this.f6436a = str;
                return this;
            }

            public a a(String str, String str2) {
                this.f6438c.put(str, str2);
                return this;
            }

            public a a(Map map) {
                if (map == null) {
                    map = new HashMap();
                }
                this.f6438c = map;
                return this;
            }

            public a a(Executor executor) {
                this.f6442g = executor;
                return this;
            }

            public a a(s0.b bVar) {
                this.f6441f = bVar;
                return this;
            }

            public a a(byte[] bArr) {
                this.f6439d = bArr;
                return this;
            }

            public c a() {
                return new c(this);
            }

            public a b(String str) {
                this.f6437b = str;
                return this;
            }
        }

        private c(a aVar) {
            this.f6428a = aVar.f6436a;
            this.f6429b = aVar.f6437b;
            this.f6430c = aVar.f6438c != null ? aVar.f6438c : Collections.EMPTY_MAP;
            this.f6431d = aVar.f6439d;
            this.f6432e = aVar.f6440e;
            this.f6433f = aVar.f6441f;
            this.f6434g = aVar.f6442g;
            this.f6435h = f6427i.incrementAndGet();
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
        public int compareTo(c cVar) {
            return this.f6435h - cVar.f6435h;
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f6443a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final byte[] f6444b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final byte[] f6445c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final long f6446d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Throwable f6447e;

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            private int f6448a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private byte[] f6449b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            private byte[] f6450c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            private long f6451d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            private Throwable f6452e;

            public a a(int i10) {
                this.f6448a = i10;
                return this;
            }

            public a a(long j) {
                this.f6451d = j;
                return this;
            }

            public a a(Throwable th2) {
                this.f6452e = th2;
                return this;
            }

            public a a(byte[] bArr) {
                this.f6449b = bArr;
                return this;
            }

            public d a() {
                return new d(this);
            }

            public a b(byte[] bArr) {
                this.f6450c = bArr;
                return this;
            }
        }

        private d(a aVar) {
            this.f6443a = aVar.f6448a;
            this.f6444b = aVar.f6449b;
            this.f6445c = aVar.f6450c;
            this.f6446d = aVar.f6451d;
            this.f6447e = aVar.f6452e;
        }

        public static a a() {
            return new a();
        }

        public int b() {
            return this.f6443a;
        }

        public int c() throws Throwable {
            Throwable th2 = this.f6447e;
            if (th2 == null) {
                return this.f6443a;
            }
            throw th2;
        }

        public byte[] d() throws Throwable {
            Throwable th2 = this.f6447e;
            if (th2 == null) {
                return this.f6444b;
            }
            throw th2;
        }

        public long e() {
            return this.f6446d;
        }

        public byte[] f() {
            return this.f6445c;
        }
    }

    public d4(com.applovin.impl.sdk.l lVar) {
        this.f6424b = lVar;
    }

    public void a() {
        for (int i10 = 0; i10 < ((Integer) this.f6424b.a(z4.R)).intValue(); i10++) {
            new b(this.f6423a, i10, this.f6424b).start();
        }
    }

    public void a(c cVar) {
        if (cVar == null) {
            throw new IllegalArgumentException("No request specified");
        }
        this.f6423a.add(cVar);
    }
}
