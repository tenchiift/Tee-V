###### Class sh.s0 (sh.s0)
.class public final synthetic Lsh/s0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/s0;->a:I

    iput-object p1, p0, Lsh/s0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lsh/s0;->a:I

    iget-object v1, p0, Lsh/s0;->b:Lsh/q1;

    packed-switch v0, :pswitch_data_44

    iget-object v0, v1, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->x:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_10

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :goto_11
    new-instance v3, Lsh/t0;

    const/4 v4, 0x2

    invoke-direct {v3, v1, v4}, Lsh/t0;-><init>(Lsh/q1;I)V

    invoke-static {v0, v2, v3}, Llh/q;->d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1d
    invoke-virtual {v1}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_23
    iget-object v0, v1, Lsh/q1;->e:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lnh/u;->g()Z

    move-result v2

    iget-object v3, v0, Lnh/u;->b:Lng/e;

    iget-object v4, v0, Lnh/u;->d:Lng/h;

    sget-object v5, Lag/g0;->c:Lcc/n;

    sget-object v5, Lah/e2;->a:Lah/e2;

    new-instance v6, Lnh/r;

    invoke-direct {v6, v4, v3, v2, v1}, Lnh/r;-><init>(Lng/h;Lng/e;ZLandroid/app/Activity;)V

    invoke-static {v5, v6}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_23
        :pswitch_1d
    .end packed-switch
.end method
