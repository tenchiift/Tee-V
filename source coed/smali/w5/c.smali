###### Class w5.c (w5.c)
.class public final Lw5/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ll5/i;)Lw5/b;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ld7/x;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    invoke-static {p0, v0}, Lw5/c$a;->a(Ll5/i;Ld7/x;)Lw5/c$a;

    move-result-object v2

    iget v2, v2, Lw5/c$a;->a:I

    const v3, 0x52494646

    const/4 v4, 0x0

    if-eq v2, v3, :cond_17

    return-object v4

    :cond_17
    iget-object v2, v0, Ld7/x;->a:[B

    const/4 v3, 0x4

    const/4 v5, 0x0

    invoke-interface {p0, v5, v2, v3}, Ll5/i;->f(I[BI)V

    invoke-virtual {v0, v5}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v2

    const v3, 0x57415645

    if-eq v2, v3, :cond_3e

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported RIFF format: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WavHeaderReader"

    invoke-static {v0, p0}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v4

    :cond_3e
    invoke-static {p0, v0}, Lw5/c$a;->a(Ll5/i;Ld7/x;)Lw5/c$a;

    move-result-object v2

    :goto_42
    iget-wide v3, v2, Lw5/c$a;->b:J

    iget v2, v2, Lw5/c$a;->a:I

    const v6, 0x666d7420

    if-eq v2, v6, :cond_54

    long-to-int v2, v3

    invoke-interface {p0, v2}, Ll5/i;->k(I)V

    invoke-static {p0, v0}, Lw5/c$a;->a(Ll5/i;Ld7/x;)Lw5/c$a;

    move-result-object v2

    goto :goto_42

    :cond_54
    const-wide/16 v6, 0x10

    cmp-long v2, v3, v6

    if-ltz v2, :cond_5c

    const/4 v2, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v2, 0x0

    :goto_5d
    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-interface {p0, v5, v2, v1}, Ll5/i;->f(I[BI)V

    invoke-virtual {v0, v5}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->j()I

    move-result v7

    invoke-virtual {v0}, Ld7/x;->j()I

    move-result v8

    invoke-virtual {v0}, Ld7/x;->i()I

    move-result v9

    invoke-virtual {v0}, Ld7/x;->i()I

    invoke-virtual {v0}, Ld7/x;->j()I

    move-result v10

    invoke-virtual {v0}, Ld7/x;->j()I

    move-result v11

    long-to-int v0, v3

    sub-int/2addr v0, v1

    if-lez v0, :cond_8a

    new-array v1, v0, [B

    invoke-interface {p0, v5, v1, v0}, Ll5/i;->f(I[BI)V

    :goto_88
    move-object v12, v1

    goto :goto_8d

    :cond_8a
    sget-object v1, Ld7/j0;->f:[B

    goto :goto_88

    :goto_8d
    new-instance v6, Lw5/b;

    invoke-direct/range {v6 .. v12}, Lw5/b;-><init>(IIIII[B)V

    return-object v6
.end method

###### Class w5.c.a (w5.c$a)
.class public final Lw5/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lw5/c$a;->a:I

    iput-wide p2, p0, Lw5/c$a;->b:J

    return-void
.end method

.method public static a(Ll5/i;Ld7/x;)Lw5/c$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p1, Ld7/x;->a:[B

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-interface {p0, v2, v0, v1}, Ll5/i;->f(I[BI)V

    invoke-virtual {p1, v2}, Ld7/x;->A(I)V

    invoke-virtual {p1}, Ld7/x;->d()I

    move-result p0

    invoke-virtual {p1}, Ld7/x;->h()J

    move-result-wide v0

    new-instance p1, Lw5/c$a;

    invoke-direct {p1, p0, v0, v1}, Lw5/c$a;-><init>(IJ)V

    return-object p1
.end method
