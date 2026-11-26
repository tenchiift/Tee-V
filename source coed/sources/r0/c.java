package r0;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f31850a = new d(null, false);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f31851b = new d(null, true);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f31852c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f31853d;

    public static class a implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f31854a = new a();

        /* JADX WARN: Code duplicated, block: B:11:0x001e  */
        /* JADX WARN: Code duplicated, block: B:12:0x0020  */
        @Override // r0.c.b
        public final int a(CharSequence charSequence, int i10) {
            int i11 = 2;
            for (int i12 = 0; i12 < i10 && i11 == 2; i12++) {
                byte directionality = Character.getDirectionality(charSequence.charAt(i12));
                d dVar = c.f31850a;
                if (directionality == 0) {
                    i11 = 1;
                } else if (directionality != 1 && directionality != 2) {
                    switch (directionality) {
                        case 14:
                        case 15:
                            i11 = 1;
                            break;
                        case 16:
                        case 17:
                            i11 = 0;
                            break;
                        default:
                            i11 = 2;
                            break;
                    }
                } else {
                    i11 = 0;
                }
            }
            return i11;
        }
    }

    public interface b {
        int a(CharSequence charSequence, int i10);
    }

    /* JADX INFO: renamed from: r0.c$c, reason: collision with other inner class name */
    public static abstract class AbstractC0323c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f31855a;

        public AbstractC0323c(b bVar) {
            this.f31855a = bVar;
        }

        public abstract boolean a();

        public final boolean b(CharSequence charSequence, int i10) {
            if (charSequence == null || i10 < 0 || charSequence.length() - i10 < 0) {
                throw new IllegalArgumentException();
            }
            b bVar = this.f31855a;
            if (bVar == null) {
                return a();
            }
            int iA = bVar.a(charSequence, i10);
            if (iA == 0) {
                return true;
            }
            if (iA != 1) {
                return a();
            }
            return false;
        }
    }

    public static class d extends AbstractC0323c {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f31856b;

        public d(a aVar, boolean z10) {
            super(aVar);
            this.f31856b = z10;
        }

        @Override // r0.c.AbstractC0323c
        public final boolean a() {
            return this.f31856b;
        }
    }

    static {
        a aVar = a.f31854a;
        f31852c = new d(aVar, false);
        f31853d = new d(aVar, true);
    }
}
