###### Class oh.o3 (oh.o3)
.class public final synthetic Loh/o3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Loh/o3;->a:I

    iput-object p2, p0, Loh/o3;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/o3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 14

    iget p1, p0, Loh/o3;->a:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object v2, p0, Loh/o3;->c:Ljava/lang/Object;

    iget-object v3, p0, Loh/o3;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_e0

    check-cast v3, Lsh/q1;

    iget-object p1, v3, Lsh/q1;->e:Lnh/u;

    move-object v5, v2

    check-cast v5, Landroid/app/Activity;

    sget-object v2, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_29

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    iput-wide v6, v3, Lsh/q1;->i:J

    :cond_29
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    const/4 v4, 0x0

    if-ne v2, v1, :cond_60

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v2

    if-nez v2, :cond_60

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_60

    sget-object v2, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    invoke-static {p2, v4}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v2

    sget-object v6, Lsh/q1$e;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v2, v6, v2

    if-ne v2, v1, :cond_60

    invoke-virtual {v3}, Lsh/d;->d()V

    sget-object p2, Lkg/e3;->Q:Lkg/e3;

    invoke-virtual {p1, p2}, Lnh/u;->j(Lkg/e3;)Z

    :cond_5e
    :goto_5e
    const/4 v0, 0x1

    goto :goto_a6

    :cond_60
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_a6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v2

    if-nez v2, :cond_a6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    if-ne p3, v1, :cond_a6

    sget-object p3, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a6

    iget-object p2, v3, Lsh/q1;->h:Lmh/p;

    if-nez p2, :cond_83

    goto :goto_84

    :cond_83
    move-object v4, p2

    :goto_84
    invoke-virtual {v4}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_a6

    instance-of p3, p2, Lsh/q1$c;

    if-eqz p3, :cond_96

    check-cast p2, Lsh/q1$c;

    iget-object p2, p2, Lsh/q1$c;->k:Lfh/f0;

    invoke-virtual {p2, p1, v3}, Lfh/f0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5e

    :cond_96
    instance-of p1, p2, Lng/e;

    if-eqz p1, :cond_5e

    move-object v4, p2

    check-cast v4, Lng/e;

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    goto :goto_5e

    :cond_a6
    :goto_a6
    return v0

    :pswitch_a7
    check-cast v3, Lng/h;

    check-cast v2, Loh/p3$a;

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_de

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_de

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_de

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    iget-object p2, v3, Lng/h;->a:Ljava/lang/String;

    invoke-static {p1, p2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-nez v3, :cond_d3

    goto :goto_de

    :cond_d3
    iget-object v4, v2, Loh/p3$a;->i:Landroid/app/Activity;

    const/4 v7, 0x0

    const/16 v8, 0x1c

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    const/4 v0, 0x1

    :cond_de
    :goto_de
    return v0

    nop

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_a7
    .end packed-switch
.end method
