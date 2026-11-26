package gatewayprotocol.v1;

import com.google.protobuf.kotlin.DslList;
import com.google.protobuf.kotlin.DslProxy;
import kotlin.jvm.internal.g;

/* JADX INFO: loaded from: classes3.dex */
public final class CampaignStateKt {
    public static final CampaignStateKt INSTANCE = new CampaignStateKt();

    public static final class Dsl {
        public static final Companion Companion = new Companion(null);
        private final CampaignStateOuterClass.CampaignState.Builder _builder;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(g gVar) {
                this();
            }

            public final /* synthetic */ Dsl _create(CampaignStateOuterClass.CampaignState.Builder builder) {
                return new Dsl(builder, null);
            }
        }

        public static final class LoadedCampaignsProxy extends DslProxy {
            private LoadedCampaignsProxy() {
            }
        }

        public static final class ShownCampaignsProxy extends DslProxy {
            private ShownCampaignsProxy() {
            }
        }

        private Dsl(CampaignStateOuterClass.CampaignState.Builder builder) {
            this._builder = builder;
        }

        public /* synthetic */ Dsl(CampaignStateOuterClass.CampaignState.Builder builder, g gVar) {
            this(builder);
        }

        public final /* synthetic */ CampaignStateOuterClass.CampaignState _build() {
            return this._builder.build();
        }

        /* JADX INFO: renamed from: addAllLoadedCampaigns, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllLoadedCampaigns(DslList dslList, Iterable iterable) {
            this._builder.addAllLoadedCampaigns(iterable);
        }

        /* JADX INFO: renamed from: addAllShownCampaigns, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignAllShownCampaigns(DslList dslList, Iterable iterable) {
            this._builder.addAllShownCampaigns(iterable);
        }

        /* JADX INFO: renamed from: addLoadedCampaigns, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignLoadedCampaigns(DslList dslList, CampaignStateOuterClass.Campaign campaign) {
            this._builder.addLoadedCampaigns(campaign);
        }

        /* JADX INFO: renamed from: addShownCampaigns, reason: merged with bridge method [inline-methods] */
        public final /* synthetic */ void plusAssignShownCampaigns(DslList dslList, CampaignStateOuterClass.Campaign campaign) {
            this._builder.addShownCampaigns(campaign);
        }

        public final /* synthetic */ void clearLoadedCampaigns(DslList dslList) {
            this._builder.clearLoadedCampaigns();
        }

        public final /* synthetic */ void clearShownCampaigns(DslList dslList) {
            this._builder.clearShownCampaigns();
        }

        public final /* synthetic */ DslList getLoadedCampaigns() {
            return new DslList(this._builder.getLoadedCampaignsList());
        }

        public final /* synthetic */ DslList getShownCampaigns() {
            return new DslList(this._builder.getShownCampaignsList());
        }

        public final /* synthetic */ void setLoadedCampaigns(DslList dslList, int i10, CampaignStateOuterClass.Campaign campaign) {
            this._builder.setLoadedCampaigns(i10, campaign);
        }

        public final /* synthetic */ void setShownCampaigns(DslList dslList, int i10, CampaignStateOuterClass.Campaign campaign) {
            this._builder.setShownCampaigns(i10, campaign);
        }
    }

    private CampaignStateKt() {
    }
}
