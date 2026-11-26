###### Class nh.e (nh.e)
.class public final Lnh/e;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ldc/u;->a:Ldc/u;

    sput-object v0, Lnh/e;->a:Ljava/util/List;

    return-void
.end method

.method public static a(Landroid/app/Activity;)V
    .registers 8

    sget-object v0, Lkg/g3;->Q0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8d

    const-string v2, "\u00d7"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x2

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_36
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/view/Display$Mode;

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_36

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_36

    goto :goto_6f

    :cond_6e
    const/4 v4, 0x0

    :goto_6f
    check-cast v4, Landroid/view/Display$Mode;

    if-nez v4, :cond_74

    goto :goto_8d

    :cond_74
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_8d

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_8d

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getModeId()I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_8d
    :goto_8d
    return-void
.end method

.method public static b(Landroid/app/Activity;)Ljava/util/List;
    .registers 7

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {p0}, Lvh/m1;->j(Landroid/app/Activity;)Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    if-eqz p0, :cond_28

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_27

    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v4

    const/high16 v5, 0x41b80000    # 23.0f

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_24

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_27
    return-object v0

    :cond_28
    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method

.method public static c(Landroid/app/Activity;Lnh/e$a;IIDLjava/lang/String;)Lnh/e$a;
    .registers 15

    const/16 v0, 0x140

    const/4 v1, 0x0

    if-lt p2, v0, :cond_59

    const/16 v0, 0xc8

    if-lt p3, v0, :cond_59

    const-wide/high16 v2, 0x4037000000000000L    # 23.0

    cmpg-double v0, p4, v2

    if-gez v0, :cond_10

    goto :goto_59

    :cond_10
    if-eqz p1, :cond_42

    iget v0, p1, Lnh/e$a;->b:I

    if-ne v0, p2, :cond_27

    iget v0, p1, Lnh/e$a;->c:I

    if-ne v0, p3, :cond_27

    iget v0, p1, Lnh/e$a;->d:F

    invoke-static {v0}, La4/b;->m(F)I

    move-result v0

    invoke-static {p4, p5}, La4/b;->l(D)I

    move-result v2

    if-ne v0, v2, :cond_27

    goto :goto_41

    :cond_27
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v2, p1, Lnh/e$a;->e:J

    const-wide/16 v4, 0x2710

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_41

    iget-object v0, p1, Lnh/e$a;->a:Ljava/lang/String;

    invoke-static {v0, p6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    :cond_41
    :goto_41
    return-object p1

    :cond_42
    new-instance p1, Lnh/e$a;

    double-to-float v0, p4

    invoke-direct {p1, p6, p2, p3, v0}, Lnh/e$a;-><init>(Ljava/lang/String;IIF)V

    :try_start_48
    sget p6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p6, v0, :cond_54

    invoke-static {p0, p2, p3, p4, p5}, Lnh/e;->e(Landroid/app/Activity;IID)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_51} :catch_52

    return-object p1

    :catch_52
    move-exception p0

    goto :goto_55

    :cond_54
    return-object p1

    :goto_55
    invoke-static {p0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object p1

    :cond_59
    :goto_59
    return-object v1
.end method

.method public static d(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 8

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v1, 0x1

    if-nez v0, :cond_4b

    sget-object v0, Log/e0;->a:Log/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Log/e0;->c:Z

    if-nez v0, :cond_f

    goto :goto_4b

    :cond_f
    sget-object v0, Lkg/g3;->y:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_4b

    :cond_18
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    sput-wide v2, Lstudio/scillarium/ottnavigator/a;->j:J

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-wide v3, 0x5ef600000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x5f1000000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_4b
    :goto_4b
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_f2

    sget-object v0, Lnh/e;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f2

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_f2

    sget-object v0, Lkg/g3;->I:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v2, "res"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    goto/16 :goto_f2

    :cond_75
    sget-object v0, Lkg/g3;->Q0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_83

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f2

    :cond_83
    const/4 v0, 0x0

    :try_start_84
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-nez v3, :cond_91

    goto :goto_f2

    :cond_91
    invoke-static {p0}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Landroid/view/Display$Mode;

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getModeId()I

    move-result v5

    iget v6, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    if-ne v5, v6, :cond_9b

    goto :goto_b4

    :catch_b1
    move-exception p0

    goto :goto_ef

    :cond_b3
    move-object v4, v0

    :goto_b4
    check-cast v4, Landroid/view/Display$Mode;

    if-nez v4, :cond_b9

    goto :goto_f2

    :cond_b9
    invoke-virtual {v4}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v3

    const/16 v5, 0x438

    if-ne v3, v5, :cond_cc

    invoke-virtual {v4}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    const/high16 v4, 0x42480000    # 50.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_cc

    goto :goto_f2

    :cond_cc
    sget-object v3, Lkg/g3;->J:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d9

    goto :goto_f2

    :cond_d9
    sget-object v1, Lnh/e;->a:Ljava/util/List;

    invoke-static {v1}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_ee} :catch_b1

    return-void

    :goto_ef
    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_f2
    :goto_f2
    return-void
.end method

.method public static e(Landroid/app/Activity;IID)V
    .registers 21

    move/from16 v0, p1

    move/from16 v1, p2

    move-wide/from16 v2, p3

    sget-boolean v4, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_a3

    sget-object v4, Log/e0;->a:Log/e0;

    double-to-float v7, v2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v8, 0x5ea300000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v8, Log/e0;->b:Z

    if-nez v8, :cond_40

    sput-boolean v6, Log/e0;->b:Z

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    if-lt v8, v9, :cond_30

    sget-object v8, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v8

    if-eqz v8, :cond_32

    :cond_30
    :goto_30
    const/4 v8, 0x0

    goto :goto_3e

    :cond_32
    invoke-static/range {p0 .. p0}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v6, :cond_3d

    goto :goto_30

    :cond_3d
    const/4 v8, 0x1

    :goto_3e
    sput-boolean v8, Log/e0;->c:Z

    :cond_40
    sget-boolean v8, Log/e0;->c:Z

    if-nez v8, :cond_45

    goto :goto_a3

    :cond_45
    sget-object v8, Lkg/g3;->y:Lkg/g3;

    invoke-virtual {v8, v6}, Lkg/g3;->l(Z)Z

    move-result v8

    if-nez v8, :cond_4e

    goto :goto_a3

    :cond_4e
    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    sput-wide v8, Lstudio/scillarium/ottnavigator/a;->j:J

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9}, Landroid/content/Intent;-><init>()V

    const-wide v10, 0x5ea700000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v10, 0x5ec100000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v10, 0x5ee500000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const-wide v10, 0x5ee900000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-wide v10, 0x5ef000000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v8, v9}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_a3
    :goto_a3
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_435

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v4

    if-eqz v4, :cond_435

    sget-object v4, Lkg/g3;->I:Lkg/g3;

    invoke-virtual {v4, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v7, "no"

    invoke-static {v4, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c5

    goto/16 :goto_435

    :cond_c5
    sget-object v4, Lkg/g3;->Q0:Lkg/g3;

    invoke-virtual {v4, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d3

    invoke-static {v4}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_435

    :cond_d3
    invoke-static/range {p0 .. p0}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_e0

    goto/16 :goto_435

    :cond_e0
    sget-object v7, Lnh/e;->a:Ljava/util/List;

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ed

    const/4 v7, 0x1

    goto/16 :goto_17b

    :cond_ed
    invoke-static/range {p0 .. p0}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v7

    sget-boolean v9, Lvh/m1;->a:Z

    invoke-static/range {p0 .. p0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v9

    iget-object v10, v9, Lcc/j;->a:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    iget-object v9, v9, Lcc/j;->b:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    check-cast v7, Ljava/lang/Iterable;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_112
    :goto_112
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_139

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Landroid/view/Display$Mode;

    invoke-virtual {v13}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v14

    const/high16 v15, 0x41b80000    # 23.0f

    cmpl-float v14, v14, v15

    if-ltz v14, :cond_112

    invoke-virtual {v13}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v14

    if-ne v14, v10, :cond_112

    invoke-virtual {v13}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v13

    if-ne v13, v9, :cond_112

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_112

    :cond_139
    new-instance v7, Lnh/c;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    new-instance v9, Lnh/d;

    invoke-direct {v9, v7}, Lnh/d;-><init>(Lnh/c;)V

    invoke-static {v11, v9}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    new-instance v9, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_156
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_16e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/Display$Mode;

    invoke-virtual {v10}, Landroid/view/Display$Mode;->getModeId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_156

    :cond_16e
    invoke-static {v9}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    sput-object v7, Lnh/e;->a:Ljava/util/List;

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    xor-int/2addr v7, v6

    :goto_17b
    if-nez v7, :cond_17f

    goto/16 :goto_435

    :cond_17f
    sget-object v7, Lkg/g3;->J:Lkg/g3;

    invoke-virtual {v7, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x6

    if-eqz v7, :cond_1fc

    const-string v0, "\u00d7"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0, v5, v9}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v7, v4

    check-cast v7, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1ae
    :goto_1ae
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1d8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/view/Display$Mode;

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v13

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    if-ne v13, v14, :cond_1d1

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v12

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    if-ne v12, v13, :cond_1d1

    const/4 v12, 0x1

    goto :goto_1d2

    :cond_1d1
    const/4 v12, 0x0

    :goto_1d2
    if-eqz v12, :cond_1ae

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ae

    :cond_1d8
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v10}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v7, 0x0

    :goto_1e6
    if-ge v7, v1, :cond_25e

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v7, v7, 0x1

    check-cast v11, Landroid/view/Display$Mode;

    invoke-virtual {v11}, Landroid/view/Display$Mode;->getModeId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e6

    :cond_1fc
    sget-object v7, Lkg/g3;->I:Lkg/g3;

    invoke-virtual {v7, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v7

    const-string v10, "res"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_25c

    move-object v7, v4

    check-cast v7, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_216
    :goto_216
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_238

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Landroid/view/Display$Mode;

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v13

    if-lt v13, v0, :cond_231

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v12

    if-lt v12, v1, :cond_231

    const/4 v12, 0x1

    goto :goto_232

    :cond_231
    const/4 v12, 0x0

    :goto_232
    if-eqz v12, :cond_216

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_216

    :cond_238
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v10}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v7, 0x0

    :goto_246
    if-ge v7, v1, :cond_25e

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v7, v7, 0x1

    check-cast v11, Landroid/view/Display$Mode;

    invoke-virtual {v11}, Landroid/view/Display$Mode;->getModeId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_246

    :cond_25c
    sget-object v0, Lnh/e;->a:Ljava/util/List;

    :cond_25e
    sget-object v1, Lkg/f3;->g0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_29d

    const-string v7, ","

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7, v5, v9}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-direct {v7, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_283
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_29f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    new-array v11, v6, [C

    const/16 v12, 0x78

    aput-char v12, v11, v5

    invoke-static {v10, v11, v9}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_283

    :cond_29d
    sget-object v7, Ldc/u;->a:Ldc/u;

    :cond_29f
    check-cast v4, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2aa
    :goto_2aa
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2c9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Landroid/view/Display$Mode;

    invoke-virtual {v10}, Landroid/view/Display$Mode;->getModeId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v0, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2aa

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2aa

    :cond_2c9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v9, 0x0

    :goto_2d3
    if-ge v9, v4, :cond_371

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    move-object v12, v11

    check-cast v12, Landroid/view/Display$Mode;

    move-object v13, v7

    check-cast v13, Ljava/lang/Iterable;

    instance-of v14, v13, Ljava/util/Collection;

    if-eqz v14, :cond_2f1

    move-object v14, v13

    check-cast v14, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_2f1

    :cond_2ee
    const/4 v5, 0x1

    goto/16 :goto_369

    :cond_2f1
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2f5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2ee

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    invoke-static {v5, v14}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    const/16 v5, 0xa

    if-eqz v15, :cond_31e

    invoke-static {v5, v15}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v10

    if-nez v15, :cond_316

    goto :goto_31e

    :cond_316
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v15, v10, :cond_31e

    const/4 v10, 0x1

    goto :goto_31f

    :cond_31e
    :goto_31e
    const/4 v10, 0x0

    :goto_31f
    if-eqz v10, :cond_362

    invoke-static {v6, v14}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_33c

    invoke-static {v5, v10}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v12}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v10

    if-nez v5, :cond_334

    goto :goto_33c

    :cond_334
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v10, :cond_33c

    const/4 v5, 0x1

    goto :goto_33d

    :cond_33c
    :goto_33c
    const/4 v5, 0x0

    :goto_33d
    if-eqz v5, :cond_362

    invoke-static {v8, v14}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_34c

    invoke-static {v5}, Lxc/k;->m(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    goto :goto_34d

    :cond_34c
    const/4 v5, 0x0

    :goto_34d
    invoke-virtual {v12}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v10

    if-eqz v5, :cond_35d

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v10

    if-nez v5, :cond_35d

    const/4 v5, 0x1

    goto :goto_35e

    :cond_35d
    const/4 v5, 0x0

    :goto_35e
    if-eqz v5, :cond_362

    const/4 v5, 0x1

    goto :goto_363

    :cond_362
    const/4 v5, 0x0

    :goto_363
    if-eqz v5, :cond_367

    const/4 v5, 0x0

    goto :goto_369

    :cond_367
    const/4 v5, 0x0

    goto :goto_2f5

    :goto_369
    if-eqz v5, :cond_36e

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_36e
    const/4 v5, 0x0

    goto/16 :goto_2d3

    :cond_371
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :cond_37b
    :goto_37b
    if-ge v5, v4, :cond_400

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    move-object v8, v7

    check-cast v8, Landroid/view/Display$Mode;

    sget-object v9, Lkg/g3;->I:Lkg/g3;

    invoke-virtual {v9, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v9

    const-string v10, "1x"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3a6

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-static {v8}, La4/b;->m(F)I

    move-result v8

    invoke-static {v2, v3}, La4/b;->l(D)I

    move-result v9

    if-ne v8, v9, :cond_3a4

    :goto_3a2
    const/4 v8, 0x1

    goto :goto_3f9

    :cond_3a4
    :goto_3a4
    const/4 v8, 0x0

    goto :goto_3f9

    :cond_3a6
    const-string v10, "2x"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3ea

    new-instance v9, Luc/f;

    const/4 v10, 0x5

    invoke-direct {v9, v6, v10, v6}, Luc/d;-><init>(III)V

    instance-of v10, v9, Ljava/util/Collection;

    if-eqz v10, :cond_3c2

    move-object v10, v9

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_3c2

    goto :goto_3a4

    :cond_3c2
    invoke-virtual {v9}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_3c6
    move-object v10, v9

    check-cast v10, Luc/e;

    iget-boolean v10, v10, Luc/e;->c:Z

    if-eqz v10, :cond_3a4

    move-object v10, v9

    check-cast v10, Luc/e;

    invoke-virtual {v10}, Luc/e;->nextInt()I

    move-result v10

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v11

    int-to-float v10, v10

    div-float/2addr v11, v10

    invoke-static {v11}, La4/b;->m(F)I

    move-result v10

    invoke-static {v2, v3}, La4/b;->l(D)I

    move-result v11

    if-ne v10, v11, :cond_3e6

    const/4 v10, 0x1

    goto :goto_3e7

    :cond_3e6
    const/4 v10, 0x0

    :goto_3e7
    if-eqz v10, :cond_3c6

    goto :goto_3a2

    :cond_3ea
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v8

    invoke-static {v8}, La4/b;->m(F)I

    move-result v8

    invoke-static {v2, v3}, La4/b;->l(D)I

    move-result v9

    if-lt v8, v9, :cond_3a4

    goto :goto_3a2

    :goto_3f9
    if-eqz v8, :cond_37b

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_37b

    :cond_400
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_408

    move-object v10, v1

    goto :goto_409

    :cond_408
    const/4 v10, 0x0

    :goto_409
    if-nez v10, :cond_40c

    goto :goto_435

    :cond_40c
    new-instance v0, Lnh/a;

    invoke-direct {v0, v2, v3}, Lnh/a;-><init>(D)V

    new-instance v1, Lnh/b;

    invoke-direct {v1, v0}, Lnh/b;-><init>(Lnh/a;)V

    invoke-static {v10, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Display$Mode;

    invoke-virtual {v0}, Landroid/view/Display$Mode;->getModeId()I

    move-result v0

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_435
    :goto_435
    return-void
.end method

.method public static f(Ljava/lang/Float;Ljava/lang/Double;)F
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {p0}, La4/b;->m(F)I

    move-result v0

    invoke-static {p1}, La4/b;->m(F)I

    move-result v1

    if-eq v0, v1, :cond_80

    const v2, 0x3f028f5c    # 0.51f

    mul-float v3, p1, v2

    const v4, 0x3ffeb852    # 1.99f

    mul-float v5, p1, v4

    cmpg-float v5, p0, v5

    if-gtz v5, :cond_25

    cmpg-float v3, v3, p0

    if-gtz v3, :cond_25

    goto :goto_80

    :cond_25
    mul-float v2, v2, p0

    mul-float v4, v4, p0

    cmpg-float v3, p1, v4

    if-gtz v3, :cond_32

    cmpg-float v2, v2, p1

    if-gtz v2, :cond_32

    goto :goto_80

    :cond_32
    div-int/lit8 v2, v1, 0x2

    const/high16 v3, 0x40000000    # 2.0f

    if-gt v0, v2, :cond_3f

    div-float/2addr p1, v3

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_3f
    div-int/lit8 v2, v0, 0x2

    if-gt v1, v2, :cond_4a

    div-float/2addr p0, v3

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_4a
    div-int/lit8 v2, v1, 0x3

    const/high16 v3, 0x40400000    # 3.0f

    if-gt v0, v2, :cond_57

    div-float/2addr p1, v3

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_57
    div-int/lit8 v2, v0, 0x3

    if-gt v1, v2, :cond_62

    div-float/2addr p0, v3

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_62
    div-int/lit8 v2, v1, 0x4

    const/high16 v3, 0x40800000    # 4.0f

    if-gt v0, v2, :cond_6f

    div-float/2addr p1, v3

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_6f
    div-int/lit8 v0, v0, 0x4

    if-gt v1, v0, :cond_7a

    div-float/2addr p0, v3

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_7a
    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0

    :cond_80
    :goto_80
    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    return p0
.end method

###### Class nh.e.a (nh.e$a)
.class public final Lnh/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public final c:I

.field public final d:F

.field public final e:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IIF)V
    .registers 9

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/e$a;->a:Ljava/lang/String;

    iput p2, p0, Lnh/e$a;->b:I

    iput p3, p0, Lnh/e$a;->c:I

    iput p4, p0, Lnh/e$a;->d:F

    iput-wide v0, p0, Lnh/e$a;->e:J

    return-void
.end method

###### Class nh.b (nh.b)
.class public final synthetic Lnh/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lnh/a;


# direct methods
.method public synthetic constructor <init>(Lnh/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/b;->a:Lnh/a;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lnh/b;->a:Lnh/a;

    invoke-virtual {v0, p1, p2}, Lnh/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method

###### Class nh.d (nh.d)
.class public final synthetic Lnh/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lnh/c;


# direct methods
.method public synthetic constructor <init>(Lnh/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/d;->a:Lnh/c;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lnh/d;->a:Lnh/c;

    invoke-virtual {v0, p1, p2}, Lnh/c;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method
