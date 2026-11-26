###### Class vh.t0 (vh.t0)
.class public final synthetic Lvh/t0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lcg/w;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lcg/w;Ljava/lang/String;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/t0;->a:Lcg/w;

    iput-object p2, p0, Lvh/t0;->b:Ljava/lang/String;

    iput-object p3, p0, Lvh/t0;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    const-wide v0, 0xba600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0xbac00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v0, 0xbb400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x1

    new-array v0, v0, [Lcc/j;

    const/4 v3, 0x0

    aput-object v1, v0, v3

    invoke-static {v0}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v0

    const/4 v1, 0x0

    if-nez p2, :cond_4c

    iget-object p2, p0, Lvh/t0;->a:Lcg/w;

    if-eqz p2, :cond_4b

    iget-object p2, p2, Lcg/w;->c:Ljava/util/Map;

    if-eqz p2, :cond_4b

    const-wide v3, 0xbb700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_4c

    :cond_4b
    move-object p2, v1

    :cond_4c
    :goto_4c
    if-eqz p2, :cond_5a

    const-wide v3, 0xbbe00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5a
    sget-object v2, Lcg/l;->k:Lcg/l;

    new-instance v3, Lcg/w;

    const/16 v4, 0xb

    invoke-direct {v3, v1, v0, v1, v4}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v2, v3}, Lcg/l;->a(Lcg/w;)V

    iget-object v0, p0, Lvh/t0;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lvh/v0;

    iget-object v3, p0, Lvh/t0;->c:Lpc/a;

    invoke-direct {v2, v3}, Lvh/v0;-><init>(Lpc/a;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_90

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9b

    :cond_90
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_9b
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lch/m;

    invoke-direct {v0, p1, p2}, Lch/m;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_a5
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
