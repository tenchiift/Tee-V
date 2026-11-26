###### Class oh.u1 (oh.u1)
.class public final synthetic Loh/u1;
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

    iput p1, p0, Loh/u1;->a:I

    iput-object p2, p0, Loh/u1;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/u1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 27

    move-object/from16 v0, p0

    iget v1, v0, Loh/u1;->a:I

    const/4 v2, 0x0

    iget-object v3, v0, Loh/u1;->c:Ljava/lang/Object;

    iget-object v4, v0, Loh/u1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_98

    check-cast v4, Lsh/r2;

    iget-object v1, v4, Lsh/r2;->a:Landroid/app/Activity;

    check-cast v3, Lsh/r2$c;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_28

    sget-boolean v2, Lvh/m1;->a:Z

    const v2, 0x7f1301de

    invoke-static {v2, v1, v6}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_78

    :cond_28
    new-instance v7, Lsh/h;

    const v5, 0x7f1300be

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x6

    invoke-direct {v7, v5, v6, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v5, v4, Lsh/r2;->m:Ljava/util/List;

    check-cast v5, Ljava/util/Collection;

    sget-object v6, Ldc/u;->a:Ldc/u;

    invoke-static {v6, v5}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    :goto_47
    if-ge v2, v6, :cond_75

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v2, v2, 0x1

    check-cast v8, Ljava/lang/String;

    new-instance v9, Lkg/h0;

    const/4 v10, 0x2

    invoke-direct {v9, v4, v8, v3, v10}, Lkg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v24, 0xfffe

    move-object/from16 v23, v9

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

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_47

    :cond_75
    invoke-virtual {v7, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    :goto_78
    return-void

    :pswitch_79
    check-cast v4, Ljh/j;

    check-cast v3, Loh/p1;

    iget-object v1, v3, Loh/p1;->Y:Ljh/j;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_96

    iget-object v1, v3, Loh/p1;->Z:Ljh/j;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8e

    goto :goto_96

    :cond_8e
    invoke-virtual {v3, v4, v2}, Loh/p1;->W(Ljh/j;Z)V

    const/16 v1, 0xb

    invoke-static {v3, v1}, Loh/p1;->U(Loh/p1;I)V

    :cond_96
    :goto_96
    return-void

    nop

    :pswitch_data_98
    .packed-switch 0x0
        :pswitch_79
    .end packed-switch
.end method
