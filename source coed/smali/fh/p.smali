###### Class fh.p (fh.p)
.class public final Lfh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lfh/p;->a:I

    iput-object p1, p0, Lfh/p;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lfh/p;->a:I

    iget-object v1, p0, Lfh/p;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_4e

    check-cast v1, Lwh/e;

    invoke-virtual {v1}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f
    sget-object v0, Lcg/l;->s:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v3

    if-eqz v3, :cond_1f

    iget-object v3, v3, Lcg/w;->c:Ljava/util/Map;

    if-nez v3, :cond_21

    :cond_1f
    sget-object v3, Ldc/v;->a:Ldc/v;

    :cond_21
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    check-cast v1, Ljava/lang/String;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    const/16 v3, 0x3e8

    int-to-long v7, v3

    div-long/2addr v5, v7

    long-to-int v3, v5

    const v5, 0x60e7470a

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcg/w;

    const/16 v3, 0xb

    invoke-direct {v1, v2, v4, v2, v3}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v0, v1}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
