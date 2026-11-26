###### Class jg.y1 (jg.y1)
.class public final Ljg/y1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/i;

.field public final synthetic d:Ljh/j;


# direct methods
.method public constructor <init>(Lsh/x;Ljava/util/ArrayList;Lstudio/scillarium/ottnavigator/i;Ljh/j;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/y1;->a:Lsh/x;

    iput-object p2, p0, Ljg/y1;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Ljg/y1;->c:Lstudio/scillarium/ottnavigator/i;

    iput-object p4, p0, Ljg/y1;->d:Ljh/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 24

    move-object/from16 v1, p0

    iget-object v0, v1, Ljg/y1;->b:Ljava/util/ArrayList;

    iget-object v2, v1, Ljg/y1;->c:Lstudio/scillarium/ottnavigator/i;

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const/4 v4, 0x0

    :try_start_9
    iget-object v5, v1, Ljg/y1;->a:Lsh/x;

    invoke-virtual {v5}, Lsh/x;->b()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-gt v5, v6, :cond_2b

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130197

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :catch_28
    move-exception v0

    goto/16 :goto_b0

    :cond_2b
    new-instance v5, Lsh/h;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1304ee

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x6

    invoke-direct {v5, v6, v4, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    new-instance v6, Ljg/z1;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v6}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ac

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/j;

    iget-object v7, v1, Ljg/y1;->d:Ljh/j;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_83

    iget-object v6, v6, Ljh/j;->c:Lfg/c;

    invoke-virtual {v6}, Lfg/c;->d()Ljava/lang/String;

    move-result-object v6

    sget-object v21, Ljg/w1;->a:Ljg/w1;

    const v22, 0xf7fe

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

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4d

    :cond_83
    iget-object v7, v6, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->d()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljg/x1;

    const/4 v9, 0x0

    invoke-direct {v8, v2, v6, v9}, Ljg/x1;-><init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V

    const v22, 0xfffe

    move-object v6, v7

    const/4 v7, 0x0

    move-object/from16 v21, v8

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

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4d

    :cond_ac
    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_af} :catch_28

    return-void

    :goto_b0
    invoke-static {v0, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
