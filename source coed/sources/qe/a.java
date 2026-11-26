package qe;

/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile a f31649a;

    static {
        a aVar = new a();
        String property = System.getProperty("org.tukaani.xz.ArrayCache");
        if (property == null) {
            property = "Dummy";
        }
        if (property.equals("Basic")) {
            f31649a = c.C0318c.f31656a;
        } else {
            if (!property.equals("Dummy")) {
                throw new Error(a0.a.b("Unsupported value '", property, "' in the system property org.tukaani.xz.ArrayCache. Supported values: Dummy, Basic"));
            }
            f31649a = aVar;
        }
    }

    public byte[] a(int i10) {
        return new byte[i10];
    }

    public int[] b(int i10, boolean z10) {
        return new int[i10];
    }

    public void c(byte[] bArr) {
    }

    public void d(int[] iArr) {
    }
}
