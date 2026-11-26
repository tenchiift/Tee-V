###### Class ah.z (ah.z)
.class public final synthetic Lah/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/z;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 61

    move-object/from16 v0, p0

    iget v1, v0, Lah/z;->a:I

    const/16 v7, 0x9

    const/16 v8, 0xd

    const/16 v12, 0xa

    const/16 v13, 0xc

    sget-object v15, Lxa/k;->a:[Ljava/lang/String;

    const/16 v16, 0xe

    const/16 v17, 0x5

    const/16 v4, 0xb

    const/16 v18, 0xf

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_6a8

    const-wide v1, 0xfb900000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_24
    const-wide v1, 0x103d00000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_2e
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    return-object v1

    :pswitch_35
    const-wide v1, 0x28c100000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_3f
    sget-object v1, Lkg/g3;->c4:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v2, :cond_5a

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v1, 0x0

    :cond_5a
    :goto_5a
    if-eqz v1, :cond_61

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_62

    :cond_61
    const/4 v14, 0x0

    :goto_62
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_67
    sget-object v1, Lkg/f3;->B:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    if-ne v1, v2, :cond_71

    const/4 v14, 0x1

    goto :goto_72

    :cond_71
    const/4 v14, 0x0

    :goto_72
    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_77
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130534

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1303ac

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v4, ")"

    invoke-static {v1, v3, v2, v4}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_98
    sget v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    sget-object v1, Lkg/g3;->t4:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_a6
    sget-object v1, Log/v;->p:Log/v$a;

    invoke-virtual {v1}, Log/v$a;->c()Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_ad
    new-instance v1, Log/o;

    const-wide v2, 0x5a5300000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lag/d0;

    invoke-direct {v3, v4}, Lag/d0;-><init>(I)V

    invoke-direct {v1, v2, v3}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_c5
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304e5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x67c700000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_db
    const/16 v1, 0x438

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_e2
    new-instance v19, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$k;

    const/4 v1, 0x4

    const-wide v5, 0x687b00000000L

    invoke-static {v5, v6, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    new-instance v5, Lah/s3;

    invoke-direct {v5, v12}, Lah/s3;-><init>(I)V

    new-instance v6, Lah/e;

    invoke-direct {v6, v13}, Lah/e;-><init>(I)V

    const/16 v29, 0x4

    new-instance v1, Lfh/g0;

    invoke-direct {v1, v2}, Lfh/g0;-><init>(I)V

    new-instance v12, Lkg/g2;

    const/16 v13, 0x1a

    invoke-direct {v12, v13}, Lkg/g2;-><init>(I)V

    const/16 v27, 0x22

    const/16 v21, 0x0

    const/16 v25, 0x0

    move-object/from16 v24, v1

    move-object/from16 v22, v5

    move-object/from16 v23, v6

    move-object/from16 v26, v12

    invoke-direct/range {v19 .. v27}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;

    sget-object v5, Lkg/f3;->i:Lcg/z;

    const-wide v12, 0x65f300000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v5, v6}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;

    sget-object v6, Lkg/f3;->j:Lcg/z;

    const-wide v12, 0x65f700000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v5, v6, v12}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;

    sget-object v12, Lkg/f3;->k:Lcg/z;

    const-wide v9, 0x65fb00000000L

    invoke-static {v9, v10, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v12, v9}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v9, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;

    sget-object v10, Lkg/f3;->f:Lcg/z;

    const-wide v13, 0x65ff00000000L

    invoke-static {v13, v14, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v9, v10, v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v10, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;

    sget-object v13, Lkg/f3;->g:Lcg/z;

    const-wide v11, 0x660400000000L

    invoke-static {v11, v12, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v13, v11}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v11, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;

    sget-object v12, Lkg/f3;->h:Lcg/z;

    const-wide v2, 0x660900000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v12, v2}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;

    sget-object v3, Lkg/f3;->l:Lcg/z;

    const-wide v12, 0x660e00000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v2, v3, v12}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;

    sget-object v12, Lkg/f3;->m:Lcg/z;

    move-object/from16 v26, v5

    const-wide v4, 0x661300000000L

    invoke-static {v4, v5, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v12, v4}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;

    sget-object v5, Lkg/f3;->n:Lcg/z;

    const-wide v12, 0x661800000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v4, v5, v12}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;-><init>(Lcg/z;Ljava/lang/String;)V

    new-instance v32, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$c;

    const-wide v12, 0x674100000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v33

    new-instance v5, Lah/m0;

    invoke-direct {v5, v8}, Lah/m0;-><init>(I)V

    new-instance v12, Lah/q0;

    const/16 v13, 0xb

    invoke-direct {v12, v13}, Lah/q0;-><init>(I)V

    new-instance v13, Lfh/z;

    const/4 v14, 0x2

    invoke-direct {v13, v14}, Lfh/z;-><init>(I)V

    new-instance v14, Lkg/j2;

    const/16 v8, 0x15

    invoke-direct {v14, v8}, Lkg/j2;-><init>(I)V

    const/16 v40, 0xa2

    const/16 v34, 0x0

    const/16 v38, 0x0

    move-object/from16 v35, v5

    move-object/from16 v36, v12

    move-object/from16 v37, v13

    move-object/from16 v39, v14

    invoke-direct/range {v32 .. v40}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v42, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$q;

    const-wide v12, 0x66fa00000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v43

    new-instance v5, Ldh/c;

    invoke-direct {v5, v7}, Ldh/c;-><init>(I)V

    new-instance v12, Lgh/j;

    const/4 v13, 0x7

    invoke-direct {v12, v13}, Lgh/j;-><init>(I)V

    new-instance v13, Lfh/v;

    const/4 v14, 0x3

    invoke-direct {v13, v14}, Lfh/v;-><init>(I)V

    const/16 v27, 0x15

    new-instance v8, Lkg/t1;

    const/16 v14, 0x18

    invoke-direct {v8, v14}, Lkg/t1;-><init>(I)V

    const/16 v50, 0xa2

    const/16 v44, 0x0

    const/16 v48, 0x0

    move-object/from16 v45, v5

    move-object/from16 v49, v8

    move-object/from16 v46, v12

    move-object/from16 v47, v13

    invoke-direct/range {v42 .. v50}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v43, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$n;

    const-wide v12, 0x666d00000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v44

    new-instance v5, Lah/s;

    const/16 v13, 0xb

    invoke-direct {v5, v13}, Lah/s;-><init>(I)V

    new-instance v8, Lah/r1;

    invoke-direct {v8, v13}, Lah/r1;-><init>(I)V

    new-instance v12, Lfh/c0;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Lfh/c0;-><init>(I)V

    new-instance v13, Lkg/c2;

    const/16 v14, 0x16

    invoke-direct {v13, v14}, Lkg/c2;-><init>(I)V

    const/16 v51, 0x22

    const/16 v45, 0x0

    const/16 v49, 0x0

    move-object/from16 v46, v5

    move-object/from16 v47, v8

    move-object/from16 v48, v12

    move-object/from16 v50, v13

    invoke-direct/range {v43 .. v51}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v44, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$f;

    const-wide v12, 0x694400000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    new-instance v5, Lah/e;

    const/16 v13, 0xb

    invoke-direct {v5, v13}, Lah/e;-><init>(I)V

    new-instance v8, Lcg/y;

    const/4 v13, 0x7

    invoke-direct {v8, v13}, Lcg/y;-><init>(I)V

    new-instance v12, Lfh/h0;

    const/4 v13, 0x2

    invoke-direct {v12, v13}, Lfh/h0;-><init>(I)V

    new-instance v13, Lkg/s1;

    const/16 v14, 0x1d

    invoke-direct {v13, v14}, Lkg/s1;-><init>(I)V

    const/16 v52, 0x22

    const/16 v46, 0x0

    const/16 v50, 0x0

    move-object/from16 v47, v5

    move-object/from16 v48, v8

    move-object/from16 v49, v12

    move-object/from16 v51, v13

    invoke-direct/range {v44 .. v52}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v45, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$l;

    const-wide v12, 0x827000000000L

    invoke-static {v12, v13, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    new-instance v5, Lbg/c;

    const/16 v13, 0x8

    invoke-direct {v5, v13}, Lbg/c;-><init>(I)V

    new-instance v8, Ldh/c;

    invoke-direct {v8, v13}, Ldh/c;-><init>(I)V

    new-instance v12, Lfh/u;

    const/4 v14, 0x2

    invoke-direct {v12, v14}, Lfh/u;-><init>(I)V

    new-instance v14, Lkg/x1;

    const/16 v13, 0x1c

    invoke-direct {v14, v13}, Lkg/x1;-><init>(I)V

    const/16 v53, 0x22

    const/16 v47, 0x0

    const/16 v51, 0x0

    move-object/from16 v48, v5

    move-object/from16 v49, v8

    move-object/from16 v50, v12

    move-object/from16 v52, v14

    invoke-direct/range {v45 .. v53}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v46, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$p;

    const-wide v7, 0x682a00000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v47

    new-instance v7, Lah/e;

    const/16 v8, 0xd

    invoke-direct {v7, v8}, Lah/e;-><init>(I)V

    new-instance v8, Lcg/y;

    const/16 v12, 0x8

    invoke-direct {v8, v12}, Lcg/y;-><init>(I)V

    new-instance v12, Lfh/h0;

    const/4 v14, 0x3

    invoke-direct {v12, v14}, Lfh/h0;-><init>(I)V

    const/16 v5, 0x16

    new-instance v14, Llh/m;

    const/4 v5, 0x0

    invoke-direct {v14, v5}, Llh/m;-><init>(I)V

    move-object/from16 v51, v12

    const/16 v54, 0x22

    const/16 v48, 0x0

    const/16 v52, 0x0

    move-object/from16 v49, v7

    move-object/from16 v50, v8

    move-object/from16 v53, v14

    invoke-direct/range {v46 .. v54}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v47, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$r;

    const-wide v7, 0x669e00000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v48

    new-instance v5, Lah/a3;

    const/16 v7, 0xc

    invoke-direct {v5, v7}, Lah/a3;-><init>(I)V

    new-instance v8, Lah/s;

    invoke-direct {v8, v7}, Lah/s;-><init>(I)V

    new-instance v7, Lfh/b0;

    const/4 v14, 0x2

    invoke-direct {v7, v14}, Lfh/b0;-><init>(I)V

    new-instance v14, Lkg/v1;

    const/16 v12, 0x1b

    invoke-direct {v14, v12}, Lkg/v1;-><init>(I)V

    const/16 v55, 0xa2

    const/16 v49, 0x0

    const/16 v53, 0x0

    move-object/from16 v50, v5

    move-object/from16 v52, v7

    move-object/from16 v51, v8

    move-object/from16 v54, v14

    invoke-direct/range {v47 .. v55}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v48, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$o;

    const-wide v7, 0x67bf00000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v49

    new-instance v5, Lag/e0;

    const/16 v7, 0xb

    invoke-direct {v5, v7}, Lag/e0;-><init>(I)V

    new-instance v8, Lah/z;

    const/16 v14, 0xa

    invoke-direct {v8, v14}, Lah/z;-><init>(I)V

    new-instance v14, Lah/q2;

    invoke-direct {v14, v7}, Lah/q2;-><init>(I)V

    new-instance v7, Lcg/q;

    const/4 v12, 0x2

    invoke-direct {v7, v12}, Lcg/q;-><init>(I)V

    new-instance v12, Lkg/q1;

    invoke-direct {v12, v13}, Lkg/q1;-><init>(I)V

    const/16 v56, 0x20

    const/16 v54, 0x0

    move-object/from16 v50, v5

    move-object/from16 v53, v7

    move-object/from16 v51, v8

    move-object/from16 v55, v12

    move-object/from16 v52, v14

    invoke-direct/range {v48 .. v56}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v49, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$j;

    const-wide v7, 0x6a0500000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v50

    new-instance v5, Lag/e0;

    const/16 v14, 0xa

    invoke-direct {v5, v14}, Lag/e0;-><init>(I)V

    new-instance v7, Lah/z;

    const/16 v8, 0x9

    invoke-direct {v7, v8}, Lah/z;-><init>(I)V

    new-instance v8, Lcg/p;

    const/4 v14, 0x2

    invoke-direct {v8, v14}, Lcg/p;-><init>(I)V

    new-instance v12, Lkg/o1;

    const/16 v13, 0x1b

    invoke-direct {v12, v13}, Lkg/o1;-><init>(I)V

    const/16 v57, 0x22

    const/16 v51, 0x0

    const/16 v55, 0x0

    move-object/from16 v52, v5

    move-object/from16 v53, v7

    move-object/from16 v54, v8

    move-object/from16 v56, v12

    invoke-direct/range {v49 .. v57}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v50, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$g;

    const-wide v7, 0x676a00000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v51

    new-instance v5, Ldh/c;

    const/4 v13, 0x7

    invoke-direct {v5, v13}, Ldh/c;-><init>(I)V

    new-instance v7, Lgh/j;

    const/4 v8, 0x6

    invoke-direct {v7, v8}, Lgh/j;-><init>(I)V

    new-instance v8, Lag/d;

    const/16 v12, 0xc

    invoke-direct {v8, v12}, Lag/d;-><init>(I)V

    new-instance v12, Lfh/w;

    const/4 v14, 0x2

    invoke-direct {v12, v14}, Lfh/w;-><init>(I)V

    new-instance v13, Lkg/b2;

    const/16 v14, 0x19

    invoke-direct {v13, v14}, Lkg/b2;-><init>(I)V

    const/16 v58, 0x20

    const/16 v56, 0x0

    move-object/from16 v52, v5

    move-object/from16 v53, v7

    move-object/from16 v54, v8

    move-object/from16 v55, v12

    move-object/from16 v57, v13

    invoke-direct/range {v50 .. v58}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$m;

    invoke-direct {v5}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$m;-><init>()V

    new-instance v51, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$h;

    const-wide v7, 0x68a100000000L

    invoke-static {v7, v8, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v52

    new-instance v7, Lah/q0;

    const/16 v12, 0xc

    invoke-direct {v7, v12}, Lah/q0;-><init>(I)V

    new-instance v8, Lfh/z;

    const/4 v14, 0x3

    invoke-direct {v8, v14}, Lfh/z;-><init>(I)V

    new-instance v12, Lkg/j2;

    const/16 v13, 0x16

    invoke-direct {v12, v13}, Lkg/j2;-><init>(I)V

    const/16 v59, 0x2c

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v57, 0x0

    move-object/from16 v53, v7

    move-object/from16 v56, v8

    move-object/from16 v58, v12

    invoke-direct/range {v51 .. v59}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    new-array v7, v13, [Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    const/4 v12, 0x0

    aput-object v19, v7, v12

    const/16 v24, 0x1

    aput-object v1, v7, v24

    const/16 v23, 0x2

    aput-object v26, v7, v23

    const/4 v14, 0x3

    aput-object v6, v7, v14

    aput-object v9, v7, v29

    aput-object v10, v7, v17

    const/16 v28, 0x6

    aput-object v11, v7, v28

    const/16 v20, 0x7

    aput-object v2, v7, v20

    const/16 v13, 0x8

    aput-object v3, v7, v13

    const/16 v33, 0x9

    aput-object v4, v7, v33

    const/16 v30, 0xa

    aput-object v32, v7, v30

    const/16 v25, 0xb

    aput-object v42, v7, v25

    const/16 v31, 0xc

    aput-object v43, v7, v31

    const/16 v41, 0xd

    aput-object v44, v7, v41

    aput-object v45, v7, v16

    aput-object v46, v7, v18

    const/16 v1, 0x10

    aput-object v47, v7, v1

    const/16 v1, 0x11

    aput-object v48, v7, v1

    const/16 v1, 0x12

    aput-object v49, v7, v1

    const/16 v1, 0x13

    aput-object v50, v7, v1

    const/16 v1, 0x14

    aput-object v5, v7, v1

    aput-object v51, v7, v27

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_456
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    return-object v1

    :pswitch_461
    const/16 v29, 0x4

    const-wide v1, 0x915e00000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lah/m0;

    const/16 v7, 0xc

    invoke-direct {v2, v7}, Lah/m0;-><init>(I)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x916100000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lah/q0;

    const/16 v4, 0xa

    invoke-direct {v2, v4}, Lah/q0;-><init>(I)V

    new-instance v4, Lcc/j;

    invoke-direct {v4, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x916700000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lah/a3;

    const/16 v13, 0xb

    invoke-direct {v2, v13}, Lah/a3;-><init>(I)V

    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x916f00000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lah/s;

    const/16 v6, 0xa

    invoke-direct {v2, v6}, Lah/s;-><init>(I)V

    new-instance v6, Lcc/j;

    invoke-direct {v6, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    new-array v1, v1, [Lcc/j;

    const/4 v12, 0x0

    aput-object v3, v1, v12

    const/16 v24, 0x1

    aput-object v4, v1, v24

    const/16 v23, 0x2

    aput-object v5, v1, v23

    const/4 v14, 0x3

    aput-object v6, v1, v14

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_4cd
    const-wide v1, 0x8b3900000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_4d7
    sget-object v1, Lkg/f3;->G:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_515

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_6d4

    goto :goto_515

    :sswitch_4e7
    const-string v2, "sbs_s"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50b

    goto :goto_515

    :sswitch_4f0
    const-string v2, "sbs_l"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50b

    goto :goto_515

    :sswitch_4f9
    const-string v2, "sbs_h"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_515

    goto :goto_50b

    :sswitch_502
    const-string v2, "sbs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_50b

    goto :goto_515

    :cond_50b
    :goto_50b
    const-wide v1, 0x8af600000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_53b

    :cond_515
    :goto_515
    if-eqz v1, :cond_532

    const-wide v2, 0x8af900000000L

    invoke-static {v2, v3, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x0

    invoke-static {v1, v2, v12}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    const/4 v13, 0x1

    if-ne v1, v13, :cond_532

    const-wide v1, 0x8afe00000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_53b

    :cond_532
    const-wide v1, 0x8b0100000000L

    invoke-static {v1, v2, v15}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_53b
    return-object v1

    :pswitch_53c
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "vod-video"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_57c

    const v1, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_57c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_573

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_571
    const/4 v13, 0x1

    goto :goto_578

    :cond_573
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_571

    :goto_578
    invoke-static {v2, v3, v1, v13}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_57c
    return-object v1

    :pswitch_57d
    sget-object v1, Lfh/m;->a:Ljava/lang/Integer;

    sget-object v1, Ldc/v;->a:Ldc/v;

    return-object v1

    :pswitch_582
    const/16 v2, 0x4b7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcc/j;

    const-string v4, "ball"

    invoke-direct {v3, v4, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x68d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v4, Lcc/j;

    const-string v6, "baby"

    invoke-direct {v4, v6, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x758

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v6, Lcc/j;

    const-string v7, "music"

    invoke-direct {v6, v7, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x296

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v7, Lcc/j;

    const-string v8, "game"

    invoke-direct {v7, v8, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xa2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v8, Lcc/j;

    const-string v9, "bike"

    invoke-direct {v8, v9, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x855

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v9, Lcc/j;

    const-string v10, "chess"

    invoke-direct {v9, v10, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0xe6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v10, Lcc/j;

    const-string v11, "bus"

    invoke-direct {v10, v11, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x91

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v11, Lcc/j;

    const-string v15, "beach"

    invoke-direct {v11, v15, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x8c2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v15, Lcc/j;

    const-string v1, "travel"

    invoke-direct {v15, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x11a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcc/j;

    const-string v5, "cat"

    invoke-direct {v2, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x7c4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v5, Lcc/j;

    const-string v12, "elephant"

    invoke-direct {v5, v12, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5b4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v12, Lcc/j;

    const-string v13, "worker"

    invoke-direct {v12, v13, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4b8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v13, Lcc/j;

    const-string v14, "sofa"

    invoke-direct {v13, v14, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x821

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v14, Lcc/j;

    const-string v0, "golf"

    invoke-direct {v14, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x113

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcc/j;

    move-object/from16 v19, v2

    const-string v2, "cash"

    invoke-direct {v1, v2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0xf

    new-array v0, v0, [Lcc/j;

    const/16 v22, 0x0

    aput-object v3, v0, v22

    const/16 v24, 0x1

    aput-object v4, v0, v24

    const/16 v23, 0x2

    aput-object v6, v0, v23

    const/16 v34, 0x3

    aput-object v7, v0, v34

    const/16 v29, 0x4

    aput-object v8, v0, v29

    aput-object v9, v0, v17

    const/16 v28, 0x6

    aput-object v10, v0, v28

    const/16 v20, 0x7

    aput-object v11, v0, v20

    const/16 v21, 0x8

    aput-object v15, v0, v21

    const/16 v33, 0x9

    aput-object v19, v0, v33

    const/16 v30, 0xa

    aput-object v5, v0, v30

    const/16 v25, 0xb

    aput-object v12, v0, v25

    const/16 v31, 0xc

    aput-object v13, v0, v31

    const/16 v41, 0xd

    aput-object v14, v0, v41

    aput-object v1, v0, v16

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Lah/b3$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_699
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v0

    return-object v0

    :pswitch_data_6a8
    .packed-switch 0x0
        :pswitch_699
        :pswitch_582
        :pswitch_57d
        :pswitch_53c
        :pswitch_4d7
        :pswitch_4cd
        :pswitch_461
        :pswitch_456
        :pswitch_e2
        :pswitch_db
        :pswitch_c5
        :pswitch_ad
        :pswitch_a6
        :pswitch_98
        :pswitch_77
        :pswitch_67
        :pswitch_3f
        :pswitch_35
        :pswitch_2e
        :pswitch_24
    .end packed-switch

    :sswitch_data_6d4
    .sparse-switch
        0x1bc04 -> :sswitch_502
        0x682d6ed -> :sswitch_4f9
        0x682d6f1 -> :sswitch_4f0
        0x682d6f8 -> :sswitch_4e7
    .end sparse-switch
.end method
