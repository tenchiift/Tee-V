###### Class zc.m1 (zc.m1)
.class public Lzc/m1;
.super Lzc/p1;

# interfaces
.implements Lzc/q;


# instance fields
.field public final c:Z


# direct methods
.method public constructor <init>()V
    .registers 7

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lzc/p1;-><init>(Z)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lzc/p1;->U(Lzc/j1;)V

    sget-object v2, Lzc/p1;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lzc/m;

    instance-of v4, v3, Lzc/n;

    if-eqz v4, :cond_17

    check-cast v3, Lzc/n;

    goto :goto_18

    :cond_17
    move-object v3, v1

    :goto_18
    const/4 v4, 0x0

    if-eqz v3, :cond_43

    iget-object v3, v3, Lzc/o1;->d:Lzc/p1;

    if-eqz v3, :cond_20

    goto :goto_21

    :cond_20
    move-object v3, v1

    :goto_21
    if-nez v3, :cond_24

    goto :goto_43

    :cond_24
    invoke-virtual {v3}, Lzc/p1;->O()Z

    move-result v5

    if-eqz v5, :cond_2b

    goto :goto_44

    :cond_2b
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lzc/m;

    instance-of v5, v3, Lzc/n;

    if-eqz v5, :cond_38

    check-cast v3, Lzc/n;

    goto :goto_39

    :cond_38
    move-object v3, v1

    :goto_39
    if-eqz v3, :cond_43

    iget-object v3, v3, Lzc/o1;->d:Lzc/p1;

    if-eqz v3, :cond_40

    goto :goto_41

    :cond_40
    move-object v3, v1

    :goto_41
    if-nez v3, :cond_24

    :cond_43
    :goto_43
    const/4 v0, 0x0

    :goto_44
    iput-boolean v0, p0, Lzc/m1;->c:Z

    return-void
.end method


# virtual methods
.method public final O()Z
    .registers 2

    iget-boolean v0, p0, Lzc/m1;->c:Z

    return v0
.end method

.method public final P()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
