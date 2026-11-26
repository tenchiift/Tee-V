package androidx.lifecycle;

/* JADX INFO: loaded from: classes.dex */
public final class e implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f2930a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final p f2931b;

    public /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f2932a;

        static {
            int[] iArr = new int[k.a.values().length];
            try {
                iArr[k.a.ON_CREATE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[k.a.ON_START.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[k.a.ON_RESUME.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[k.a.ON_PAUSE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[k.a.ON_STOP.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[k.a.ON_DESTROY.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[k.a.ON_ANY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            f2932a = iArr;
        }
    }

    public e(d dVar, p pVar) {
        this.f2930a = dVar;
        this.f2931b = pVar;
    }

    @Override // androidx.lifecycle.p
    public final void onStateChanged(r rVar, k.a aVar) {
        int i10 = a.f2932a[aVar.ordinal()];
        d dVar = this.f2930a;
        switch (i10) {
            case 1:
                dVar.getClass();
                break;
            case 2:
                dVar.onStart();
                break;
            case 3:
                dVar.i();
                break;
            case 4:
                dVar.getClass();
                break;
            case 5:
                dVar.b();
                break;
            case 6:
                dVar.c();
                break;
            case 7:
                throw new IllegalArgumentException("ON_ANY must not been send by anybody");
        }
        p pVar = this.f2931b;
        if (pVar != null) {
            pVar.onStateChanged(rVar, aVar);
        }
    }
}
