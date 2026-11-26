###### Class oh.h (oh.h)
.class public final synthetic Loh/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/io/Serializable;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Loh/h;->a:I

    iput-object p1, p0, Loh/h;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/h;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/h;->d:Ljava/io/Serializable;

    iput-object p4, p0, Loh/h;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v0, p0

    iget v1, v0, Loh/h;->a:I

    const/4 v2, 0x1

    iget-object v3, v0, Loh/h;->e:Ljava/lang/Object;

    iget-object v4, v0, Loh/h;->d:Ljava/io/Serializable;

    iget-object v5, v0, Loh/h;->c:Ljava/lang/Object;

    iget-object v6, v0, Loh/h;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_d2

    check-cast v6, Lwh/e;

    check-cast v5, Ljava/lang/String;

    check-cast v4, Ljava/lang/String;

    check-cast v3, Lwh/t0$a;

    iget-object v1, v6, Lwh/e;->a:Landroid/app/Activity;

    const-string v7, " ("

    const-string v8, ")"

    invoke-static {v5, v7, v4, v8}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lsh/h;

    const/4 v5, 0x0

    const/4 v8, 0x6

    invoke-direct {v7, v4, v5, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iput-boolean v2, v7, Lsh/h;->b:Z

    new-instance v4, Ljg/h1;

    invoke-direct {v4, v6, v2}, Ljg/h1;-><init>(Ljava/lang/Object;I)V

    iput-object v4, v7, Lsh/h;->m:Lpc/a;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f130062

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v4, 0x87400000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0xd7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v4, Lwh/i;

    invoke-direct {v4, v6, v3}, Lwh/i;-><init>(Lwh/e;Lwh/t0$a;)V

    const v24, 0xffbe

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v4

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v4, 0x88400000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0x9e5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v2, Lwh/l;

    invoke-direct {v2, v6, v3}, Lwh/l;-><init>(Lwh/e;Lwh/t0$a;)V

    move-object/from16 v23, v2

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v7, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_99
    check-cast v6, Landroid/util/JsonReader;

    check-cast v5, Ljava/util/ArrayList;

    check-cast v4, Ljava/lang/String;

    check-cast v3, Ljava/lang/String;

    new-instance v1, Lvg/u0$a;

    invoke-direct {v1}, Lvg/u0$a;-><init>()V

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lvg/c;

    invoke-direct {v2, v6, v4, v3, v1}, Lvg/c;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Lvg/u0$a;)V

    invoke-static {v6, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_b6
    check-cast v6, Landroid/app/Activity;

    check-cast v5, Llh/f;

    check-cast v4, Lcc/n;

    move-object v7, v3

    check-cast v7, Lpc/a;

    new-instance v3, Lkg/r0;

    const/4 v8, 0x1

    move-object/from16 v25, v6

    move-object v6, v4

    move-object/from16 v4, v25

    invoke-direct/range {v3 .. v8}, Lkg/r0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/4 v1, 0x2

    invoke-static {v4, v1, v2, v3}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_d2
    .packed-switch 0x0
        :pswitch_b6
        :pswitch_99
    .end packed-switch
.end method
