package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class HeaderBiddingAdMarkupKtKt {
    /* JADX INFO: renamed from: -initializeheaderBiddingAdMarkup, reason: not valid java name */
    public static final HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup m284initializeheaderBiddingAdMarkup(l<? super HeaderBiddingAdMarkupKt.Dsl, r> lVar) {
        HeaderBiddingAdMarkupKt.Dsl dsl_create = HeaderBiddingAdMarkupKt.Dsl.Companion._create(HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup copy(HeaderBiddingAdMarkupOuterClass.HeaderBiddingAdMarkup headerBiddingAdMarkup, l<? super HeaderBiddingAdMarkupKt.Dsl, r> lVar) {
        HeaderBiddingAdMarkupKt.Dsl dsl_create = HeaderBiddingAdMarkupKt.Dsl.Companion._create(headerBiddingAdMarkup.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
