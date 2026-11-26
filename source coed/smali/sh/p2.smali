###### Class sh.p2 (sh.p2)
.class public final synthetic Lsh/p2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lsh/p2;->a:I

    iput-object p2, p0, Lsh/p2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsh/p2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 27

    move-object/from16 v0, p0

    iget v1, v0, Lsh/p2;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_236

    iget-object v1, v0, Lsh/p2;->b:Ljava/lang/Object;

    check-cast v1, Lsh/i4;

    iget-object v4, v0, Lsh/p2;->c:Ljava/lang/Object;

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->h:Lah/d5;

    iget-object v1, v1, Lsh/i4;->e:Ljh/j;

    iget-object v7, v6, Lah/d5;->g:Ljava/util/Set;

    iget-object v8, v1, Ljh/j;->c:Lfg/c;

    iget-object v8, v8, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2c

    invoke-virtual {v6, v1}, Lah/d5;->G(Ljh/j;)V

    goto :goto_2f

    :cond_2c
    invoke-virtual {v6, v1}, Lah/d5;->e(Ljh/j;)V

    :goto_2f
    iget-object v6, v6, Lah/d5;->g:Ljava/util/Set;

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-interface {v6, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const/16 v6, 0x63

    goto :goto_40

    :cond_3e
    const/16 v6, 0x64

    :goto_40
    invoke-virtual {v4, v6}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v2}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_77

    if-eqz v1, :cond_61

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130409

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x816800000000L

    :goto_5d
    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_74

    :cond_61
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13040a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x817800000000L

    goto :goto_5d

    :goto_74
    invoke-virtual {v4, v1, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_77
    return-void

    :pswitch_78
    iget-object v1, v0, Lsh/p2;->b:Ljava/lang/Object;

    check-cast v1, Lsh/r2;

    iget-object v4, v1, Lsh/r2;->g:Landroid/app/Dialog;

    iget-object v5, v0, Lsh/p2;->c:Ljava/lang/Object;

    iget-object v6, v1, Lsh/r2;->a:Landroid/app/Activity;

    iget-object v7, v1, Lsh/r2;->e:Lpc/a;

    iget-boolean v8, v1, Lsh/r2;->b:Z

    if-nez v8, :cond_8b

    invoke-virtual {v4}, Landroid/app/Dialog;->dismiss()V

    :cond_8b
    iget-object v8, v1, Lsh/r2;->f:Lpc/l;

    if-eqz v8, :cond_a2

    invoke-interface {v8, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_a2

    if-eqz v7, :cond_234

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    goto/16 :goto_234

    :cond_a2
    instance-of v8, v5, Lng/e;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const-string v11, "type"

    const-string v12, "search_lead_to_play"

    if-eqz v8, :cond_122

    if-eqz v7, :cond_b1

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_b1
    new-array v4, v10, [Ljava/lang/Object;

    aput-object v11, v4, v9

    const-string v6, "live"

    aput-object v6, v4, v3

    invoke-static {v12, v4}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v13, v1, Lsh/r2;->a:Landroid/app/Activity;

    instance-of v1, v13, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_c7

    move-object v1, v13

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-object v14, v1

    goto :goto_c8

    :cond_c7
    move-object v14, v2

    :goto_c8
    if-nez v14, :cond_f5

    move-object v15, v5

    check-cast v15, Lng/e;

    iget-object v1, v15, Lng/e;->f:Lng/c;

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_d6

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_da

    :cond_d6
    if-eqz v1, :cond_da

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_da
    :goto_da
    iget-object v1, v15, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v3, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v23, 0x0

    const/16 v24, 0x3e0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v3

    invoke-static/range {v13 .. v24}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto/16 :goto_234

    :cond_f5
    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v14, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    check-cast v5, Lng/e;

    iget-object v1, v5, Lng/e;->f:Lng/c;

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_105

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_109

    :cond_105
    if-eqz v1, :cond_109

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_109
    :goto_109
    iget-object v1, v5, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v3, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v22, 0x0

    const/16 v23, 0x70

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    move-object/from16 v18, v3

    move-object/from16 v17, v5

    invoke-static/range {v14 .. v23}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto/16 :goto_234

    :cond_122
    instance-of v8, v5, Lng/h;

    if-eqz v8, :cond_1c5

    move-object v15, v5

    check-cast v15, Lng/h;

    invoke-virtual {v15}, Lng/h;->u()J

    move-result-wide v4

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v16, Lag/g0;->a:J

    add-long v13, v13, v16

    cmp-long v8, v4, v13

    if-lez v8, :cond_145

    new-instance v1, Lsh/r;

    invoke-direct {v1, v15, v6}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {v1}, Lsh/r;->a()V

    goto/16 :goto_234

    :cond_145
    if-eqz v7, :cond_14a

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_14a
    new-array v4, v10, [Ljava/lang/Object;

    aput-object v11, v4, v9

    const-string v5, "archive"

    aput-object v5, v4, v3

    invoke-static {v12, v4}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v5, v15, Lng/h;->a:Ljava/lang/String;

    invoke-static {v4, v5}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v4

    if-nez v4, :cond_166

    goto/16 :goto_234

    :cond_166
    iget-object v13, v1, Lsh/r2;->a:Landroid/app/Activity;

    instance-of v1, v13, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_170

    move-object v1, v13

    check-cast v1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    goto :goto_171

    :cond_170
    move-object v1, v2

    :goto_171
    if-nez v1, :cond_19c

    iget-object v1, v4, Lng/e;->f:Lng/c;

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_17c

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_180

    :cond_17c
    if-eqz v1, :cond_180

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_180
    :goto_180
    iget-object v1, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v3, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v23, 0x0

    const/16 v24, 0x3e0

    const/4 v14, 0x1

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v3

    move-object/from16 v16, v15

    move-object v15, v4

    invoke-static/range {v13 .. v24}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto/16 :goto_234

    :cond_19c
    sget v5, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v1, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object v3, v4, Lng/e;->f:Lng/c;

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v3, :cond_1aa

    iget-object v2, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_1ae

    :cond_1aa
    if-eqz v3, :cond_1ae

    iget-object v2, v3, Lng/c;->c:Ljava/lang/String;

    :cond_1ae
    :goto_1ae
    iget-object v3, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, v2, v3}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v21, 0x0

    const/16 v22, 0x70

    const/4 v14, 0x1

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    move-object v13, v1

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    invoke-static/range {v13 .. v22}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_234

    :cond_1c5
    instance-of v1, v5, Ljh/j;

    if-eqz v1, :cond_234

    if-eqz v7, :cond_1ce

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1ce
    new-array v1, v10, [Ljava/lang/Object;

    aput-object v11, v1, v9

    const-string v2, "vod"

    aput-object v2, v1, v3

    invoke-static {v12, v1}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    instance-of v1, v6, Lstudio/scillarium/ottnavigator/VodPlayActivity;

    if-eqz v1, :cond_1e9

    check-cast v6, Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/VodPlayActivity;->m:Lstudio/scillarium/ottnavigator/f;

    if-eqz v1, :cond_234

    check-cast v5, Ljh/j;

    invoke-virtual {v1, v5, v9, v3}, Lstudio/scillarium/ottnavigator/f;->k(Ljh/j;ZZ)V

    goto :goto_234

    :cond_1e9
    move-object v1, v5

    check-cast v1, Ljh/j;

    iget-object v2, v1, Ljh/j;->b:Lng/j;

    sget-object v3, Lng/j;->g:Lng/j;

    if-ne v2, v3, :cond_1ff

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    const/16 v3, 0x1c

    invoke-static {v2, v6, v1, v3}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    goto :goto_234

    :cond_1ff
    invoke-virtual {v4}, Landroid/app/Dialog;->dismiss()V

    new-instance v1, Lch/j;

    const/4 v2, 0x6

    invoke-direct {v1, v5, v2}, Lch/j;-><init>(Ljava/lang/Object;I)V

    instance-of v2, v6, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v2, :cond_216

    check-cast v6, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v2

    invoke-virtual {v1, v2}, Lch/j;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_234

    :cond_216
    sget-object v2, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Lch/k;

    invoke-direct {v3, v1, v10}, Lch/k;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/j;

    invoke-direct {v1, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v6}, Landroid/app/Activity;->finish()V

    :cond_234
    :goto_234
    return-void

    nop

    :pswitch_data_236
    .packed-switch 0x0
        :pswitch_78
    .end packed-switch
.end method
