package l0;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.graphics.fonts.FontFamily;
import android.graphics.text.PositionedGlyphs;
import android.graphics.text.TextRunShaper;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Trace;
import android.text.TextUtils;
import android.util.Log;
import com.google.android.gms.common.api.internal.x;
import ha.d0;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.io.IOException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final m f27043a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final v.f<String, Typeface> f27044b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static Paint f27045c;

    public static class a extends a4.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public k0.h.d f27046a;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0050  */
    static {
        c2.a.a("TypefaceCompat static init");
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 31) {
            f27043a = new l();
        } else if (i10 >= 29) {
            f27043a = new k();
        } else if (i10 >= 28) {
            f27043a = new j();
        } else if (i10 >= 26) {
            f27043a = new i();
        } else if (i10 < 24) {
            f27043a = new g();
        } else {
            Method method = h.f27054c;
            if (method == null) {
                Log.w("TypefaceCompatApi24Impl", "Unable to collect necessary private methods.Fallback to legacy implementation.");
            }
            if (method != null) {
                f27043a = new h();
            } else {
                f27043a = new g();
            }
        }
        f27044b = new v.f(16);
        f27045c = null;
        Trace.endSection();
    }

    public static Typeface a(Context context, k0.f.a aVar, Resources resources, int i10, String str, int i11, int i12, k0.h.d dVar, boolean z10) {
        Typeface typefaceA;
        Typeface typefaceBuild;
        FontFamily fontFamilyBuild;
        int i13 = 2;
        int i14 = -3;
        if (aVar instanceof k0.f.d) {
            k0.f.d dVar2 = (k0.f.d) aVar;
            String str2 = dVar2.f26115d;
            typefaceA = null;
            int i15 = 1;
            if (TextUtils.isEmpty(str2) || (typefaceBuild = c(str2)) == null) {
                ArrayList arrayList = dVar2.f26112a;
                if (arrayList.size() != 1) {
                    if (Build.VERSION.SDK_INT >= 31) {
                        int i16 = 0;
                        while (true) {
                            if (i16 >= arrayList.size()) {
                                Typeface.CustomFallbackBuilder customFallbackBuilder = null;
                                int i17 = 0;
                                while (true) {
                                    if (i17 < arrayList.size()) {
                                        q0.c cVar = (q0.c) arrayList.get(i17);
                                        if (i17 == arrayList.size() - 1 && TextUtils.isEmpty(cVar.f31097f)) {
                                            customFallbackBuilder.setSystemFallback(cVar.f31096e);
                                        } else {
                                            String str3 = cVar.f31096e;
                                            String str4 = cVar.f31097f;
                                            Font fontD = d(c(str3));
                                            if (fontD == null) {
                                                Log.w("TypefaceCompat", "Unable identify the primary font for " + cVar.f31096e + ". Falling back to provider font.");
                                            } else {
                                                if (TextUtils.isEmpty(str4)) {
                                                    try {
                                                        fontFamilyBuild = new FontFamily.Builder(e.a(fontD).setFontVariationSettings(str4).build()).build();
                                                    } catch (IOException unused) {
                                                        Log.e("TypefaceCompat", "Failed to clone Font instance. Fall back to provider font.");
                                                    }
                                                } else {
                                                    fontFamilyBuild = new FontFamily.Builder(fontD).build();
                                                }
                                                if (customFallbackBuilder == null) {
                                                    customFallbackBuilder = new Typeface.CustomFallbackBuilder(fontFamilyBuild);
                                                } else {
                                                    customFallbackBuilder.addCustomFallback(fontFamilyBuild);
                                                }
                                                i17++;
                                            }
                                        }
                                    }
                                    typefaceBuild = customFallbackBuilder.build();
                                    break;
                                }
                            }
                            if (c(((q0.c) arrayList.get(i16)).f31096e) != null) {
                                i16++;
                            }
                            typefaceBuild = null;
                            break;
                        }
                    }
                    typefaceBuild = null;
                    break;
                }
                typefaceBuild = c(((q0.c) arrayList.get(0)).f31096e);
            }
            if (typefaceBuild != null) {
                if (dVar != null) {
                    new Handler(Looper.getMainLooper()).post(new com.applovin.impl.mediation.ads.f(i13, dVar, typefaceBuild));
                }
                f27044b.c(b(resources, i10, str, i11, i12), typefaceBuild);
                return typefaceBuild;
            }
            boolean z11 = !z10 ? dVar != null : dVar2.f26114c != 0;
            int i18 = z10 ? dVar2.f26113b : -1;
            Handler handler = new Handler(Looper.getMainLooper());
            a aVar2 = new a();
            aVar2.f27046a = dVar;
            ArrayList arrayList2 = dVar2.f26112a;
            q0.l lVar = new q0.l(handler);
            q0.a aVar3 = new q0.a(aVar2, lVar);
            if (!z11) {
                String strA = q0.h.a(i12, arrayList2);
                Typeface typeface = (Typeface) q0.h.f31109a.b(strA);
                if (typeface != null) {
                    lVar.execute(new d0(i15, aVar2, typeface));
                    typefaceA = typeface;
                } else {
                    q0.e eVar = new q0.e(aVar3);
                    synchronized (q0.h.f31111c) {
                        try {
                            v.g<String, ArrayList<s0.b<q0.h.a>>> gVar = q0.h.f31112d;
                            ArrayList arrayList3 = (ArrayList) gVar.get(strA);
                            if (arrayList3 != null) {
                                arrayList3.add(eVar);
                            } else {
                                ArrayList arrayList4 = new ArrayList();
                                arrayList4.add(eVar);
                                gVar.put(strA, arrayList4);
                                q0.f fVar = new q0.f(strA, context, arrayList2, i12);
                                ThreadPoolExecutor threadPoolExecutor = q0.h.f31110b;
                                q0.g gVar2 = new q0.g(strA);
                                Handler handler2 = Looper.myLooper() == null ? new Handler(Looper.getMainLooper()) : new Handler();
                                q0.m mVar = new q0.m();
                                mVar.f31125a = fVar;
                                mVar.f31126b = gVar2;
                                mVar.f31127c = handler2;
                                threadPoolExecutor.execute(mVar);
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                }
            } else {
                if (arrayList2.size() > 1) {
                    throw new IllegalArgumentException("Fallbacks with blocking fetches are not supported for performance reasons");
                }
                q0.c cVar2 = (q0.c) arrayList2.get(0);
                v.f<String, Typeface> fVar2 = q0.h.f31109a;
                ArrayList arrayList5 = new ArrayList(1);
                Object obj = new Object[]{cVar2}[0];
                Objects.requireNonNull(obj);
                arrayList5.add(obj);
                String strA2 = q0.h.a(i12, DesugarCollections.unmodifiableList(arrayList5));
                Typeface typeface2 = (Typeface) q0.h.f31109a.b(strA2);
                if (typeface2 != null) {
                    lVar.execute(new d0(i15, aVar2, typeface2));
                    typefaceA = typeface2;
                } else if (i18 == -1) {
                    Object[] objArr = {cVar2};
                    ArrayList arrayList6 = new ArrayList(1);
                    Object obj2 = objArr[0];
                    Objects.requireNonNull(obj2);
                    arrayList6.add(obj2);
                    q0.h.a aVarB = q0.h.b(context, i12, DesugarCollections.unmodifiableList(arrayList6), strA2);
                    aVar3.a(aVarB);
                    typefaceA = aVarB.f31113a;
                } else {
                    try {
                        try {
                            q0.h.a aVar4 = (q0.h.a) q0.h.f31110b.submit(new q0.d(strA2, context, cVar2, i12)).get(i18, TimeUnit.MILLISECONDS);
                            aVar3.a(aVar4);
                            typefaceA = aVar4.f31113a;
                        } catch (InterruptedException e10) {
                            throw e10;
                        } catch (ExecutionException e11) {
                            throw new RuntimeException(e11);
                        } catch (TimeoutException unused2) {
                            throw new InterruptedException("timeout");
                        }
                    } catch (InterruptedException unused3) {
                        aVar3.f31084b.execute(new x(i14, i15, aVar3.f31083a));
                    }
                }
            }
        } else {
            typefaceA = f27043a.a(context, (k0.f.b) aVar, resources, i12);
            if (dVar != null) {
                if (typefaceA != null) {
                    new Handler(Looper.getMainLooper()).post(new com.applovin.impl.mediation.ads.f(i13, dVar, typefaceA));
                } else {
                    dVar.a(-3);
                }
            }
        }
        if (typefaceA != null) {
            f27044b.c(b(resources, i10, str, i11, i12), typefaceA);
        }
        return typefaceA;
    }

    public static String b(Resources resources, int i10, String str, int i11, int i12) {
        return resources.getResourcePackageName(i10) + '-' + str + '-' + i11 + '-' + i10 + '-' + i12;
    }

    public static Typeface c(String str) {
        if (str != null && !str.isEmpty()) {
            Typeface typefaceCreate = Typeface.create(str, 0);
            Typeface typefaceCreate2 = Typeface.create(Typeface.DEFAULT, 0);
            if (typefaceCreate != null && !typefaceCreate.equals(typefaceCreate2)) {
                return typefaceCreate;
            }
        }
        return null;
    }

    public static Font d(Typeface typeface) {
        if (f27045c == null) {
            f27045c = new Paint();
        }
        f27045c.setTextSize(10.0f);
        f27045c.setTypeface(typeface);
        PositionedGlyphs positionedGlyphsShapeTextRun = TextRunShaper.shapeTextRun((CharSequence) " ", 0, 1, 0, 1, 0.0f, 0.0f, false, f27045c);
        if (positionedGlyphsShapeTextRun.glyphCount() == 0) {
            return null;
        }
        return positionedGlyphsShapeTextRun.getFont(0);
    }
}
