package oe;

import com.huawei.hms.framework.common.NetworkUtil;
import java.io.InputStream;
import java.nio.charset.Charset;
import java.nio.charset.CodingErrorAction;
import org.msgpack.core.buffer.ArrayBufferInput;
import org.msgpack.core.buffer.ArrayBufferOutput;
import org.msgpack.core.buffer.InputStreamBufferInput;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Charset f29833a = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f29834b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f29835c;

    public static final class a {
        public static final boolean a(byte b10) {
            int i10 = b10 & 255;
            return i10 <= 127 || i10 >= 224;
        }
    }

    public static class b implements Cloneable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f29836a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f29837b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f29838c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f29839d;

        public final Object clone() throws CloneNotSupportedException {
            b bVar = new b();
            bVar.f29836a = 512;
            bVar.f29837b = 8192;
            bVar.f29838c = 8192;
            bVar.f29839d = true;
            bVar.f29836a = this.f29836a;
            bVar.f29837b = this.f29837b;
            bVar.f29838c = this.f29838c;
            bVar.f29839d = this.f29839d;
            return bVar;
        }

        public final boolean equals(Object obj) {
            if (!(obj instanceof b)) {
                return false;
            }
            b bVar = (b) obj;
            return this.f29836a == bVar.f29836a && this.f29837b == bVar.f29837b && this.f29838c == bVar.f29838c && this.f29839d == bVar.f29839d;
        }

        public final int hashCode() {
            return (((((this.f29836a * 31) + this.f29837b) * 31) + this.f29838c) * 31) + (this.f29839d ? 1 : 0);
        }
    }

    public static class c implements Cloneable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f29840a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f29841b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public CodingErrorAction f29842c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public CodingErrorAction f29843d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f29844e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f29845f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f29846g;

        public final Object clone() throws CloneNotSupportedException {
            c cVar = new c();
            cVar.f29840a = true;
            cVar.f29841b = true;
            CodingErrorAction codingErrorAction = CodingErrorAction.REPLACE;
            cVar.f29842c = codingErrorAction;
            cVar.f29843d = codingErrorAction;
            cVar.f29844e = NetworkUtil.UNAVAILABLE;
            cVar.f29845f = 8192;
            cVar.f29846g = 8192;
            cVar.f29840a = this.f29840a;
            cVar.f29841b = this.f29841b;
            cVar.f29842c = this.f29842c;
            cVar.f29843d = this.f29843d;
            cVar.f29844e = this.f29844e;
            cVar.f29845f = this.f29845f;
            return cVar;
        }

        public final boolean equals(Object obj) {
            if (!(obj instanceof c)) {
                return false;
            }
            c cVar = (c) obj;
            return this.f29840a == cVar.f29840a && this.f29841b == cVar.f29841b && this.f29842c == cVar.f29842c && this.f29843d == cVar.f29843d && this.f29844e == cVar.f29844e && this.f29846g == cVar.f29846g && this.f29845f == cVar.f29845f;
        }

        public final int hashCode() {
            int i10 = (((this.f29840a ? 1 : 0) * 31) + (this.f29841b ? 1 : 0)) * 31;
            CodingErrorAction codingErrorAction = this.f29842c;
            int iHashCode = (i10 + (codingErrorAction != null ? codingErrorAction.hashCode() : 0)) * 31;
            CodingErrorAction codingErrorAction2 = this.f29843d;
            return ((((((iHashCode + (codingErrorAction2 != null ? codingErrorAction2.hashCode() : 0)) * 31) + this.f29844e) * 31) + this.f29845f) * 31) + this.f29846g;
        }
    }

    static {
        b bVar = new b();
        bVar.f29836a = 512;
        bVar.f29837b = 8192;
        bVar.f29838c = 8192;
        bVar.f29839d = true;
        f29834b = bVar;
        c cVar = new c();
        cVar.f29840a = true;
        cVar.f29841b = true;
        CodingErrorAction codingErrorAction = CodingErrorAction.REPLACE;
        cVar.f29842c = codingErrorAction;
        cVar.f29843d = codingErrorAction;
        cVar.f29844e = NetworkUtil.UNAVAILABLE;
        cVar.f29845f = 8192;
        cVar.f29846g = 8192;
        f29835c = cVar;
    }

    public static oe.a a() {
        b bVar = f29834b;
        bVar.getClass();
        return new oe.a(new ArrayBufferOutput(bVar.f29838c), bVar);
    }

    public static m b(InputStream inputStream) {
        c cVar = f29835c;
        return new m(new InputStreamBufferInput(inputStream, cVar.f29845f), cVar);
    }

    public static m c(byte[] bArr) {
        c cVar = f29835c;
        cVar.getClass();
        return new m(new ArrayBufferInput(bArr), cVar);
    }
}
