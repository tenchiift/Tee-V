package com.google.android.gms.internal.cast;

/* JADX INFO: loaded from: classes.dex */
public final class f6 implements h7 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f6 f10995a = new f6();

    @Override // com.google.android.gms.internal.cast.h7
    public final g7 a(Class<?> cls) {
        if (!i6.class.isAssignableFrom(cls)) {
            String name = cls.getName();
            throw new IllegalArgumentException(name.length() != 0 ? "Unsupported message type: ".concat(name) : new String("Unsupported message type: "));
        }
        try {
            return (g7) i6.g(cls.asSubclass(i6.class)).e(3, null);
        } catch (Exception e10) {
            String name2 = cls.getName();
            throw new RuntimeException(name2.length() != 0 ? "Unable to get message info for ".concat(name2) : new String("Unable to get message info for "), e10);
        }
    }

    @Override // com.google.android.gms.internal.cast.h7
    public final boolean b(Class<?> cls) {
        return i6.class.isAssignableFrom(cls);
    }
}
