###### Class v5.i (v5.i)
.class public final Lv5/i;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lv5/d0$a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[Ll5/w;

.field public c:Z

.field public d:I

.field public e:I

.field public f:J


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lv5/d0$a;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/i;->a:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ll5/w;

    iput-object p1, p0, Lv5/i;->b:[Ll5/w;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/i;->f:J

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/i;->c:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/i;->f:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 8

    iget-boolean v0, p0, Lv5/i;->c:Z

    if-eqz v0, :cond_60

    iget v0, p0, Lv5/i;->d:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_27

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x0

    goto :goto_24

    :cond_13
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_1d

    iput-boolean v2, p0, Lv5/i;->c:Z

    :cond_1d
    iget v0, p0, Lv5/i;->d:I

    sub-int/2addr v0, v3

    iput v0, p0, Lv5/i;->d:I

    iget-boolean v0, p0, Lv5/i;->c:Z

    :goto_24
    if-nez v0, :cond_27

    goto :goto_60

    :cond_27
    iget v0, p0, Lv5/i;->d:I

    if-ne v0, v3, :cond_45

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    if-nez v0, :cond_33

    const/4 v0, 0x0

    goto :goto_42

    :cond_33
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    if-eqz v0, :cond_3b

    iput-boolean v2, p0, Lv5/i;->c:Z

    :cond_3b
    iget v0, p0, Lv5/i;->d:I

    sub-int/2addr v0, v3

    iput v0, p0, Lv5/i;->d:I

    iget-boolean v0, p0, Lv5/i;->c:Z

    :goto_42
    if-nez v0, :cond_45

    goto :goto_60

    :cond_45
    iget v0, p1, Ld7/x;->b:I

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v1

    iget-object v3, p0, Lv5/i;->b:[Ll5/w;

    array-length v4, v3

    :goto_4e
    if-ge v2, v4, :cond_5b

    aget-object v5, v3, v2

    invoke-virtual {p1, v0}, Ld7/x;->A(I)V

    invoke-interface {v5, v1, p1}, Ll5/w;->a(ILd7/x;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_5b
    iget p1, p0, Lv5/i;->e:I

    add-int/2addr p1, v1

    iput p1, p0, Lv5/i;->e:I

    :cond_60
    :goto_60
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 9

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lv5/i;->b:[Ll5/w;

    array-length v2, v1

    if-ge v0, v2, :cond_44

    iget-object v2, p0, Lv5/i;->a:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lv5/d0$a;

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v3, p2, Lv5/d0$c;->d:I

    const/4 v4, 0x3

    invoke-interface {p1, v3, v4}, Ll5/j;->b(II)Ll5/w;

    move-result-object v3

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v5, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v5, "application/dvbsubs"

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v5, v2, Lv5/d0$a;->b:[B

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iget-object v2, v2, Lv5/d0$a;->a:Ljava/lang/String;

    iput-object v2, v4, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v3, v2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    aput-object v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_44
    return-void
.end method

.method public final e()V
    .registers 13

    iget-boolean v0, p0, Lv5/i;->c:Z

    if-eqz v0, :cond_27

    iget-wide v0, p0, Lv5/i;->f:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-eqz v5, :cond_25

    iget-object v0, p0, Lv5/i;->b:[Ll5/w;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_25

    aget-object v5, v0, v2

    iget-wide v6, p0, Lv5/i;->f:J

    iget v9, p0, Lv5/i;->e:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Ll5/w;->d(JIIILl5/w$a;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_25
    iput-boolean v4, p0, Lv5/i;->c:Z

    :cond_27
    return-void
.end method

.method public final f(IJ)V
    .registers 6

    and-int/lit8 p1, p1, 0x4

    if-nez p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Lv5/i;->c:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_13

    iput-wide p2, p0, Lv5/i;->f:J

    :cond_13
    const/4 p1, 0x0

    iput p1, p0, Lv5/i;->e:I

    const/4 p1, 0x2

    iput p1, p0, Lv5/i;->d:I

    return-void
.end method
