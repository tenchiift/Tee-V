###### Class studio.scillarium.ottnavigator.b (studio.scillarium.ottnavigator.b)
.class public abstract Lstudio/scillarium/ottnavigator/b;
.super Landroid/app/Application;

# interfaces
.implements Lag/b0;
.implements Lxh/a;


# static fields
.field public static g:Lstudio/scillarium/ottnavigator/b;

.field public static final h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:Ldh/j;

.field public b:Z

.field public c:Z

.field public d:Lag/c;

.field public final e:Lcc/n;

.field public f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    new-instance v0, Lah/s3;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lah/s3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/b;->e:Lcc/n;

    const-wide v0, 0x1a8500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sput-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;)V
    .registers 5

    const-wide v0, 0x192000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/b;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 5

    const-wide v0, 0x18cb00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lvh/z;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v2, Lkg/g3;->m1:Lkg/g3;

    iget-object v2, v2, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_21

    goto :goto_22

    :cond_21
    move-object v0, v1

    :goto_22
    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lvh/z;->a(Landroid/content/Context;Ljava/lang/String;Z)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public final c(Landroid/content/Context;Z)V
    .registers 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/b;->c:Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/4 v1, 0x0

    sput-object v1, Lah/e2;->j:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/16 v1, 0x8

    if-eqz p2, :cond_42

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_42

    sget-object p2, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    check-cast p1, Landroid/app/Activity;

    const-wide v2, 0x125000000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p2, Lag/g0;->c:Lcc/n;

    new-instance p2, Landroid/content/Intent;

    const-class v2, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {p2, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x14000000

    invoke-virtual {p2, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Landroidx/appcompat/widget/y0;

    invoke-direct {p2, v0, v1}, Landroidx/appcompat/widget/y0;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_42
    sget-object p1, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-object p1, Lag/g0;->c:Lcc/n;

    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Landroidx/appcompat/widget/y0;

    invoke-direct {p2, v0, v1}, Landroidx/appcompat/widget/y0;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public d()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Luc/f;

    const/16 v1, 0x9

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Luc/d;-><init>(III)V

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public abstract e()Ljava/lang/String;
.end method

.method public abstract f()Ljava/lang/String;
.end method

.method public abstract g()[I
.end method

.method public abstract h()Ljava/lang/String;
.end method

.method public final i()Lag/c;
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/b;->d:Lag/c;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-wide v0, 0x189800000000L    # 1.33600854999174E-310

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract j()Ljava/lang/String;
.end method

.method public abstract k()Ljava/lang/String;
.end method

.method public final l()Z
    .registers 6

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ldh/j;->d()Z

    move-result v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    const/4 v2, 0x1

    if-nez v0, :cond_23

    sget v3, Ljg/a;->b:I

    const/16 v4, 0x40

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_17

    const/4 v3, 0x1

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    if-nez v3, :cond_23

    sget-object v0, Lkg/f3;->a:Lcg/z;

    sget-object v0, Lkg/f3;->p:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    return v0

    :cond_23
    if-eqz v0, :cond_32

    iget v3, p0, Lstudio/scillarium/ottnavigator/b;->f:I

    if-ltz v3, :cond_32

    add-int/2addr v3, v2

    iput v3, p0, Lstudio/scillarium/ottnavigator/b;->f:I

    rem-int/lit8 v3, v3, 0x6

    const/4 v2, 0x4

    if-ge v3, v2, :cond_32

    return v1

    :cond_32
    return v0
.end method

.method public abstract m()V
.end method

.method public abstract n()V
.end method

.method public final onCreate()V
    .registers 12

    invoke-static {p0}, Lvh/k;->d(Lstudio/scillarium/ottnavigator/b;)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const-wide v0, 0x1a8500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sput-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->n()V

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v0, Lkg/g3;->w:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Lxh/b;->b(Z)V

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lxh/c;

    invoke-interface {v3, p0}, Lxh/c;->b(Lstudio/scillarium/ottnavigator/b;)V

    goto :goto_2b

    :cond_3b
    sput-boolean v1, Lxh/b;->b:Z

    sget-object v0, Lbg/f;->a:Lbg/f;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lbg/f;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->k()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lbg/f;->d:Ljava/lang/String;

    new-instance v0, Lah/g4;

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lah/g4;-><init>(I)V

    sput-object v0, Lbg/f;->f:Lah/g4;

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sput-wide v4, Lstudio/scillarium/ottnavigator/a;->a:J

    sget-object v0, Lkg/g3;->X3:Lkg/g3;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lstudio/scillarium/ottnavigator/a;->i:Ljava/lang/Integer;

    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcg/k;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    instance-of v5, v0, Lag/b0;

    const/4 v6, 0x0

    if-eqz v5, :cond_7d

    check-cast v0, Lag/b0;

    goto :goto_7e

    :cond_7d
    move-object v0, v6

    :goto_7e
    if-eqz v0, :cond_88

    new-instance v5, Lcg/e;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-interface {v0, v5}, Lag/b0;->a(Ljava/lang/Runnable;)V

    :cond_88
    sget-object v0, Lkg/f3;->a:Lcg/z;

    sget-object v0, Lcg/z;->m:Lag/z;

    sget-object v0, Lkg/f3;->c:Lcg/z;

    sget-object v5, Lkg/f3;->q:Lcg/z;

    const/16 v7, 0x43

    new-array v7, v7, [Lcg/z;

    sget-object v8, Lkg/f3;->b:Lcg/z;

    aput-object v8, v7, v4

    aput-object v0, v7, v1

    sget-object v8, Lkg/f3;->d:Lcg/z;

    const/4 v9, 0x2

    aput-object v8, v7, v9

    sget-object v8, Lkg/f3;->e:Lcg/z;

    const/4 v9, 0x3

    aput-object v8, v7, v9

    sget-object v8, Lkg/f3;->f:Lcg/z;

    aput-object v8, v7, v3

    sget-object v3, Lkg/f3;->g:Lcg/z;

    const/4 v8, 0x5

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->h:Lcg/z;

    const/4 v8, 0x6

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->i:Lcg/z;

    const/4 v8, 0x7

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->j:Lcg/z;

    const/16 v8, 0x8

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->k:Lcg/z;

    const/16 v8, 0x9

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->l:Lcg/z;

    const/16 v8, 0xa

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->m:Lcg/z;

    const/16 v8, 0xb

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->n:Lcg/z;

    const/16 v8, 0xc

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->o:Lcg/z;

    const/16 v8, 0xd

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->p:Lcg/z;

    const/16 v8, 0xe

    aput-object v3, v7, v8

    const/16 v3, 0xf

    aput-object v5, v7, v3

    sget-object v3, Lkg/f3;->r:Lcg/z;

    const/16 v8, 0x10

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->s:Lcg/z;

    const/16 v8, 0x11

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->t:Lcg/z;

    const/16 v8, 0x12

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->u:Lcg/z;

    const/16 v8, 0x13

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->v:Lcg/z;

    const/16 v8, 0x14

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->w:Lcg/z;

    const/16 v8, 0x15

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->x:Lcg/z;

    const/16 v8, 0x16

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->y:Lcg/z;

    const/16 v8, 0x17

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->z:Lcg/z;

    const/16 v8, 0x18

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->A:Lcg/z;

    const/16 v8, 0x19

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->B:Lcg/z;

    const/16 v8, 0x1a

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->C:Lcg/z;

    const/16 v8, 0x1b

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->D:Lcg/z;

    const/16 v8, 0x1c

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->E:Lcg/z;

    const/16 v8, 0x1d

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->F:Lcg/z;

    const/16 v8, 0x1e

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->G:Lcg/z;

    const/16 v8, 0x1f

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->H:Lcg/z;

    const/16 v8, 0x20

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->I:Lcg/z;

    const/16 v8, 0x21

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->J:Lcg/z;

    const/16 v8, 0x22

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->K:Lcg/z;

    const/16 v8, 0x23

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->L:Lcg/z;

    const/16 v8, 0x24

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->M:Lcg/z;

    const/16 v8, 0x25

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->N:Lcg/z;

    const/16 v8, 0x26

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->O:Lcg/z;

    const/16 v8, 0x27

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->P:Lcg/z;

    const/16 v8, 0x28

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->R:Lcg/z;

    const/16 v8, 0x29

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->S:Lcg/z;

    const/16 v8, 0x2a

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->T:Lcg/z;

    const/16 v8, 0x2b

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->Q:Lcg/z;

    const/16 v8, 0x2c

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->U:Lcg/z;

    const/16 v8, 0x2d

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->V:Lcg/z;

    const/16 v8, 0x2e

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->W:Lcg/z;

    const/16 v8, 0x2f

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->X:Lcg/z;

    const/16 v8, 0x30

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->Y:Lcg/z;

    const/16 v8, 0x31

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->Z:Lcg/z;

    const/16 v8, 0x32

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->a0:Lcg/z;

    const/16 v8, 0x33

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->b0:Lcg/z;

    const/16 v8, 0x34

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->d0:Lcg/z;

    const/16 v8, 0x35

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->e0:Lcg/z;

    const/16 v8, 0x36

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->f0:Lcg/z;

    const/16 v8, 0x37

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->g0:Lcg/z;

    const/16 v8, 0x38

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->h0:Lcg/z;

    const/16 v8, 0x39

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->i0:Lcg/z;

    const/16 v8, 0x3a

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->j0:Lcg/z;

    const/16 v8, 0x3b

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->c0:Lcg/z;

    const/16 v8, 0x3c

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->k0:Lcg/z;

    const/16 v8, 0x3d

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->l0:Lcg/z;

    const/16 v8, 0x3e

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->m0:Lcg/z;

    const/16 v8, 0x3f

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->n0:Lcg/z;

    const/16 v8, 0x40

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->o0:Lcg/z;

    const/16 v8, 0x41

    aput-object v3, v7, v8

    sget-object v3, Lkg/f3;->p0:Lcg/z;

    const/16 v8, 0x42

    aput-object v3, v7, v8

    invoke-static {v7}, Lcg/z$a;->b([Lcg/z;)V

    sget-object v3, Lkg/g3;->k1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_22b

    sget-object v3, Lvh/b0;->a:Lcc/n;

    invoke-static {v1}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxh/b;->c(Ljava/lang/String;)V

    :cond_22b
    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v1

    if-gtz v1, :cond_246

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    const/16 v1, 0x3e8

    int-to-long v9, v1

    div-long/2addr v7, v9

    long-to-int v1, v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_246
    new-instance v0, Lfg/b;

    invoke-direct {v0, p0}, Lfg/b;-><init>(Lstudio/scillarium/ottnavigator/b;)V

    sput-object v0, Lah/s0;->a:Lfg/b;

    new-instance v0, Ldh/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ldh/g;

    invoke-direct {v1, v0, v4}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v3, v0, Ldh/j;->c:Lcc/n;

    new-instance v1, Ldh/h;

    invoke-direct {v1, v0, v4}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v3, v0, Ldh/j;->e:Lcc/n;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->m()V

    sget-object v0, Llg/a;->a:Lag/x;

    sget-object v0, Lnl;->a:Lnl;

    invoke-virtual {v0, p0}, Lnl;->h(Lstudio/scillarium/ottnavigator/b;)V

    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {p0}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-wide v7, 0x18aa00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0, v1}, Log/a0;->i(Landroid/content/SharedPreferences;)V

    sget-object v0, Lfh/m;->a:Ljava/lang/Integer;

    invoke-virtual {v5}, Lcg/z;->d()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v3, Lfh/m;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a8

    goto :goto_2a9

    :cond_2a8
    move-object v1, v6

    :goto_2a9
    sput-object v1, Lfh/m;->a:Ljava/lang/Integer;

    new-instance v0, Lag/c;

    new-instance v1, Ljg/f;

    invoke-direct {v1, p0, v4}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lag/a;

    invoke-direct {v3, v4, v1, v0}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v3}, Lcc/n;-><init>(Lpc/a;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    instance-of v4, v3, Landroid/app/Application;

    if-eqz v4, :cond_2ca

    move-object v6, v3

    check-cast v6, Landroid/app/Application;

    :cond_2ca
    if-eqz v6, :cond_2d5

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v6, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_2d5
    const-wide v3, 0x18a200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/b;->d:Lag/c;

    return-void
.end method

.method public final onTrimMemory(I)V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x28

    if-lt p1, v0, :cond_35

    :try_start_6
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/b;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_12

    :cond_22
    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_29} :catch_2a

    goto :goto_2c

    :catch_2a
    sget-object v0, Lag/g0;->c:Lcc/n;

    :goto_2c
    new-instance v0, Lah/u1;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    :cond_35
    invoke-super {p0, p1}, Landroid/app/Application;->onTrimMemory(I)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.b.a (studio.scillarium.ottnavigator.b$a)
.class public final Lstudio/scillarium/ottnavigator/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a()Lstudio/scillarium/ottnavigator/b;
    .registers 3

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-wide v0, 0x1a8100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    return-object v0
.end method

.method public static b()Ldh/j;
    .registers 1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method
