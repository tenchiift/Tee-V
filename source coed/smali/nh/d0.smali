###### Class nh.d0 (nh.d0)
.class public final Lnh/d0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lnh/u;

.field public final b:I


# direct methods
.method public constructor <init>(Lnh/u;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/d0;->a:Lnh/u;

    sget-object p1, Lkg/g3;->b3:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int p1, v0

    iput p1, p0, Lnh/d0;->b:I

    return-void
.end method

.method public static c(Lnh/d0;Lng/h;J)V
    .registers 14

    iget-object v0, p0, Lnh/d0;->a:Lnh/u;

    iget-object v3, v0, Lnh/u;->b:Lng/e;

    iget-object v5, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    goto :goto_f

    :cond_e
    move-object v0, v1

    :goto_f
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v1, Lnh/c0;

    move-object v2, p0

    move-object v4, p1

    move-wide v6, p2

    invoke-direct/range {v1 .. v7}, Lnh/c0;-><init>(Lnh/d0;Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;J)V

    const-wide/16 p0, 0x0

    cmp-long p2, v8, p0

    if-gtz p2, :cond_37

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_37
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static e(Lnh/d0;Lng/e;I)V
    .registers 4

    iget-object v0, p0, Lnh/d0;->a:Lnh/u;

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_8

    iget-object p1, v0, Lnh/u;->b:Lng/e;

    :cond_8
    iget-object p2, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-virtual {p0, p1, p2}, Lnh/d0;->d(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 23

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130195

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v0, Lnh/d0;->a:Lnh/u;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    invoke-static {v1, v3, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    move-object/from16 v3, p1

    invoke-static {v1, v3, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    const-string v3, "\n"

    iput-object v3, v1, Lsh/h;->f:Ljava/lang/String;

    sget-object v3, Lah/r0;->a:Lah/r0$b;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    sget-object v4, Lah/r0;->a:Lah/r0$b;

    iget-object v4, v4, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    const/4 v5, 0x7

    if-eqz v4, :cond_3c

    :cond_3a
    move-object v0, v2

    goto :goto_84

    :cond_3c
    sget-object v4, Lah/r0;->a:Lah/r0$b;

    iget-object v4, v4, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3a

    const v3, 0x7f130476

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x18e

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v4, Lah/m2;

    invoke-direct {v4, v0, v5}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object v6, v2

    move-object v2, v3

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v7, 0x7

    const/4 v5, 0x0

    move-object v9, v6

    const/4 v6, 0x0

    const/4 v10, 0x7

    const/4 v7, 0x0

    move-object v11, v9

    const/4 v9, 0x0

    const/4 v12, 0x7

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    const/4 v14, 0x7

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    const/16 v16, 0x7

    const/4 v14, 0x0

    move-object/from16 v19, v15

    const/4 v15, 0x0

    const/16 v20, 0x7

    const/16 v16, 0x0

    move-object/from16 v0, v19

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_84
    const v2, 0x7f130466

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lnh/u;->b:Lng/e;

    iget-object v3, v3, Lng/e;->c:Ljava/lang/String;

    const/16 v4, 0xf

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v4, v4, v6

    double-to-long v4, v4

    const/16 v6, 0x837

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v15, Lag/a0;

    invoke-direct {v15, v4, v5}, Lag/a0;-><init>(J)V

    new-instance v4, Leg/a;

    const/4 v5, 0x5

    move-object/from16 v6, p0

    invoke-direct {v4, v6, v5}, Leg/a;-><init>(Ljava/lang/Object;I)V

    const v18, 0xbfbc

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lkg/e3;->i:Lkg/e3;

    invoke-virtual {v2}, Lkg/e3;->k()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1d7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/u1;

    const/4 v14, 0x7

    invoke-direct {v3, v0, v14}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f1303f7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f1303f8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, " ("

    const-string v5, ")"

    invoke-static {v2, v4, v3, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x410

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/y0;

    const/16 v4, 0x8

    invoke-direct {v3, v0, v4}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lkg/e3;->P:Lkg/e3;

    invoke-virtual {v2}, Lkg/e3;->k()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x663

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/l5;

    const/16 v4, 0x9

    invoke-direct {v3, v0, v4}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lkg/e3;->O:Lkg/e3;

    invoke-virtual {v2}, Lkg/e3;->k()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x661

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/a1;

    const/16 v4, 0x8

    invoke-direct {v3, v0, v4}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v15, v19

    iget-object v2, v15, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final b(Ljava/lang/Integer;)V
    .registers 3

    iget-object v0, p0, Lnh/d0;->a:Lnh/u;

    if-eqz p1, :cond_d

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->J:I

    return-void

    :cond_d
    iget-object p1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->J:I

    return-void
.end method

.method public final d(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)V
    .registers 7

    iget-object v0, p0, Lnh/d0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    goto :goto_b

    :cond_a
    move-object v0, v1

    :goto_b
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lnh/d0$a;

    invoke-direct {v2, p0, p1, p2}, Lnh/d0$a;-><init>(Lnh/d0;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)V

    const-wide/16 p1, 0x0

    cmp-long v3, v0, p1

    if-gtz v3, :cond_30

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_30
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class nh.d0.a (nh.d0$a)
.class public final Lnh/d0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lnh/d0;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/Bread;


# direct methods
.method public constructor <init>(Lnh/d0;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/d0$a;->a:Lnh/d0;

    iput-object p2, p0, Lnh/d0$a;->b:Lng/e;

    iput-object p3, p0, Lnh/d0$a;->c:Lstudio/scillarium/ottnavigator/ui/Bread;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    :try_start_0
    iget-object v0, p0, Lnh/d0$a;->a:Lnh/d0;

    iget-object v0, v0, Lnh/d0;->a:Lnh/u;

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, p0, Lnh/d0$a;->b:Lng/e;

    iget-object v5, p0, Lnh/d0$a;->c:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v9, 0x0

    const/16 v10, 0x60

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x7

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
