###### Class com.applovin.mediation.MaxSegmentCollection (com.applovin.mediation.MaxSegmentCollection)
.class public abstract Lcom/applovin/mediation/MaxSegmentCollection;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/applovin/mediation/MaxSegmentCollection$Builder;
    .registers 1

    new-instance v0, Lcom/applovin/impl/mediation/MaxSegmentCollectionImpl$BuilderImpl;

    invoke-direct {v0}, Lcom/applovin/impl/mediation/MaxSegmentCollectionImpl$BuilderImpl;-><init>()V

    return-object v0
.end method


# virtual methods
.method public abstract getSegments()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/applovin/mediation/MaxSegment;",
            ">;"
        }
    .end annotation
.end method

###### Class com.applovin.mediation.MaxSegmentCollection.Builder (com.applovin.mediation.MaxSegmentCollection$Builder)
.class public interface abstract Lcom/applovin/mediation/MaxSegmentCollection$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Builder"
.end annotation


# virtual methods
.method public abstract addSegment(Lcom/applovin/mediation/MaxSegment;)Lcom/applovin/mediation/MaxSegmentCollection$Builder;
.end method

.method public abstract build()Lcom/applovin/mediation/MaxSegmentCollection;
.end method
