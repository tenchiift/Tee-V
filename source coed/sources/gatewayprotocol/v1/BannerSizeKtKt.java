package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class BannerSizeKtKt {
    /* JADX INFO: renamed from: -initializebannerSize, reason: not valid java name */
    public static final AdRequestOuterClass.BannerSize m264initializebannerSize(l<? super BannerSizeKt.Dsl, r> lVar) {
        BannerSizeKt.Dsl dsl_create = BannerSizeKt.Dsl.Companion._create(AdRequestOuterClass.BannerSize.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final AdRequestOuterClass.BannerSize copy(AdRequestOuterClass.BannerSize bannerSize, l<? super BannerSizeKt.Dsl, r> lVar) {
        BannerSizeKt.Dsl dsl_create = BannerSizeKt.Dsl.Companion._create(bannerSize.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
