###### Class com.applovin.impl.c8 (com.applovin.impl.c8)
.class public abstract Lcom/applovin/impl/c8;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-string v4, "complete"

    const-string v5, "progress"

    const-string v0, "start"

    const-string v1, "firstQuartile"

    const-string v2, "midpoint"

    const-string v3, "thirdQuartile"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/c8;->a:[Ljava/lang/String;

    return-void
.end method
