###### Class com.google.android.material.datepicker.p (com.google.android.material.datepicker.p)
.class public final synthetic Lcom/google/android/material/datepicker/p;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/material/datepicker/p;->a:I

    iput-object p1, p0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 24

    move-object/from16 v0, p0

    iget v1, v0, Lcom/google/android/material/datepicker/p;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_122

    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Lsh/g4;

    iget-object v1, v1, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_12

    move-object v2, v1

    :cond_12
    invoke-virtual {v2}, Landroid/app/Dialog;->dismiss()V

    return-void

    :pswitch_16
    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Lsh/r2;

    const-string v2, "future"

    invoke-virtual {v1, v2, v3}, Lsh/r2;->c(Ljava/lang/String;Z)V

    return-void

    :pswitch_20
    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Lsh/h2;

    invoke-virtual {v1}, Lsh/d;->d()V

    return-void

    :pswitch_28
    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Landroidx/appcompat/app/w;

    invoke-virtual {v1}, Landroidx/appcompat/app/w;->dismiss()V

    return-void

    :pswitch_30
    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Loh/p3;

    new-instance v4, Lsh/h;

    const/4 v5, 0x6

    invoke-direct {v4, v2, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, -0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, -0x4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, -0x8

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v5, v5, [Ljava/lang/Integer;

    aput-object v6, v5, v3

    const/4 v3, 0x1

    aput-object v8, v5, v3

    aput-object v9, v5, v2

    const/4 v2, 0x3

    aput-object v10, v5, v2

    aput-object v11, v5, v7

    const/4 v2, 0x5

    aput-object v12, v5, v2

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_72
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_fc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lez v5, :cond_87

    const-string v6, "+"

    goto :goto_89

    :cond_87
    const-string v6, "-"

    :goto_89
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v7

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    const v9, 0x7f1302d0

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v1, Loh/p3;->g:J

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v11

    add-long/2addr v11, v9

    invoke-static {v11, v12}, Lvh/j1;->n(J)Ljava/lang/String;

    move-result-object v9

    iget-wide v10, v1, Loh/p3;->g:J

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v12}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v12

    add-long/2addr v12, v10

    sget-boolean v10, Lvh/j1;->a:Z

    invoke-static {v12, v13, v10}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " ["

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", "

    const-string v7, "]"

    invoke-static {v11, v9, v6, v10, v7}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lnh/n;

    invoke-direct {v7, v5, v3, v1}, Lnh/n;-><init>(IILjava/lang/Object;)V

    const v21, 0xfffe

    move-object v5, v6

    const/4 v6, 0x0

    move-object/from16 v20, v7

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

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto/16 :goto_72

    :cond_fc
    iget-object v1, v1, Loh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v4, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :pswitch_102
    iget-object v1, v0, Lcom/google/android/material/datepicker/p;->b:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/datepicker/s;

    iget-object v2, v1, Lcom/google/android/material/datepicker/s;->m0:Ljava/util/LinkedHashSet;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View$OnClickListener;

    move-object/from16 v5, p1

    invoke-interface {v4, v5}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_10c

    :cond_11e
    invoke-virtual {v1, v3, v3}, Lj1/a;->P(ZZ)V

    return-void

    :pswitch_data_122
    .packed-switch 0x0
        :pswitch_102
        :pswitch_30
        :pswitch_28
        :pswitch_20
        :pswitch_16
    .end packed-switch
.end method
