###### Class ch.l (ch.l)
.class public final synthetic Lch/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/l;->a:I

    iput-object p1, p0, Lch/l;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Lch/l;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, v0, Lch/l;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_f4

    check-cast v4, Lsh/r;

    move-object/from16 v7, p1

    check-cast v7, Lng/h;

    move-object/from16 v1, p2

    check-cast v1, Lng/e;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, v7, Lng/h;->a:Ljava/lang/String;

    invoke-static {v1, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v8

    if-nez v8, :cond_26

    goto :goto_67

    :cond_26
    iget-object v1, v8, Lng/e;->f:Lng/c;

    new-instance v9, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_2f

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_33

    :cond_2f
    if-eqz v1, :cond_33

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    :cond_33
    :goto_33
    iget-object v1, v8, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v9, v3, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v4, Lsh/r;->b:Landroid/app/Activity;

    instance-of v1, v5, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v1, :cond_56

    check-cast v5, Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object v1, v4, Lsh/r;->b:Landroid/app/Activity;

    move-object v5, v1

    check-cast v5, Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v13, 0x0

    const/16 v14, 0x70

    const/4 v6, 0x1

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    invoke-static/range {v5 .. v14}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_67

    :cond_56
    const/4 v15, 0x0

    const/16 v16, 0x3e0

    const/4 v6, 0x1

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v8

    move-object v8, v7

    move-object/from16 v7, v17

    invoke-static/range {v5 .. v16}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    :goto_67
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_6a
    check-cast v4, Lcg/z;

    move-object/from16 v1, p1

    check-cast v1, Landroid/app/Activity;

    move-object/from16 v1, p2

    check-cast v1, Lstudio/scillarium/ottnavigator/c;

    const-wide v5, 0x67ff00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x680c00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->h:Lah/d5;

    invoke-virtual {v4}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lah/d5;->o(Ljava/lang/String;)Ljh/j;

    move-result-object v4

    if-eqz v4, :cond_b9

    iget-object v5, v4, Ljh/j;->b:Lng/j;

    sget-object v6, Lng/j;->g:Lng/j;

    if-eq v5, v6, :cond_9c

    move-object v3, v4

    :cond_9c
    if-eqz v3, :cond_b9

    const-wide v4, 0x681500000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Loh/d4;

    invoke-direct {v4}, Loh/d4;-><init>()V

    iput-object v3, v4, Loh/d4;->q0:Ljh/j;

    sget-object v3, Lcc/r;->a:Lcc/r;

    new-instance v3, Ljd/a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v4, v5, v3}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    :cond_b9
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_bc
    check-cast v4, Lstudio/scillarium/ottnavigator/StudioActivity;

    move-object/from16 v1, p1

    check-cast v1, Lng/c;

    move-object/from16 v1, p2

    check-cast v1, Lng/e;

    sget v5, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v5, 0x47c00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x6

    invoke-static {v4, v1, v3, v2}, Lstudio/scillarium/ottnavigator/StudioActivity;->p(Lstudio/scillarium/ottnavigator/StudioActivity;Lng/e;Lfg/c;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d7
    check-cast v4, Lpc/p;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/String;

    const-wide v5, 0x83e100000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz v4, :cond_f1

    invoke-interface {v4, v1, v3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f1
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_f4
    .packed-switch 0x0
        :pswitch_d7
        :pswitch_bc
        :pswitch_6a
    .end packed-switch
.end method
