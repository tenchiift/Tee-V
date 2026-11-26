###### Class oh.w (oh.w)
.class public final synthetic Loh/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/b0;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Loh/b0;Landroid/app/Activity;I)V
    .registers 4

    iput p3, p0, Loh/w;->a:I

    iput-object p1, p0, Loh/w;->b:Loh/b0;

    iput-object p2, p0, Loh/w;->c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    iget v1, v0, Loh/w;->a:I

    const v2, 0x7f1300cb

    const/4 v3, 0x4

    iget-object v4, v0, Loh/w;->c:Landroid/app/Activity;

    iget-object v5, v0, Loh/w;->b:Loh/b0;

    packed-switch v1, :pswitch_data_10e

    new-instance v6, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v7, 0x7f1300c9

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v7, v5, Loh/b0;->e:Lpc/a;

    invoke-direct {v6, v1, v7, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f1300ca

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v1, Loh/x;

    const/4 v3, 0x1

    invoke-direct {v1, v5, v4, v3}, Loh/x;-><init>(Loh/b0;Landroid/app/Activity;I)V

    const v23, 0xfffe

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

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v1, Lah/b5;

    const/4 v2, 0x7

    invoke-direct {v1, v2, v5, v4}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130491

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lsh/h;->i(Ljava/lang/String;)V

    const v1, 0x7f130151

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lgg/a;

    const/16 v1, 0x55

    invoke-direct {v12, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lbg/c;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, Lbg/c;-><init>(I)V

    const v23, 0xffce

    const/4 v11, 0x1

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130464

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1300af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " ("

    const-string v5, ")"

    invoke-static {v1, v3, v2, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lgg/a;

    const/16 v1, 0x43

    invoke-direct {v12, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lah/c5;

    const/4 v2, 0x5

    invoke-direct {v1, v4, v2}, Lah/c5;-><init>(Ljava/lang/Object;I)V

    const v23, 0xffde

    const/4 v11, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v6, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_cd
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    new-instance v7, Ljg/f;

    invoke-direct {v7, v1, v3}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x0

    invoke-virtual {v6, v3, v7}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f13001f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v6, "/"

    invoke-static {v2, v6, v3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/k3;

    const/4 v6, 0x3

    invoke-direct {v3, v6}, Lah/k3;-><init>(I)V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v5, v4, v2, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_10e
    .packed-switch 0x0
        :pswitch_cd
    .end packed-switch
.end method
