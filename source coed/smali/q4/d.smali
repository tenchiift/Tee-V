###### Class q4.d (q4.d)
.class public final Lq4/d;
.super Ljava/lang/Object;

# interfaces
.implements Lq4/q;


# instance fields
.field public final a:Z

.field public final b:La5/l;

.field public final c:Lq4/j;

.field public final d:Lq4/f;

.field public final e:Lq4/b;

.field public final f:La5/j;

.field public final g:Lbb/a;

.field public final h:Ljava/lang/String;

.field public final i:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lq4/d$b;",
            ">;"
        }
    .end annotation
.end field

.field public j:I

.field public k:[Lq4/s;

.field public l:[Lq4/g;

.field public m:[J

.field public n:[J

.field public o:I

.field public p:Z

.field public q:[B

.field public r:Z

.field public s:J

.field public t:Ljava/io/IOException;

.field public u:Landroid/net/Uri;

.field public v:[B

.field public w:Ljava/lang/String;

.field public x:[B


# direct methods
.method public constructor <init>(ZLa5/l;Lq4/i;Lq4/b;La5/j;Lbb/a;)V
    .registers 20

    move-object/from16 v0, p3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lq4/d;->a:Z

    iput-object p2, p0, Lq4/d;->b:La5/l;

    move-object/from16 p1, p4

    iput-object p1, p0, Lq4/d;->e:Lq4/b;

    move-object/from16 p1, p5

    iput-object p1, p0, Lq4/d;->f:La5/j;

    move-object/from16 p1, p6

    iput-object p1, p0, Lq4/d;->g:Lbb/a;

    iget-object v1, v0, Lq4/i;->a:Ljava/lang/String;

    iput-object v1, p0, Lq4/d;->h:Ljava/lang/String;

    new-instance p1, Lq4/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/d;->c:Lq4/j;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lq4/d;->i:Ljava/util/ArrayList;

    iget p1, v0, Lq4/i;->b:I

    if-nez p1, :cond_31

    move-object p1, v0

    check-cast p1, Lq4/f;

    iput-object p1, p0, Lq4/d;->d:Lq4/f;

    return-void

    :cond_31
    new-instance v2, Le4/o;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-string v3, "0"

    const-string v4, "application/x-mpegURL"

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/high16 v7, -0x40800000    # -1.0f

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    invoke-direct/range {v2 .. v12}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance p2, Lq4/s;

    invoke-direct {p2, v1, v2}, Lq4/s;-><init>(Ljava/lang/String;Le4/o;)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lq4/f;

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v3

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lq4/f;-><init>(Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lq4/d;->d:Lq4/f;

    return-void
.end method


# virtual methods
.method public final a(Le4/o;)I
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lq4/d;->k:[Lq4/s;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    aget-object v1, v1, v0

    iget-object v1, v1, Lq4/s;->b:Le4/o;

    invoke-virtual {v1, p1}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid format: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(J)I
    .registers 12

    const-wide/16 v0, -0x1

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v0

    if-nez v4, :cond_9

    move-wide p1, v2

    :cond_9
    long-to-float p1, p1

    const p2, 0x3f4ccccd    # 0.8f

    mul-float p1, p1, p2

    float-to-int p1, p1

    const/4 p2, 0x0

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v4, -0x1

    :goto_14
    iget-object v5, p0, Lq4/d;->k:[Lq4/s;

    array-length v6, v5

    if-ge v1, v6, :cond_2e

    iget-object v6, p0, Lq4/d;->n:[J

    aget-wide v7, v6, v1

    cmp-long v6, v7, v2

    if-nez v6, :cond_2b

    aget-object v4, v5, v1

    iget-object v4, v4, Lq4/s;->b:Le4/o;

    iget v4, v4, Le4/o;->c:I

    if-gt v4, p1, :cond_2a

    return v1

    :cond_2a
    move v4, v1

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_2e
    if-eq v4, v0, :cond_31

    const/4 p2, 0x1

    :cond_31
    invoke-static {p2}, La1/h;->f(Z)V

    return v4
.end method

.method public final c(I)Lq4/d$c;
    .registers 14

    iget-object v0, p0, Lq4/d;->k:[Lq4/s;

    aget-object v0, v0, p1

    iget-object v0, v0, Lq4/s;->a:Ljava/lang/String;

    iget-object v1, p0, Lq4/d;->h:Ljava/lang/String;

    invoke-static {v1, v0}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    new-instance v2, La5/g;

    const/4 v10, 0x0

    const/4 v11, 0x1

    const-wide/16 v4, 0x0

    const-wide/16 v8, -0x1

    move-wide v6, v4

    invoke-direct/range {v2 .. v11}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    new-instance v4, Lq4/d$c;

    iget-object v7, p0, Lq4/d;->q:[B

    iget-object v8, p0, Lq4/d;->c:Lq4/j;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v10

    iget-object v5, p0, Lq4/d;->b:La5/l;

    move v9, p1

    move-object v6, v2

    invoke-direct/range {v4 .. v10}, Lq4/d$c;-><init>(La5/l;La5/g;[BLq4/j;ILjava/lang/String;)V

    return-object v4
.end method

.method public final d(I)V
    .registers 3

    iput p1, p0, Lq4/d;->j:I

    iget-object v0, p0, Lq4/d;->i:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/d$b;

    iget v0, p1, Lq4/d$b;->b:I

    iput v0, p0, Lq4/d;->o:I

    iget-object p1, p1, Lq4/d$b;->a:[Lq4/s;

    iput-object p1, p0, Lq4/d;->k:[Lq4/s;

    array-length v0, p1

    new-array v0, v0, [Lq4/g;

    iput-object v0, p0, Lq4/d;->l:[Lq4/g;

    array-length v0, p1

    new-array v0, v0, [J

    iput-object v0, p0, Lq4/d;->m:[J

    array-length p1, p1

    new-array p1, p1, [J

    iput-object p1, p0, Lq4/d;->n:[J

    return-void
.end method

.method public final e(Landroid/net/Uri;Ljava/lang/String;[B)V
    .registers 9

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0x"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_16
    move-object v0, p2

    :goto_17
    new-instance v1, Ljava/math/BigInteger;

    const/16 v2, 0x10

    invoke-direct {v1, v0, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v1}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    new-array v1, v2, [B

    array-length v3, v0

    if-le v3, v2, :cond_2a

    array-length v3, v0

    sub-int/2addr v3, v2

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    :goto_2b
    array-length v4, v0

    sub-int/2addr v2, v4

    add-int/2addr v2, v3

    array-length v4, v0

    sub-int/2addr v4, v3

    invoke-static {v0, v3, v1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p1, p0, Lq4/d;->u:Landroid/net/Uri;

    iput-object p3, p0, Lq4/d;->v:[B

    iput-object p2, p0, Lq4/d;->w:Ljava/lang/String;

    iput-object v1, p0, Lq4/d;->x:[B

    return-void
.end method

###### Class q4.d.a (q4.d$a)
.class public final Lq4/d$a;
.super Le4/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final j:Ljava/lang/String;

.field public final k:I

.field public l:[B


# direct methods
.method public constructor <init>(La5/l;La5/g;[BLjava/lang/String;I)V
    .registers 7

    const/4 v0, 0x3

    invoke-direct {p0, p1, p2, v0, p3}, Le4/n;-><init>(La5/l;La5/g;I[B)V

    iput-object p4, p0, Lq4/d$a;->j:Ljava/lang/String;

    iput p5, p0, Lq4/d$a;->k:I

    return-void
.end method


# virtual methods
.method public final k(I[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lq4/d$a;->l:[B

    return-void
.end method

###### Class q4.d.b (q4.d$b)
.class public final Lq4/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:[Lq4/s;

.field public final b:I

.field public final c:I

.field public final d:I


# direct methods
.method public constructor <init>(Lq4/s;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [Lq4/s;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iput-object v0, p0, Lq4/d$b;->a:[Lq4/s;

    iput v1, p0, Lq4/d$b;->b:I

    const/4 p1, -0x1

    iput p1, p0, Lq4/d$b;->c:I

    iput p1, p0, Lq4/d$b;->d:I

    return-void
.end method

.method public constructor <init>([Lq4/s;III)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/d$b;->a:[Lq4/s;

    iput p2, p0, Lq4/d$b;->b:I

    iput p3, p0, Lq4/d$b;->c:I

    iput p4, p0, Lq4/d$b;->d:I

    return-void
.end method

###### Class q4.d.c (q4.d$c)
.class public final Lq4/d$c;
.super Le4/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final j:I

.field public final k:Lq4/j;

.field public final l:Ljava/lang/String;

.field public m:[B

.field public n:Lq4/g;


# direct methods
.method public constructor <init>(La5/l;La5/g;[BLq4/j;ILjava/lang/String;)V
    .registers 8

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0, p3}, Le4/n;-><init>(La5/l;La5/g;I[B)V

    iput p5, p0, Lq4/d$c;->j:I

    iput-object p4, p0, Lq4/d$c;->k:Lq4/j;

    iput-object p6, p0, Lq4/d$c;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final k(I[B)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p2, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lq4/d$c;->m:[B

    new-instance p1, Ljava/io/ByteArrayInputStream;

    iget-object p2, p0, Lq4/d$c;->m:[B

    invoke-direct {p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    iget-object p2, p0, Lq4/d$c;->k:Lq4/j;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p2, p0, Lq4/d$c;->l:Ljava/lang/String;

    invoke-static {p2, p1}, Lq4/j;->b(Ljava/lang/String;Ljava/io/InputStream;)Lq4/i;

    move-result-object p1

    check-cast p1, Lq4/g;

    iput-object p1, p0, Lq4/d$c;->n:Lq4/g;

    return-void
.end method
