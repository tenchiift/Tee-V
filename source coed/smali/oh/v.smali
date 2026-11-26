###### Class oh.v (oh.v)
.class public final synthetic Loh/v;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/b0;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Loh/b0;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Loh/v;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/v;->c:Landroid/app/Activity;

    iput-object p2, p0, Loh/v;->b:Loh/b0;

    return-void
.end method

.method public synthetic constructor <init>(Loh/b0;Landroid/app/Activity;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Loh/v;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/v;->b:Loh/b0;

    iput-object p2, p0, Loh/v;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    iget v1, v0, Loh/v;->a:I

    iget-object v2, v0, Loh/v;->c:Landroid/app/Activity;

    iget-object v3, v0, Loh/v;->b:Loh/b0;

    packed-switch v1, :pswitch_data_7a

    invoke-virtual {v3, v2}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_11
    new-instance v4, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v5, 0x7f1300ca

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lah/z3;

    const/4 v6, 0x6

    invoke-direct {v5, v6, v3, v2}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x4

    invoke-direct {v4, v1, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v5, 0x5

    invoke-static {v1, v5}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/c;

    iget-object v6, v5, Lng/c;->b:Ljava/lang/String;

    iget-object v7, v5, Lng/c;->a:Log/i;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v7, v7, Log/i;->b:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v7, Llh/f;

    const/4 v8, 0x2

    invoke-direct {v7, v3, v2, v5, v8}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v21, 0xff9e

    move-object v5, v6

    const/4 v6, 0x0

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_3a

    :cond_74
    invoke-virtual {v4, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
