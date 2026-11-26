###### Class og.l0 (og.l0)
.class public final Log/l0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lah/m1;


# direct methods
.method public constructor <init>(Log/i0;Ljava/util/ArrayList;Lah/m1;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/l0;->a:Log/i0;

    iput-object p2, p0, Log/l0;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Log/l0;->c:Lah/m1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 24

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    new-instance v3, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v4, 0x7f130328

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x6

    invoke-direct {v3, v0, v2, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v0, v1, Log/l0;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c} :catch_3a

    const/4 v5, 0x0

    :goto_1d
    iget-object v6, v1, Log/l0;->a:Log/i0;

    if-ge v5, v4, :cond_c8

    :try_start_21
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v21, v5, 0x1

    check-cast v7, Lqg/d;

    iget-object v5, v7, Lqg/d;->b:Ljava/lang/String;

    iget v8, v7, Lqg/d;->a:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v7, Lqg/d;->e:Lcc/o;

    if-eqz v9, :cond_3d

    iget-object v10, v9, Lcc/o;->a:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    goto :goto_3e

    :catch_3a
    move-exception v0

    goto/16 :goto_d0

    :cond_3d
    move-object v10, v2

    :goto_3e
    if-eqz v9, :cond_45

    iget-object v9, v9, Lcc/o;->b:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Integer;

    goto :goto_46

    :cond_45
    move-object v9, v2

    :goto_46
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "\u00d7"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v7, Lqg/d;->e:Lcc/o;

    if-eqz v10, :cond_74

    iget-object v10, v10, Lcc/o;->c:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const/high16 v12, 0x3f800000    # 1.0f

    cmpl-float v10, v10, v12

    if-lez v10, :cond_71

    goto :goto_72

    :cond_71
    move-object v11, v2

    :goto_72
    if-nez v11, :cond_76

    :cond_74
    const-string v11, ""

    :cond_76
    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v5, v8, v9, v10}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Ljava/lang/Iterable;

    const-string v9, " \u00b7 "

    const/4 v12, 0x0

    const/16 v13, 0x3e

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Log/k0;

    iget-object v9, v1, Log/l0;->c:Lah/m1;

    invoke-direct {v8, v9, v6, v7}, Log/k0;-><init>(Lah/m1;Log/i0;Lqg/d;)V

    const v20, 0xfffe

    move v6, v4

    move-object v4, v5

    const/4 v5, 0x0

    move v7, v6

    const/4 v6, 0x0

    move v9, v7

    const/4 v7, 0x0

    move-object/from16 v19, v8

    const/4 v8, 0x0

    move v10, v9

    const/4 v9, 0x0

    move v11, v10

    const/4 v10, 0x0

    move v12, v11

    const/4 v11, 0x0

    move v13, v12

    const/4 v12, 0x0

    move v14, v13

    const/4 v13, 0x0

    move v15, v14

    const/4 v14, 0x0

    move/from16 v16, v15

    const/4 v15, 0x0

    move/from16 v17, v16

    const/16 v16, 0x0

    move/from16 v18, v17

    const/16 v17, 0x0

    move/from16 v22, v18

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v5, v21

    move/from16 v4, v22

    goto/16 :goto_1d

    :cond_c8
    iget-object v0, v6, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_cf} :catch_3a

    return-void

    :goto_d0
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
