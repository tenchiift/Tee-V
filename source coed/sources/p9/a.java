package p9;

import java.util.Iterator;
import java.util.NoSuchElementException;
import org.checkerframework.checker.nullness.compatqual.NullableDecl;

/* JADX INFO: loaded from: classes.dex */
public abstract class a<T> implements Iterator<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public EnumC0303a f30902a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @NullableDecl
    public String f30903b;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: p9.a$a, reason: collision with other inner class name */
    public static final class EnumC0303a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0303a f30904a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0303a f30905b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0303a f30906c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final EnumC0303a f30907d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ EnumC0303a[] f30908e;

        static {
            EnumC0303a enumC0303a = new EnumC0303a("READY", 0);
            f30904a = enumC0303a;
            EnumC0303a enumC0303a2 = new EnumC0303a("NOT_READY", 1);
            f30905b = enumC0303a2;
            EnumC0303a enumC0303a3 = new EnumC0303a("DONE", 2);
            f30906c = enumC0303a3;
            EnumC0303a enumC0303a4 = new EnumC0303a("FAILED", 3);
            f30907d = enumC0303a4;
            f30908e = new EnumC0303a[]{enumC0303a, enumC0303a2, enumC0303a3, enumC0303a4};
        }

        public EnumC0303a() {
            throw null;
        }

        public static EnumC0303a valueOf(String str) {
            return (EnumC0303a) Enum.valueOf(EnumC0303a.class, str);
        }

        public static EnumC0303a[] values() {
            return (EnumC0303a[]) f30908e.clone();
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        EnumC0303a enumC0303a;
        String string;
        b bVar;
        EnumC0303a enumC0303a2 = this.f30902a;
        EnumC0303a enumC0303a3 = EnumC0303a.f30907d;
        if (enumC0303a2 == enumC0303a3) {
            throw new IllegalStateException();
        }
        int iOrdinal = enumC0303a2.ordinal();
        if (iOrdinal == 0) {
            return true;
        }
        if (iOrdinal == 2) {
            return false;
        }
        this.f30902a = enumC0303a3;
        j.a aVar = (j.a) this;
        int i10 = aVar.f30924e;
        while (true) {
            int length = aVar.f30924e;
            enumC0303a = EnumC0303a.f30906c;
            if (length == -1) {
                aVar.f30902a = enumC0303a;
                string = null;
                break;
            }
            h hVar = (h) aVar;
            b.C0304b c0304b = hVar.f30917g.f30918a;
            CharSequence charSequence = hVar.f30922c;
            int length2 = charSequence.length();
            g.c(length, length2);
            while (true) {
                if (length >= length2) {
                    length = -1;
                    break;
                }
                if (c0304b.a(charSequence.charAt(length))) {
                    break;
                }
                length++;
            }
            CharSequence charSequence2 = aVar.f30922c;
            if (length == -1) {
                length = charSequence2.length();
                aVar.f30924e = -1;
            } else {
                aVar.f30924e = length + 1;
            }
            int i11 = aVar.f30924e;
            if (i11 != i10) {
                while (true) {
                    bVar = aVar.f30923d;
                    if (i10 >= length || !bVar.a(charSequence2.charAt(i10))) {
                        break;
                    }
                    i10++;
                }
                while (length > i10 && bVar.a(charSequence2.charAt(length - 1))) {
                    length--;
                }
                int i12 = aVar.f30925f;
                if (i12 == 1) {
                    length = charSequence2.length();
                    aVar.f30924e = -1;
                    while (length > i10 && bVar.a(charSequence2.charAt(length - 1))) {
                        length--;
                    }
                } else {
                    aVar.f30925f = i12 - 1;
                }
                string = charSequence2.subSequence(i10, length).toString();
                break;
            }
            int i13 = i11 + 1;
            aVar.f30924e = i13;
            if (i13 > charSequence2.length()) {
                aVar.f30924e = -1;
            }
        }
        this.f30903b = string;
        if (this.f30902a == enumC0303a) {
            return false;
        }
        this.f30902a = EnumC0303a.f30904a;
        return true;
    }

    @Override // java.util.Iterator
    public final T next() {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        this.f30902a = EnumC0303a.f30905b;
        T t10 = (T) this.f30903b;
        this.f30903b = null;
        return t10;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException();
    }
}
