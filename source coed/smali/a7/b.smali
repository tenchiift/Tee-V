###### Class a7.b (a7.b)
.class public final La7/b;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/d;
.implements Lu3/b;


# instance fields
.field public a:Ljava/lang/Object;


# virtual methods
.method public a(J)I
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    iget-object p1, p0, La7/b;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    return-object p1

    :cond_b
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public d(I)J
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    invoke-static {p1}, Ld7/a;->b(Z)V

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public get()Ljava/lang/Object;
    .registers 6

    new-instance v0, La4/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, La4/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sget-object v2, Ly3/a;->f:Ly3/a;

    if-eqz v2, :cond_1e

    iget-object v3, p0, La7/b;->a:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/gms/internal/cast/m;

    invoke-virtual {v3}, Lcom/google/android/gms/internal/cast/m;->get()Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Ly3/g;

    check-cast v3, Ly3/l;

    invoke-direct {v4, v0, v1, v2, v3}, Ly3/g;-><init>(La4/a;La4/a;Ly3/a;Ly3/l;)V

    return-object v4

    :cond_1e
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Cannot return null from a non-@Nullable @Provides method"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
