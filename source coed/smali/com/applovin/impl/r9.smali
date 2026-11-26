###### Class com.applovin.impl.r9 (com.applovin.impl.r9)
.class public final synthetic Lcom/applovin/impl/r9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcom/applovin/impl/r9;->a:I

    iput-object p2, p0, Lcom/applovin/impl/r9;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/r9;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget v0, p0, Lcom/applovin/impl/r9;->a:I

    packed-switch v0, :pswitch_data_62

    iget-object v0, p0, Lcom/applovin/impl/r9;->b:Ljava/lang/Object;

    check-cast v0, Lg6/w;

    iget-object v1, p0, Lcom/applovin/impl/r9;->c:Ljava/lang/Object;

    check-cast v1, Ll5/u;

    iget-object v2, v0, Lg6/w;->q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v2, :cond_18

    move-object v2, v1

    goto :goto_1d

    :cond_18
    new-instance v2, Ll5/u$b;

    invoke-direct {v2, v3, v4}, Ll5/u$b;-><init>(J)V

    :goto_1d
    iput-object v2, v0, Lg6/w;->x:Ll5/u;

    invoke-interface {v1}, Ll5/u;->d()J

    move-result-wide v5

    iput-wide v5, v0, Lg6/w;->y:J

    iget-wide v5, v0, Lg6/w;->E:J

    const-wide/16 v7, -0x1

    const/4 v2, 0x1

    cmp-long v9, v5, v7

    if-nez v9, :cond_38

    invoke-interface {v1}, Ll5/u;->d()J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-nez v7, :cond_38

    const/4 v3, 0x1

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    :goto_39
    iput-boolean v3, v0, Lg6/w;->z:Z

    if-eqz v3, :cond_3e

    const/4 v2, 0x7

    :cond_3e
    iput v2, v0, Lg6/w;->A:I

    iget-object v2, v0, Lg6/w;->g:Lg6/x;

    iget-wide v3, v0, Lg6/w;->y:J

    invoke-interface {v1}, Ll5/u;->c()Z

    move-result v1

    iget-boolean v5, v0, Lg6/w;->z:Z

    invoke-virtual {v2, v3, v4, v1, v5}, Lg6/x;->w(JZZ)V

    iget-boolean v1, v0, Lg6/w;->u:Z

    if-nez v1, :cond_54

    invoke-virtual {v0}, Lg6/w;->y()V

    :cond_54
    return-void

    :pswitch_55
    iget-object v0, p0, Lcom/applovin/impl/r9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    iget-object v1, p0, Lcom/applovin/impl/r9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/h4;->e(Lcom/applovin/impl/h4;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_55
    .end packed-switch
.end method
