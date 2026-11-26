###### Class oh.m3 (oh.m3)
.class public final synthetic Loh/m3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lng/c;

.field public final synthetic b:Lsh/x;

.field public final synthetic c:Loh/p3;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lng/c;Lsh/x;Loh/p3;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/m3;->a:Lng/c;

    iput-object p2, p0, Loh/m3;->b:Lsh/x;

    iput-object p3, p0, Loh/m3;->c:Loh/p3;

    iput-boolean p4, p0, Loh/m3;->d:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x0

    const/16 v2, 0x3e

    iget-object v6, p0, Loh/m3;->a:Lng/c;

    invoke-static {v0, v6, v1, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v8

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Loh/t3;

    iget-object v4, p0, Loh/m3;->b:Lsh/x;

    iget-object v5, p0, Loh/m3;->c:Loh/p3;

    iget-boolean v7, p0, Loh/m3;->d:Z

    invoke-direct/range {v3 .. v8}, Loh/t3;-><init>(Lsh/x;Loh/p3;Lng/c;ZLjava/util/List;)V

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-gtz v2, :cond_38

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_43

    :cond_38
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_43
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
