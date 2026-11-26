###### Class ah.o4 (ah.o4)
.class public final synthetic Lah/o4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lah/d5;ILjava/lang/String;Ljava/lang/String;Lah/d5$a;)V
    .registers 7

    const/4 v0, 0x0

    iput v0, p0, Lah/o4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/o4;->d:Ljava/lang/Object;

    iput p2, p0, Lah/o4;->c:I

    iput-object p3, p0, Lah/o4;->b:Ljava/lang/String;

    iput-object p4, p0, Lah/o4;->e:Ljava/lang/Object;

    iput-object p5, p0, Lah/o4;->f:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lng/e;Luh/d;Ljava/lang/String;ILuh/b;)V
    .registers 7

    const/4 v0, 0x1

    iput v0, p0, Lah/o4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/o4;->d:Ljava/lang/Object;

    iput-object p2, p0, Lah/o4;->e:Ljava/lang/Object;

    iput-object p3, p0, Lah/o4;->b:Ljava/lang/String;

    iput p4, p0, Lah/o4;->c:I

    iput-object p5, p0, Lah/o4;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lah/o4;->a:I

    iget-object v1, p0, Lah/o4;->f:Ljava/lang/Object;

    iget-object v2, p0, Lah/o4;->e:Ljava/lang/Object;

    iget-object v3, p0, Lah/o4;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_6a

    check-cast v3, Lng/e;

    move-object v5, v2

    check-cast v5, Luh/d;

    move-object v9, v1

    check-cast v9, Luh/b;

    iget-wide v0, v5, Luh/d;->e:J

    iget-wide v6, v5, Luh/d;->f:J

    invoke-static {v3, v0, v1, v6, v7}, Luh/h;->a(Lng/e;JJ)Ljava/util/List;

    move-result-object v7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v4, Luh/a;

    iget-object v6, p0, Lah/o4;->b:Ljava/lang/String;

    iget v8, p0, Lah/o4;->c:I

    invoke-direct/range {v4 .. v9}, Luh/a;-><init>(Luh/d;Ljava/lang/String;Ljava/util/List;ILuh/b;)V

    const-wide/16 v2, 0x0

    cmp-long v5, v0, v2

    if-gtz v5, :cond_41

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4c

    :cond_41
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4f
    check-cast v3, Lah/d5;

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    check-cast v1, Lah/d5$a;

    iget v0, p0, Lah/o4;->c:I

    add-int/lit8 v6, v0, 0xb

    new-instance v4, Ljh/b;

    const/16 v8, 0x30

    iget-object v5, p0, Lah/o4;->b:Ljava/lang/String;

    move-object v9, v7

    invoke-direct/range {v4 .. v9}, Ljh/b;-><init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v3, v4, v1}, Lah/d5;->y(Ljh/a;Lah/d5$a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_4f
    .end packed-switch
.end method
