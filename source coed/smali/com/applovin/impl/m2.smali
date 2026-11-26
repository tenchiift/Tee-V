###### Class com.applovin.impl.m2 (com.applovin.impl.m2)
.class public abstract Lcom/applovin/impl/m2;
.super Ljava/lang/Object;


# static fields
.field private static a:Z


# direct methods
.method public static a()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/applovin/impl/m2;->a:Z

    return-void
.end method

.method private static synthetic a(Lcom/applovin/impl/sdk/l;)V
    .registers 3

    sget-boolean v0, Lcom/applovin/impl/m2;->a:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object p0

    sget-object v0, Lcom/applovin/impl/f2;->b1:Lcom/applovin/impl/f2;

    const-string v1, "no_ads_loaded"

    invoke-virtual {p0, v0, v1}, Lcom/applovin/impl/g2;->a(Lcom/applovin/impl/f2;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Lcom/applovin/impl/sdk/l;)V
    .registers 7

    sget-object v0, Lcom/applovin/impl/t3;->z8:Lcom/applovin/impl/z4;

    invoke-virtual {p0, v0}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_13

    return-void

    :cond_13
    invoke-virtual {p0}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object v1

    new-instance v2, Lcom/applovin/impl/u6;

    new-instance v3, Landroidx/mediarouter/media/b0;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v4}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    const-string v5, "submitIntegrationErrorReport"

    invoke-direct {v2, p0, v4, v5, v3}, Lcom/applovin/impl/u6;-><init>(Lcom/applovin/impl/sdk/l;ZLjava/lang/String;Ljava/lang/Runnable;)V

    sget-object p0, Lcom/applovin/impl/f6$b;->e:Lcom/applovin/impl/f6$b;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    invoke-virtual {v1, v2, p0, v3, v4}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    return-void
.end method

.method public static synthetic c(Lcom/applovin/impl/sdk/l;)V
    .registers 1

    invoke-static {p0}, Lcom/applovin/impl/m2;->a(Lcom/applovin/impl/sdk/l;)V

    return-void
.end method
