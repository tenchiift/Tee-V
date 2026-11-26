package androidx.emoji2.text;

import android.os.Handler;
import android.os.Looper;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public final class d {
    public static final Object j = new Object();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static volatile d f2649k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ReentrantReadWriteLock f2650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final v.b f2651b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile int f2652c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Handler f2653d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f2654e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final h f2655f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final C0021d f2656g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2657h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final androidx.emoji2.text.b f2658i;

    public static final class a extends b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public volatile androidx.emoji2.text.f f2659b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public volatile androidx.emoji2.text.h f2660c;
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d f2661a;

        public b(d dVar) {
            this.f2661a = dVar;
        }
    }

    public static abstract class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final h f2662a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f2663b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final androidx.emoji2.text.b f2664c = new androidx.emoji2.text.b();

        public c(h hVar) {
            this.f2662a = hVar;
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.d$d, reason: collision with other inner class name */
    public static class C0021d implements j {
    }

    public interface e {
    }

    public static abstract class f {
        public void a() {
        }

        public void b() {
        }
    }

    public static class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f2665a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f2666b;

        public g(List list, int i10, Throwable th2) {
            cd.f.h(list, "initCallbacks cannot be null");
            this.f2665a = new ArrayList(list);
            this.f2666b = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ArrayList arrayList = this.f2665a;
            int size = arrayList.size();
            int i10 = 0;
            if (this.f2666b != 1) {
                while (i10 < size) {
                    ((f) arrayList.get(i10)).a();
                    i10++;
                }
            } else {
                while (i10 < size) {
                    ((f) arrayList.get(i10)).b();
                    i10++;
                }
            }
        }
    }

    public interface h {
        void a(i iVar);
    }

    public static abstract class i {
        public abstract void a(Throwable th2);

        public abstract void b(androidx.emoji2.text.h hVar);
    }

    public interface j {
    }

    public d(EmojiCompatInitializer.b bVar) {
        ReentrantReadWriteLock reentrantReadWriteLock = new ReentrantReadWriteLock();
        this.f2650a = reentrantReadWriteLock;
        this.f2652c = 3;
        h hVar = bVar.f2662a;
        this.f2655f = hVar;
        int i10 = bVar.f2663b;
        this.f2657h = i10;
        this.f2658i = bVar.f2664c;
        this.f2653d = new Handler(Looper.getMainLooper());
        this.f2651b = new v.b(0);
        this.f2656g = new C0021d();
        a aVar = new a(this);
        this.f2654e = aVar;
        reentrantReadWriteLock.writeLock().lock();
        if (i10 == 0) {
            try {
                this.f2652c = 0;
            } catch (Throwable th2) {
                this.f2650a.writeLock().unlock();
                throw th2;
            }
        }
        reentrantReadWriteLock.writeLock().unlock();
        if (b() == 0) {
            try {
                hVar.a(new androidx.emoji2.text.c(aVar));
            } catch (Throwable th3) {
                d(th3);
            }
        }
    }

    public static d a() {
        d dVar;
        synchronized (j) {
            try {
                dVar = f2649k;
                if (!(dVar != null)) {
                    throw new IllegalStateException("EmojiCompat is not initialized.\n\nYou must initialize EmojiCompat prior to referencing the EmojiCompat instance.\n\nThe most likely cause of this error is disabling the EmojiCompatInitializer\neither explicitly in AndroidManifest.xml, or by including\nandroidx.emoji2:emoji2-bundled.\n\nAutomatic initialization is typically performed by EmojiCompatInitializer. If\nyou are not expecting to initialize EmojiCompat manually in your application,\nplease check to ensure it has not been removed from your APK's manifest. You can\ndo this in Android Studio using Build > Analyze APK.\n\nIn the APK Analyzer, ensure that the startup entry for\nEmojiCompatInitializer and InitializationProvider is present in\n AndroidManifest.xml. If it is missing or contains tools:node=\"remove\", and you\nintend to use automatic configuration, verify:\n\n  1. Your application does not include emoji2-bundled\n  2. All modules do not contain an exclusion manifest rule for\n     EmojiCompatInitializer or InitializationProvider. For more information\n     about manifest exclusions see the documentation for the androidx startup\n     library.\n\nIf you intend to use emoji2-bundled, please call EmojiCompat.init. You can\nlearn more in the documentation for BundledEmojiCompatConfig.\n\nIf you intended to perform manual configuration, it is recommended that you call\nEmojiCompat.init immediately on application startup.\n\nIf you still cannot resolve this issue, please open a bug with your specific\nconfiguration to help improve error message.");
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return dVar;
    }

    public final int b() {
        this.f2650a.readLock().lock();
        try {
            return this.f2652c;
        } finally {
            this.f2650a.readLock().unlock();
        }
    }

    public final void c() {
        if (!(this.f2657h == 1)) {
            throw new IllegalStateException("Set metadataLoadStrategy to LOAD_STRATEGY_MANUAL to execute manual loading");
        }
        if (b() == 1) {
            return;
        }
        this.f2650a.writeLock().lock();
        try {
            if (this.f2652c == 0) {
                this.f2650a.writeLock().unlock();
                return;
            }
            this.f2652c = 0;
            this.f2650a.writeLock().unlock();
            a aVar = this.f2654e;
            d dVar = aVar.f2661a;
            try {
                dVar.f2655f.a(new androidx.emoji2.text.c(aVar));
            } catch (Throwable th2) {
                dVar.d(th2);
            }
        } catch (Throwable th3) {
            this.f2650a.writeLock().unlock();
            throw th3;
        }
    }

    public final void d(Throwable th2) {
        ArrayList arrayList = new ArrayList();
        this.f2650a.writeLock().lock();
        try {
            this.f2652c = 2;
            arrayList.addAll(this.f2651b);
            this.f2651b.clear();
            this.f2650a.writeLock().unlock();
            this.f2653d.post(new g(arrayList, this.f2652c, th2));
        } catch (Throwable th3) {
            this.f2650a.writeLock().unlock();
            throw th3;
        }
    }

    /* JADX WARN: Code duplicated, block: B:52:0x009f A[Catch: all -> 0x0082, TryCatch #0 {all -> 0x0082, blocks: (B:32:0x005a, B:35:0x005f, B:37:0x0063, B:39:0x0070, B:46:0x008f, B:48:0x0099, B:50:0x009c, B:52:0x009f, B:54:0x00af, B:55:0x00b2), top: B:89:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:54:0x00af A[Catch: all -> 0x0082, TryCatch #0 {all -> 0x0082, blocks: (B:32:0x005a, B:35:0x005f, B:37:0x0063, B:39:0x0070, B:46:0x008f, B:48:0x0099, B:50:0x009c, B:52:0x009f, B:54:0x00af, B:55:0x00b2), top: B:89:0x005a }] */
    /* JADX WARN: Code duplicated, block: B:61:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:80:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:96:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:? A[RETURN, SYNTHETIC] */
    public final CharSequence e(CharSequence charSequence, int i10, int i11) throws Throwable {
        Throwable th2;
        CharSequence charSequence2;
        int i12;
        int i13;
        e1.e[] eVarArr;
        int spanStart;
        if (!(b() == 1)) {
            throw new IllegalStateException("Not initialized yet");
        }
        if (i10 < 0) {
            throw new IllegalArgumentException("start cannot be negative");
        }
        if (i11 < 0) {
            throw new IllegalArgumentException("end cannot be negative");
        }
        cd.f.f("start should be <= than end", i10 <= i11);
        e1.j jVar = null;
        if (charSequence == null) {
            return null;
        }
        cd.f.f("start should be < than charSequence length", i10 <= charSequence.length());
        cd.f.f("end should be < than charSequence length", i11 <= charSequence.length());
        if (charSequence.length() == 0 || i10 == i11) {
            return charSequence;
        }
        androidx.emoji2.text.f fVar = this.f2654e.f2659b;
        fVar.getClass();
        boolean z10 = charSequence instanceof e1.g;
        if (z10) {
            ((e1.g) charSequence).a();
        }
        if (z10) {
            jVar = new e1.j((Spannable) charSequence);
            if (jVar != null) {
                for (e1.e eVar : eVarArr) {
                    spanStart = jVar.f21940b.getSpanStart(eVar);
                    int spanEnd = jVar.f21940b.getSpanEnd(eVar);
                    if (spanStart != i11) {
                        jVar.removeSpan(eVar);
                    }
                    i10 = Math.min(spanStart, i10);
                    i11 = Math.max(spanEnd, i11);
                }
            }
            i12 = i10;
            i13 = i11;
            if (i12 != i13) {
                charSequence2 = charSequence;
                if (!z10) {
                    return charSequence2;
                }
            } else {
                charSequence2 = charSequence;
                if (!z10) {
                    return charSequence2;
                }
            }
            ((e1.g) charSequence2).b();
            return charSequence2;
        }
        try {
            if (charSequence instanceof Spannable) {
                try {
                    jVar = new e1.j((Spannable) charSequence);
                } catch (Throwable th3) {
                    th = th3;
                    charSequence2 = charSequence;
                    th2 = th;
                    if (!z10) {
                        throw th2;
                    }
                    ((e1.g) charSequence2).b();
                    throw th2;
                }
            } else if ((charSequence instanceof Spanned) && ((Spanned) charSequence).nextSpanTransition(i10 - 1, i11 + 1, e1.e.class) <= i11) {
                jVar = new e1.j();
                jVar.f21939a = false;
                jVar.f21940b = new SpannableString(charSequence);
            }
            if (jVar != null && (eVarArr = (e1.e[]) jVar.f21940b.getSpans(i10, i11, e1.e.class)) != null && eVarArr.length > 0) {
                while (i < r5) {
                    spanStart = jVar.f21940b.getSpanStart(eVar);
                    int spanEnd2 = jVar.f21940b.getSpanEnd(eVar);
                    if (spanStart != i11) {
                        jVar.removeSpan(eVar);
                    }
                    i10 = Math.min(spanStart, i10);
                    i11 = Math.max(spanEnd2, i11);
                }
            }
            i12 = i10;
            i13 = i11;
            if (i12 != i13 || i12 >= charSequence.length()) {
                charSequence2 = charSequence;
                if (!z10) {
                    return charSequence2;
                }
            } else {
                charSequence2 = charSequence;
                try {
                    e1.j jVar2 = (e1.j) fVar.c(charSequence2, i12, i13, NetworkUtil.UNAVAILABLE, false, new androidx.emoji2.text.f.a(jVar, fVar.f2669a));
                    if (jVar2 != null) {
                        Spannable spannable = jVar2.f21940b;
                        if (z10) {
                            ((e1.g) charSequence2).b();
                        }
                        return spannable;
                    }
                    if (!z10) {
                        return charSequence2;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    th2 = th;
                    if (!z10) {
                        throw th2;
                    }
                    ((e1.g) charSequence2).b();
                    throw th2;
                }
            }
            ((e1.g) charSequence2).b();
            return charSequence2;
        } catch (Throwable th5) {
            th2 = th5;
            charSequence2 = charSequence;
        }
        if (!z10) {
            throw th2;
        }
        ((e1.g) charSequence2).b();
        throw th2;
    }

    public final void f(f fVar) {
        cd.f.h(fVar, "initCallback cannot be null");
        this.f2650a.writeLock().lock();
        try {
            if (this.f2652c == 1 || this.f2652c == 2) {
                this.f2653d.post(new g(Arrays.asList(fVar), this.f2652c, null));
            } else {
                this.f2651b.add(fVar);
            }
        } finally {
            this.f2650a.writeLock().unlock();
        }
    }
}
