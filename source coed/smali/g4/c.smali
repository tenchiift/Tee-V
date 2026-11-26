###### Class g4.c (g4.c)
.class public final Lg4/c;
.super Ljava/lang/Object;

# interfaces
.implements Lf4/c;
.implements Lj6/c;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x2

    iput v0, p0, Lg4/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lg4/c;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I[I)V
    .registers 7

    const/4 v0, 0x3

    iput v0, p0, Lg4/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_13

    aget v3, p2, v2

    if-eqz v3, :cond_10

    goto :goto_14

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_13
    const/4 v2, -0x1

    :goto_14
    if-gez v2, :cond_17

    const/4 v2, 0x0

    :cond_17
    array-length v0, p2

    sub-int/2addr v0, v2

    add-int/2addr v0, p1

    new-array p1, v0, [I

    const/4 v3, 0x0

    :goto_1d
    if-ge v3, v0, :cond_24

    aput v1, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_24
    iput-object p1, p0, Lg4/c;->b:Ljava/lang/Object;

    array-length v0, p2

    sub-int/2addr v0, v2

    :goto_28
    if-ge v1, v0, :cond_33

    add-int v3, v2, v1

    aget v3, p2, v3

    aput v3, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    :cond_33
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lg4/c;->a:I

    iput-object p1, p0, Lg4/c;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)J
    .registers 3

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public b(JJ)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public b(JJ)J
    .registers 5

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public c()Z
    .registers 2

    iget v0, p0, Lg4/c;->a:I

    packed-switch v0, :pswitch_data_a

    const/4 v0, 0x1

    return v0

    :pswitch_7
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x0
        :pswitch_7
    .end packed-switch
.end method

.method public d()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public d()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e(JJ)J
    .registers 5

    return-wide p3
.end method

.method public f(JJ)J
    .registers 5

    const-wide/16 p1, 0x0

    return-wide p1
.end method

.method public g(IJ)J
    .registers 4

    return-wide p2
.end method

.method public h(I)Lg4/g;
    .registers 2

    iget-object p1, p0, Lg4/c;->b:Ljava/lang/Object;

    check-cast p1, Lg4/g;

    return-object p1
.end method

.method public i(JJ)J
    .registers 5

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    return-wide p1
.end method

.method public j(J)Lk6/i;
    .registers 3

    iget-object p1, p0, Lg4/c;->b:Ljava/lang/Object;

    check-cast p1, Lk6/i;

    return-object p1
.end method

.method public k(J)J
    .registers 3

    const-wide/16 p1, 0x1

    return-wide p1
.end method

.method public l(J)I
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public m(I)J
    .registers 4

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public n(JJ)J
    .registers 5

    const-wide/16 p1, 0x1

    return-wide p1
.end method

.method public o(Lg4/c;)Lg4/c;
    .registers 13

    iget-object v0, p0, Lg4/c;->b:Ljava/lang/Object;

    check-cast v0, [I

    array-length v1, v0

    iget-object v2, p1, Lg4/c;->b:Ljava/lang/Object;

    check-cast v2, [I

    array-length v3, v2

    sub-int/2addr v1, v3

    if-gez v1, :cond_e

    return-object p0

    :cond_e
    const/4 v1, 0x0

    aget v3, v0, v1

    sget-object v4, Lzb/i;->b:[I

    aget v3, v4, v3

    aget v5, v2, v1

    aget v4, v4, v5

    sub-int/2addr v3, v4

    array-length v4, v0

    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    array-length v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_22
    if-ge v5, v4, :cond_3a

    aget v7, v2, v5

    add-int/lit8 v8, v6, 0x1

    aget v9, v0, v6

    sget-object v10, Lzb/i;->b:[I

    aget v7, v10, v7

    add-int/2addr v7, v3

    invoke-static {v7}, Lzb/i;->a(I)I

    move-result v7

    xor-int/2addr v7, v9

    aput v7, v0, v6

    add-int/lit8 v5, v5, 0x1

    move v6, v8

    goto :goto_22

    :cond_3a
    new-instance v2, Lg4/c;

    invoke-direct {v2, v1, v0}, Lg4/c;-><init>(I[I)V

    invoke-virtual {v2, p1}, Lg4/c;->o(Lg4/c;)Lg4/c;

    move-result-object p1

    return-object p1
.end method
