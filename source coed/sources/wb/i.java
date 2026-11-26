package wb;

/* JADX INFO: loaded from: classes3.dex */
public final class i extends j {
    @Override // wb.b
    public final byte a() {
        return (byte) 6;
    }

    @Override // wb.b
    public final boolean b() {
        String str = (String) this.f36190b;
        if (str == null) {
            return false;
        }
        return "true".equalsIgnoreCase(str);
    }

    @Override // wb.b
    public final float c() {
        String str = (String) this.f36190b;
        if (str == null || str.isEmpty()) {
            return 0.0f;
        }
        try {
            return Float.parseFloat(str.trim());
        } catch (NumberFormatException unused) {
            return 0.0f;
        }
    }

    @Override // wb.b
    public final int d() {
        String str = (String) this.f36190b;
        if (str == null || str.isEmpty()) {
            return 0;
        }
        try {
            return str.contains(".") ? (int) Double.parseDouble(str) : Integer.parseInt(str.trim());
        } catch (NumberFormatException unused) {
            return 0;
        }
    }

    @Override // wb.b
    public final long e() {
        String str = (String) this.f36190b;
        if (str == null || str.isEmpty()) {
            return 0L;
        }
        try {
            return str.contains(".") ? (long) Double.parseDouble(str) : Long.parseLong(str.trim());
        } catch (NumberFormatException unused) {
            return 0L;
        }
    }

    @Override // wb.b
    public final String f() {
        Object obj = this.f36190b;
        return obj != null ? (String) obj : "";
    }
}
