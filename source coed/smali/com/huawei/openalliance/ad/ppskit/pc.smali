###### Class com.huawei.openalliance.ad.ppskit.pc (com.huawei.openalliance.ad.ppskit.pc)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/pc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/pj;


# instance fields
.field private a:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/pc;->a:J

    return-wide v0
.end method

.method public a(ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/ow;)Landroid/util/Pair;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/io/InputStream;",
            "J",
            "Lcom/huawei/openalliance/ad/ppskit/ow;",
            ")",
            "Landroid/util/Pair<",
            "TR;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/pc;->a:J

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pc;->a(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p5, :cond_13

    invoke-interface {p5, p2}, Lcom/huawei/openalliance/ad/ppskit/ow;->a(Ljava/lang/Object;)V

    :cond_13
    new-instance p3, Landroid/util/Pair;

    invoke-direct {p3, p2, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p3
.end method

.method public abstract a(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TR;"
        }
    .end annotation
.end method
