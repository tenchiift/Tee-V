package de;

import a0.g;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends IllegalStateException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f21818a;

    public static class a extends b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f21819b;

        public a(String str, byte[] bArr) {
            super(str);
            this.f21819b = bArr;
        }

        @Override // java.lang.Throwable
        public final String getMessage() {
            return "The DNS name '" + this.f21818a + "' exceeds the maximum name length of 255 octets by " + (this.f21819b.length - 255) + " octets.";
        }
    }

    /* JADX INFO: renamed from: de.b$b, reason: collision with other inner class name */
    public static class C0216b extends b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f21820b;

        public C0216b(String str, String str2) {
            super(str);
            this.f21820b = str2;
        }

        @Override // java.lang.Throwable
        public final String getMessage() {
            String str = this.f21820b;
            return g.c(g.f("The DNS name '", this.f21818a, "' contains the label '", str, "' which exceeds the maximum label length of 63 octets by "), str.length() - 63, " octets.");
        }
    }

    public b(String str) {
        this.f21818a = str;
    }
}
