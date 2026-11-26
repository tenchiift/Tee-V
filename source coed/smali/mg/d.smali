###### Class mg.d (mg.d)
.class public final synthetic Lmg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lmg/n;

.field public final synthetic b:Lsh/x;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lmg/h;


# direct methods
.method public synthetic constructor <init>(Lmg/n;Lsh/x;Landroid/app/Activity;Lmg/h;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/d;->a:Lmg/n;

    iput-object p2, p0, Lmg/d;->b:Lsh/x;

    iput-object p3, p0, Lmg/d;->c:Landroid/app/Activity;

    iput-object p4, p0, Lmg/d;->d:Lmg/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    new-instance v0, Lmg/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lmg/d;->a:Lmg/n;

    invoke-virtual {v0, v1}, Lmg/r;->c(Lmg/n;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lmg/d;->b:Lsh/x;

    iget-object v2, p0, Lmg/d;->c:Landroid/app/Activity;

    iget-object v3, p0, Lmg/d;->d:Lmg/h;

    const/4 v4, 0x0

    if-nez v0, :cond_51

    invoke-virtual {v1}, Lsh/x;->b()V

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1303a8

    invoke-static {v0, v2, v4}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lmg/i;

    invoke-direct {v2, v3}, Lmg/i;-><init>(Lmg/h;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_43

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4e

    :cond_43
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4e
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_51
    iget-boolean v5, v3, Lmg/h;->b:Z

    if-eqz v5, :cond_9d

    new-instance v5, Lch/o;

    invoke-direct {v5}, Lch/o;-><init>()V

    new-instance v5, Lfh/f;

    const/4 v6, 0x3

    invoke-direct {v5, v3, v2, v1, v6}, Lfh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-wide v1, 0x830c00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x831100000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x831400000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x832100000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Lzf/a;

    const/4 v3, 0x1

    invoke-direct {v2, v4, v1, v0, v3}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v0, Lch/k;

    const/4 v1, 0x0

    invoke-direct {v0, v5, v1}, Lch/k;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lah/s4;

    invoke-direct {v1, v5, v3}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v0, v1}, Lch/o;->a(Lzf/a;Lpc/p;Lpc/l;)V

    goto :goto_b2

    :cond_9d
    iget-boolean v5, v3, Lmg/h;->c:Z

    if-eqz v5, :cond_af

    sget-object v5, Lbg/f;->a:Lbg/f;

    iget-object v5, v3, Lmg/h;->d:Ljava/lang/String;

    if-nez v5, :cond_a9

    const-string v5, ""

    :cond_a9
    const/16 v6, 0x38

    invoke-static {v5, v0, v6, v4}, Lbg/f;->c(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)Ljava/lang/String;

    move-result-object v4

    :cond_af
    invoke-virtual {v3, v2, v4, v1}, Lmg/h;->d(Landroid/app/Activity;Ljava/lang/String;Lsh/x;)V

    :goto_b2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
