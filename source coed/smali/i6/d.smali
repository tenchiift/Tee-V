###### Class i6.d (i6.d)
.class public final Li6/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/j;
.implements Li6/f;


# static fields
.field public static final j:Ll5/t;


# instance fields
.field public final a:Ll5/h;

.field public final b:I

.field public final c:Lcom/google/android/exoplayer2/Format;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Li6/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public e:Z

.field public f:Li6/f$a;

.field public g:J

.field public h:Ll5/u;

.field public i:[Lcom/google/android/exoplayer2/Format;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ll5/t;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Li6/d;->j:Ll5/t;

    return-void
.end method

.method public constructor <init>(Ll5/h;ILcom/google/android/exoplayer2/Format;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li6/d;->a:Ll5/h;

    iput p2, p0, Li6/d;->b:I

    iput-object p3, p0, Li6/d;->c:Lcom/google/android/exoplayer2/Format;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Li6/d;->d:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final a(Ll5/u;)V
    .registers 2

    iput-object p1, p0, Li6/d;->h:Ll5/u;

    return-void
.end method

.method public final b(II)Ll5/w;
    .registers 8

    iget-object v0, p0, Li6/d;->d:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li6/d$a;

    if-nez v1, :cond_40

    iget-object v1, p0, Li6/d;->i:[Lcom/google/android/exoplayer2/Format;

    if-nez v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    invoke-static {v1}, Ld7/a;->d(Z)V

    new-instance v1, Li6/d$a;

    iget v2, p0, Li6/d;->b:I

    if-ne p2, v2, :cond_1d

    iget-object v2, p0, Li6/d;->c:Lcom/google/android/exoplayer2/Format;

    goto :goto_1e

    :cond_1d
    const/4 v2, 0x0

    :goto_1e
    invoke-direct {v1, p1, p2, v2}, Li6/d$a;-><init>(IILcom/google/android/exoplayer2/Format;)V

    iget-object v2, p0, Li6/d;->f:Li6/f$a;

    iget-wide v3, p0, Li6/d;->g:J

    if-nez v2, :cond_2c

    iget-object p2, v1, Li6/d$a;->c:Ll5/g;

    iput-object p2, v1, Li6/d$a;->e:Ll5/w;

    goto :goto_3d

    :cond_2c
    iput-wide v3, v1, Li6/d$a;->f:J

    check-cast v2, Li6/c;

    invoke-virtual {v2, p2}, Li6/c;->a(I)Ll5/w;

    move-result-object p2

    iput-object p2, v1, Li6/d$a;->e:Ll5/w;

    iget-object v2, v1, Li6/d$a;->d:Lcom/google/android/exoplayer2/Format;

    if-eqz v2, :cond_3d

    invoke-interface {p2, v2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_3d
    :goto_3d
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_40
    return-object v1
.end method

.method public final c(Li6/f$a;JJ)V
    .registers 12

    iput-object p1, p0, Li6/d;->f:Li6/f$a;

    iput-wide p4, p0, Li6/d;->g:J

    iget-boolean v0, p0, Li6/d;->e:Z

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v3, 0x0

    iget-object v5, p0, Li6/d;->a:Ll5/h;

    if-nez v0, :cond_1f

    invoke-interface {v5, p0}, Ll5/h;->e(Ll5/j;)V

    cmp-long p1, p2, v1

    if-eqz p1, :cond_1b

    invoke-interface {v5, v3, v4, p2, p3}, Ll5/h;->b(JJ)V

    :cond_1b
    const/4 p1, 0x1

    iput-boolean p1, p0, Li6/d;->e:Z

    return-void

    :cond_1f
    cmp-long v0, p2, v1

    if-nez v0, :cond_24

    move-wide p2, v3

    :cond_24
    invoke-interface {v5, v3, v4, p2, p3}, Ll5/h;->b(JJ)V

    const/4 p2, 0x0

    :goto_28
    iget-object p3, p0, Li6/d;->d:Landroid/util/SparseArray;

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p2, v0, :cond_54

    invoke-virtual {p3, p2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Li6/d$a;

    if-nez p1, :cond_3d

    iget-object v0, p3, Li6/d$a;->c:Ll5/g;

    iput-object v0, p3, Li6/d$a;->e:Ll5/w;

    goto :goto_51

    :cond_3d
    iput-wide p4, p3, Li6/d$a;->f:J

    iget v0, p3, Li6/d$a;->a:I

    move-object v1, p1

    check-cast v1, Li6/c;

    invoke-virtual {v1, v0}, Li6/c;->a(I)Ll5/w;

    move-result-object v0

    iput-object v0, p3, Li6/d$a;->e:Ll5/w;

    iget-object p3, p3, Li6/d$a;->d:Lcom/google/android/exoplayer2/Format;

    if-eqz p3, :cond_51

    invoke-interface {v0, p3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_51
    :goto_51
    add-int/lit8 p2, p2, 0x1

    goto :goto_28

    :cond_54
    return-void
.end method

.method public final e()V
    .registers 5

    iget-object v0, p0, Li6/d;->d:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    new-array v1, v1, [Lcom/google/android/exoplayer2/Format;

    const/4 v2, 0x0

    :goto_9
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1f

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li6/d$a;

    iget-object v3, v3, Li6/d$a;->d:Lcom/google/android/exoplayer2/Format;

    invoke-static {v3}, Ld7/a;->e(Ljava/lang/Object;)V

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1f
    iput-object v1, p0, Li6/d;->i:[Lcom/google/android/exoplayer2/Format;

    return-void
.end method

###### Class i6.d.a (i6.d$a)
.class public final Li6/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Lcom/google/android/exoplayer2/Format;

.field public final c:Ll5/g;

.field public d:Lcom/google/android/exoplayer2/Format;

.field public e:Ll5/w;

.field public f:J


# direct methods
.method public constructor <init>(IILcom/google/android/exoplayer2/Format;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Li6/d$a;->a:I

    iput-object p3, p0, Li6/d$a;->b:Lcom/google/android/exoplayer2/Format;

    new-instance p1, Ll5/g;

    invoke-direct {p1}, Ll5/g;-><init>()V

    iput-object p1, p0, Li6/d$a;->c:Ll5/g;

    return-void
.end method


# virtual methods
.method public final synthetic a(ILd7/x;)V
    .registers 3

    invoke-static {p0, p2, p1}, Landroidx/mediarouter/media/x;->a(Ll5/w;Ld7/x;I)V

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/Format;)V
    .registers 4

    iget-object v0, p0, Li6/d$a;->b:Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_8

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/Format;->e(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;

    move-result-object p1

    :cond_8
    iput-object p1, p0, Li6/d$a;->d:Lcom/google/android/exoplayer2/Format;

    iget-object v0, p0, Li6/d$a;->e:Ll5/w;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 5

    iget-object v0, p0, Li6/d$a;->e:Ll5/w;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2}, Ll5/w;->a(ILd7/x;)V

    return-void
.end method

.method public final d(JIIILl5/w$a;)V
    .registers 15

    iget-wide v0, p0, Li6/d$a;->f:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_13

    cmp-long v2, p1, v0

    if-ltz v2, :cond_13

    iget-object v0, p0, Li6/d$a;->c:Ll5/g;

    iput-object v0, p0, Li6/d$a;->e:Ll5/w;

    :cond_13
    iget-object v1, p0, Li6/d$a;->e:Ll5/w;

    sget v0, Ld7/j0;->a:I

    move-wide v2, p1

    move v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-interface/range {v1 .. v7}, Ll5/w;->d(JIIILl5/w$a;)V

    return-void
.end method

.method public final e(Lc7/g;IZ)I
    .registers 6

    iget-object v0, p0, Li6/d$a;->e:Ll5/w;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2, p3}, Ll5/w;->e(Lc7/g;IZ)I

    move-result p1

    return p1
.end method
