package gatewayprotocol.v1;

import cc.r;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class AdRevenueDataKtKt {
    /* JADX INFO: renamed from: -initializeadRevenueData, reason: not valid java name */
    public static final AdRevenueEventRequestOuterClass.AdRevenueData m259initializeadRevenueData(l<? super AdRevenueDataKt.Dsl, r> lVar) {
        AdRevenueDataKt.Dsl dsl_create = AdRevenueDataKt.Dsl.Companion._create(AdRevenueEventRequestOuterClass.AdRevenueData.newBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }

    public static final AdRevenueEventRequestOuterClass.AdRevenueData copy(AdRevenueEventRequestOuterClass.AdRevenueData adRevenueData, l<? super AdRevenueDataKt.Dsl, r> lVar) {
        AdRevenueDataKt.Dsl dsl_create = AdRevenueDataKt.Dsl.Companion._create(adRevenueData.toBuilder());
        lVar.invoke(dsl_create);
        return dsl_create._build();
    }
}
