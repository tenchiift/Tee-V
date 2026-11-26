###### Class q2.f (q2.f)
.class public final Lq2/f;
.super Lq2/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "NetworkNotRoamingCtrlr"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b(Lt2/p;)Z
    .registers 3

    iget-object p1, p1, Lt2/p;->j:Lk2/c;

    iget-object p1, p1, Lk2/c;->a:Lk2/l;

    sget-object v0, Lk2/l;->d:Lk2/l;

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 6

    check-cast p1, Lp2/b;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge v0, v1, :cond_17

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-boolean p1, p1, Lp2/b;->a:Z

    xor-int/2addr p1, v2

    return p1

    :cond_17
    iget-boolean v0, p1, Lp2/b;->a:Z

    if-eqz v0, :cond_21

    iget-boolean p1, p1, Lp2/b;->d:Z

    if-nez p1, :cond_20

    goto :goto_21

    :cond_20
    return v3

    :cond_21
    :goto_21
    return v2
.end method
