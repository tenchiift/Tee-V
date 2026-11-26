package z2;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class v implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f37338a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f37339b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f37340c;

    public static final class a implements f.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final boolean f37341a = true;

        public a(int i10) {
        }

        @Override // z2.f.a
        public final f a(c3.m mVar, h3.l lVar) throws IOException {
            long jIndexOf;
            String str = mVar.f4743b;
            r rVar = mVar.f4742a;
            if (!kotlin.jvm.internal.l.a(str, "image/svg+xml")) {
                vd.g gVarH = rVar.h();
                if (!gVarH.M(0L, u.f37337b)) {
                    return null;
                }
                vd.h hVar = u.f37336a;
                byte[] bArr = hVar.f35415a;
                if (bArr.length <= 0) {
                    throw new IllegalArgumentException("bytes is empty");
                }
                byte b10 = bArr[0];
                long length = 1024 - ((long) bArr.length);
                long j = 0;
                while (true) {
                    if (j >= length) {
                        jIndexOf = -1;
                        break;
                    }
                    byte b11 = b10;
                    long j10 = length;
                    jIndexOf = gVarH.indexOf(b11, j, j10);
                    if (jIndexOf == -1 || gVarH.M(jIndexOf, hVar)) {
                        break;
                    }
                    j = jIndexOf + 1;
                    length = j10;
                    b10 = b11;
                }
                if (jIndexOf == -1) {
                    return null;
                }
            }
            return new v(rVar, lVar, this.f37341a);
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj instanceof a) {
                return this.f37341a == ((a) obj).f37341a;
            }
            return false;
        }

        public final int hashCode() {
            return this.f37341a ? 1231 : 1237;
        }
    }

    public v(r rVar, h3.l lVar, boolean z10) {
        this.f37338a = rVar;
        this.f37339b = lVar;
        this.f37340c = z10;
    }

    @Override // z2.f
    public final Object a(gc.d<? super e> dVar) {
        return h3.k.e(new dh.g(this, 16), (ic.c) dVar);
    }
}
