package nc;

import java.io.File;
import java.util.ArrayDeque;
import java.util.Iterator;
import wc.h;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements h<File> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final File f28959a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final nc.c f28960b;

    public static abstract class a extends c {
    }

    /* JADX INFO: renamed from: nc.b$b, reason: collision with other inner class name */
    public final class C0287b extends dc.c<File> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayDeque<c> f28961c;

        /* JADX INFO: renamed from: nc.b$b$a */
        public final class a extends a {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f28963b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public File[] f28964c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f28965d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public boolean f28966e;

            @Override // nc.b.c
            public final File a() {
                int i10;
                boolean z10 = this.f28966e;
                File file = this.f28971a;
                if (!z10 && this.f28964c == null) {
                    File[] fileArrListFiles = file.listFiles();
                    this.f28964c = fileArrListFiles;
                    if (fileArrListFiles == null) {
                        this.f28966e = true;
                    }
                }
                File[] fileArr = this.f28964c;
                if (fileArr != null && (i10 = this.f28965d) < fileArr.length) {
                    this.f28965d = i10 + 1;
                    return fileArr[i10];
                }
                if (this.f28963b) {
                    return null;
                }
                this.f28963b = true;
                return file;
            }
        }

        /* JADX INFO: renamed from: nc.b$b$b, reason: collision with other inner class name */
        public final class C0288b extends c {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f28967b;

            @Override // nc.b.c
            public final File a() {
                if (this.f28967b) {
                    return null;
                }
                this.f28967b = true;
                return this.f28971a;
            }
        }

        /* JADX INFO: renamed from: nc.b$b$c */
        public final class c extends a {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f28968b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public File[] f28969c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f28970d;

            @Override // nc.b.c
            public final File a() {
                boolean z10 = this.f28968b;
                File file = this.f28971a;
                if (!z10) {
                    this.f28968b = true;
                    return file;
                }
                File[] fileArr = this.f28969c;
                if (fileArr != null && this.f28970d >= fileArr.length) {
                    return null;
                }
                if (fileArr == null) {
                    File[] fileArrListFiles = file.listFiles();
                    this.f28969c = fileArrListFiles;
                    if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                        return null;
                    }
                }
                File[] fileArr2 = this.f28969c;
                int i10 = this.f28970d;
                this.f28970d = i10 + 1;
                return fileArr2[i10];
            }
        }

        public C0287b() {
            ArrayDeque<c> arrayDeque = new ArrayDeque<>();
            this.f28961c = arrayDeque;
            File file = b.this.f28959a;
            if (file.isDirectory()) {
                arrayDeque.push(b(file));
            } else if (file.isFile()) {
                arrayDeque.push(new C0288b(file));
            } else {
                this.f21718a = 2;
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // dc.c
        public final void a() {
            T t10;
            while (true) {
                ArrayDeque<c> arrayDeque = this.f28961c;
                c cVarPeek = arrayDeque.peek();
                if (cVarPeek == null) {
                    t10 = 0;
                    break;
                }
                File fileA = cVarPeek.a();
                if (fileA == null) {
                    arrayDeque.pop();
                } else {
                    if (fileA.equals(cVarPeek.f28971a) || !fileA.isDirectory() || arrayDeque.size() >= Integer.MAX_VALUE) {
                        t10 = fileA;
                        break;
                    }
                    arrayDeque.push(b(fileA));
                }
            }
            if (t10 == 0) {
                this.f21718a = 2;
            } else {
                this.f21719b = t10;
                this.f21718a = 1;
            }
        }

        public final a b(File file) {
            int iOrdinal = b.this.f28960b.ordinal();
            if (iOrdinal == 0) {
                return new c(file);
            }
            if (iOrdinal == 1) {
                return new a(file);
            }
            throw new cc.h();
        }
    }

    public static abstract class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final File f28971a;

        public c(File file) {
            this.f28971a = file;
        }

        public abstract File a();
    }

    public b(File file, nc.c cVar) {
        this.f28959a = file;
        this.f28960b = cVar;
    }

    @Override // wc.h
    public final Iterator<File> iterator() {
        return new C0287b();
    }
}
