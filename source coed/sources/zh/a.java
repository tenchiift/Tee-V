package zh;

import java.io.Writer;

/* JADX INFO: loaded from: classes4.dex */
public final class a extends Writer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final StringBuilder f37675a = new StringBuilder(32000);

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(char c10) {
        this.f37675a.append(c10);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(CharSequence charSequence) {
        if (charSequence == null) {
            charSequence = "null";
        }
        this.f37675a.append(charSequence);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Writer append(CharSequence charSequence, int i10, int i11) {
        if (charSequence == null) {
            charSequence = "null";
        }
        write(charSequence.subSequence(i10, i11).toString());
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final Appendable append(char c10) {
        this.f37675a.append(c10);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final /* bridge */ /* synthetic */ Appendable append(CharSequence charSequence) {
        append(charSequence);
        return this;
    }

    @Override // java.io.Writer, java.lang.Appendable
    public final /* bridge */ /* synthetic */ Appendable append(CharSequence charSequence, int i10, int i11) {
        append(charSequence, i10, i11);
        return this;
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // java.io.Writer, java.io.Flushable
    public final void flush() {
    }

    public final String toString() {
        return this.f37675a.toString();
    }

    @Override // java.io.Writer
    public final void write(int i10) {
        this.f37675a.append((char) i10);
    }

    @Override // java.io.Writer
    public final void write(String str) {
        this.f37675a.append(str);
    }

    @Override // java.io.Writer
    public final void write(String str, int i10, int i11) {
        this.f37675a.append(str.substring(i10, i11 + i10));
    }

    @Override // java.io.Writer
    public final void write(char[] cArr) {
        this.f37675a.append(cArr);
    }

    @Override // java.io.Writer
    public final void write(char[] cArr, int i10, int i11) {
        if (i11 == 0) {
            return;
        }
        this.f37675a.append(cArr, i10, i11);
    }
}
