###### Class w4.b (w4.b)
.class public final Lw4/b;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/e;
.implements Lz3/b$a;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lw4/b;->a:Ljava/lang/Object;

    iput-object p2, p0, Lw4/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)I
    .registers 5

    iget-object v0, p0, Lw4/b;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1, v1}, Lb5/r;->b([JJZZ)I

    move-result p1

    array-length p2, v0

    if-ge p1, p2, :cond_d

    return p1

    :cond_d
    const/4 p1, -0x1

    return p1
.end method

.method public b(J)Ljava/util/List;
    .registers 5

    iget-object v0, p0, Lw4/b;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lb5/r;->c([JJZ)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1a

    iget-object p2, p0, Lw4/b;->a:Ljava/lang/Object;

    check-cast p2, [Lu4/b;

    aget-object p1, p2, p1

    if-nez p1, :cond_15

    goto :goto_1a

    :cond_15
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1a
    :goto_1a
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public d(I)J
    .registers 6

    iget-object v0, p0, Lw4/b;->b:Ljava/lang/Object;

    check-cast v0, [J

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ltz p1, :cond_a

    const/4 v3, 0x1

    goto :goto_b

    :cond_a
    const/4 v3, 0x0

    :goto_b
    invoke-static {v3}, La1/h;->d(Z)V

    array-length v3, v0

    if-ge p1, v3, :cond_12

    const/4 v1, 0x1

    :cond_12
    invoke-static {v1}, La1/h;->d(Z)V

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public e()I
    .registers 2

    iget-object v0, p0, Lw4/b;->b:Ljava/lang/Object;

    check-cast v0, [J

    array-length v0, v0

    return v0
.end method

.method public execute()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lw4/b;->a:Ljava/lang/Object;

    check-cast v0, Lx3/j;

    iget-object v1, p0, Lw4/b;->b:Ljava/lang/Object;

    check-cast v1, Ls3/c;

    iget-object v0, v0, Lx3/j;->c:Ly3/c;

    invoke-interface {v0, v1}, Ly3/c;->J(Ls3/c;)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method
