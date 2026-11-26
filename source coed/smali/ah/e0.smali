###### Class ah.e0 (ah.e0)
.class public final synthetic Lah/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lah/i0;Z)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lah/e0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/e0;->c:Ljava/lang/Object;

    iput-boolean p2, p0, Lah/e0;->b:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLng/c;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lah/e0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lah/e0;->b:Z

    iput-object p2, p0, Lah/e0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/e0;->a:I

    iget-object v1, p0, Lah/e0;->c:Ljava/lang/Object;

    iget-boolean v2, p0, Lah/e0;->b:Z

    packed-switch v0, :pswitch_data_aa

    check-cast v1, Lng/c;

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    if-nez v2, :cond_28

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    const-wide v3, 0x722700000000L    # 6.2011082999378E-310

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_40

    :cond_28
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const-wide v2, 0x722b00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, ""

    invoke-static {v0, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_43
    check-cast v1, Lah/i0;

    iget-object v0, v1, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_51

    goto :goto_98

    :cond_51
    invoke-virtual {v0}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_59
    :goto_59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    const-string v6, "type"

    invoke-virtual {v5, v6}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "radio"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7a

    goto :goto_59

    :cond_7a
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->f:Lng/c;

    if-eqz v5, :cond_87

    iget-object v5, v5, Lng/c;->a:Log/i;

    goto :goto_88

    :cond_87
    const/4 v5, 0x0

    :goto_88
    sget-object v6, Log/i;->p:Log/i;

    if-ne v5, v6, :cond_8d

    goto :goto_59

    :cond_8d
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    iget-boolean v3, v3, Lng/e;->n:Z

    if-eqz v3, :cond_59

    const/4 v4, 0x1

    :cond_98
    :goto_98
    iput-boolean v4, v1, Lah/i0;->d:Z

    if-eqz v2, :cond_a7

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lah/i0;->e:J

    :cond_a7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_43
    .end packed-switch
.end method
