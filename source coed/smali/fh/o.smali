###### Class fh.o (fh.o)
.class public final synthetic Lfh/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:Lpc/l;


# direct methods
.method public synthetic constructor <init>(IJLpc/l;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lfh/o;->a:I

    iput-wide p2, p0, Lfh/o;->b:J

    iput-object p4, p0, Lfh/o;->c:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lfh/o;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcg/l;->s:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_2b

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    if-eqz v1, :cond_2b

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2b

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    const v2, 0x60e7470a

    add-int/2addr v2, v1

    iget-wide v3, p0, Lfh/o;->b:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gtz v1, :cond_3d

    if-lez v2, :cond_3d

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_3d
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v1, v1, v7

    double-to-long v1, v1

    add-long/2addr v1, v3

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v3, v7

    cmp-long v7, v1, v3

    if-gez v7, :cond_84

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lfh/r;

    iget-object v4, p0, Lfh/o;->c:Lpc/l;

    invoke-direct {v3, v0, v4}, Lfh/r;-><init>(Ljava/lang/String;Lpc/l;)V

    cmp-long v0, v1, v5

    if-gtz v0, :cond_79

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_84

    :cond_79
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_84
    :goto_84
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
