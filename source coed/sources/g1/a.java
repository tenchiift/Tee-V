package g1;

import android.widget.EditText;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0230a f23064a;

    /* JADX INFO: renamed from: g1.a$a, reason: collision with other inner class name */
    public static class C0230a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final EditText f23065a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final g f23066b;

        public C0230a(EditText editText) {
            this.f23065a = editText;
            g gVar = new g(editText);
            this.f23066b = gVar;
            editText.addTextChangedListener(gVar);
            if (g1.b.f23068b == null) {
                synchronized (g1.b.f23067a) {
                    try {
                        if (g1.b.f23068b == null) {
                            g1.b bVar = new g1.b();
                            try {
                                g1.b.f23069c = Class.forName("android.text.DynamicLayout$ChangeWatcher", false, g1.b.class.getClassLoader());
                            } catch (Throwable unused) {
                            }
                            g1.b.f23068b = bVar;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            editText.setEditableFactory(g1.b.f23068b);
        }
    }

    public static class b {
    }

    public a(EditText editText) {
        this.f23064a = new C0230a(editText);
    }
}
