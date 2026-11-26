package androidx.transition;

import android.media.AudioFocusRequest;
import android.net.Uri;
import androidx.activity.result.ActivityResult;
import com.applovin.impl.j5;
import com.google.android.gms.internal.cast.x5;
import com.unity3d.ads.adplayer.FullScreenWebViewDisplay;
import d7.g0;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.Map;
import v5.c0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements g.InterfaceC0040g, q.a, g.a, d7.o.a, l5.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4148a;

    public /* synthetic */ j(int i10) {
        this.f4148a = i10;
    }

    public /* synthetic */ j(d5.b.a aVar, int i10, int i11) {
        this.f4148a = 8;
    }

    public static int d(int i10, int i11, int i12, int i13) {
        return x5.a(i10) + i11 + i12 + i13;
    }

    public static /* bridge */ /* synthetic */ Class f() {
        return BasicFileAttributes.class;
    }

    public static String g(StringBuilder sb2, String str, String str2, String str3, String str4) {
        sb2.append(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
        return sb2.toString();
    }

    public static /* bridge */ /* synthetic */ boolean h(Object obj) {
        return obj instanceof AudioFocusRequest;
    }

    @Override // g.a
    public void a(Object obj) {
        FullScreenWebViewDisplay.startForResult$lambda$7((ActivityResult) obj);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return com.applovin.impl.sdk.ad.b.l((j5) obj);
    }

    @Override // l5.l
    public l5.h[] b(Uri uri, Map map) {
        return new c0[]{new c0(1, new g0(0L), new v5.g(0))};
    }

    @Override // androidx.transition.g.InterfaceC0040g
    public void c(g.f fVar, g gVar, boolean z10) {
        fVar.d();
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f4148a) {
            case 7:
                bVar.q0();
                bVar.W();
                bVar.p();
                break;
            default:
                bVar.l();
                break;
        }
    }
}
