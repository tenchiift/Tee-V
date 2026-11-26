###### Class sh.o2 (sh.o2)
.class public final synthetic Lsh/o2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lsh/r2;

.field public final synthetic b:I

.field public final synthetic c:Z

.field public final synthetic d:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lsh/r2;IZLjava/util/List;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o2;->a:Lsh/r2;

    iput p2, p0, Lsh/o2;->b:I

    iput-boolean p3, p0, Lsh/o2;->c:Z

    iput-object p4, p0, Lsh/o2;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    iget-object v0, p0, Lsh/o2;->a:Lsh/r2;

    iget v1, p0, Lsh/o2;->b:I

    iget-boolean v2, p0, Lsh/o2;->c:Z

    iget-object v3, p0, Lsh/o2;->d:Ljava/util/List;

    iget-object v4, v0, Lsh/r2;->k:Lag/z;

    iget-object v5, v0, Lsh/r2;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v5

    if-eq v1, v5, :cond_14

    goto/16 :goto_103

    :cond_14
    instance-of v5, p1, Lng/e;

    const/16 v6, 0xe

    const/4 v7, 0x1

    if-eqz v5, :cond_29

    new-instance v5, Lah/q2;

    invoke-direct {v5, v6}, Lah/q2;-><init>(I)V

    const-string v6, "live"

    invoke-virtual {v4, v6, v5}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/y;

    goto :goto_99

    :cond_29
    instance-of v5, p1, Lng/h;

    if-eqz v5, :cond_5f

    move-object v5, p1

    check-cast v5, Lng/h;

    invoke-virtual {v5}, Lng/h;->u()J

    move-result-wide v8

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    cmp-long v5, v8, v10

    if-lez v5, :cond_4f

    new-instance v5, Lah/x1;

    invoke-direct {v5, v6}, Lah/x1;-><init>(I)V

    const-string v6, "future"

    invoke-virtual {v4, v6, v5}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/y;

    goto :goto_99

    :cond_4f
    new-instance v5, Lah/s3;

    const/16 v6, 0xc

    invoke-direct {v5, v6}, Lah/s3;-><init>(I)V

    const-string v6, "archive"

    invoke-virtual {v4, v6, v5}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/y;

    goto :goto_99

    :cond_5f
    instance-of v5, p1, Ljh/j;

    if-eqz v5, :cond_104

    iget-object v5, v0, Lsh/r2;->a:Landroid/app/Activity;

    instance-of v5, v5, Lstudio/scillarium/ottnavigator/StudioActivity;

    if-eqz v5, :cond_6b

    goto/16 :goto_104

    :cond_6b
    move-object v5, p1

    check-cast v5, Ljh/j;

    iget-object v5, v5, Ljh/j;->b:Lng/j;

    sget-object v6, Lsh/r2$d;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v5, v6, v5

    if-ne v5, v7, :cond_8a

    new-instance v5, Lah/e;

    const/16 v6, 0x10

    invoke-direct {v5, v6}, Lah/e;-><init>(I)V

    const-string v6, "vod"

    invoke-virtual {v4, v6, v5}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/y;

    goto :goto_99

    :cond_8a
    new-instance v5, Lah/q0;

    const/16 v6, 0x13

    invoke-direct {v5, v6}, Lah/q0;-><init>(I)V

    const-string v6, "dirs"

    invoke-virtual {v4, v6, v5}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/y;

    :goto_99
    invoke-virtual {v5, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    new-instance v6, Lah/a3;

    const/16 v8, 0x11

    invoke-direct {v6, v8}, Lah/a3;-><init>(I)V

    const-string v8, "all"

    invoke-virtual {v4, v8, v6}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lag/y;

    invoke-virtual {v4, p1}, Lag/y;->add(Ljava/lang/Object;)Z

    iget v4, v4, Lag/y;->b:I

    if-ne v4, v7, :cond_bd

    if-nez v2, :cond_bd

    invoke-static {v3}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lsh/r2;->b(Ljava/lang/String;)V

    :cond_bd
    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v2, v0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v2, v2, Lsh/r2$c;->e:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    if-eqz v2, :cond_d4

    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_d5

    :cond_d4
    const/4 v6, 0x0

    :goto_d5
    new-instance v2, Lsh/r2$f;

    invoke-direct {v2, v6, v1, v0, p1}, Lsh/r2$f;-><init>(Ljava/lang/ref/WeakReference;ILsh/r2;Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long p1, v3, v0

    if-gtz p1, :cond_ec

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_f7

    :cond_ec
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_f7
    iget p1, v5, Lag/y;->b:I

    sget-object v0, Lkg/g3;->m3:Lkg/g3;

    invoke-virtual {v0, v7}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-ge p1, v1, :cond_103

    goto :goto_104

    :cond_103
    :goto_103
    const/4 v7, 0x0

    :cond_104
    :goto_104
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
