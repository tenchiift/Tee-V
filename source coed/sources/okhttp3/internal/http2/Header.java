package okhttp3.internal.http2;

import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;
import vd.h;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class Header {
    public static final String RESPONSE_STATUS_UTF8 = ":status";
    public static final String TARGET_AUTHORITY_UTF8 = ":authority";
    public static final String TARGET_METHOD_UTF8 = ":method";
    public static final String TARGET_PATH_UTF8 = ":path";
    public static final String TARGET_SCHEME_UTF8 = ":scheme";
    public final int hpackSize;
    public final h name;
    public final h value;
    public static final Companion Companion = new Companion(null);
    public static final h PSEUDO_PREFIX = h.a.c(":");
    public static final h RESPONSE_STATUS = h.a.c(":status");
    public static final h TARGET_METHOD = h.a.c(":method");
    public static final h TARGET_PATH = h.a.c(":path");
    public static final h TARGET_SCHEME = h.a.c(":scheme");
    public static final h TARGET_AUTHORITY = h.a.c(":authority");

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public Header(String str, String str2) {
        h hVar = new h(str.getBytes(a.f36811b));
        hVar.f35417c = str;
        h hVar2 = new h(str2.getBytes(a.f36811b));
        hVar2.f35417c = str2;
        this(hVar, hVar2);
    }

    public Header(h hVar, String str) {
        h hVar2 = new h(str.getBytes(a.f36811b));
        hVar2.f35417c = str;
        this(hVar, hVar2);
    }

    public Header(h hVar, h hVar2) {
        this.name = hVar;
        this.value = hVar2;
        this.hpackSize = hVar2.p() + hVar.p() + 32;
    }

    public static /* synthetic */ Header copy$default(Header header, h hVar, h hVar2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            hVar = header.name;
        }
        if ((i10 & 2) != 0) {
            hVar2 = header.value;
        }
        return header.copy(hVar, hVar2);
    }

    public final h component1() {
        return this.name;
    }

    public final h component2() {
        return this.value;
    }

    public final Header copy(h hVar, h hVar2) {
        return new Header(hVar, hVar2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Header)) {
            return false;
        }
        Header header = (Header) obj;
        return l.a(this.name, header.name) && l.a(this.value, header.value);
    }

    public int hashCode() {
        return this.value.hashCode() + (this.name.hashCode() * 31);
    }

    public String toString() {
        return this.name.E() + ": " + this.value.E();
    }
}
