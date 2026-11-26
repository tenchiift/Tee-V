###### Class cc.n (cc.n)
.class public final Lcc/n;
.super Ljava/lang/Object;

# interfaces
.implements Lcc/e;
.implements Ljava/io/Serializable;


# instance fields
.field public a:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+TT;>;"
        }
    .end annotation
.end field

.field public volatile b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcc/n;->a:Lpc/a;

    sget-object p1, Lcc/q;->a:Lcc/q;

    iput-object p1, p0, Lcc/n;->b:Ljava/lang/Object;

    iput-object p0, p0, Lcc/n;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcc/n;->b:Ljava/lang/Object;

    sget-object v1, Lcc/q;->a:Lcc/q;

    if-eq v0, v1, :cond_7

    return-object v0

    :cond_7
    iget-object v0, p0, Lcc/n;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    iget-object v2, p0, Lcc/n;->b:Ljava/lang/Object;

    if-eq v2, v1, :cond_f

    goto :goto_1a

    :cond_f
    iget-object v1, p0, Lcc/n;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcc/n;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lcc/n;->a:Lpc/a;
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1c

    :goto_1a
    monitor-exit v0

    return-object v2

    :catchall_1c
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final k()Z
    .registers 3

    iget-object v0, p0, Lcc/n;->b:Ljava/lang/Object;

    sget-object v1, Lcc/q;->a:Lcc/q;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcc/n;->k()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const-string v0, "Lazy value not initialized yet."

    return-object v0
.end method
