package nc;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.Iterator;
import java.util.NoSuchElementException;
import wc.h;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final BufferedReader f28975a;

    public static final class a implements Iterator<String>, qc.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f28976a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f28977b;

        public a() {
        }

        @Override // java.util.Iterator
        public final boolean hasNext() throws IOException {
            if (this.f28976a == null && !this.f28977b) {
                String line = e.this.f28975a.readLine();
                this.f28976a = line;
                if (line == null) {
                    this.f28977b = true;
                }
            }
            return this.f28976a != null;
        }

        @Override // java.util.Iterator
        public final String next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            String str = this.f28976a;
            this.f28976a = null;
            return str;
        }

        @Override // java.util.Iterator
        public final void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public e(BufferedReader bufferedReader) {
        this.f28975a = bufferedReader;
    }

    @Override // wc.h
    public final Iterator<String> iterator() {
        return new a();
    }
}
