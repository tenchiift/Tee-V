###### Class oh.r0 (oh.r0)
.class public final synthetic Loh/r0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lng/e;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lpc/a;

.field public final synthetic e:Lpc/l;

.field public final synthetic f:Lpc/l;


# direct methods
.method public synthetic constructor <init>(ILandroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V
    .registers 7

    iput p1, p0, Loh/r0;->a:I

    iput-object p3, p0, Loh/r0;->b:Lng/e;

    iput-object p2, p0, Loh/r0;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/r0;->d:Lpc/a;

    iput-object p5, p0, Loh/r0;->e:Lpc/l;

    iput-object p6, p0, Loh/r0;->f:Lpc/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Loh/r0;->a:I

    packed-switch v1, :pswitch_data_194

    iget-object v1, v0, Loh/r0;->e:Lpc/l;

    iget-object v2, v0, Loh/r0;->f:Lpc/l;

    iget-object v3, v0, Loh/r0;->c:Landroid/app/Activity;

    iget-object v4, v0, Loh/r0;->b:Lng/e;

    iget-object v5, v0, Loh/r0;->d:Lpc/a;

    invoke-static {v3, v4, v5, v1, v2}, Loh/c1;->a(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_17
    iget-object v3, v0, Loh/r0;->b:Lng/e;

    if-eqz v3, :cond_190

    sget-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v9, 0x1

    if-eqz v1, :cond_25

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_31

    :cond_25
    sget-object v1, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_31
    if-eqz v1, :cond_35

    goto/16 :goto_190

    :cond_35
    new-instance v10, Lsh/h;

    iget-object v1, v3, Lng/e;->c:Ljava/lang/String;

    new-instance v2, Lhh/j;

    const/4 v8, 0x2

    iget-object v4, v0, Loh/r0;->c:Landroid/app/Activity;

    iget-object v5, v0, Loh/r0;->d:Lpc/a;

    iget-object v6, v0, Loh/r0;->e:Lpc/l;

    iget-object v7, v0, Loh/r0;->f:Lpc/l;

    invoke-direct/range {v2 .. v8}, Lhh/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v10, v1, v2, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v2, v1, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_91

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v5, 0x7f130137

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v2, 0x6cf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v2, Lah/v2;

    const/4 v5, 0x7

    invoke-direct {v2, v3, v5}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v27, 0xffae

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_c7

    :cond_91
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v8, 0x7f130145

    invoke-virtual {v2, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v2, 0x6ce

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v2, Lah/x2;

    invoke-direct {v2, v4, v3, v5}, Lah/x2;-><init>(Landroid/app/Activity;Lng/e;Lpc/a;)V

    const v27, 0xffae

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v2

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_c7
    sget-object v2, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->b()Z

    move-result v2

    if-eqz v2, :cond_140

    iget-object v1, v1, Lah/m1;->j:Ljava/lang/Boolean;

    invoke-static {v1, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10c

    const v1, 0x7f130132

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v1, 0x309

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Ljg/p0;

    invoke-direct {v1, v6, v3, v4}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xffbe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_140

    :cond_10c
    const v1, 0x7f130134

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v1, 0x308

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    new-instance v1, Lah/o1;

    invoke-direct {v1, v9, v3}, Lah/o1;-><init>(ILng/e;)V

    const v27, 0xffbe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_140
    :goto_140
    sget-object v1, Lkg/g3;->d0:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->r()Z

    move-result v1

    if-nez v1, :cond_18d

    const v1, 0x7f130135

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v1, v1, Lah/m1;->g:Ljava/lang/Boolean;

    invoke-static {v1, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    new-instance v13, Ljg/f;

    const/4 v2, 0x5

    invoke-direct {v13, v3, v2}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    const/16 v2, 0x68d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    new-instance v1, Loh/p0;

    invoke-direct {v1, v9, v3}, Loh/p0;-><init>(ILng/e;)V

    const v27, 0xfbaa

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_18d
    invoke-virtual {v10, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_190
    :goto_190
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_194
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method
