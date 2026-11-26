###### Class o4.c (o4.c)
.class public final Lo4/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Li4/b;)Lo4/b;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;,
            Lc4/b0;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lb5/m;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, Lb5/m;-><init>(I)V

    invoke-static {v0, v1}, Lo4/c$a;->a(Li4/b;Lb5/m;)Lo4/c$a;

    move-result-object v3

    iget v3, v3, Lo4/c$a;->a:I

    const-string v4, "RIFF"

    invoke-static {v4}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    if-eq v3, v4, :cond_19

    return-object v5

    :cond_19
    iget-object v3, v1, Lb5/m;->a:[B

    const/4 v4, 0x4

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6, v4, v6}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v1, v6}, Lb5/m;->w(I)V

    invoke-virtual {v1}, Lb5/m;->e()I

    move-result v3

    const-string v4, "WAVE"

    invoke-static {v4}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v4

    const-string v7, "WavHeaderReader"

    if-eq v3, v4, :cond_43

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported RIFF format: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    :cond_43
    invoke-static {v0, v1}, Lo4/c$a;->a(Li4/b;Lb5/m;)Lo4/c$a;

    move-result-object v3

    :goto_47
    iget-wide v8, v3, Lo4/c$a;->b:J

    iget v3, v3, Lo4/c$a;->a:I

    const-string v4, "fmt "

    invoke-static {v4}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v4

    if-eq v3, v4, :cond_5c

    long-to-int v3, v8

    invoke-virtual {v0, v3, v6}, Li4/b;->a(IZ)Z

    invoke-static {v0, v1}, Lo4/c$a;->a(Li4/b;Lb5/m;)Lo4/c$a;

    move-result-object v3

    goto :goto_47

    :cond_5c
    const-wide/16 v3, 0x10

    const/4 v10, 0x1

    cmp-long v11, v8, v3

    if-ltz v11, :cond_65

    const/4 v3, 0x1

    goto :goto_66

    :cond_65
    const/4 v3, 0x0

    :goto_66
    invoke-static {v3}, La1/h;->f(Z)V

    iget-object v3, v1, Lb5/m;->a:[B

    invoke-virtual {v0, v3, v6, v2, v6}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v1, v6}, Lb5/m;->w(I)V

    invoke-virtual {v1}, Lb5/m;->i()I

    move-result v3

    invoke-virtual {v1}, Lb5/m;->i()I

    move-result v12

    invoke-virtual {v1}, Lb5/m;->g()I

    move-result v13

    const-string v4, "Top bit not zero: "

    if-ltz v13, :cond_eb

    invoke-virtual {v1}, Lb5/m;->g()I

    move-result v14

    if-ltz v14, :cond_e1

    invoke-virtual {v1}, Lb5/m;->i()I

    move-result v15

    invoke-virtual {v1}, Lb5/m;->i()I

    move-result v1

    mul-int v4, v12, v1

    div-int/lit8 v4, v4, 0x8

    if-ne v15, v4, :cond_d3

    invoke-static {v1}, Lb5/r;->h(I)I

    move-result v17

    if-nez v17, :cond_ad

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported WAV bit depth: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    :cond_ad
    if-eq v3, v10, :cond_c6

    const v4, 0xfffe

    if-eq v3, v4, :cond_c6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported WAV format type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v5

    :cond_c6
    long-to-int v3, v8

    sub-int/2addr v3, v2

    invoke-virtual {v0, v3, v6}, Li4/b;->a(IZ)Z

    new-instance v11, Lo4/b;

    move/from16 v16, v1

    invoke-direct/range {v11 .. v17}, Lo4/b;-><init>(IIIIII)V

    return-object v11

    :cond_d3
    new-instance v0, Lc4/b0;

    const-string v1, "Expected block alignment: "

    const-string v2, "; got: "

    invoke-static {v4, v1, v15, v2}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v14, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_eb
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {v13, v4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class o4.c.a (o4.c$a)
.class public final Lo4/c$a;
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

    iput p1, p0, Lo4/c$a;->a:I

    iput-wide p2, p0, Lo4/c$a;->b:J

    return-void
.end method

.method public static a(Li4/b;Lb5/m;)Lo4/c$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p1, Lb5/m;->a:[B

    const/16 v1, 0x8

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1, v2}, Li4/b;->b([BIIZ)Z

    invoke-virtual {p1, v2}, Lb5/m;->w(I)V

    invoke-virtual {p1}, Lb5/m;->e()I

    move-result p0

    invoke-virtual {p1}, Lb5/m;->h()J

    move-result-wide v0

    new-instance p1, Lo4/c$a;

    invoke-direct {p1, p0, v0, v1}, Lo4/c$a;-><init>(IJ)V

    return-object p1
.end method
