###### Class oh.k4 (oh.k4)
.class public final Loh/k4;
.super Ljava/lang/Object;


# instance fields
.field public final a:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;Ljava/lang/String;Lstudio/scillarium/ottnavigator/ui/views/IconWithText;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k4;->a:Loh/d4;

    sget-boolean p1, Lvh/m1;->a:Z

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/view/View;

    const/4 v0, 0x0

    aput-object p3, p1, v0

    invoke-static {p1}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance p1, Loh/i4;

    invoke-direct {p1, p2, p0}, Loh/i4;-><init>(Ljava/lang/String;Loh/k4;)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 29

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130336

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v2, v0, Loh/k4;->a:Loh/d4;

    iget-boolean v3, v2, Loh/d4;->m0:Z

    const/16 v5, 0xf

    const/4 v6, 0x1

    if-nez v3, :cond_67

    const v7, 0x7f1304c6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lkg/g3;->z4:Lkg/g3;

    invoke-virtual {v8, v6}, Lkg/g3;->l(Z)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v8, Lah/l5;

    invoke-direct {v8, v0, v5}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbfe

    move v9, v3

    const/4 v3, 0x0

    move-object v10, v4

    const/4 v4, 0x0

    const/16 v11, 0xf

    const/4 v5, 0x0

    const/4 v13, 0x1

    const/4 v6, 0x0

    move-object v14, v2

    move-object v2, v7

    const/4 v7, 0x0

    move-object/from16 v17, v8

    const/4 v8, 0x0

    move v15, v9

    const/4 v9, 0x0

    move-object/from16 v16, v10

    const/4 v10, 0x0

    const/16 v19, 0xf

    const/4 v11, 0x0

    const/16 v20, 0x1

    const/4 v13, 0x0

    move-object/from16 v21, v14

    const/4 v14, 0x0

    move/from16 v22, v15

    const/4 v15, 0x0

    move-object/from16 v23, v16

    const/16 v16, 0x0

    move-object/from16 v24, v21

    const/4 v0, 0x1

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_6e

    :cond_67
    move-object/from16 v24, v2

    move/from16 v22, v3

    move-object/from16 v23, v4

    const/4 v0, 0x1

    :goto_6e
    const v2, 0x7f130485

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lkg/g3;->u4:Lkg/g3;

    invoke-virtual {v3, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "hor"

    const-string v6, "vert"

    if-eqz v4, :cond_f3

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_320

    goto/16 :goto_f3

    :sswitch_8e
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_95

    goto :goto_f3

    :cond_95
    const v4, 0x7f130524

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :sswitch_a1
    const-string v7, "list"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_aa

    goto :goto_f3

    :cond_aa
    const v4, 0x7f130484

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :sswitch_b6
    const-string v7, "card"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bf

    goto :goto_f3

    :cond_bf
    const v4, 0x7f1302e2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :sswitch_cb
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d2

    goto :goto_f3

    :cond_d2
    const v4, 0x7f1302cf

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :sswitch_de
    const-string v7, "card_s"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e7

    goto :goto_f3

    :cond_e7
    const v4, 0x7f1304d4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :cond_f3
    :goto_f3
    move-object/from16 v4, v23

    :goto_f5
    const/16 v7, 0x8dd

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v7, Loh/j4;

    move-object/from16 v9, p0

    invoke-direct {v7, v9, v0}, Loh/j4;-><init>(Loh/k4;I)V

    const v18, 0xffbc

    move-object v10, v3

    move-object v3, v4

    const/4 v4, 0x0

    move-object v11, v5

    const/4 v5, 0x0

    move-object v12, v6

    const/4 v6, 0x0

    move-object/from16 v17, v7

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v13, v10

    const/4 v10, 0x0

    move-object v14, v11

    const/4 v11, 0x0

    move-object v15, v12

    const/4 v12, 0x0

    move-object/from16 v16, v13

    const/4 v13, 0x0

    move-object/from16 v19, v14

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    move-object/from16 v21, v16

    const/16 v16, 0x0

    move-object/from16 v26, v19

    move-object/from16 v27, v20

    move-object/from16 v25, v21

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/16 v2, 0xd

    if-nez v22, :cond_1ac

    const v3, 0x7f13011d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/g3;->y4:Lkg/g3;

    invoke-virtual {v4, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "yes"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_155

    const v4, 0x7f130535

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_174

    :cond_155
    const-string v5, "no"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_169

    const v4, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_174

    :cond_169
    const v4, 0x7f13004d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_174
    const/16 v5, 0x2fc

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v5, Lah/r2;

    move-object/from16 v6, p0

    invoke-direct {v5, v6, v2}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbc

    move-object v2, v3

    move-object v3, v4

    const/16 v7, 0xd

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v9, 0xd

    const/4 v7, 0x0

    const/16 v10, 0xd

    const/4 v9, 0x0

    const/16 v11, 0xd

    const/4 v10, 0x0

    const/16 v12, 0xd

    const/4 v11, 0x0

    const/16 v13, 0xd

    const/4 v12, 0x0

    const/16 v14, 0xd

    const/4 v13, 0x0

    const/16 v15, 0xd

    const/4 v14, 0x0

    const/16 v16, 0xd

    const/4 v15, 0x0

    const/16 v19, 0xd

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1ac
    const v2, 0x7f1304c8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lkg/g3;->A4:Lkg/g3;

    invoke-virtual {v3, v0}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v3, Lah/s3;

    const/16 v4, 0xb

    invoke-direct {v3, v4}, Lah/s3;-><init>(I)V

    const v18, 0xfbfe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130513

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lkg/g3;->w4:Lkg/g3;

    invoke-virtual {v3, v0}, Lkg/g3;->l(Z)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v3, Lah/e;

    const/16 v11, 0xf

    invoke-direct {v3, v11}, Lah/e;-><init>(I)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v11, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v2, v0}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v3, v2

    if-ltz v3, :cond_313

    const v2, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    const v2, 0x7f1304c7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v24

    iget-boolean v4, v3, Loh/d4;->r0:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v4, Lah/i4;

    const/16 v5, 0x9

    move-object/from16 v6, p0

    invoke-direct {v4, v6, v5}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbee

    move-object/from16 v21, v3

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/16 v7, 0x9

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/16 v8, 0x9

    const/4 v7, 0x0

    const/16 v9, 0x9

    const/4 v8, 0x0

    const/16 v10, 0x9

    const/4 v9, 0x0

    const/16 v11, 0x9

    const/4 v10, 0x0

    const/16 v13, 0x9

    const/4 v11, 0x0

    const/16 v14, 0x9

    const/4 v13, 0x0

    const/16 v15, 0x9

    const/4 v14, 0x0

    const/16 v16, 0x9

    const/4 v15, 0x0

    const/16 v19, 0x9

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v2

    if-nez v2, :cond_2b7

    move-object/from16 v11, v26

    move-object/from16 v15, v27

    filled-new-array {v11, v15}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v2

    move-object/from16 v10, v25

    invoke-virtual {v10, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lwc/q;->z(Lwc/h;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b7

    const v0, 0x7f1302c2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lkg/f3;->v:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v0, Lah/f0;

    const/16 v15, 0xd

    move-object/from16 v3, p0

    invoke-direct {v0, v3, v15}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const v18, 0xfbee

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2b9

    :cond_2b7
    move-object/from16 v0, p0

    :goto_2b9
    const v2, 0x7f13045b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x6f2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v3, Lah/u3;

    const/16 v15, 0x9

    invoke-direct {v3, v0, v15}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffbe

    move-object/from16 v17, v3

    const/4 v3, 0x0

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

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130027

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f13032f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x213

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v4, Loh/j4;

    invoke-direct {v4, v0, v5}, Loh/j4;-><init>(Loh/k4;I)V

    const v18, 0xffac

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v6, 0x1

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_317

    :cond_313
    move-object/from16 v0, p0

    move-object/from16 v21, v24

    :goto_317
    invoke-virtual/range {v21 .. v21}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    nop

    :sswitch_data_320
    .sparse-switch
        -0x5183fcfc -> :sswitch_de
        0x1944b -> :sswitch_cb
        0x2e7b10 -> :sswitch_b6
        0x32b09e -> :sswitch_a1
        0x372d31 -> :sswitch_8e
    .end sparse-switch
.end method

###### Class oh.i4 (oh.i4)
.class public final synthetic Loh/i4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Loh/k4;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Loh/k4;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/i4;->a:Ljava/lang/String;

    iput-object p2, p0, Loh/i4;->b:Loh/k4;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 26

    move-object/from16 v0, p0

    iget-object v1, v0, Loh/i4;->b:Loh/k4;

    iget-object v2, v1, Loh/k4;->a:Loh/d4;

    const-string v3, "cfg"

    iget-object v4, v0, Loh/i4;->a:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v5, 0x9

    if-eqz v3, :cond_21

    sget-object v3, Lah/x3;->a:Lcc/n;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    new-instance v3, Ldh/g;

    invoke-direct {v3, v1, v5}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v3}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    return-void

    :cond_21
    const-string v3, "sort"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_162

    new-instance v6, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13047b

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v7, 0x6

    invoke-direct {v6, v3, v4, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    new-instance v3, Lah/b0;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v4}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    iget-object v4, v2, Loh/d4;->o0:Ljh/c0;

    iget-object v4, v4, Ljh/c0;->a:Ljava/lang/String;

    const v7, 0x7f1304d5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "abc"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v8, Lah/c1;

    const/16 v9, 0xb

    invoke-direct {v8, v3, v9}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    const v23, 0xfbfe

    move-object/from16 v22, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v7, 0x7f1304d6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "cba"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v8, Lah/d0;

    const/16 v9, 0xd

    invoke-direct {v8, v3, v9}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v22, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v7, 0x7f1304d7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "upl"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v8, Lah/i4;

    const/16 v9, 0x8

    invoke-direct {v8, v3, v9}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const v23, 0xfbee

    move-object/from16 v22, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v7, 0x7f13048a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "prov"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v8, Lah/f0;

    const/16 v9, 0xc

    invoke-direct {v8, v3, v9}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v22, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v7, 0x7f13045a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "year"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v4, Lah/u3;

    const/16 v8, 0x8

    invoke-direct {v4, v3, v8}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lsh/h;->i(Ljava/lang/String;)V

    iget-boolean v3, v2, Loh/d4;->m0:Z

    if-nez v3, :cond_127

    sget-object v3, Lkg/g3;->z4:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->l(Z)Z

    move-result v3

    if-nez v3, :cond_15b

    :cond_127
    const v3, 0x7f130178

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v3, Lkg/f3;->s:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v3, Lah/c5;

    invoke-direct {v3, v1, v5}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const v23, 0xfbfe

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v3

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_15b
    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v6, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_162
    return-void
.end method

###### Class oh.j4 (oh.j4)
.class public final synthetic Loh/j4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/k4;


# direct methods
.method public synthetic constructor <init>(Loh/k4;I)V
    .registers 3

    iput p2, p0, Loh/j4;->a:I

    iput-object p1, p0, Loh/j4;->b:Loh/k4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    iget v1, v0, Loh/j4;->a:I

    const/16 v2, 0x8

    const/4 v3, 0x5

    const/4 v4, 0x0

    iget-object v5, v0, Loh/j4;->b:Loh/k4;

    packed-switch v1, :pswitch_data_12a

    new-instance v6, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v7, 0x7f130485

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x6

    invoke-direct {v6, v1, v4, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f130484

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v8, "list"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v4, Ldh/i;

    const/4 v8, 0x7

    invoke-direct {v4, v5, v8}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const v23, 0xfbfe

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f1302e2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v8, "card"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v4, Lah/p1;

    const/16 v8, 0xa

    invoke-direct {v4, v5, v8}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f1304d4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v4

    const-string v8, "card_s"

    invoke-static {v4, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v4, Lah/q1;

    invoke-direct {v4, v5, v3}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x0

    move-object/from16 v22, v4

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f1302cf

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    const-string v4, "hor"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v3, Lgh/k;

    invoke-direct {v3, v5, v2}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v22, v3

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130524

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vert"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v17

    new-instance v1, Lah/m2;

    const/16 v2, 0xc

    invoke-direct {v1, v5, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v1, v5, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v6, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_fe
    new-instance v1, Lsh/a3;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130027

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0xe

    invoke-direct {v1, v6, v7, v4, v8}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v4, v5, Loh/k4;->a:Loh/d4;

    invoke-virtual {v4}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    new-instance v6, Leg/a;

    invoke-direct {v6, v5, v2}, Leg/a;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lch/m;

    invoke-direct {v2, v5, v3}, Lch/m;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v4, v6, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_12a
    .packed-switch 0x0
        :pswitch_fe
    .end packed-switch
.end method
