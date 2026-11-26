###### Class jg.l (jg.l)
.class public final synthetic Ljg/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ljg/l;->a:I

    iput-object p1, p0, Ljg/l;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget v1, v0, Ljg/l;->a:I

    const/4 v2, 0x0

    iget-object v3, v0, Ljg/l;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_b4

    check-cast v3, Lmg/t$c;

    move-object/from16 v1, p1

    check-cast v1, Lag/m;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Byte;

    invoke-virtual {v2}, Ljava/lang/Byte;->byteValue()B

    move-result v2

    iget-object v3, v3, Lmg/t$c;->e:Ljava/util/HashMap;

    invoke-static {v1, v3, v2}, Lmg/v;->b(Lag/m;Ljava/util/HashMap;B)Lng/e;

    move-result-object v1

    return-object v1

    :pswitch_1f
    check-cast v3, Lcg/z;

    move-object/from16 v4, p1

    check-cast v4, Landroid/app/Activity;

    move-object/from16 v1, p2

    check-cast v1, Lstudio/scillarium/ottnavigator/c;

    const-wide v5, 0x696900000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x696d00000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v6

    if-eqz v6, :cond_81

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6}, Lah/v1;->h(Lng/e;)Z

    move-result v1

    if-eqz v1, :cond_60

    sget-object v1, Lng/b;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/c;

    goto :goto_62

    :cond_60
    iget-object v1, v6, Lng/e;->f:Lng/c;

    :goto_62
    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_69

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_6f

    :cond_69
    iget-object v1, v6, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_6f

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_6f
    :goto_6f
    iget-object v1, v6, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/16 v15, 0x3e0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    :cond_81
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_84
    check-cast v3, Landroidx/fragment/app/FragmentActivity;

    move-object/from16 v4, p1

    check-cast v4, Lng/e;

    move-object/from16 v1, p2

    check-cast v1, Lng/c;

    sget-object v5, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_97

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_9d

    :cond_97
    iget-object v1, v4, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_9d

    iget-object v2, v1, Lng/c;->c:Ljava/lang/String;

    :cond_9d
    :goto_9d
    iget-object v1, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v6, v2, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v13, 0x3e0

    move-object v2, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v2 .. v13}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_84
        :pswitch_1f
    .end packed-switch
.end method
