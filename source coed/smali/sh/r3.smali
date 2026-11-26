###### Class sh.r3 (sh.r3)
.class public final synthetic Lsh/r3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lsh/r3;->a:I

    iput-object p2, p0, Lsh/r3;->b:Ljava/lang/Object;

    iput-object p3, p0, Lsh/r3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 11

    iget p1, p0, Lsh/r3;->a:I

    const/4 v0, 0x1

    iget-object v1, p0, Lsh/r3;->c:Ljava/lang/Object;

    iget-object v2, p0, Lsh/r3;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_3a

    check-cast v2, Lth/c;

    check-cast v1, Lng/i;

    invoke-virtual {v2, v1}, Lth/c;->e(Ljava/lang/Object;)V

    return v0

    :pswitch_12
    check-cast v2, Lsh/p3;

    check-cast v1, Lng/e;

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-wide v3, v2, Lsh/p3;->p:J

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v5, v5, v7

    double-to-long v5, v5

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long p1, v3, v5

    if-gez p1, :cond_38

    invoke-virtual {v2, v1}, Lsh/p3;->i(Ljava/lang/Object;)Z

    move-result v0

    :cond_38
    return v0

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_12
    .end packed-switch
.end method
