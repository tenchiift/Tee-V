###### Class n4.n (n4.n)
.class public final Ln4/n;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final m:J

.field public static final n:J

.field public static final o:J

.field public static final synthetic p:I


# instance fields
.field public final b:Ln4/m;

.field public final c:I

.field public final d:Lb5/m;

.field public final e:Lb5/l;

.field public final f:Landroid/util/SparseIntArray;

.field public final g:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ln4/n$d;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Landroid/util/SparseBooleanArray;

.field public i:Li4/f;

.field public j:Z

.field public k:I

.field public l:Ln4/i;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "AC-3"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Ln4/n;->m:J

    const-string v0, "EAC3"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Ln4/n;->n:J

    const-string v0, "HEVC"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Ln4/n;->o:J

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    new-instance v0, Ln4/m;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ln4/m;-><init>(J)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ln4/n;-><init>(Ln4/m;I)V

    return-void
.end method

.method public constructor <init>(Ln4/m;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/n;->b:Ln4/m;

    iput p2, p0, Ln4/n;->c:I

    new-instance p1, Lb5/m;

    const/16 p2, 0x3ac

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Ln4/n;->d:Lb5/m;

    new-instance p1, Lb5/l;

    const/4 p2, 0x3

    new-array v0, p2, [B

    invoke-direct {p1, v0, p2}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/n;->e:Lb5/l;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ln4/n;->g:Landroid/util/SparseArray;

    new-instance p2, Landroid/util/SparseBooleanArray;

    invoke-direct {p2}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p2, p0, Ln4/n;->h:Landroid/util/SparseBooleanArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Ln4/n;->f:Landroid/util/SparseIntArray;

    invoke-virtual {p2}, Landroid/util/SparseBooleanArray;->clear()V

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    new-instance p2, Ln4/n$a;

    invoke-direct {p2, p0}, Ln4/n$a;-><init>(Ln4/n;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x0

    iput-object p1, p0, Ln4/n;->l:Ln4/i;

    const/16 p1, 0x2000

    iput p1, p0, Ln4/n;->k:I

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Ln4/n;->b:Ln4/m;

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, Ln4/m;->c:J

    iget-object v0, p0, Ln4/n;->d:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->t()V

    iget-object v0, p0, Ln4/n;->f:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    iget-object v0, p0, Ln4/n;->h:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0}, Landroid/util/SparseBooleanArray;->clear()V

    iget-object v0, p0, Ln4/n;->g:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    new-instance v1, Ln4/n$a;

    invoke-direct {v1, p0}, Ln4/n$a;-><init>(Ln4/n;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ln4/n;->l:Ln4/i;

    const/16 v0, 0x2000

    iput v0, p0, Ln4/n;->k:I

    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Ln4/n;->d:Lb5/m;

    iget-object v0, v0, Lb5/m;->a:[B

    const/16 v1, 0x3ac

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Li4/b;->b([BIIZ)Z

    const/4 v1, 0x0

    :goto_b
    const/16 v3, 0xbc

    if-ge v1, v3, :cond_27

    const/4 v3, 0x0

    :goto_10
    const/4 v4, 0x5

    if-ne v3, v4, :cond_18

    invoke-virtual {p1, v1}, Li4/b;->f(I)V

    const/4 p1, 0x1

    return p1

    :cond_18
    mul-int/lit16 v4, v3, 0xbc

    add-int/2addr v4, v1

    aget-byte v4, v0, v4

    const/16 v5, 0x47

    if-eq v4, v5, :cond_24

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_27
    return v2
.end method

.method public final f(Li4/f;)V
    .registers 3

    iput-object p1, p0, Ln4/n;->i:Li4/f;

    sget-object v0, Li4/l;->a:Li4/l$a;

    invoke-interface {p1, v0}, Li4/f;->d(Li4/l;)V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object p2, p0, Ln4/n;->d:Lb5/m;

    iget-object v0, p2, Lb5/m;->a:[B

    iget v1, p2, Lb5/m;->b:I

    rsub-int v1, v1, 0x3ac

    const/4 v2, 0x0

    const/16 v3, 0xbc

    if-ge v1, v3, :cond_1b

    invoke-virtual {p2}, Lb5/m;->a()I

    move-result v1

    if-lez v1, :cond_18

    iget v4, p2, Lb5/m;->b:I

    invoke-static {v0, v4, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_18
    invoke-virtual {p2, v1, v0}, Lb5/m;->u(I[B)V

    :cond_1b
    :goto_1b
    invoke-virtual {p2}, Lb5/m;->a()I

    move-result v1

    if-ge v1, v3, :cond_32

    iget v1, p2, Lb5/m;->c:I

    rsub-int v4, v1, 0x3ac

    invoke-virtual {p1, v0, v1, v4}, Li4/b;->c([BII)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_2d

    return v5

    :cond_2d
    add-int/2addr v1, v4

    invoke-virtual {p2, v1}, Lb5/m;->v(I)V

    goto :goto_1b

    :cond_32
    iget p1, p2, Lb5/m;->c:I

    iget v1, p2, Lb5/m;->b:I

    :goto_36
    if-ge v1, p1, :cond_41

    aget-byte v4, v0, v1

    const/16 v5, 0x47

    if-eq v4, v5, :cond_41

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_41
    invoke-virtual {p2, v1}, Lb5/m;->w(I)V

    add-int/2addr v1, v3

    if-le v1, p1, :cond_48

    return v2

    :cond_48
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lb5/m;->x(I)V

    const/4 v3, 0x3

    iget-object v4, p0, Ln4/n;->e:Lb5/l;

    invoke-virtual {p2, v4, v3}, Lb5/m;->d(Lb5/l;I)V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-virtual {p2, v1}, Lb5/m;->w(I)V

    return v2

    :cond_5c
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v3

    invoke-virtual {v4, v0}, Lb5/l;->l(I)V

    const/16 v5, 0xd

    invoke-virtual {v4, v5}, Lb5/l;->f(I)I

    move-result v5

    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v7

    const/4 v8, 0x4

    invoke-virtual {v4, v8}, Lb5/l;->f(I)I

    move-result v4

    iget v8, p0, Ln4/n;->c:I

    and-int/lit8 v8, v8, 0x10

    if-nez v8, :cond_9a

    add-int/lit8 v8, v4, -0x1

    iget-object v9, p0, Ln4/n;->f:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v5, v8}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    invoke-virtual {v9, v5, v4}, Landroid/util/SparseIntArray;->put(II)V

    if-ne v8, v4, :cond_93

    if-eqz v7, :cond_9a

    invoke-virtual {p2, v1}, Lb5/m;->w(I)V

    return v2

    :cond_93
    add-int/2addr v8, v0

    rem-int/lit8 v8, v8, 0x10

    if-eq v4, v8, :cond_9a

    const/4 v4, 0x1

    goto :goto_9b

    :cond_9a
    const/4 v4, 0x0

    :goto_9b
    if-eqz v6, :cond_a4

    invoke-virtual {p2}, Lb5/m;->n()I

    move-result v6

    invoke-virtual {p2, v6}, Lb5/m;->x(I)V

    :cond_a4
    if-eqz v7, :cond_c9

    iget-object v6, p0, Ln4/n;->g:Landroid/util/SparseArray;

    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ln4/n$d;

    if-eqz v5, :cond_c9

    if-eqz v4, :cond_b5

    invoke-virtual {v5}, Ln4/n$d;->b()V

    :cond_b5
    invoke-virtual {p2, v1}, Lb5/m;->v(I)V

    iget-object v4, p0, Ln4/n;->i:Li4/f;

    invoke-virtual {v5, p2, v3, v4}, Ln4/n$d;->a(Lb5/m;ZLi4/f;)V

    iget v3, p2, Lb5/m;->b:I

    if-gt v3, v1, :cond_c2

    goto :goto_c3

    :cond_c2
    const/4 v0, 0x0

    :goto_c3
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-virtual {p2, p1}, Lb5/m;->v(I)V

    :cond_c9
    invoke-virtual {p2, v1}, Lb5/m;->w(I)V

    return v2
.end method

###### Class n4.n.a (n4.n$a)
.class public final Ln4/n$a;
.super Ln4/n$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Lb5/m;

.field public final b:Lb5/l;

.field public c:I

.field public d:I

.field public e:I

.field public final synthetic f:Ln4/n;


# direct methods
.method public constructor <init>(Ln4/n;)V
    .registers 4

    iput-object p1, p0, Ln4/n$a;->f:Ln4/n;

    invoke-direct {p0}, Ln4/n$d;-><init>()V

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/n$a;->a:Lb5/m;

    new-instance p1, Lb5/l;

    const/4 v0, 0x4

    new-array v1, v0, [B

    invoke-direct {p1, v1, v0}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/n$a;->b:Lb5/l;

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;ZLi4/f;)V
    .registers 11

    const/4 p3, 0x3

    const/4 v0, 0x0

    iget-object v1, p0, Ln4/n$a;->a:Lb5/m;

    iget-object v2, p0, Ln4/n$a;->b:Lb5/l;

    if-eqz p2, :cond_38

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result p2

    invoke-virtual {p1, p2}, Lb5/m;->x(I)V

    invoke-virtual {p1, v2, p3}, Lb5/m;->d(Lb5/l;I)V

    const/16 p2, 0xc

    invoke-virtual {v2, p2}, Lb5/l;->l(I)V

    invoke-virtual {v2, p2}, Lb5/l;->f(I)I

    move-result p2

    iput p2, p0, Ln4/n$a;->c:I

    iput v0, p0, Ln4/n$a;->d:I

    iget-object p2, v2, Lb5/l;->b:[B

    const/4 v3, -0x1

    invoke-static {p3, p2, v3}, Lb5/r;->e(I[BI)I

    move-result p2

    iput p2, p0, Ln4/n$a;->e:I

    iget p2, p0, Ln4/n$a;->c:I

    invoke-virtual {v1}, Lb5/m;->b()I

    move-result v3

    if-ge v3, p2, :cond_33

    new-array v3, p2, [B

    goto :goto_35

    :cond_33
    iget-object v3, v1, Lb5/m;->a:[B

    :goto_35
    invoke-virtual {v1, p2, v3}, Lb5/m;->u(I[B)V

    :cond_38
    invoke-virtual {p1}, Lb5/m;->a()I

    move-result p2

    iget v3, p0, Ln4/n$a;->c:I

    iget v4, p0, Ln4/n$a;->d:I

    sub-int/2addr v3, v4

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object v3, v1, Lb5/m;->a:[B

    iget v4, p0, Ln4/n$a;->d:I

    invoke-virtual {p1, v4, v3, p2}, Lb5/m;->c(I[BI)V

    iget p1, p0, Ln4/n$a;->d:I

    add-int/2addr p1, p2

    iput p1, p0, Ln4/n$a;->d:I

    iget p2, p0, Ln4/n$a;->c:I

    if-ge p1, p2, :cond_56

    goto :goto_94

    :cond_56
    iget-object p1, v1, Lb5/m;->a:[B

    iget v3, p0, Ln4/n$a;->e:I

    invoke-static {p2, p1, v3}, Lb5/r;->e(I[BI)I

    move-result p1

    if-eqz p1, :cond_61

    goto :goto_94

    :cond_61
    const/4 p1, 0x5

    invoke-virtual {v1, p1}, Lb5/m;->x(I)V

    iget p1, p0, Ln4/n$a;->c:I

    add-int/lit8 p1, p1, -0x9

    const/4 p2, 0x4

    div-int/2addr p1, p2

    :goto_6b
    if-ge v0, p1, :cond_94

    invoke-virtual {v1, v2, p2}, Lb5/m;->d(Lb5/l;I)V

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lb5/l;->f(I)I

    move-result v3

    invoke-virtual {v2, p3}, Lb5/l;->l(I)V

    const/16 v4, 0xd

    if-nez v3, :cond_81

    invoke-virtual {v2, v4}, Lb5/l;->l(I)V

    goto :goto_91

    :cond_81
    invoke-virtual {v2, v4}, Lb5/l;->f(I)I

    move-result v3

    iget-object v4, p0, Ln4/n$a;->f:Ln4/n;

    iget-object v5, v4, Ln4/n;->g:Landroid/util/SparseArray;

    new-instance v6, Ln4/n$c;

    invoke-direct {v6, v4, v3}, Ln4/n$c;-><init>(Ln4/n;I)V

    invoke-virtual {v5, v3, v6}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_91
    add-int/lit8 v0, v0, 0x1

    goto :goto_6b

    :cond_94
    :goto_94
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

###### Class n4.n.b (n4.n$b)
.class public final Ln4/n$b;
.super Ln4/n$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ln4/e;

.field public final b:Ln4/m;

.field public final c:Lb5/l;

.field public d:I

.field public e:I

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:I

.field public j:I

.field public k:Z

.field public l:J


# direct methods
.method public constructor <init>(Ln4/e;Ln4/m;)V
    .registers 4

    invoke-direct {p0}, Ln4/n$d;-><init>()V

    iput-object p1, p0, Ln4/n$b;->a:Ln4/e;

    iput-object p2, p0, Ln4/n$b;->b:Ln4/m;

    new-instance p1, Lb5/l;

    const/16 p2, 0xa

    new-array v0, p2, [B

    invoke-direct {p1, v0, p2}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/n$b;->c:Lb5/l;

    const/4 p1, 0x0

    iput p1, p0, Ln4/n$b;->d:I

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;ZLi4/f;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "TsExtractor"

    const/4 v3, 0x0

    iget-object v4, v0, Ln4/n$b;->a:Ln4/e;

    const/4 v5, -0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz p2, :cond_3f

    iget v9, v0, Ln4/n$b;->d:I

    if-eq v9, v7, :cond_36

    if-eq v9, v6, :cond_16

    goto :goto_3b

    :cond_16
    iget v9, v0, Ln4/n$b;->j:I

    if-eq v9, v5, :cond_32

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Unexpected start indicator: expected "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, v0, Ln4/n$b;->j:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " more bytes"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    invoke-virtual {v4}, Ln4/e;->b()V

    goto :goto_3b

    :cond_36
    const-string v9, "Unexpected start indicator reading extended header"

    invoke-static {v2, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3b
    iput v8, v0, Ln4/n$b;->d:I

    iput v3, v0, Ln4/n$b;->e:I

    :cond_3f
    :goto_3f
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v9

    if-lez v9, :cond_196

    iget v9, v0, Ln4/n$b;->d:I

    if-eqz v9, :cond_187

    iget-object v10, v0, Ln4/n$b;->c:Lb5/l;

    if-eq v9, v8, :cond_118

    if-eq v9, v7, :cond_7f

    if-eq v9, v6, :cond_56

    :cond_51
    :goto_51
    move-object v6, v4

    const/4 v11, -0x1

    const/4 v15, 0x3

    goto/16 :goto_191

    :cond_56
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v9

    iget v10, v0, Ln4/n$b;->j:I

    if-ne v10, v5, :cond_60

    const/4 v10, 0x0

    goto :goto_62

    :cond_60
    sub-int v10, v9, v10

    :goto_62
    if-lez v10, :cond_6b

    sub-int/2addr v9, v10

    iget v10, v1, Lb5/m;->b:I

    add-int/2addr v10, v9

    invoke-virtual {v1, v10}, Lb5/m;->v(I)V

    :cond_6b
    invoke-virtual {v4, v1}, Ln4/e;->a(Lb5/m;)V

    iget v10, v0, Ln4/n$b;->j:I

    if-eq v10, v5, :cond_51

    sub-int/2addr v10, v9

    iput v10, v0, Ln4/n$b;->j:I

    if-nez v10, :cond_51

    invoke-virtual {v4}, Ln4/e;->b()V

    iput v8, v0, Ln4/n$b;->d:I

    iput v3, v0, Ln4/n$b;->e:I

    goto :goto_51

    :cond_7f
    const/16 v9, 0xa

    iget v11, v0, Ln4/n$b;->i:I

    invoke-static {v9, v11}, Ljava/lang/Math;->min(II)I

    move-result v9

    iget-object v11, v10, Lb5/l;->b:[B

    invoke-virtual {v0, v1, v11, v9}, Ln4/n$b;->c(Lb5/m;[BI)Z

    move-result v9

    if-eqz v9, :cond_115

    const/4 v9, 0x0

    iget v11, v0, Ln4/n$b;->i:I

    invoke-virtual {v0, v1, v9, v11}, Ln4/n$b;->c(Lb5/m;[BI)Z

    move-result v9

    if-eqz v9, :cond_115

    invoke-virtual {v10, v3}, Lb5/l;->i(I)V

    const-wide/16 v11, -0x1

    iput-wide v11, v0, Ln4/n$b;->l:J

    iget-boolean v9, v0, Ln4/n$b;->f:Z

    if-eqz v9, :cond_101

    const/4 v9, 0x4

    invoke-virtual {v10, v9}, Lb5/l;->l(I)V

    invoke-virtual {v10, v6}, Lb5/l;->f(I)I

    move-result v11

    int-to-long v11, v11

    const/16 v13, 0x1e

    shl-long/2addr v11, v13

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    const/16 v14, 0xf

    invoke-virtual {v10, v14}, Lb5/l;->f(I)I

    move-result v15

    shl-int/2addr v15, v14

    move-object/from16 v16, v4

    int-to-long v3, v15

    or-long/2addr v3, v11

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    invoke-virtual {v10, v14}, Lb5/l;->f(I)I

    move-result v11

    int-to-long v11, v11

    or-long/2addr v3, v11

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    iget-boolean v11, v0, Ln4/n$b;->h:Z

    iget-object v12, v0, Ln4/n$b;->b:Ln4/m;

    if-nez v11, :cond_f9

    iget-boolean v11, v0, Ln4/n$b;->g:Z

    if-eqz v11, :cond_f9

    invoke-virtual {v10, v9}, Lb5/l;->l(I)V

    invoke-virtual {v10, v6}, Lb5/l;->f(I)I

    move-result v9

    int-to-long v5, v9

    shl-long/2addr v5, v13

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    invoke-virtual {v10, v14}, Lb5/l;->f(I)I

    move-result v9

    shl-int/2addr v9, v14

    move-object v13, v12

    int-to-long v11, v9

    or-long/2addr v5, v11

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    invoke-virtual {v10, v14}, Lb5/l;->f(I)I

    move-result v9

    int-to-long v11, v9

    or-long/2addr v5, v11

    invoke-virtual {v10, v8}, Lb5/l;->l(I)V

    invoke-virtual {v13, v5, v6}, Ln4/m;->a(J)J

    iput-boolean v8, v0, Ln4/n$b;->h:Z

    goto :goto_fa

    :cond_f9
    move-object v13, v12

    :goto_fa
    invoke-virtual {v13, v3, v4}, Ln4/m;->a(J)J

    move-result-wide v3

    iput-wide v3, v0, Ln4/n$b;->l:J

    goto :goto_103

    :cond_101
    move-object/from16 v16, v4

    :goto_103
    iget-wide v3, v0, Ln4/n$b;->l:J

    iget-boolean v5, v0, Ln4/n$b;->k:Z

    move-object/from16 v6, v16

    invoke-virtual {v6, v3, v4, v5}, Ln4/e;->c(JZ)V

    const/4 v15, 0x3

    iput v15, v0, Ln4/n$b;->d:I

    const/4 v3, 0x0

    iput v3, v0, Ln4/n$b;->e:I

    :cond_112
    :goto_112
    const/4 v11, -0x1

    goto/16 :goto_191

    :cond_115
    move-object v6, v4

    const/4 v15, 0x3

    goto :goto_112

    :cond_118
    move-object v6, v4

    const/4 v15, 0x3

    iget-object v4, v10, Lb5/l;->b:[B

    const/16 v5, 0x9

    invoke-virtual {v0, v1, v4, v5}, Ln4/n$b;->c(Lb5/m;[BI)Z

    move-result v4

    if-eqz v4, :cond_112

    invoke-virtual {v10, v3}, Lb5/l;->i(I)V

    const/16 v3, 0x18

    invoke-virtual {v10, v3}, Lb5/l;->f(I)I

    move-result v3

    if-eq v3, v8, :cond_146

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected start code prefix: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v11, -0x1

    iput v11, v0, Ln4/n$b;->j:I

    const/4 v3, 0x0

    const/4 v11, -0x1

    goto :goto_181

    :cond_146
    const/16 v3, 0x8

    invoke-virtual {v10, v3}, Lb5/l;->l(I)V

    const/16 v4, 0x10

    invoke-virtual {v10, v4}, Lb5/l;->f(I)I

    move-result v4

    const/4 v5, 0x5

    invoke-virtual {v10, v5}, Lb5/l;->l(I)V

    invoke-virtual {v10}, Lb5/l;->e()Z

    move-result v5

    iput-boolean v5, v0, Ln4/n$b;->k:Z

    invoke-virtual {v10, v7}, Lb5/l;->l(I)V

    invoke-virtual {v10}, Lb5/l;->e()Z

    move-result v5

    iput-boolean v5, v0, Ln4/n$b;->f:Z

    invoke-virtual {v10}, Lb5/l;->e()Z

    move-result v5

    iput-boolean v5, v0, Ln4/n$b;->g:Z

    const/4 v5, 0x6

    invoke-virtual {v10, v5}, Lb5/l;->l(I)V

    invoke-virtual {v10, v3}, Lb5/l;->f(I)I

    move-result v3

    iput v3, v0, Ln4/n$b;->i:I

    if-nez v4, :cond_17a

    const/4 v11, -0x1

    iput v11, v0, Ln4/n$b;->j:I

    goto :goto_180

    :cond_17a
    const/4 v11, -0x1

    add-int/lit8 v4, v4, -0x3

    sub-int/2addr v4, v3

    iput v4, v0, Ln4/n$b;->j:I

    :goto_180
    const/4 v3, 0x2

    :goto_181
    iput v3, v0, Ln4/n$b;->d:I

    const/4 v3, 0x0

    iput v3, v0, Ln4/n$b;->e:I

    goto :goto_191

    :cond_187
    move-object v6, v4

    const/4 v11, -0x1

    const/4 v15, 0x3

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v4

    invoke-virtual {v1, v4}, Lb5/m;->x(I)V

    :goto_191
    move-object v4, v6

    const/4 v5, -0x1

    const/4 v6, 0x3

    goto/16 :goto_3f

    :cond_196
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ln4/n$b;->d:I

    iput v0, p0, Ln4/n$b;->e:I

    iput-boolean v0, p0, Ln4/n$b;->h:Z

    iget-object v0, p0, Ln4/n$b;->a:Ln4/e;

    invoke-virtual {v0}, Ln4/e;->d()V

    return-void
.end method

.method public final c(Lb5/m;[BI)Z
    .registers 7

    invoke-virtual {p1}, Lb5/m;->a()I

    move-result v0

    iget v1, p0, Ln4/n$b;->e:I

    sub-int v1, p3, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    if-gtz v0, :cond_10

    return v1

    :cond_10
    if-nez p2, :cond_16

    invoke-virtual {p1, v0}, Lb5/m;->x(I)V

    goto :goto_1b

    :cond_16
    iget v2, p0, Ln4/n$b;->e:I

    invoke-virtual {p1, v2, p2, v0}, Lb5/m;->c(I[BI)V

    :goto_1b
    iget p1, p0, Ln4/n$b;->e:I

    add-int/2addr p1, v0

    iput p1, p0, Ln4/n$b;->e:I

    if-ne p1, p3, :cond_23

    return v1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

###### Class n4.n.c (n4.n$c)
.class public final Ln4/n$c;
.super Ln4/n$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final a:Lb5/l;

.field public final b:Lb5/m;

.field public final c:I

.field public d:I

.field public e:I

.field public f:I

.field public final synthetic g:Ln4/n;


# direct methods
.method public constructor <init>(Ln4/n;I)V
    .registers 5

    iput-object p1, p0, Ln4/n$c;->g:Ln4/n;

    invoke-direct {p0}, Ln4/n$d;-><init>()V

    new-instance p1, Lb5/l;

    const/4 v0, 0x5

    new-array v1, v0, [B

    invoke-direct {p1, v1, v0}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/n$c;->a:Lb5/l;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/n$c;->b:Lb5/m;

    iput p2, p0, Ln4/n$c;->c:I

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;ZLi4/f;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    iget-object v3, v0, Ln4/n$c;->g:Ln4/n;

    iget-object v4, v3, Ln4/n;->h:Landroid/util/SparseBooleanArray;

    iget-object v5, v3, Ln4/n;->g:Landroid/util/SparseArray;

    iget v6, v3, Ln4/n;->c:I

    const/4 v7, -0x1

    const/16 v8, 0xc

    const/4 v9, 0x3

    const/4 v10, 0x0

    iget-object v11, v0, Ln4/n$c;->b:Lb5/m;

    iget-object v12, v0, Ln4/n$c;->a:Lb5/l;

    if-eqz p2, :cond_46

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v13

    invoke-virtual {v1, v13}, Lb5/m;->x(I)V

    invoke-virtual {v1, v12, v9}, Lb5/m;->d(Lb5/l;I)V

    invoke-virtual {v12, v8}, Lb5/l;->l(I)V

    invoke-virtual {v12, v8}, Lb5/l;->f(I)I

    move-result v13

    iput v13, v0, Ln4/n$c;->d:I

    iput v10, v0, Ln4/n$c;->e:I

    iget-object v13, v12, Lb5/l;->b:[B

    invoke-static {v9, v13, v7}, Lb5/r;->e(I[BI)I

    move-result v13

    iput v13, v0, Ln4/n$c;->f:I

    iget v13, v0, Ln4/n$c;->d:I

    invoke-virtual {v11}, Lb5/m;->b()I

    move-result v14

    if-ge v14, v13, :cond_41

    new-array v14, v13, [B

    goto :goto_43

    :cond_41
    iget-object v14, v11, Lb5/m;->a:[B

    :goto_43
    invoke-virtual {v11, v13, v14}, Lb5/m;->u(I[B)V

    :cond_46
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v13

    iget v14, v0, Ln4/n$c;->d:I

    iget v15, v0, Ln4/n$c;->e:I

    sub-int/2addr v14, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    iget-object v14, v11, Lb5/m;->a:[B

    iget v15, v0, Ln4/n$c;->e:I

    invoke-virtual {v1, v15, v14, v13}, Lb5/m;->c(I[BI)V

    iget v1, v0, Ln4/n$c;->e:I

    add-int/2addr v1, v13

    iput v1, v0, Ln4/n$c;->e:I

    iget v13, v0, Ln4/n$c;->d:I

    if-ge v1, v13, :cond_64

    goto :goto_6e

    :cond_64
    iget-object v1, v11, Lb5/m;->a:[B

    iget v14, v0, Ln4/n$c;->f:I

    invoke-static {v13, v1, v14}, Lb5/r;->e(I[BI)I

    move-result v1

    if-eqz v1, :cond_6f

    :goto_6e
    return-void

    :cond_6f
    const/4 v1, 0x7

    invoke-virtual {v11, v1}, Lb5/m;->x(I)V

    const/4 v1, 0x2

    invoke-virtual {v11, v12, v1}, Lb5/m;->d(Lb5/l;I)V

    const/4 v13, 0x4

    invoke-virtual {v12, v13}, Lb5/l;->l(I)V

    invoke-virtual {v12, v8}, Lb5/l;->f(I)I

    move-result v14

    invoke-virtual {v11, v14}, Lb5/m;->x(I)V

    and-int/lit8 v15, v6, 0x10

    const/16 v7, 0x15

    if-eqz v15, :cond_97

    iget-object v15, v3, Ln4/n;->l:Ln4/i;

    if-nez v15, :cond_97

    new-instance v15, Ln4/i;

    invoke-interface {v2, v7}, Li4/f;->k(I)Li4/m;

    move-result-object v10

    invoke-direct {v15, v10}, Ln4/i;-><init>(Li4/m;)V

    iput-object v15, v3, Ln4/n;->l:Ln4/i;

    :cond_97
    iget v10, v0, Ln4/n$c;->d:I

    add-int/lit8 v10, v10, -0x9

    sub-int/2addr v10, v14

    sub-int/2addr v10, v13

    :goto_9d
    if-lez v10, :cond_21c

    const/4 v15, 0x5

    invoke-virtual {v11, v12, v15}, Lb5/m;->d(Lb5/l;I)V

    const/16 v14, 0x8

    invoke-virtual {v12, v14}, Lb5/l;->f(I)I

    move-result v14

    invoke-virtual {v12, v9}, Lb5/l;->l(I)V

    const/16 v7, 0xd

    invoke-virtual {v12, v7}, Lb5/l;->f(I)I

    move-result v7

    invoke-virtual {v12, v13}, Lb5/l;->l(I)V

    invoke-virtual {v12, v8}, Lb5/l;->f(I)I

    move-result v13

    const/4 v8, 0x6

    if-ne v14, v8, :cond_10b

    iget v8, v11, Lb5/m;->b:I

    add-int/2addr v8, v13

    const/4 v14, -0x1

    :goto_c0
    iget v9, v11, Lb5/m;->b:I

    if-ge v9, v8, :cond_107

    invoke-virtual {v11}, Lb5/m;->n()I

    move-result v9

    invoke-virtual {v11}, Lb5/m;->n()I

    move-result v1

    if-ne v9, v15, :cond_ed

    invoke-virtual {v11}, Lb5/m;->o()J

    move-result-wide v17

    sget-wide v19, Ln4/n;->m:J

    cmp-long v1, v17, v19

    if-nez v1, :cond_db

    const/16 v14, 0x81

    goto :goto_107

    :cond_db
    sget-wide v19, Ln4/n;->n:J

    cmp-long v1, v17, v19

    if-nez v1, :cond_e4

    const/16 v14, 0x87

    goto :goto_107

    :cond_e4
    sget-wide v19, Ln4/n;->o:J

    cmp-long v1, v17, v19

    if-nez v1, :cond_107

    const/16 v14, 0x24

    goto :goto_107

    :cond_ed
    const/16 v15, 0x6a

    if-ne v9, v15, :cond_f4

    const/16 v14, 0x81

    goto :goto_101

    :cond_f4
    const/16 v15, 0x7a

    if-ne v9, v15, :cond_fb

    const/16 v14, 0x87

    goto :goto_101

    :cond_fb
    const/16 v15, 0x7b

    if-ne v9, v15, :cond_101

    const/16 v14, 0x8a

    :cond_101
    :goto_101
    invoke-virtual {v11, v1}, Lb5/m;->x(I)V

    const/4 v1, 0x2

    const/4 v15, 0x5

    goto :goto_c0

    :cond_107
    :goto_107
    invoke-virtual {v11, v8}, Lb5/m;->w(I)V

    goto :goto_10e

    :cond_10b
    invoke-virtual {v11, v13}, Lb5/m;->x(I)V

    :goto_10e
    add-int/lit8 v13, v13, 0x5

    sub-int/2addr v10, v13

    and-int/lit8 v1, v6, 0x10

    if-eqz v1, :cond_117

    move v1, v14

    goto :goto_118

    :cond_117
    move v1, v7

    :goto_118
    invoke-virtual {v4, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v8

    if-eqz v8, :cond_120

    goto/16 :goto_213

    :cond_120
    const/4 v8, 0x2

    if-eq v14, v8, :cond_1fa

    const/4 v9, 0x3

    if-eq v14, v9, :cond_1f0

    const/4 v13, 0x4

    if-eq v14, v13, :cond_1e6

    const/16 v15, 0xf

    const/16 v16, 0x0

    if-eq v14, v15, :cond_1d1

    const/16 v15, 0x15

    if-eq v14, v15, :cond_1ba

    const/16 v8, 0x1b

    if-eq v14, v8, :cond_18c

    const/16 v8, 0x24

    if-eq v14, v8, :cond_172

    const/16 v8, 0x87

    if-eq v14, v8, :cond_166

    const/16 v8, 0x8a

    if-eq v14, v8, :cond_15b

    const/16 v8, 0x81

    if-eq v14, v8, :cond_14f

    const/16 v8, 0x82

    if-eq v14, v8, :cond_15b

    :goto_14b
    move-object/from16 v8, v16

    goto/16 :goto_203

    :cond_14f
    new-instance v8, Ln4/a;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v14

    const/4 v9, 0x0

    invoke-direct {v8, v14, v9}, Ln4/a;-><init>(Li4/m;Z)V

    goto/16 :goto_203

    :cond_15b
    new-instance v8, Ln4/d;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    invoke-direct {v8, v9}, Ln4/d;-><init>(Li4/m;)V

    goto/16 :goto_203

    :cond_166
    new-instance v8, Ln4/a;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    const/4 v14, 0x1

    invoke-direct {v8, v9, v14}, Ln4/a;-><init>(Li4/m;Z)V

    goto/16 :goto_203

    :cond_172
    new-instance v8, Ln4/h;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    new-instance v14, Lcom/google/android/gms/common/api/internal/z;

    iget v13, v3, Ln4/n;->k:I

    add-int/lit8 v15, v13, 0x1

    iput v15, v3, Ln4/n;->k:I

    invoke-interface {v2, v13}, Li4/f;->k(I)Li4/m;

    move-result-object v13

    invoke-direct {v14, v13}, Lcom/google/android/gms/common/api/internal/z;-><init>(Li4/m;)V

    invoke-direct {v8, v9, v14}, Ln4/h;-><init>(Li4/m;Lcom/google/android/gms/common/api/internal/z;)V

    goto/16 :goto_203

    :cond_18c
    and-int/lit8 v8, v6, 0x4

    if-eqz v8, :cond_191

    goto :goto_14b

    :cond_191
    new-instance v8, Ln4/g;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    new-instance v13, Lcom/google/android/gms/common/api/internal/z;

    iget v14, v3, Ln4/n;->k:I

    add-int/lit8 v15, v14, 0x1

    iput v15, v3, Ln4/n;->k:I

    invoke-interface {v2, v14}, Li4/f;->k(I)Li4/m;

    move-result-object v14

    invoke-direct {v13, v14}, Lcom/google/android/gms/common/api/internal/z;-><init>(Li4/m;)V

    and-int/lit8 v14, v6, 0x1

    if-eqz v14, :cond_1ac

    const/4 v14, 0x1

    goto :goto_1ad

    :cond_1ac
    const/4 v14, 0x0

    :goto_1ad
    and-int/lit8 v15, v6, 0x8

    if-eqz v15, :cond_1b3

    const/4 v15, 0x1

    goto :goto_1b4

    :cond_1b3
    const/4 v15, 0x0

    :goto_1b4
    invoke-direct {v8, v9, v13, v14, v15}, Ln4/g;-><init>(Li4/m;Lcom/google/android/gms/common/api/internal/z;ZZ)V

    :goto_1b7
    move-object/from16 v16, v8

    goto :goto_14b

    :cond_1ba
    and-int/lit8 v8, v6, 0x10

    if-eqz v8, :cond_1c1

    iget-object v8, v3, Ln4/n;->l:Ln4/i;

    goto :goto_203

    :cond_1c1
    new-instance v8, Ln4/i;

    iget v9, v3, Ln4/n;->k:I

    add-int/lit8 v13, v9, 0x1

    iput v13, v3, Ln4/n;->k:I

    invoke-interface {v2, v9}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    invoke-direct {v8, v9}, Ln4/i;-><init>(Li4/m;)V

    goto :goto_203

    :cond_1d1
    and-int/lit8 v8, v6, 0x2

    if-eqz v8, :cond_1d7

    goto/16 :goto_14b

    :cond_1d7
    new-instance v8, Ln4/c;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    new-instance v13, Li4/d;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    invoke-direct {v8, v9, v13}, Ln4/c;-><init>(Li4/m;Li4/m;)V

    goto :goto_1b7

    :cond_1e6
    new-instance v8, Ln4/j;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    invoke-direct {v8, v9}, Ln4/j;-><init>(Li4/m;)V

    goto :goto_203

    :cond_1f0
    new-instance v8, Ln4/j;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    invoke-direct {v8, v9}, Ln4/j;-><init>(Li4/m;)V

    goto :goto_203

    :cond_1fa
    new-instance v8, Ln4/f;

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v9

    invoke-direct {v8, v9}, Ln4/f;-><init>(Li4/m;)V

    :goto_203
    if-eqz v8, :cond_213

    const/4 v14, 0x1

    invoke-virtual {v4, v1, v14}, Landroid/util/SparseBooleanArray;->put(IZ)V

    new-instance v1, Ln4/n$b;

    iget-object v9, v3, Ln4/n;->b:Ln4/m;

    invoke-direct {v1, v8, v9}, Ln4/n$b;-><init>(Ln4/e;Ln4/m;)V

    invoke-virtual {v5, v7, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_213
    :goto_213
    const/4 v1, 0x2

    const/16 v7, 0x15

    const/16 v8, 0xc

    const/4 v9, 0x3

    const/4 v13, 0x4

    goto/16 :goto_9d

    :cond_21c
    and-int/lit8 v1, v6, 0x10

    if-eqz v1, :cond_229

    iget-boolean v1, v3, Ln4/n;->j:Z

    if-nez v1, :cond_227

    invoke-interface {v2}, Li4/f;->e()V

    :cond_227
    :goto_227
    const/4 v14, 0x1

    goto :goto_236

    :cond_229
    const/4 v9, 0x0

    invoke-virtual {v5, v9}, Landroid/util/SparseArray;->remove(I)V

    iget v1, v0, Ln4/n$c;->c:I

    invoke-virtual {v5, v1}, Landroid/util/SparseArray;->remove(I)V

    invoke-interface {v2}, Li4/f;->e()V

    goto :goto_227

    :goto_236
    iput-boolean v14, v3, Ln4/n;->j:Z

    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

###### Class n4.n.d (n4.n$d)
.class public abstract Ln4/n$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "d"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Lb5/m;ZLi4/f;)V
.end method

.method public abstract b()V
.end method
