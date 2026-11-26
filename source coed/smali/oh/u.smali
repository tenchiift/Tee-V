###### Class oh.u (oh.u)
.class public final Loh/u;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lng/c;Landroid/app/Activity;Lpc/a;)V
    .registers 39

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    new-instance v0, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130023

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x712a00000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Lcg/d;

    const/4 v6, 0x5

    invoke-direct {v5, v2, v1, v4, v6}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v0, v3, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v3, v2, Lng/c;->b:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v0, v3, v5, v6}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    new-instance v3, Lah/p1;

    const/4 v5, 0x6

    invoke-direct {v3, v2, v5}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lcc/n;

    invoke-direct {v5, v3}, Lcc/n;-><init>(Lpc/a;)V

    new-instance v3, Lah/q1;

    invoke-direct {v3, v2, v6}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lcc/n;

    invoke-direct {v10, v3}, Lcc/n;-><init>(Lpc/a;)V

    new-instance v3, Llh/f;

    const/4 v11, 0x1

    invoke-direct {v3, v2, v1, v4, v11}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v6, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v6, v11}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v7, v6

    if-ltz v7, :cond_ad

    const v6, 0x7f1300bc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-wide v6, 0x713a00000000L    # 6.15081699969194E-310

    invoke-static {v6, v7, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v13, v9

    new-instance v9, Lgg/a;

    const/16 v6, 0x63

    invoke-direct {v9, v6}, Lgg/a;-><init>(I)V

    new-instance v19, Loh/f;

    const/4 v8, 0x0

    move-object v7, v4

    move-object v6, v5

    move-object v4, v1

    move-object v5, v3

    move-object/from16 v3, v19

    invoke-direct/range {v3 .. v8}, Loh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v21, v5

    move-object v1, v6

    const v20, 0xffce

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v4, v10

    const/4 v10, 0x0

    const/4 v14, 0x1

    const/4 v11, 0x0

    move-object v15, v4

    move-object v4, v12

    const/4 v12, 0x0

    move-object/from16 v16, v13

    const/4 v13, 0x0

    const/16 v17, 0x1

    const/4 v14, 0x0

    move-object/from16 v18, v15

    const/4 v15, 0x0

    move-object/from16 v19, v16

    const/16 v16, 0x0

    const/16 v22, 0x1

    const/16 v17, 0x0

    move-object/from16 v23, v18

    const/16 v18, 0x0

    move-object/from16 v35, v3

    move-object v3, v0

    move-object/from16 v0, v19

    move-object/from16 v19, v35

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v3

    goto :goto_b5

    :cond_ad
    move-object v1, v9

    move-object v9, v0

    move-object v0, v1

    move-object/from16 v21, v3

    move-object v1, v5

    move-object/from16 v23, v10

    :goto_b5
    const v3, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-wide v3, 0x714a00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x1bf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v3, Lah/n3;

    const/4 v8, 0x2

    move-object/from16 v4, p1

    move-object/from16 v7, p2

    move-object/from16 v5, v21

    move-object/from16 v6, v23

    invoke-direct/range {v3 .. v8}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xffae

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object/from16 v19, v3

    move-object v3, v9

    const/4 v9, 0x0

    move-object v4, v10

    move-object v10, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v3

    const v3, 0x7f130146

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v3, 0x715a00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x251

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v16, Loh/g;

    move-object/from16 v5, p2

    move-object v13, v0

    move-object v4, v1

    move-object v3, v2

    move-object/from16 v0, v16

    move-object/from16 v2, v21

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Loh/g;-><init>(Landroid/app/Activity;Llh/f;Lng/c;Lcc/n;Lpc/a;)V

    move-object/from16 v18, v4

    const v17, 0xffae

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v0, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    move-object/from16 v24, v19

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v0

    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->b()Z

    move-result v0

    if-eqz v0, :cond_194

    move-object/from16 v6, p0

    iget-object v0, v6, Lng/c;->a:Log/i;

    invoke-virtual {v0}, Log/i;->k()Z

    move-result v0

    if-nez v0, :cond_194

    const v0, 0x7f130134

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v0, 0x716a00000000L

    move-object/from16 v8, v24

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x308

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v0, Lkg/n0;

    const/4 v5, 0x2

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v3, v18

    move-object/from16 v2, v21

    invoke-direct/range {v0 .. v5}, Lkg/n0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v17, 0xffae

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v13, v8

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v9

    const/4 v9, 0x0

    move-object v1, v7

    move-object v7, v10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v25, v19

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v0

    goto :goto_196

    :cond_194
    move-object/from16 v25, v24

    :goto_196
    sget-object v0, Lkg/g3;->d0:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->r()Z

    move-result v0

    if-nez v0, :cond_1e9

    const v0, 0x7f130135

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v0, 0x717a00000000L

    move-object/from16 v7, v25

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x68d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Loh/h;

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v3, v18

    move-object/from16 v2, v21

    invoke-direct/range {v0 .. v5}, Loh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    const v17, 0xffae

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v6

    const/4 v6, 0x0

    move-object v13, v7

    move-object v7, v8

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v26, v18

    move-object/from16 v28, v19

    move-object/from16 v27, v21

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1f0

    :cond_1e9
    move-object v0, v9

    move-object/from16 v26, v18

    move-object/from16 v27, v21

    move-object/from16 v28, v25

    :goto_1f0
    const v1, 0x7f13013c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x718a00000000L

    move-object/from16 v4, v28

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0x3a4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v2, Loh/i;

    move-object/from16 v3, p1

    move-object/from16 v5, p2

    move-object/from16 v6, v26

    move-object/from16 v8, v27

    invoke-direct {v2, v8, v3, v5, v6}, Loh/i;-><init>(Llh/f;Landroid/app/Activity;Lpc/a;Lcc/n;)V

    const v17, 0xffae

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v13, v4

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object/from16 v18, v6

    const/4 v6, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v29, v18

    move-object/from16 v31, v19

    move-object/from16 v30, v21

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f1303f7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x719a00000000L

    move-object/from16 v4, v31

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0x410

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v2, Ljh/v;

    move-object/from16 v3, p1

    move-object/from16 v5, v29

    move-object/from16 v6, v30

    const/4 v14, 0x1

    invoke-direct {v2, v6, v3, v5, v14}, Ljh/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v16, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v13, v4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x1

    move-object/from16 v21, v6

    const/4 v6, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v32, v19

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v0

    const v0, 0x7f13047c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v0, 0x71aa00000000L

    move-object/from16 v7, v32

    invoke-static {v0, v1, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x4f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Lnh/x;

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move-object/from16 v3, v18

    move-object/from16 v2, v21

    invoke-direct/range {v0 .. v5}, Lnh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v6

    const/4 v6, 0x0

    move-object v13, v7

    move-object v7, v8

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v9

    const/4 v9, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    move-object/from16 v33, v19

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v0

    sget-object v0, Lkg/f3;->n0:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_30a

    const v0, 0x7f130127

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x71ba00000000L

    move-object/from16 v6, v33

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, " (TZ)"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v0, 0x953

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v0, Loh/d;

    const/4 v5, 0x0

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move-object/from16 v4, v18

    move-object/from16 v3, v21

    invoke-direct/range {v0 .. v5}, Loh/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V

    const v17, 0xffae

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v13, v6

    const/4 v6, 0x0

    move-object v1, v7

    move-object v7, v8

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v19, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v34, v19

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v9, v0

    goto :goto_30c

    :cond_30a
    move-object/from16 v34, v33

    :goto_30c
    const v0, 0x7f130465

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v0, 0x71ca00000000L

    move-object/from16 v13, v34

    invoke-static {v0, v1, v13}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v6

    new-instance v6, Lgg/a;

    const/16 v0, 0x43

    invoke-direct {v6, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Loh/e;

    const/4 v5, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v1, v21

    move-object/from16 v4, v23

    invoke-direct/range {v0 .. v5}, Loh/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcc/a;Ljava/lang/Object;I)V

    const v17, 0xffce

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v16, v0

    move-object v0, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static b(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V
    .registers 11

    const-wide v0, 0x6ef400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6ef800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    instance-of v0, p0, Lng/i;

    if-eqz v0, :cond_17

    return-void

    :cond_17
    new-instance v1, Loh/a;

    const/4 v2, 0x0

    move-object v4, p0

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Loh/a;-><init>(ILandroid/app/Activity;Lng/c;Lpc/a;Lpc/l;)V

    sget-object p0, Lkg/g3;->Y:Lkg/g3;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lkg/g3;->l(Z)Z

    move-result p0

    if-eqz p0, :cond_59

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p0

    if-eqz p0, :cond_59

    sget-object p0, Lah/x3;->a:Lcc/n;

    const/4 p0, 0x2

    invoke-static {p0}, Lah/x3;->c(I)Z

    move-result p2

    if-eqz p2, :cond_59

    sget-boolean p2, Lvh/m1;->a:Z

    const p2, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-static {v3, p2, p3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance p2, Lng/a;

    invoke-direct {p2, v1, p1}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v3, p0, p1, p2}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_59
    invoke-virtual {v1}, Loh/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static synthetic c(Lng/c;Landroid/app/Activity;Lpc/a;I)V
    .registers 5

    and-int/lit8 p3, p3, 0x4

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    move-object p2, v0

    :cond_6
    invoke-static {p0, p1, p2, v0}, Loh/u;->b(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void
.end method

.method public static d(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V
    .registers 77

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const/16 v0, 0x454

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v0, 0x4ba

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v0, 0x3be

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const/16 v0, 0x4bb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lkg/g3;->t(Z)J

    move-result-wide v8

    long-to-int v0, v8

    sget-object v5, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v5, :cond_33

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    goto :goto_3f

    :cond_33
    sget-object v5, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v5, v7}, Lkg/g3;->l(Z)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    sput-object v8, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_3f
    if-nez v5, :cond_759

    if-gez v0, :cond_45

    goto/16 :goto_759

    :cond_45
    iget-object v5, v2, Lng/c;->a:Log/i;

    invoke-virtual {v5}, Log/i;->k()Z

    move-result v5

    const/4 v9, 0x4

    const/4 v13, 0x6

    const/16 v16, 0x1

    const v14, 0x7f13047b

    const v10, 0x7f130023

    const v8, 0x7f1300ab

    const v15, 0x7f13042a

    move-object/from16 v19, v12

    const/4 v12, 0x0

    if-eqz v5, :cond_3cb

    iget-object v0, v2, Lng/c;->a:Log/i;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/16 v5, 0xf

    if-eq v0, v5, :cond_759

    const/16 v5, 0x10

    if-eq v0, v5, :cond_2de

    new-instance v0, Lsh/h;

    iget-object v5, v2, Lng/c;->b:Ljava/lang/String;

    invoke-direct {v0, v5, v12, v13}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v5, v2, Lng/c;->a:Log/i;

    sget-object v12, Log/i;->r:Log/i;

    if-ne v5, v12, :cond_c6

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130153

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    move-object v7, v12

    const-wide v11, 0x708600000000L

    invoke-static {v11, v12, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v11, Lgg/a;

    const/16 v12, 0x25

    invoke-direct {v11, v12}, Lgg/a;-><init>(I)V

    new-instance v12, Ldh/c;

    const/16 v5, 0xd

    invoke-direct {v12, v5}, Ldh/c;-><init>(I)V

    const v67, 0xffde

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v50, v0

    move-object/from16 v56, v11

    move-object/from16 v66, v12

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_c9

    :cond_c6
    move-object/from16 v50, v0

    move-object v7, v12

    :goto_c9
    if-eqz v4, :cond_10a

    sget-boolean v0, Lvh/c0;->c:Z

    if-eqz v0, :cond_10a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v15}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v30

    const-wide v11, 0x709600000000L

    invoke-static {v11, v12, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lag/a;

    invoke-direct {v0, v9, v4, v2}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v46, 0xffae

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    move-object/from16 v45, v0

    move-object/from16 v29, v50

    invoke-static/range {v29 .. v46}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_10a
    iget-object v0, v2, Lng/c;->b:Ljava/lang/String;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    const-wide v11, 0x70a500000000L

    invoke-static {v11, v12, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v4, 0x70aa00000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v61

    new-instance v4, Loh/k;

    invoke-direct {v4, v0, v2}, Loh/k;-><init>(ZLng/c;)V

    const v67, 0xfbfe

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v4

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v2, Lng/c;->a:Log/i;

    sget-object v4, Log/i;->s:Log/i;

    if-ne v0, v4, :cond_1a7

    const v0, 0x7f130307

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v4, 0x70ba00000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x12c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    new-instance v0, Ldh/g;

    invoke-direct {v0, v3, v13}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const v67, 0xffbe

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v0

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1a7
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v22

    const-wide v4, 0x70ca00000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkg/b0;

    const/4 v5, 0x3

    invoke-direct {v0, v2, v1, v3, v5}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v38, 0xffae

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v37, v0

    move-object/from16 v21, v50

    invoke-static/range {v21 .. v38}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v2, Lng/c;->a:Log/i;

    if-eq v0, v7, :cond_24b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v4, 0x70da00000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v0, v0, Lah/r;->f:Ljava/lang/Integer;

    if-eqz v0, :cond_212

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v7, 0x7f130535

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x70ea00000000L

    :goto_20d
    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v15, v0

    goto :goto_223

    :cond_212
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v11, 0x7f130074

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0x70fa00000000L

    goto :goto_20d

    :goto_223
    new-instance v0, Llh/u;

    const/4 v4, 0x2

    invoke-direct {v0, v2, v1, v3, v4}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v30, 0xffac

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v29, v0

    move-object/from16 v13, v50

    invoke-static/range {v13 .. v30}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_24b
    sget-object v0, Lkg/f3;->f:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lkg/f3;->g:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/f3;->h:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v7, 0x7f1304cc

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v3, 0x710a00000000L

    invoke-static {v3, v4, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v3, v2, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v61

    new-instance v0, Lah/z3;

    const/4 v3, 0x5

    invoke-direct {v0, v3, v2, v1}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v67, 0xfbee

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x1

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v0

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v0, 0x7f1300ca

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v2, 0x711a00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lgg/a;

    const/16 v2, 0x49

    invoke-direct {v0, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Loh/l;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Loh/l;-><init>(Landroid/app/Activity;I)V

    const v67, 0xffde

    const/16 v55, 0x0

    const/16 v61, 0x0

    move-object/from16 v56, v0

    move-object/from16 v66, v2

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v13, v50

    invoke-virtual {v13, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_2de
    const v7, 0x7f1304cc

    new-instance v14, Lsh/h;

    iget-object v0, v2, Lng/c;->b:Ljava/lang/String;

    invoke-direct {v14, v0, v12, v13}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v0, v2, Lng/c;->b:Ljava/lang/String;

    const-string v4, "f:"

    invoke-static {v4, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x3

    new-array v4, v5, [Lcg/z;

    sget-object v5, Lkg/f3;->f:Lcg/z;

    const/16 v47, 0x0

    aput-object v5, v4, v47

    sget-object v5, Lkg/f3;->g:Lcg/z;

    aput-object v5, v4, v16

    sget-object v5, Lkg/f3;->h:Lcg/z;

    const/16 v68, 0x2

    aput-object v5, v4, v68

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v8, 0x7f130136

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x706600000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v17, Loh/j;

    move-object v5, v2

    move-object v2, v1

    move-object v1, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v0

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v5}, Loh/j;-><init>(Lng/c;Landroid/app/Activity;Ljava/util/List;Lpc/a;Ljava/lang/String;)V

    const v18, 0xffae

    move-object v1, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, v5

    const/4 v5, 0x0

    move-object v9, v6

    const/4 v6, 0x1

    const v49, 0x7f1304cc

    const/4 v7, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v12, v11

    const/4 v11, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move-object/from16 v20, v1

    move-object v1, v14

    const/4 v14, 0x0

    move-object/from16 v21, v15

    const/4 v15, 0x0

    const/16 v22, 0x1

    const/16 v16, 0x0

    move-object/from16 v69, v2

    move-object v2, v8

    move-object/from16 v8, v19

    move-object/from16 v70, v20

    move-object/from16 v23, v21

    const v0, 0x7f1304cc

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v15

    const-wide v2, 0x707600000000L

    move-object/from16 v6, v23

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v3, v70

    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_37c
    :goto_37c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_392

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcg/z;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_37c

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_37c

    :cond_392
    move-object/from16 v5, v69

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v25

    new-instance v0, Ljh/u;

    move-object/from16 v2, p1

    const/4 v4, 0x1

    invoke-direct {v0, v5, v3, v2, v4}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v31, 0xfbee

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v30, v0

    move-object v14, v1

    invoke-static/range {v14 .. v31}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_3cb
    move/from16 v23, v0

    move-object/from16 v48, v20

    const/4 v7, 0x1

    const v11, 0x7f130074

    const/16 v16, 0x5

    new-instance v0, Lsh/h;

    iget-object v5, v2, Lng/c;->b:Ljava/lang/String;

    invoke-direct {v0, v5, v12, v13}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v5

    iget-object v5, v5, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3f4

    const v20, 0x7f13013a

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v0, v12, v8, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    :cond_3f4
    if-eqz v5, :cond_43c

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v8, 0x7f130137

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v9, 0x6f0200000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v9, 0x817

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    new-instance v9, Loh/b;

    invoke-direct {v9, v2, v7}, Loh/b;-><init>(Lng/c;I)V

    const v67, 0xffae

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x1

    const/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v50, v0

    move-object/from16 v66, v9

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v9, 0x3

    goto :goto_481

    :cond_43c
    move-object/from16 v50, v0

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v9, 0x7f130145

    invoke-virtual {v0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v9, 0x6f1200000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x1bf

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    new-instance v0, Lag/i;

    const/4 v9, 0x3

    invoke-direct {v0, v2, v3, v1, v9}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v67, 0xffae

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x1

    const/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v0

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_481
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v10, 0x7f130136

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x6f2200000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Loh/r;

    const/4 v8, 0x0

    invoke-direct {v7, v2, v1, v3, v8}, Loh/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v71, 0x1

    const v22, 0xffae

    move-object/from16 v21, v7

    const v12, 0x7f1300ab

    const/4 v7, 0x0

    const/16 v47, 0x0

    const/4 v8, 0x0

    const/16 v18, 0x3

    const/4 v9, 0x0

    const v17, 0x7f130023

    const/4 v10, 0x1

    const v20, 0x7f130074

    const/4 v11, 0x0

    move-object/from16 v24, v13

    const/4 v13, 0x0

    const v25, 0x7f13047b

    const/4 v14, 0x0

    const v26, 0x7f13042a

    const/4 v15, 0x0

    const/16 v27, 0x5

    const/16 v16, 0x0

    const v29, 0x7f130023

    const/16 v17, 0x0

    const/16 v30, 0x3

    const/16 v18, 0x0

    move-object/from16 v12, v19

    const v31, 0x7f1300ab

    const/16 v19, 0x0

    const v32, 0x7f130074

    const/16 v20, 0x0

    move-object v5, v6

    move-object v6, v0

    move-object v0, v5

    move-object/from16 v72, v24

    move-object/from16 v5, v50

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    if-lez v23, :cond_52e

    const v5, 0x7f13013e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v5, 0x6f3200000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v5, v2, Lng/c;->a:Log/i;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v5, v5, Log/i;->b:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    new-instance v66, Lah/j5;

    const/4 v5, 0x1

    move-object v12, v0

    move-object/from16 v0, v66

    const v7, 0x7f1304cc

    invoke-direct/range {v0 .. v5}, Lah/j5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v67, 0xff8e

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x1

    const/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_532

    :cond_52e
    move-object v12, v0

    const v7, 0x7f1304cc

    :goto_532
    if-eqz v4, :cond_571

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v5, 0x7f13042a

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v30

    const-wide v5, 0x6f4200000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lah/v;

    const/4 v5, 0x5

    invoke-direct {v0, v5, v4, v2}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v46, 0xffae

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    move-object/from16 v45, v0

    move-object/from16 v29, v50

    invoke-static/range {v29 .. v46}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_571
    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->b()Z

    move-result v0

    if-eqz v0, :cond_5ca

    const v0, 0x7f130134

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v5, 0x6f5200000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v0, v0, Lah/r;->h:Ljava/lang/Boolean;

    move-object/from16 v5, v72

    invoke-static {v0, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    new-instance v5, Ldc/a;

    const/4 v9, 0x3

    invoke-direct {v5, v2, v9}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v61

    new-instance v0, Loh/b;

    const/4 v8, 0x0

    invoke-direct {v0, v2, v8}, Loh/b;-><init>(Lng/c;I)V

    const v67, 0xfbfa

    const/16 v52, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v0

    move-object/from16 v53, v5

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_5ca
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v8, 0x7f130023

    invoke-virtual {v0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v22

    const-wide v5, 0x6f6200000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljg/q1;

    const/4 v5, 0x1

    invoke-direct {v0, v2, v1, v3, v5}, Ljg/q1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v38, 0xffae

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    move-object/from16 v37, v0

    move-object/from16 v21, v50

    invoke-static/range {v21 .. v38}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v2, Lng/c;->b:Ljava/lang/String;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->d:Lah/p2;

    const-wide v8, 0x6f7100000000L

    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v8, 0x7f1300ab

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v8, 0x6f7600000000L

    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v61

    new-instance v6, Lah/e0;

    invoke-direct {v6, v0, v2}, Lah/e0;-><init>(ZLng/c;)V

    const v67, 0xfbfe

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v6

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v6, 0x7f13047b

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const-wide v8, 0x6f8600000000L

    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v0, v0, Lah/r;->f:Ljava/lang/Integer;

    if-eqz v0, :cond_68f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v6, 0x7f130535

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x6f9600000000L

    :goto_68a
    invoke-static {v8, v9, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v15, v0

    goto :goto_6a0

    :cond_68f
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v11, 0x7f130074

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v8, 0x6fa600000000L

    goto :goto_68a

    :goto_6a0
    new-instance v0, Lkg/s0;

    invoke-direct {v0, v2, v1, v3, v5}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v30, 0xffac

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v29, v0

    move-object/from16 v20, v48

    move-object/from16 v13, v50

    invoke-static/range {v13 .. v30}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v0, Lkg/f3;->f:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v5, Lkg/f3;->g:Lcg/z;

    invoke-virtual {v5}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lkg/f3;->h:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v0, v5, v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v5, 0x6fb600000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v5, v2, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v61

    new-instance v0, Lag/h;

    const/4 v5, 0x4

    invoke-direct {v0, v5, v2, v1}, Lag/h;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v67, 0xfbee

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x1

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    const/16 v65, 0x0

    move-object/from16 v66, v0

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v6, v0, Lah/r;->g:Ljava/lang/String;

    const v0, 0x7f1303f5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v51

    const-wide v7, 0x6fc600000000L

    invoke-static {v7, v8, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v0, 0x24a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    new-instance v0, Ljg/y;

    const/4 v5, 0x2

    invoke-direct/range {v0 .. v5}, Ljg/y;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v67, 0xffac

    const/16 v61, 0x0

    move-object/from16 v66, v0

    move-object/from16 v52, v6

    invoke-static/range {v50 .. v67}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v13, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_759
    :goto_759
    return-void
.end method

.method public static e(Lng/c;Landroid/app/Activity;Lpc/a;)V
    .registers 23

    move-object/from16 v2, p1

    new-instance v6, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130486

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x700600000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lmg/e;

    const/4 v4, 0x1

    move-object/from16 v5, p0

    move-object/from16 v7, p2

    invoke-direct {v3, v5, v2, v7, v4}, Lmg/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v8, 0x4

    invoke-direct {v6, v0, v3, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v9, v0, Lah/r;->f:Ljava/lang/Integer;

    const v0, 0x7f130074

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v10, 0x701600000000L

    invoke-static {v10, v11, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lcc/j;

    const/4 v10, 0x0

    invoke-direct {v3, v10, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lvh/c0$b;->a:Lvh/c0$b;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const v11, 0x7f130487

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v12

    invoke-virtual {v12, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x702600000000L

    invoke-static {v12, v13, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v12, Lcc/j;

    invoke-direct {v12, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const v11, 0x7f13048a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const-wide v13, 0x703600000000L

    invoke-static {v13, v14, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v13, Lcc/j;

    invoke-direct {v13, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const v14, 0x7f130488

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v15

    invoke-virtual {v15, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x1

    const-wide v4, 0x704600000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lcc/j;

    invoke-direct {v4, v11, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const v14, 0x7f130489

    const/16 v16, 0x0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v14, v6

    const/16 v17, 0x3

    const-wide v5, 0x705600000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lcc/j;

    invoke-direct {v1, v11, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x5

    new-array v0, v0, [Lcc/j;

    aput-object v3, v0, v16

    aput-object v12, v0, v15

    aput-object v13, v0, v10

    aput-object v4, v0, v17

    aput-object v1, v0, v8

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_dc
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12c

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Integer;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    invoke-static {v9, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    new-instance v0, Lah/n3;

    const/4 v5, 0x3

    move-object/from16 v1, p0

    move-object v3, v7

    invoke-direct/range {v0 .. v5}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v17, 0xfbee

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v12, v10

    const/4 v10, 0x0

    move-object v13, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move-object/from16 v16, v0

    move-object v0, v14

    const/4 v14, 0x0

    move-object/from16 v19, v15

    const/4 v15, 0x0

    invoke-static/range {v0 .. v17}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v2, p1

    move-object/from16 v7, p2

    move-object v14, v0

    move-object/from16 v9, v19

    goto :goto_dc

    :cond_12c
    move-object v0, v14

    invoke-virtual {v0, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class oh.u.a (oh.u$a)
.class public final Loh/u$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Log/i;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_f

    goto :goto_27

    :cond_f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x6a8600000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x6a9600000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_27
    check-cast p2, Log/i;

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_34

    goto :goto_4c

    :cond_34
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const-wide v2, 0x6aa700000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const-wide v2, 0x6ab700000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_4c
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class oh.b (oh.b)
.class public final synthetic Loh/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/c;


# direct methods
.method public synthetic constructor <init>(Lng/c;I)V
    .registers 3

    iput p2, p0, Loh/b;->a:I

    iput-object p1, p0, Loh/b;->b:Lng/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Loh/b;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Loh/b;->b:Lng/c;

    packed-switch v0, :pswitch_data_4a

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v0, v2, v1, v3, v4}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_17
    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x722500000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v0, Lah/r;->h:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v3, v2, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-nez v2, :cond_39

    move-object v1, v3

    :cond_39
    iput-object v1, v0, Lah/r;->h:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Lah/v1;->m()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method

###### Class oh.k (oh.k)
.class public final synthetic Loh/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lng/c;


# direct methods
.method public synthetic constructor <init>(ZLng/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Loh/k;->a:Z

    iput-object p2, p0, Loh/k;->b:Lng/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-boolean v0, p0, Loh/k;->a:Z

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-nez v0, :cond_21

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-wide v2, 0x726800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Loh/k;->b:Lng/c;

    iget-object v2, v2, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_39

    :cond_21
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-wide v2, 0x726c00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, ""

    invoke-static {v1, v0}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    :goto_39
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
