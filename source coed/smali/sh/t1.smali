###### Class sh.t1 (sh.t1)
.class public final synthetic Lsh/t1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/t1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v0, p0

    iget v1, v0, Lsh/t1;->a:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_be

    move-object/from16 v1, p1

    check-cast v1, Landroid/view/View;

    new-instance v2, Lsh/p3$i;

    invoke-direct {v2, v1}, Lsh/p3$i;-><init>(Landroid/view/View;)V

    return-object v2

    :pswitch_12
    move-object/from16 v1, p1

    check-cast v1, Lsh/h$c;

    sget-object v2, Lkg/f3;->d:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->a()Z

    move-result v2

    invoke-virtual {v1, v2}, Lsh/h$c;->a(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_22
    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    invoke-virtual {v1}, Lnh/u;->g()Z

    move-result v3

    iget-object v4, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v3, :cond_99

    new-instance v5, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f130419

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v6, 0x7f13041b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ". "

    invoke-static {v3, v7, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    invoke-direct {v5, v3, v2, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v2, 0x7f130046

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Lsh/w1;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1}, Lsh/w1;-><init>(ILnh/u;)V

    const v22, 0xfffe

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

    const/16 v20, 0x0

    move-object/from16 v21, v2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f1303f4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Lah/u3;

    const/16 v3, 0xc

    invoke-direct {v2, v1, v3}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v21, v2

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    goto :goto_a9

    :cond_99
    iget-object v6, v1, Lnh/u;->d:Lng/h;

    iget-object v7, v1, Lnh/u;->b:Lng/e;

    iget-object v8, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v12, 0x0

    const/16 v13, 0x70

    const/4 v5, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v4 .. v13}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :goto_a9
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_ac
    move-object/from16 v1, p1

    check-cast v1, Lnh/u;

    new-instance v1, Lcc/o;

    new-instance v3, Lgg/a;

    const/16 v4, 0x5a

    invoke-direct {v3, v4}, Lgg/a;-><init>(I)V

    invoke-direct {v1, v3, v2, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    nop

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_ac
        :pswitch_22
        :pswitch_12
    .end packed-switch
.end method
