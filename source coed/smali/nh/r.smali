###### Class nh.r (nh.r)
.class public final synthetic Lnh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lng/h;Lng/e;ZLandroid/app/Activity;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Lnh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/r;->c:Ljava/lang/Object;

    iput-object p2, p0, Lnh/r;->d:Ljava/lang/Object;

    iput-boolean p3, p0, Lnh/r;->b:Z

    iput-object p4, p0, Lnh/r;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Lnh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/r;->c:Ljava/lang/Object;

    iput-boolean p2, p0, Lnh/r;->b:Z

    iput-object p3, p0, Lnh/r;->d:Ljava/lang/Object;

    iput-object p4, p0, Lnh/r;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lnh/r;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lnh/r;->e:Ljava/lang/Object;

    iget-object v4, p0, Lnh/r;->d:Ljava/lang/Object;

    iget-object v5, p0, Lnh/r;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_cc

    check-cast v5, Lwh/k0;

    check-cast v4, Ljava/lang/String;

    check-cast v3, Ljava/lang/String;

    new-instance v0, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1303e5

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x5a100000000L

    sget-object v9, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v7, 0x6

    invoke-direct {v0, v6, v2, v1, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, v5, Lwh/k0;->a:Landroid/app/Activity;

    new-instance v2, Lch/f;

    const/16 v6, 0x11

    invoke-direct {v2, v5, v6}, Lch/f;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lwh/g0;

    iget-boolean v7, p0, Lnh/r;->b:Z

    invoke-direct {v6, v5, v7, v4, v3}, Lwh/g0;-><init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2, v6}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_46
    check-cast v5, Lng/h;

    move-object v7, v4

    check-cast v7, Lng/e;

    check-cast v3, Landroid/app/Activity;

    sget-object v0, Log/a0;->a:Log/a0;

    iget v0, v7, Lng/e;->m:I

    invoke-static {v0, v2}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v0

    iget-boolean v4, p0, Lnh/r;->b:Z

    if-eqz v4, :cond_79

    if-nez v5, :cond_6a

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    const-wide/16 v9, 0x0

    const/4 v11, 0x4

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v5

    :cond_6a
    invoke-static {v7}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v0

    if-eqz v0, :cond_74

    invoke-virtual {v0, v7}, Log/m;->f(Lng/e;)Ljava/lang/String;

    move-result-object v1

    :cond_74
    invoke-static {}, Log/b0;->g()V

    :goto_77
    move-object v8, v1

    goto :goto_8b

    :cond_79
    if-eqz v0, :cond_87

    iget-object v0, v0, Log/a0$a;->j:Log/m;

    if-eqz v0, :cond_80

    goto :goto_81

    :cond_80
    move-object v0, v1

    :goto_81
    if-eqz v0, :cond_87

    invoke-virtual {v0, v7, v5, v2}, Log/m;->m(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object v1

    :cond_87
    invoke-static {}, Log/b0;->d()V

    goto :goto_77

    :goto_8b
    if-eqz v5, :cond_96

    invoke-virtual {v5}, Lng/h;->r()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_94

    goto :goto_96

    :cond_94
    :goto_94
    move-object v10, v0

    goto :goto_99

    :cond_96
    :goto_96
    iget-object v0, v7, Lng/e;->c:Ljava/lang/String;

    goto :goto_94

    :goto_99
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v6, Lnh/t;

    move-object v9, v3

    move v11, v4

    invoke-direct/range {v6 .. v11}, Lnh/t;-><init>(Lng/e;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Z)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_bd

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c8

    :cond_bd
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v6, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_c8
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_cc
    .packed-switch 0x0
        :pswitch_46
    .end packed-switch
.end method

###### Class wh.g0 (wh.g0)
.class public final synthetic Lwh/g0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lwh/k0;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lwh/k0;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/g0;->a:Lwh/k0;

    iput-boolean p2, p0, Lwh/g0;->b:Z

    iput-object p3, p0, Lwh/g0;->c:Ljava/lang/String;

    iput-object p4, p0, Lwh/g0;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x59d00000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lwh/g0;->a:Lwh/k0;

    iget-object v1, p0, Lwh/g0;->c:Ljava/lang/String;

    iget-object v2, p0, Lwh/g0;->d:Ljava/lang/String;

    iget-boolean v3, p0, Lwh/g0;->b:Z

    invoke-virtual {v0, v1, p1, v2, v3}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
