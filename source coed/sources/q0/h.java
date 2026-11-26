package q0;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Trace;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v.f<String, Typeface> f31109a = new v.f(16);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ThreadPoolExecutor f31110b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f31111c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final v.g<String, ArrayList<s0.b<a>>> f31112d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Typeface f31113a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f31114b;

        public a(int i10) {
            this.f31113a = null;
            this.f31114b = i10;
        }

        @SuppressLint({"WrongConstant"})
        public a(Typeface typeface) {
            this.f31113a = typeface;
            this.f31114b = 0;
        }
    }

    static {
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, 10000, TimeUnit.MILLISECONDS, new LinkedBlockingDeque(), new k());
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        f31110b = threadPoolExecutor;
        f31111c = new Object();
        f31112d = new v.g();
    }

    public static String a(int i10, List list) {
        StringBuilder sb2 = new StringBuilder();
        for (int i11 = 0; i11 < list.size(); i11++) {
            sb2.append(((c) list.get(i11)).f31098g);
            sb2.append(aw.ky);
            sb2.append(i10);
            if (i11 < list.size() - 1) {
                sb2.append(w.aG);
            }
        }
        return sb2.toString();
    }

    public static a b(Context context, int i10, List list, String str) {
        int i11;
        Typeface typefaceB;
        v.f<String, Typeface> fVar = f31109a;
        c2.a.a("getFontSync");
        try {
            Typeface typeface = (Typeface) fVar.b(str);
            if (typeface != null) {
                a aVar = new a(typeface);
                Trace.endSection();
                return aVar;
            }
            try {
                i iVarA = b.a(context, list);
                List<j[]> list2 = iVarA.f31116b;
                int i12 = iVarA.f31115a;
                if (i12 == 0) {
                    j[] jVarArr = list2.get(0);
                    if (jVarArr == null || jVarArr.length == 0) {
                        i11 = 1;
                    } else {
                        int length = jVarArr.length;
                        int i13 = 0;
                        while (true) {
                            if (i13 >= length) {
                                i11 = 0;
                                break;
                            }
                            int i14 = jVarArr[i13].f31122f;
                            if (i14 != 0) {
                                if (i14 >= 0) {
                                    i11 = i14;
                                    break;
                                }
                                i11 = -3;
                                break;
                            }
                            i13++;
                        }
                    }
                } else {
                    if (i12 != 1) {
                        i11 = -3;
                        break;
                    }
                    i11 = -2;
                }
                if (i11 != 0) {
                    a aVar2 = new a(i11);
                    Trace.endSection();
                    return aVar2;
                }
                if (list2.size() <= 1 || Build.VERSION.SDK_INT < 29) {
                    j[] jVarArr2 = list2.get(0);
                    l0.m mVar = l0.f.f27043a;
                    c2.a.a("TypefaceCompat.createFromFontInfo");
                    try {
                        typefaceB = l0.f.f27043a.b(context, jVarArr2, i10);
                        Trace.endSection();
                    } catch (Throwable th2) {
                        Trace.endSection();
                        throw th2;
                    }
                } else {
                    l0.m mVar2 = l0.f.f27043a;
                    c2.a.a("TypefaceCompat.createFromFontInfoWithFallback");
                    try {
                        typefaceB = l0.f.f27043a.c(context, list2, i10);
                        Trace.endSection();
                    } catch (Throwable th3) {
                        Trace.endSection();
                        throw th3;
                    }
                }
                if (typefaceB == null) {
                    a aVar3 = new a(-3);
                    Trace.endSection();
                    return aVar3;
                }
                fVar.c(str, typefaceB);
                a aVar4 = new a(typefaceB);
                Trace.endSection();
                return aVar4;
            } catch (PackageManager.NameNotFoundException unused) {
                a aVar5 = new a(-1);
                Trace.endSection();
                return aVar5;
            }
        } catch (Throwable th4) {
            Trace.endSection();
            throw th4;
        }
    }
}
