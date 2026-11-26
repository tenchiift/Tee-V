package com.applovin.impl.adview;

import android.content.Context;
import android.graphics.Typeface;
import android.os.Trace;
import com.applovin.impl.j0;
import com.google.android.exoplayer2.source.smoothstreaming.SsMediaSource;
import com.unity3d.ads.IUnityAdsTokenListener;
import java.io.IOException;
import java.lang.reflect.Method;
import java.nio.MappedByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f6218b;

    public /* synthetic */ p(Object obj, int i10) {
        this.f6217a = i10;
        this.f6218b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() throws IOException {
        switch (this.f6217a) {
            case 0:
                ((a) this.f6218b).p();
                return;
            case 1:
                ((j0) this.f6218b).a();
                return;
            case 2:
                ((IUnityAdsTokenListener) this.f6218b).onUnityAdsTokenReady(null);
                return;
            case 3:
                androidx.emoji2.text.g.b bVar = (androidx.emoji2.text.g.b) this.f6218b;
                synchronized (bVar.f2685d) {
                    try {
                        if (bVar.f2689h == null) {
                            return;
                        }
                        try {
                            q0.j jVarD = bVar.d();
                            int i10 = jVarD.f31122f;
                            if (i10 == 2) {
                                synchronized (bVar.f2685d) {
                                }
                            }
                            if (i10 != 0) {
                                throw new RuntimeException("fetchFonts result is not OK. (" + i10 + ")");
                            }
                            try {
                                Method method = p0.j.f30765b;
                                Trace.beginSection("EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface");
                                androidx.emoji2.text.g.a aVar = bVar.f2684c;
                                Context context = bVar.f2682a;
                                aVar.getClass();
                                q0.j[] jVarArr = {jVarD};
                                l0.m mVar = l0.f.f27043a;
                                c2.a.a("TypefaceCompat.createFromFontInfo");
                                try {
                                    Typeface typefaceB = l0.f.f27043a.b(context, jVarArr, 0);
                                    Trace.endSection();
                                    MappedByteBuffer mappedByteBufferE = l0.n.e(bVar.f2682a, jVarD.f31117a);
                                    if (mappedByteBufferE == null || typefaceB == null) {
                                        throw new RuntimeException("Unable to open file.");
                                    }
                                    try {
                                        Trace.beginSection("EmojiCompat.MetadataRepo.create");
                                        androidx.emoji2.text.h hVar = new androidx.emoji2.text.h(typefaceB, e1.f.a(mappedByteBufferE));
                                        Trace.endSection();
                                        Trace.endSection();
                                        synchronized (bVar.f2685d) {
                                            try {
                                                androidx.emoji2.text.d.i iVar = bVar.f2689h;
                                                if (iVar != null) {
                                                    iVar.b(hVar);
                                                }
                                            } catch (Throwable th2) {
                                                throw th2;
                                            }
                                            break;
                                        }
                                        bVar.b();
                                        return;
                                    } catch (Throwable th3) {
                                        Method method2 = p0.j.f30765b;
                                        Trace.endSection();
                                        throw th3;
                                    }
                                } catch (Throwable th4) {
                                    Trace.endSection();
                                    throw th4;
                                }
                            } catch (Throwable th5) {
                                Method method3 = p0.j.f30765b;
                                Trace.endSection();
                                throw th5;
                            }
                            break;
                        } catch (Throwable th6) {
                            synchronized (bVar.f2685d) {
                                try {
                                    androidx.emoji2.text.d.i iVar2 = bVar.f2689h;
                                    if (iVar2 != null) {
                                        iVar2.a(th6);
                                    }
                                    bVar.b();
                                    return;
                                } catch (Throwable th7) {
                                    throw th7;
                                }
                            }
                        }
                    } catch (Throwable th8) {
                        throw th8;
                    }
                }
            case 4:
                ((SsMediaSource) this.f6218b).w();
                return;
            default:
                androidx.profileinstaller.c.b((Context) this.f6218b, new t1.e(), androidx.profileinstaller.c.f3661a, false);
                return;
        }
    }
}
