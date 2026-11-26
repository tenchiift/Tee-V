###### Class q6.a (q6.a)
.class public final Lq6/a;
.super Ljava/lang/Object;

# interfaces
.implements Le6/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Le6/b<",
        "Lq6/a;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:Z

.field public final e:Lq6/a$a;

.field public final f:[Lq6/a$b;

.field public final g:J

.field public final h:J


# direct methods
.method public constructor <init>(IIJJIZLq6/a$a;[Lq6/a$b;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq6/a;->a:I

    iput p2, p0, Lq6/a;->b:I

    iput-wide p3, p0, Lq6/a;->g:J

    iput-wide p5, p0, Lq6/a;->h:J

    iput p7, p0, Lq6/a;->c:I

    iput-boolean p8, p0, Lq6/a;->d:Z

    iput-object p9, p0, Lq6/a;->e:Lq6/a$a;

    iput-object p10, p0, Lq6/a;->f:[Lq6/a$b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/lang/Object;
    .registers 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_15
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_4a

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/exoplayer2/offline/StreamKey;

    iget-object v6, p0, Lq6/a;->f:[Lq6/a$b;

    iget v7, v5, Lcom/google/android/exoplayer2/offline/StreamKey;->b:I

    aget-object v6, v6, v7

    if-eq v6, v2, :cond_3d

    if-eqz v2, :cond_3d

    new-array v7, v3, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v7}, Lq6/a$b;->a([Lcom/google/android/exoplayer2/Format;)Lq6/a$b;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :cond_3d
    iget-object v2, v6, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    iget v5, v5, Lcom/google/android/exoplayer2/offline/StreamKey;->c:I

    aget-object v2, v2, v5

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    move-object v2, v6

    goto :goto_15

    :cond_4a
    if-eqz v2, :cond_5b

    new-array v0, v3, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v0}, Lq6/a$b;->a([Lcom/google/android/exoplayer2/Format;)Lq6/a$b;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5b
    new-array v0, v3, [Lq6/a$b;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    move-object v10, p1

    check-cast v10, [Lq6/a$b;

    new-instance v0, Lq6/a;

    iget-boolean v8, p0, Lq6/a;->d:Z

    iget-object v9, p0, Lq6/a;->e:Lq6/a$a;

    iget v1, p0, Lq6/a;->a:I

    iget v2, p0, Lq6/a;->b:I

    iget-wide v3, p0, Lq6/a;->g:J

    iget-wide v5, p0, Lq6/a;->h:J

    iget v7, p0, Lq6/a;->c:I

    invoke-direct/range {v0 .. v10}, Lq6/a;-><init>(IIJJIZLq6/a$a;[Lq6/a$b;)V

    return-object v0
.end method

###### Class q6.a.C0310a (q6.a$a)
.class public final Lq6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/UUID;

.field public final b:[B

.field public final c:[Ls5/k;


# direct methods
.method public constructor <init>(Ljava/util/UUID;[B[Ls5/k;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq6/a$a;->a:Ljava/util/UUID;

    iput-object p2, p0, Lq6/a$a;->b:[B

    iput-object p3, p0, Lq6/a$a;->c:[Ls5/k;

    return-void
.end method

###### Class q6.a.b (q6.a$b)
.class public final Lq6/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:J

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:Ljava/lang/String;

.field public final j:[Lcom/google/android/exoplayer2/Format;

.field public final k:I

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final o:[J

.field public final p:J


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JLjava/lang/String;IIIILjava/lang/String;[Lcom/google/android/exoplayer2/Format;Ljava/util/List;[JJ)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "IIII",
            "Ljava/lang/String;",
            "[",
            "Lcom/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;[JJ)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq6/a$b;->l:Ljava/lang/String;

    iput-object p2, p0, Lq6/a$b;->m:Ljava/lang/String;

    iput p3, p0, Lq6/a$b;->a:I

    iput-object p4, p0, Lq6/a$b;->b:Ljava/lang/String;

    iput-wide p5, p0, Lq6/a$b;->c:J

    iput-object p7, p0, Lq6/a$b;->d:Ljava/lang/String;

    iput p8, p0, Lq6/a$b;->e:I

    iput p9, p0, Lq6/a$b;->f:I

    iput p10, p0, Lq6/a$b;->g:I

    iput p11, p0, Lq6/a$b;->h:I

    iput-object p12, p0, Lq6/a$b;->i:Ljava/lang/String;

    iput-object p13, p0, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    iput-object p14, p0, Lq6/a$b;->n:Ljava/util/List;

    iput-object p15, p0, Lq6/a$b;->o:[J

    move-wide/from16 p2, p16

    iput-wide p2, p0, Lq6/a$b;->p:J

    invoke-interface {p14}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lq6/a$b;->k:I

    return-void
.end method


# virtual methods
.method public final a([Lcom/google/android/exoplayer2/Format;)Lq6/a$b;
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Lq6/a$b;

    iget-object v2, v0, Lq6/a$b;->o:[J

    iget-wide v3, v0, Lq6/a$b;->p:J

    move-object/from16 v16, v2

    iget-object v2, v0, Lq6/a$b;->l:Ljava/lang/String;

    move-wide/from16 v17, v3

    iget-object v3, v0, Lq6/a$b;->m:Ljava/lang/String;

    iget v4, v0, Lq6/a$b;->a:I

    iget-object v5, v0, Lq6/a$b;->b:Ljava/lang/String;

    iget-wide v6, v0, Lq6/a$b;->c:J

    iget-object v8, v0, Lq6/a$b;->d:Ljava/lang/String;

    iget v9, v0, Lq6/a$b;->e:I

    iget v10, v0, Lq6/a$b;->f:I

    iget v11, v0, Lq6/a$b;->g:I

    iget v12, v0, Lq6/a$b;->h:I

    iget-object v13, v0, Lq6/a$b;->i:Ljava/lang/String;

    iget-object v15, v0, Lq6/a$b;->n:Ljava/util/List;

    move-object/from16 v14, p1

    invoke-direct/range {v1 .. v18}, Lq6/a$b;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JLjava/lang/String;IIIILjava/lang/String;[Lcom/google/android/exoplayer2/Format;Ljava/util/List;[JJ)V

    return-object v1
.end method

.method public final b(I)J
    .registers 6

    iget v0, p0, Lq6/a$b;->k:I

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_9

    iget-wide v0, p0, Lq6/a$b;->p:J

    return-wide v0

    :cond_9
    add-int/lit8 v0, p1, 0x1

    iget-object v1, p0, Lq6/a$b;->o:[J

    aget-wide v2, v1, v0

    aget-wide v0, v1, p1

    sub-long/2addr v2, v0

    return-wide v2
.end method
