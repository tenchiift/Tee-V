###### Class qe.o (qe.o)
.class public final Lqe/o;
.super Lk7/c;

# interfaces
.implements Lqe/l;


# instance fields
.field public a:I


# virtual methods
.method public final b()I
    .registers 2

    iget v0, p0, Lqe/o;->a:I

    invoke-static {v0}, Lqe/q;->b(I)I

    move-result v0

    div-int/lit16 v0, v0, 0x400

    add-int/lit8 v0, v0, 0x68

    return v0
.end method

.method public final d(Ljava/io/InputStream;Lqe/a;)Ljava/io/InputStream;
    .registers 5

    new-instance v0, Lqe/q;

    iget v1, p0, Lqe/o;->a:I

    invoke-direct {v0, p1, v1, p2}, Lqe/q;-><init>(Ljava/io/InputStream;ILqe/a;)V

    return-object v0
.end method
