###### Class kg.f0 (kg.f0)
.class public final synthetic Lkg/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/z0;

.field public final synthetic c:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Lkg/z0;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lkg/f0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/f0;->c:Lkg/k;

    iput-object p2, p0, Lkg/f0;->b:Lkg/z0;

    return-void
.end method

.method public synthetic constructor <init>(Lkg/z0;Lkg/k;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lkg/f0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/f0;->b:Lkg/z0;

    iput-object p2, p0, Lkg/f0;->c:Lkg/k;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/f0;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lkg/f0;->c:Lkg/k;

    iget-object v3, p0, Lkg/f0;->b:Lkg/z0;

    packed-switch v0, :pswitch_data_78

    iget-object v0, v3, Lkg/z0;->i:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v4

    xor-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    iget-object v0, v3, Lkg/z0;->o:Lpc/l;

    if-eqz v0, :cond_1f

    invoke-interface {v0, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    iget-object v0, v2, Lkg/k;->a:Landroid/app/Activity;

    instance-of v0, v0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v0, :cond_52

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lkg/v0$d;

    invoke-direct {v3, v2}, Lkg/v0$d;-><init>(Lkg/k;)V

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_47

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_52

    :cond_47
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_52
    :goto_52
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_55
    new-instance v0, Lsh/a3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13006d

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xe

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct {v0, v4, v6, v7, v5}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v4, v2, Lkg/k;->a:Landroid/app/Activity;

    new-instance v5, Lag/j;

    invoke-direct {v5, v1, v3, v2}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4, v7, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_55
    .end packed-switch
.end method
