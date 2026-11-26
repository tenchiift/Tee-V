package zb;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends h {
    public static int c(char c10) {
        if ('0' <= c10 && c10 < ':') {
            return c10 - '0';
        }
        if ('A' <= c10 && c10 < '[') {
            return c10 - '7';
        }
        if (c10 == ' ') {
            return 36;
        }
        if (c10 == '$') {
            return 37;
        }
        if (c10 == '%') {
            return 38;
        }
        if (c10 == '*') {
            return 39;
        }
        if (c10 == '+') {
            return 40;
        }
        if (c10 == '-') {
            return 41;
        }
        if (c10 == '.') {
            return 42;
        }
        if (c10 == '/') {
            return 43;
        }
        if (c10 == ':') {
            return 44;
        }
        throw new IllegalArgumentException("Illegal character: " + c10);
    }

    @Override // zb.h
    public final int a() {
        return this.f37457b.length();
    }

    @Override // zb.h
    public final void b(a aVar) {
        String str = this.f37457b;
        int length = str.length();
        int i10 = 0;
        while (true) {
            int i11 = i10 + 1;
            if (i11 >= length) {
                break;
            }
            aVar.a(c(str.charAt(i11)) + (c(str.charAt(i10)) * 45), 11);
            i10 += 2;
        }
        if (i10 < length) {
            aVar.a(c(str.charAt(i10)), 6);
        }
    }
}
