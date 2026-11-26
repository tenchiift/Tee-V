package z2;

import ah.l4;
import android.graphics.ColorSpace;
import android.graphics.ImageDecoder;
import android.graphics.drawable.AnimatedImageDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.Size;
import java.io.IOException;
import java.nio.ByteBuffer;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.w;
import vd.c0;
import vd.z;

/* JADX INFO: loaded from: classes.dex */
public final class p implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final r f37315a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.l f37316b;

    public static final class a implements f.a {
        @Override // z2.f.a
        public final f a(c3.m mVar, h3.l lVar) {
            vd.g gVarH = mVar.f4742a.h();
            if (!gVarH.M(0L, n.f37305b) && !gVarH.M(0L, n.f37304a) && (!gVarH.M(0L, n.f37306c) || !gVarH.M(8L, n.f37307d) || !gVarH.M(12L, n.f37308e) || !gVarH.request(17L) || ((byte) (gVarH.getBuffer().i(16L) & 2)) <= 0)) {
                if (Build.VERSION.SDK_INT < 30 || !gVarH.M(4L, n.f37309f)) {
                    return null;
                }
                if (!gVarH.M(8L, n.f37310g) && !gVarH.M(8L, n.f37311h) && !gVarH.M(8L, n.f37312i)) {
                    return null;
                }
            }
            return new p(mVar.f4742a, lVar);
        }

        public final boolean equals(Object obj) {
            return obj instanceof a;
        }

        public final int hashCode() {
            return a.class.hashCode();
        }
    }

    @ic.e(c = "coil.decode.ImageDecoderDecoder", f = "ImageDecoderDecoder.kt", l = {50, 90}, m = "decode")
    public static final class b extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f37317a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public w f37318b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public /* synthetic */ Object f37319c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f37321e;

        public b(ic.c cVar) {
            super(cVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f37319c = obj;
            this.f37321e |= Integer.MIN_VALUE;
            return p.this.a(this);
        }
    }

    public static final class c implements ImageDecoder.OnHeaderDecodedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ a0 f37322a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p f37323b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ w f37324c;

        public c(a0 a0Var, p pVar, w wVar) {
            this.f37322a = a0Var;
            this.f37323b = pVar;
            this.f37324c = wVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // android.graphics.ImageDecoder.OnHeaderDecodedListener
        public final void onHeaderDecoded(ImageDecoder imageDecoder, ImageDecoder.ImageInfo imageInfo, ImageDecoder.Source source) {
            this.f37322a.f27018a = imageDecoder;
            Size size = imageInfo.getSize();
            int width = size.getWidth();
            int height = size.getHeight();
            h3.l lVar = this.f37323b.f37316b;
            i3.g gVar = lVar.f23789d;
            i3.f fVar = lVar.f23790e;
            i3.g gVar2 = i3.g.f24197c;
            int iB = kotlin.jvm.internal.l.a(gVar, gVar2) ? width : m3.c.b(gVar.f24198a, fVar);
            h3.l lVar2 = this.f37323b.f37316b;
            i3.g gVar3 = lVar2.f23789d;
            int iB2 = kotlin.jvm.internal.l.a(gVar3, gVar2) ? height : m3.c.b(gVar3.f24199b, lVar2.f23790e);
            if (width > 0 && height > 0 && (width != iB || height != iB2)) {
                double dG = a4.c.g(width, height, iB, iB2, this.f37323b.f37316b.f23790e);
                w wVar = this.f37324c;
                boolean z10 = dG < 1.0d;
                wVar.f27027a = z10;
                if (z10 || !this.f37323b.f37316b.f23791f) {
                    imageDecoder.setTargetSize(a4.b.l(((double) width) * dG), a4.b.l(dG * ((double) height)));
                }
            }
            h3.l lVar3 = this.f37323b.f37316b;
            imageDecoder.setAllocator(m3.c.a(lVar3.f23787b) ? 3 : 1);
            imageDecoder.setMemorySizePolicy(!lVar3.f23792g ? 1 : 0);
            ColorSpace colorSpace = lVar3.f23788c;
            if (colorSpace != null) {
                imageDecoder.setTargetColorSpace(colorSpace);
            }
            imageDecoder.setUnpremultipliedRequired(!lVar3.f23793h);
            lVar3.f23796l.f23801a.get("coil#animated_transformation");
            imageDecoder.setPostProcessor(null);
        }
    }

    public p(r rVar, h3.l lVar) {
        this.f37315a = rVar;
        this.f37316b = lVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static Drawable b(p pVar, w wVar) throws IOException {
        a0 a0Var = new a0();
        r tVar = pVar.f37315a;
        vd.g gVarH = tVar.h();
        if (gVarH.M(0L, n.f37305b) || gVarH.M(0L, n.f37304a)) {
            tVar = new t(new c0(new m(tVar.h())), new rh.v(pVar.f37316b.f23786a, 1), null);
        }
        try {
            return ImageDecoder.decodeDrawable(pVar.c(tVar), new c(a0Var, pVar, wVar));
        } finally {
            ImageDecoder imageDecoder = (ImageDecoder) a0Var.f27018a;
            if (imageDecoder != null) {
                imageDecoder.close();
            }
            tVar.close();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // z2.f
    public final Object a(gc.d<? super e> dVar) {
        b bVar;
        w wVar;
        p pVar;
        w wVar2;
        if (dVar instanceof b) {
            bVar = (b) dVar;
            int i10 = bVar.f37321e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.f37321e = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b((ic.c) dVar);
            }
        } else {
            bVar = new b((ic.c) dVar);
        }
        Object objD = bVar.f37319c;
        int i11 = bVar.f37321e;
        hc.a aVar = hc.a.f23978a;
        if (i11 != 0) {
            if (i11 == 1) {
                wVar = bVar.f37318b;
                pVar = (p) bVar.f37317a;
                cc.l.a(objD);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                wVar2 = (w) bVar.f37317a;
                cc.l.a(objD);
            }
            return new e((Drawable) objD, wVar2.f27027a);
        }
        cc.l.a(objD);
        w wVar3 = new w();
        l4 l4Var = new l4(12, this, wVar3);
        bVar.f37317a = this;
        bVar.f37318b = wVar3;
        bVar.f37321e = 1;
        Object objE = h3.k.e(l4Var, bVar);
        if (objE != aVar) {
            wVar = wVar3;
            objD = objE;
            pVar = this;
        }
        return aVar;
        bVar.f37317a = wVar;
        bVar.f37318b = null;
        bVar.f37321e = 2;
        objD = pVar.d((Drawable) objD, bVar);
        if (objD != aVar) {
            wVar2 = wVar;
            return new e((Drawable) objD, wVar2.f27027a);
        }
        return aVar;
    }

    public final ImageDecoder.Source c(r rVar) {
        z zVarB = rVar.b();
        if (zVarB != null) {
            return ImageDecoder.createSource(zVarB.toFile());
        }
        r.a aVarD = rVar.d();
        boolean z10 = aVarD instanceof z2.a;
        h3.l lVar = this.f37316b;
        if (z10) {
            return ImageDecoder.createSource(lVar.f23786a.getAssets(), ((z2.a) aVarD).f37266a);
        }
        if (aVarD instanceof z2.c) {
            return ImageDecoder.createSource(lVar.f23786a.getContentResolver(), ((z2.c) aVarD).f37279a);
        }
        if (aVarD instanceof s) {
            s sVar = (s) aVarD;
            if (kotlin.jvm.internal.l.a(sVar.f37328a, lVar.f23786a.getPackageName())) {
                return ImageDecoder.createSource(lVar.f23786a.getResources(), sVar.f37329b);
            }
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 31) {
            return ImageDecoder.createSource(rVar.h().readByteArray());
        }
        return i10 == 30 ? ImageDecoder.createSource(ByteBuffer.wrap(rVar.h().readByteArray())) : ImageDecoder.createSource(rVar.a().toFile());
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Drawable d(Drawable drawable, ic.c cVar) {
        q qVar;
        p pVar;
        if (cVar instanceof q) {
            qVar = (q) cVar;
            int i10 = qVar.f37327c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                qVar.f37327c = i10 - Integer.MIN_VALUE;
            } else {
                qVar = new q(this, cVar);
            }
        } else {
            qVar = new q(this, cVar);
        }
        Object obj = qVar.f37325a;
        int i11 = qVar.f37327c;
        if (i11 == 0) {
            cc.l.a(obj);
            if (!(drawable instanceof AnimatedImageDrawable)) {
                return drawable;
            }
            h3.l lVar = this.f37316b;
            h3.m mVar = lVar.f23796l;
            h3.m mVar2 = lVar.f23796l;
            mVar.f23801a.get("coil#repeat_count");
            ((AnimatedImageDrawable) drawable).setRepeatCount(-1);
            mVar2.f23801a.get("coil#animation_start_callback");
            mVar2.f23801a.get("coil#animation_end_callback");
            pVar = this;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            drawable = null;
            pVar = null;
        }
        return new b3.c(drawable, pVar.f37316b.f23790e);
    }
}
