###### Class nh.b0 (nh.b0)
.class public final Lnh/b0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lnh/d0;


# direct methods
.method public constructor <init>(Lng/e;Lnh/d0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/b0;->a:Lng/e;

    iput-object p2, p0, Lnh/b0;->b:Lnh/d0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lnh/b0;->a:Lng/e;

    iget-object v2, p0, Lnh/b0;->b:Lnh/d0;

    iget-object v2, v2, Lnh/d0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->b:Lng/e;

    invoke-virtual {v1, v2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    return-void

    :cond_10
    iget-object v1, p0, Lnh/b0;->b:Lnh/d0;

    iget-object v2, v1, Lnh/d0;->a:Lnh/u;

    iget v3, v2, Lnh/u;->c:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_39

    iget-object v3, v2, Lnh/u;->d:Lng/h;

    if-nez v3, :cond_26

    iget-object v2, v2, Lnh/u;->b:Lng/e;

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V

    return-void

    :catch_24
    move-exception v1

    goto :goto_3e

    :cond_26
    iget-wide v4, v2, Lnh/u;->f:J

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v2, v0

    :goto_30
    invoke-virtual {v2}, Log/i0;->f()J

    move-result-wide v6

    add-long/2addr v6, v4

    invoke-static {v1, v3, v6, v7}, Lnh/d0;->c(Lnh/d0;Lng/h;J)V

    return-void

    :cond_39
    const/4 v2, 0x3

    invoke-static {v1, v0, v2}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3d} :catch_24

    return-void

    :goto_3e
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
