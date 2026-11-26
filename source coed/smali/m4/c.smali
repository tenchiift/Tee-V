###### Class m4.c (m4.c)
.class public final Lm4/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lm4/e$b;

.field public final b:Lb5/m;

.field public final c:Lm4/e$a;

.field public d:I

.field public e:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lm4/e$b;

    invoke-direct {v0}, Lm4/e$b;-><init>()V

    iput-object v0, p0, Lm4/c;->a:Lm4/e$b;

    new-instance v0, Lb5/m;

    const/16 v1, 0x11a

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lm4/c;->b:Lb5/m;

    new-instance v0, Lm4/e$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lm4/c;->c:Lm4/e$a;

    const/4 v0, -0x1

    iput v0, p0, Lm4/c;->d:I

    return-void
.end method


# virtual methods
.method public final a(Li4/b;Lb5/m;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x1

    if-nez v1, :cond_62

    iget v3, p0, Lm4/c;->d:I

    iget-object v4, p0, Lm4/c;->c:Lm4/e$a;

    iget-object v5, p0, Lm4/c;->a:Lm4/e$b;

    if-gez v3, :cond_30

    iget-object v3, p0, Lm4/c;->b:Lb5/m;

    invoke-static {p1, v5, v3, v2}, Lm4/e;->b(Li4/b;Lm4/e$b;Lb5/m;Z)Z

    move-result v3

    if-nez v3, :cond_16

    return v0

    :cond_16
    iget v3, v5, Lm4/e$b;->d:I

    iget v6, v5, Lm4/e$b;->a:I

    and-int/2addr v6, v2

    if-ne v6, v2, :cond_2a

    iget v6, p2, Lb5/m;->c:I

    if-nez v6, :cond_2a

    invoke-static {v5, v0, v4}, Lm4/e;->a(Lm4/e$b;ILm4/e$a;)V

    iget v6, v4, Lm4/e$a;->b:I

    iget v7, v4, Lm4/e$a;->a:I

    add-int/2addr v3, v7

    goto :goto_2b

    :cond_2a
    const/4 v6, 0x0

    :goto_2b
    invoke-virtual {p1, v3}, Li4/b;->f(I)V

    iput v6, p0, Lm4/c;->d:I

    :cond_30
    iget v3, p0, Lm4/c;->d:I

    invoke-static {v5, v3, v4}, Lm4/e;->a(Lm4/e$b;ILm4/e$a;)V

    iget v3, p0, Lm4/c;->d:I

    iget v6, v4, Lm4/e$a;->b:I

    add-int/2addr v3, v6

    iget v6, v4, Lm4/e$a;->a:I

    if-lez v6, :cond_5a

    iget-object v1, p2, Lb5/m;->a:[B

    iget v7, p2, Lb5/m;->c:I

    invoke-virtual {p1, v1, v7, v6, v0}, Li4/b;->e([BIIZ)Z

    iget v1, p2, Lb5/m;->c:I

    iget v4, v4, Lm4/e$a;->a:I

    add-int/2addr v1, v4

    invoke-virtual {p2, v1}, Lb5/m;->v(I)V

    iget-object v1, v5, Lm4/e$b;->f:[I

    add-int/lit8 v4, v3, -0x1

    aget v1, v1, v4

    const/16 v4, 0xff

    if-eq v1, v4, :cond_59

    const/4 v1, 0x1

    goto :goto_5a

    :cond_59
    const/4 v1, 0x0

    :cond_5a
    :goto_5a
    iget v2, v5, Lm4/e$b;->c:I

    if-ne v3, v2, :cond_5f

    const/4 v3, -0x1

    :cond_5f
    iput v3, p0, Lm4/c;->d:I

    goto :goto_2

    :cond_62
    return v2
.end method
