###### Class com.google.android.exoplayer2.trackselection.a (com.google.android.exoplayer2.trackselection.a)
.class public final Lcom/google/android/exoplayer2/trackselection/a;
.super Lb7/b;


# instance fields
.field public final g:Lc7/d;

.field public final h:J

.field public final i:J

.field public final j:J

.field public final k:F

.field public final l:F

.field public final m:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "Lcom/google/android/exoplayer2/trackselection/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ld7/d0;

.field public o:F

.field public p:I

.field public q:I

.field public r:J

.field public s:Li6/m;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroup;[ILc7/d;JJJLq9/r;)V
    .registers 11

    invoke-direct {p0, p1, p2}, Lb7/b;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[I)V

    cmp-long p1, p8, p4

    if-gez p1, :cond_f

    const-string p1, "AdaptiveTrackSelection"

    const-string p2, "Adjusting minDurationToRetainAfterDiscardMs to be at least minDurationForQualityIncreaseMs"

    invoke-static {p1, p2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move-wide p8, p4

    :cond_f
    iput-object p3, p0, Lcom/google/android/exoplayer2/trackselection/a;->g:Lc7/d;

    const-wide/16 p1, 0x3e8

    mul-long p4, p4, p1

    iput-wide p4, p0, Lcom/google/android/exoplayer2/trackselection/a;->h:J

    mul-long p6, p6, p1

    iput-wide p6, p0, Lcom/google/android/exoplayer2/trackselection/a;->i:J

    mul-long p8, p8, p1

    iput-wide p8, p0, Lcom/google/android/exoplayer2/trackselection/a;->j:J

    const p1, 0x3f333333    # 0.7f

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->k:F

    const/high16 p1, 0x3f400000    # 0.75f

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->l:F

    invoke-static {p10}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->m:Lq9/r;

    sget-object p1, Ld7/b;->a:Ld7/d0;

    iput-object p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->n:Ld7/d0;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->o:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->q:I

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->r:J

    return-void
.end method

.method public static q(Ljava/util/ArrayList;[J)V
    .registers 9

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    array-length v4, p1

    if-ge v3, v4, :cond_d

    aget-wide v4, p1, v3

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_d
    :goto_d
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_29

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq9/r$a;

    if-nez v3, :cond_1c

    goto :goto_26

    :cond_1c
    new-instance v4, Lcom/google/android/exoplayer2/trackselection/a$a;

    aget-wide v5, p1, v2

    invoke-direct {v4, v0, v1, v5, v6}, Lcom/google/android/exoplayer2/trackselection/a$a;-><init>(JJ)V

    invoke-virtual {v3, v4}, Lq9/r$a;->b(Ljava/lang/Object;)V

    :goto_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_29
    return-void
.end method

.method public static s(Ljava/util/List;)J
    .registers 8

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v0, :cond_c

    goto :goto_20

    :cond_c
    invoke-static {p0}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Li6/m;

    iget-wide v3, p0, Li6/e;->g:J

    cmp-long v0, v3, v1

    if-eqz v0, :cond_20

    iget-wide v5, p0, Li6/e;->h:J

    cmp-long p0, v5, v1

    if-eqz p0, :cond_20

    sub-long/2addr v5, v3

    return-wide v5

    :cond_20
    :goto_20
    return-wide v1
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    return v0
.end method

.method public final disable()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->s:Li6/m;

    return-void
.end method

.method public final f(F)V
    .registers 2

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->o:F

    return-void
.end method

.method public final g()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final j(JJLjava/util/List;[Li6/n;)V
    .registers 15

    iget-object v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->n:Ld7/d0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget v2, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    array-length v3, p6

    if-ge v2, v3, :cond_24

    aget-object v2, p6, v2

    invoke-interface {v2}, Li6/n;->next()Z

    move-result v2

    if-eqz v2, :cond_24

    iget v2, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    aget-object p6, p6, v2

    invoke-interface {p6}, Li6/n;->b()J

    move-result-wide v2

    invoke-interface {p6}, Li6/n;->a()J

    move-result-wide v4

    :goto_22
    sub-long/2addr v2, v4

    goto :goto_40

    :cond_24
    array-length v2, p6

    const/4 v3, 0x0

    :goto_26
    if-ge v3, v2, :cond_3c

    aget-object v4, p6, v3

    invoke-interface {v4}, Li6/n;->next()Z

    move-result v5

    if-eqz v5, :cond_39

    invoke-interface {v4}, Li6/n;->b()J

    move-result-wide v2

    invoke-interface {v4}, Li6/n;->a()J

    move-result-wide v4

    goto :goto_22

    :cond_39
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    :cond_3c
    invoke-static {p5}, Lcom/google/android/exoplayer2/trackselection/a;->s(Ljava/util/List;)J

    move-result-wide v2

    :goto_40
    iget p6, p0, Lcom/google/android/exoplayer2/trackselection/a;->q:I

    if-nez p6, :cond_4e

    const/4 p1, 0x1

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->q:I

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/google/android/exoplayer2/trackselection/a;->r(JJ)I

    move-result p1

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    return-void

    :cond_4e
    iget v4, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_59

    const/4 v5, -0x1

    goto :goto_65

    :cond_59
    invoke-static {p5}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Li6/m;

    iget-object v5, v5, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v5}, Lb7/b;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result v5

    :goto_65
    if-eq v5, v6, :cond_70

    invoke-static {p5}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Li6/m;

    iget p6, p5, Li6/e;->e:I

    move v4, v5

    :cond_70
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/google/android/exoplayer2/trackselection/a;->r(JJ)I

    move-result p5

    invoke-virtual {p0, v4, v0, v1}, Lb7/b;->d(IJ)Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object v1, v0, v4

    aget-object v0, v0, p5

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->h:I

    iget v1, v1, Lcom/google/android/exoplayer2/Format;->h:I

    if-le v0, v1, :cond_a0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v5, p0, Lcom/google/android/exoplayer2/trackselection/a;->h:J

    cmp-long v7, p3, v2

    if-eqz v7, :cond_9b

    cmp-long v2, p3, v5

    if-gtz v2, :cond_9b

    long-to-float p3, p3

    iget p4, p0, Lcom/google/android/exoplayer2/trackselection/a;->l:F

    mul-float p3, p3, p4

    float-to-long v5, p3

    :cond_9b
    cmp-long p3, p1, v5

    if-gez p3, :cond_a0

    goto :goto_a8

    :cond_a0
    if-ge v0, v1, :cond_a9

    iget-wide p3, p0, Lcom/google/android/exoplayer2/trackselection/a;->i:J

    cmp-long v0, p1, p3

    if-ltz v0, :cond_a9

    :goto_a8
    move p5, v4

    :cond_a9
    if-ne p5, v4, :cond_ac

    goto :goto_ad

    :cond_ac
    const/4 p6, 0x3

    :goto_ad
    iput p6, p0, Lcom/google/android/exoplayer2/trackselection/a;->q:I

    iput p5, p0, Lcom/google/android/exoplayer2/trackselection/a;->p:I

    return-void
.end method

.method public final k()V
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->r:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->s:Li6/m;

    return-void
.end method

.method public final l(JLjava/util/List;)I
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)I"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->n:Ld7/d0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/google/android/exoplayer2/trackselection/a;->r:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-eqz v6, :cond_36

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-gez v6, :cond_36

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_31

    invoke-static {p3}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li6/m;

    iget-object v3, p0, Lcom/google/android/exoplayer2/trackselection/a;->s:Li6/m;

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    goto :goto_36

    :cond_31
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    return p1

    :cond_36
    :goto_36
    iput-wide v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->r:J

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_40

    const/4 v2, 0x0

    goto :goto_46

    :cond_40
    invoke-static {p3}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li6/m;

    :goto_46
    iput-object v2, p0, Lcom/google/android/exoplayer2/trackselection/a;->s:Li6/m;

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_50

    return v3

    :cond_50
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v4, v2, -0x1

    invoke-interface {p3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li6/m;

    iget-wide v4, v4, Li6/e;->g:J

    sub-long/2addr v4, p1

    iget v6, p0, Lcom/google/android/exoplayer2/trackselection/a;->o:F

    invoke-static {v4, v5, v6}, Ld7/j0;->y(JF)J

    move-result-wide v4

    iget-wide v6, p0, Lcom/google/android/exoplayer2/trackselection/a;->j:J

    cmp-long v8, v4, v6

    if-gez v8, :cond_6c

    goto :goto_ae

    :cond_6c
    invoke-static {p3}, Lcom/google/android/exoplayer2/trackselection/a;->s(Ljava/util/List;)J

    move-result-wide v4

    invoke-virtual {p0, v0, v1, v4, v5}, Lcom/google/android/exoplayer2/trackselection/a;->r(JJ)I

    move-result v0

    iget-object v1, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object v0, v1, v0

    :goto_78
    if-ge v3, v2, :cond_ae

    invoke-interface {p3, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li6/m;

    iget-object v4, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget-wide v8, v1, Li6/e;->g:J

    sub-long/2addr v8, p1

    iget v1, p0, Lcom/google/android/exoplayer2/trackselection/a;->o:F

    invoke-static {v8, v9, v1}, Ld7/j0;->y(JF)J

    move-result-wide v8

    cmp-long v1, v8, v6

    if-ltz v1, :cond_ab

    iget v1, v4, Lcom/google/android/exoplayer2/Format;->h:I

    iget v5, v0, Lcom/google/android/exoplayer2/Format;->h:I

    if-ge v1, v5, :cond_ab

    iget v1, v4, Lcom/google/android/exoplayer2/Format;->r:I

    const/4 v5, -0x1

    if-eq v1, v5, :cond_ab

    const/16 v8, 0x2d0

    if-ge v1, v8, :cond_ab

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->q:I

    if-eq v4, v5, :cond_ab

    const/16 v5, 0x500

    if-ge v4, v5, :cond_ab

    iget v4, v0, Lcom/google/android/exoplayer2/Format;->r:I

    if-ge v1, v4, :cond_ab

    return v3

    :cond_ab
    add-int/lit8 v3, v3, 0x1

    goto :goto_78

    :cond_ae
    :goto_ae
    return v2
.end method

.method public final p()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->q:I

    return v0
.end method

.method public final r(JJ)I
    .registers 11

    iget-object p3, p0, Lcom/google/android/exoplayer2/trackselection/a;->g:Lc7/d;

    invoke-interface {p3}, Lc7/d;->c()J

    move-result-wide p3

    long-to-float p3, p3

    iget p4, p0, Lcom/google/android/exoplayer2/trackselection/a;->k:F

    mul-float p3, p3, p4

    float-to-long p3, p3

    long-to-float p3, p3

    iget p4, p0, Lcom/google/android/exoplayer2/trackselection/a;->o:F

    div-float/2addr p3, p4

    float-to-long p3, p3

    iget-object v0, p0, Lcom/google/android/exoplayer2/trackselection/a;->m:Lq9/r;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_53

    :cond_1a
    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_1c
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    sub-int/2addr v3, v1

    if-ge v2, v3, :cond_32

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/trackselection/a$a;

    iget-wide v3, v3, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    cmp-long v5, v3, p3

    if-gez v5, :cond_32

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_32
    add-int/lit8 v1, v2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/trackselection/a$a;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/trackselection/a$a;

    iget-wide v2, v1, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    sub-long/2addr p3, v2

    long-to-float p3, p3

    iget-wide v4, v0, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    sub-long/2addr v4, v2

    long-to-float p4, v4

    div-float/2addr p3, p4

    iget-wide v1, v1, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    iget-wide v3, v0, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    sub-long/2addr v3, v1

    long-to-float p4, v3

    mul-float p3, p3, p4

    float-to-long p3, p3

    add-long/2addr p3, v1

    :goto_53
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_55
    iget v2, p0, Lb7/b;->b:I

    if-ge v0, v2, :cond_75

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, p1, v2

    if-eqz v4, :cond_65

    invoke-virtual {p0, v0, p1, p2}, Lb7/b;->d(IJ)Z

    move-result v2

    if-nez v2, :cond_72

    :cond_65
    iget-object v1, p0, Lb7/b;->d:[Lcom/google/android/exoplayer2/Format;

    aget-object v1, v1, v0

    iget v1, v1, Lcom/google/android/exoplayer2/Format;->h:I

    int-to-long v1, v1

    cmp-long v3, v1, p3

    if-gtz v3, :cond_71

    return v0

    :cond_71
    move v1, v0

    :cond_72
    add-int/lit8 v0, v0, 0x1

    goto :goto_55

    :cond_75
    return v1
.end method

###### Class com.google.android.exoplayer2.trackselection.a.C0089a (com.google.android.exoplayer2.trackselection.a$a)
.class public final Lcom/google/android/exoplayer2/trackselection/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    iput-wide p3, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/google/android/exoplayer2/trackselection/a$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/google/android/exoplayer2/trackselection/a$a;

    iget-wide v3, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    iget-wide v5, p1, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_1d

    iget-wide v3, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    iget-wide v5, p1, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public final hashCode()I
    .registers 5

    iget-wide v0, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->a:J

    long-to-int v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lcom/google/android/exoplayer2/trackselection/a$a;->b:J

    long-to-int v0, v2

    add-int/2addr v1, v0

    return v1
.end method

###### Class com.google.android.exoplayer2.trackselection.a.b (com.google.android.exoplayer2.trackselection.a$b)
.class public final Lcom/google/android/exoplayer2/trackselection/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation
