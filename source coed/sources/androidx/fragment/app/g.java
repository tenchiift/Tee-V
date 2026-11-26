package androidx.fragment.app;

import androidx.lifecycle.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ArrayList<a> f2855a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2856b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2857c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2858d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2859e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2860f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2861g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f2862h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2863i;
    public CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f2864k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CharSequence f2865l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList<String> f2866m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList<String> f2867n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f2868o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ArrayList<Runnable> f2869p;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f2870a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public c f2871b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2872c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2873d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f2874e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2875f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2876g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public k.b f2877h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public k.b f2878i;

        public a() {
        }

        public a(int i10, c cVar) {
            this.f2870a = i10;
            this.f2871b = cVar;
            this.f2872c = false;
            k.b bVar = k.b.f2960e;
            this.f2877h = bVar;
            this.f2878i = bVar;
        }

        public a(int i10, c cVar, int i11) {
            this.f2870a = i10;
            this.f2871b = cVar;
            this.f2872c = true;
            k.b bVar = k.b.f2960e;
            this.f2877h = bVar;
            this.f2878i = bVar;
        }
    }

    public final void b(a aVar) {
        this.f2855a.add(aVar);
        aVar.f2873d = this.f2856b;
        aVar.f2874e = this.f2857c;
        aVar.f2875f = this.f2858d;
        aVar.f2876g = this.f2859e;
    }

    public abstract void c(int i10, c cVar, String str, int i11);

    public final void d(int i10, c cVar) {
        if (i10 == 0) {
            throw new IllegalArgumentException("Must use non-zero containerViewId");
        }
        c(i10, cVar, null, 2);
    }
}
