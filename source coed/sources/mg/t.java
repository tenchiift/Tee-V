package mg;

import ag.g0;
import ag.w;
import fh.e0;
import j$.util.DesugarCollections;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes4.dex */
public final class t {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Set<String> f28442a = DesugarCollections.synchronizedSet(new LinkedHashSet());

    public static class a<D> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f28443a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte f28444b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public pc.p<? super ag.m, ? super Byte, ? extends D> f28445c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public pc.p<? super ag.n, ? super D, cc.r> f28446d;

        public a(String str, byte b10) {
            this.f28443a = str;
            this.f28444b = b10;
        }

        public ArrayList a() {
            ArrayList arrayList = new ArrayList();
            Set<String> set = t.f28442a;
            t.a(this.f28443a, new s(0, this, arrayList));
            return arrayList;
        }
    }

    public static final class b extends a<ng.e> {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final b f28447e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static HashMap<String, ng.c> f28448f;

        static {
            b bVar = new b("lchl", (byte) 2);
            f28447e = bVar;
            f28448f = new HashMap<>();
            bVar.f28445c = new cg.n(1);
            bVar.f28446d = new cg.o(2);
        }

        @Override // mg.t.a
        public final ArrayList a() {
            f28448f = new HashMap<>();
            return super.a();
        }
    }

    public static final class c extends a<ng.e> {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public HashMap<String, ng.c> f28449e;

        public c(int i10) {
            super(androidx.appcompat.view.menu.r.f(i10, "lchl"), (byte) 2);
            this.f28449e = new HashMap<>();
            this.f28445c = new jg.l(this, 2);
            this.f28446d = new cg.q(3);
        }

        @Override // mg.t.a
        public final ArrayList a() {
            this.f28449e = new HashMap<>();
            return super.a();
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a f28450a;

        public static final class a extends a<cc.j<? extends List<? extends String>, ? extends jh.j>> {

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final StringBuilder f28451e;

            public a(String str) {
                super(str, (byte) 6);
                this.f28451e = new StringBuilder();
                this.f28445c = new e0(1);
                this.f28446d = new u(this, 0);
            }
        }

        public d(int i10) {
            this.f28450a = new a(androidx.appcompat.view.menu.r.f(i10, "plml"));
        }
    }

    public static void a(String str, pc.l lVar) {
        try {
            cc.n nVar = g0.f588c;
            System.currentTimeMillis();
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            FileInputStream fileInputStream = new FileInputStream(new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), str));
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(fileInputStream);
                try {
                    InputStream inputStreamW = w.w(bufferedInputStream);
                    if (inputStreamW != null) {
                        try {
                            oe.m mVarB = oe.g.b(inputStreamW);
                            try {
                                Object objInvoke = lVar.invoke(new ag.m(mVarB));
                                mVarB.close();
                                inputStreamW.close();
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    jd.a.c(mVarB, th2);
                                    throw th3;
                                }
                            }
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                jd.a.c(inputStreamW, th4);
                                throw th5;
                            }
                        }
                    }
                    bufferedInputStream.close();
                    fileInputStream.close();
                } catch (Throwable th6) {
                    try {
                        throw th6;
                    } catch (Throwable th7) {
                        jd.a.c(bufferedInputStream, th6);
                        throw th7;
                    }
                }
            } catch (Throwable th8) {
                try {
                    throw th8;
                } catch (Throwable th9) {
                    jd.a.c(fileInputStream, th8);
                    throw th9;
                }
            }
        } catch (Exception e10) {
            if (e10 instanceof FileNotFoundException) {
                return;
            }
            cc.n nVar2 = g0.f588c;
        }
    }

    public static void b(String str, boolean z10, pc.l lVar) {
        Set<String> set = f28442a;
        if (set.add(str)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            File file = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), a9.a.d(str, ".swp"));
            try {
                try {
                    cc.n nVar = g0.f588c;
                    System.currentTimeMillis();
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        w.l(ag.v.f619a, fileOutputStream, new jg.f(lVar, 3));
                        cc.r rVar = cc.r.f5602a;
                        fileOutputStream.close();
                        File file2 = new File(studio.scillarium.ottnavigator.b.a.a().getCacheDir(), str);
                        file2.delete();
                        file.renameTo(file2);
                        if (z10) {
                            file2.deleteOnExit();
                        }
                        set.remove(str);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(fileOutputStream, th2);
                            throw th3;
                        }
                    }
                } catch (Exception unused) {
                    cc.n nVar2 = g0.f588c;
                    file.delete();
                    set.remove(str);
                }
            } catch (Throwable th4) {
                set.remove(str);
                throw th4;
            }
        }
    }
}
