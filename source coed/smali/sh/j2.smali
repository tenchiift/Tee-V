###### Class sh.j2 (sh.j2)
.class public final Lsh/j2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lsh/h2;


# direct methods
.method public constructor <init>(Lsh/h2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j2;->a:Lsh/h2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x7efd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lsh/j2;->a:Lsh/h2;

    iget-object v1, v0, Lsh/h2;->g:Lsh/h2$a;

    const/4 v3, 0x0

    if-nez v1, :cond_1e

    const-wide v4, 0x7f0000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v3

    :cond_1e
    iget-object v1, v1, Lsh/h2$a;->g:Landroid/widget/TextView;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    if-eqz v1, :cond_30

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_30
    new-instance v1, Lsh/i2;

    invoke-direct {v1, v3, v0, p1}, Lsh/i2;-><init>(Ljava/lang/ref/WeakReference;Lsh/h2;Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    cmp-long p1, v4, v2

    if-gtz p1, :cond_47

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_52

    :cond_47
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_52
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
