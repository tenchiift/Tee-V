###### Class hh.f0 (hh.f0)
.class public final Lhh/f0;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V
    .registers 27

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    new-instance v0, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v1, " (TZ)"

    const v4, 0x7f130127

    invoke-static {v4, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    move-object/from16 v5, p3

    invoke-direct {v0, v1, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v1, 0x2

    const/4 v4, 0x0

    if-eqz v3, :cond_1e

    invoke-static {v0, v3, v4, v1}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_1e
    if-eqz v2, :cond_2b

    sget-object v6, Lvh/n;->a:Lag/x;

    iget-wide v6, v2, Lag/a0;->a:J

    invoke-static {v6, v7}, Lvh/n;->a(J)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v4, v1}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_2b
    const/16 v1, -0xc

    :goto_2d
    const/16 v4, 0xd

    if-ge v1, v4, :cond_61

    const-string v4, ":00"

    invoke-static {v1, v4}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lhh/c0;

    move-object/from16 v7, p4

    invoke-direct {v6, v7, v1}, Lhh/c0;-><init>(Lpc/p;I)V

    const v21, 0xfffe

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v5, v4

    move-object v4, v0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v6, v4

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v5, p3

    move-object v0, v6

    goto :goto_2d

    :cond_61
    move-object v6, v0

    new-instance v0, Lhh/d0;

    move-object/from16 v1, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lhh/d0;-><init>(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    const v17, 0xfffe

    const-string v1, "Input your own value"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v16, v0

    move-object v0, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static b(Ljava/util/List;Lng/e;J)Lwc/f;
    .registers 9

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->m:Ljava/lang/Integer;

    invoke-static {v0}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object v0

    if-nez v0, :cond_47

    const-string v0, "sh"

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eqz v0, :cond_1c

    invoke-static {v1, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1d

    :cond_1c
    move-object v0, v2

    :goto_1d
    invoke-static {v0}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object v0

    if-nez v0, :cond_47

    invoke-static {p1}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object p1

    if-eqz p1, :cond_43

    iget-object p1, p1, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object p1, v2

    :goto_2f
    if-eqz p1, :cond_43

    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    if-eqz p1, :cond_43

    const-string v0, "e:s"

    invoke-virtual {p1, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_43

    invoke-static {v1, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    :cond_43
    invoke-static {v2}, Lhh/f0;->c(Ljava/lang/Integer;)Lag/a0;

    move-result-object v0

    :cond_47
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    check-cast p0, Ljava/lang/Iterable;

    new-instance p1, Ldc/r;

    invoke-direct {p1, p0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance p0, Lah/n5;

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lah/n5;-><init>(I)V

    invoke-static {p1, p0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p0

    new-instance p1, Lhh/a0;

    const/4 v3, 0x0

    invoke-direct {p1, v0, v3}, Lhh/a0;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lwc/t;

    invoke-direct {v0, p0, p1}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    new-instance p0, Lhh/b0;

    invoke-direct {p0, p2, p3, v1, v2}, Lhh/b0;-><init>(JJ)V

    invoke-static {v0, p0}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/lang/Integer;)Lag/a0;
    .registers 5

    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_37

    :cond_9
    new-instance v0, Luc/f;

    const/16 v1, 0xc

    const/4 v2, 0x1

    const/16 v3, -0xc

    invoke-direct {v0, v3, v1, v2}, Luc/d;-><init>(III)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Luc/f;->a(I)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-static {p0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v0

    new-instance p0, Lag/a0;

    invoke-direct {p0, v0, v1}, Lag/a0;-><init>(J)V

    return-object p0

    :cond_27
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    new-instance p0, Lag/a0;

    invoke-direct {p0, v0, v1}, Lag/a0;-><init>(J)V

    return-object p0

    :cond_37
    :goto_37
    const/4 p0, 0x0

    return-object p0
.end method

###### Class hh.b0 (hh.b0)
.class public final synthetic Lhh/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lhh/b0;->a:J

    iput-wide p3, p0, Lhh/b0;->b:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Lfg/c;

    iget-wide v0, p1, Lfg/c;->g:J

    iget-wide v2, p0, Lhh/b0;->a:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_15

    iget-wide v0, p1, Lfg/c;->h:J

    iget-wide v2, p0, Lhh/b0;->b:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_13

    goto :goto_15

    :cond_13
    const/4 p1, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 p1, 0x1

    :goto_16
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class hh.c0 (hh.c0)
.class public final synthetic Lhh/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpc/p;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lpc/p;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/c0;->a:Lpc/p;

    iput p2, p0, Lhh/c0;->b:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lhh/c0;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lhh/c0;->a:Lpc/p;

    invoke-interface {v2, v0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class hh.d0 (hh.d0)
.class public final synthetic Lhh/d0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lag/a0;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/p;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/d0;->a:Landroid/app/Activity;

    iput-object p2, p0, Lhh/d0;->b:Lag/a0;

    iput-object p3, p0, Lhh/d0;->c:Ljava/lang/String;

    iput-object p4, p0, Lhh/d0;->d:Lpc/a;

    iput-object p5, p0, Lhh/d0;->e:Lpc/p;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v1, " (TZ)"

    const v2, 0x7f130127

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    const/4 v1, 0x1

    invoke-static {v0, v4, v1}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v5, Lhh/j;

    iget-object v6, p0, Lhh/d0;->a:Landroid/app/Activity;

    iget-object v7, p0, Lhh/d0;->b:Lag/a0;

    iget-object v8, p0, Lhh/d0;->c:Ljava/lang/String;

    iget-object v9, p0, Lhh/d0;->d:Lpc/a;

    iget-object v10, p0, Lhh/d0;->e:Lpc/p;

    invoke-direct/range {v5 .. v10}, Lhh/j;-><init>(Landroid/app/Activity;Lag/a0;Ljava/lang/String;Lpc/a;Lpc/p;)V

    new-instance v1, Lhh/e0;

    invoke-direct {v1, v10, v3}, Lhh/e0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v6, v5, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
