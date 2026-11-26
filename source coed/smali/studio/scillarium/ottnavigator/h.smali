###### Class studio.scillarium.ottnavigator.h (studio.scillarium.ottnavigator.h)
.class public final Lstudio/scillarium/ottnavigator/h;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$d;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/h;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final synthetic A(II)V
    .registers 3

    return-void
.end method

.method public final synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final synthetic F(Lg5/a;)V
    .registers 2

    return-void
.end method

.method public final synthetic H(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final I(Le7/q;)V
    .registers 13

    iget v0, p1, Le7/q;->a:I

    iget v1, p1, Le7/q;->b:I

    if-lez v0, :cond_41

    if-gtz v1, :cond_9

    goto :goto_41

    :cond_9
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/h;->a:Lstudio/scillarium/ottnavigator/f;

    iput v0, v2, Lstudio/scillarium/ottnavigator/f;->k:I

    iput v1, v2, Lstudio/scillarium/ottnavigator/f;->l:I

    const/4 v0, 0x1

    :goto_10
    const/16 v3, 0x32

    if-ge v0, v3, :cond_38

    iget v3, p1, Le7/q;->d:F

    int-to-float v4, v0

    mul-float v4, v4, v3

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    float-to-double v5, v3

    int-to-double v7, v4

    int-to-double v9, v0

    div-double/2addr v7, v9

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v3, v5, v7

    if-gez v3, :cond_35

    iput v4, v2, Lstudio/scillarium/ottnavigator/f;->m:I

    iput v0, v2, Lstudio/scillarium/ottnavigator/f;->n:I

    goto :goto_38

    :cond_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_38
    :goto_38
    iget p1, p1, Le7/q;->a:I

    iput p1, v2, Lstudio/scillarium/ottnavigator/f;->o:I

    iput v1, v2, Lstudio/scillarium/ottnavigator/f;->p:I

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/f;->b()V

    :cond_41
    :goto_41
    return-void
.end method

.method public final synthetic J(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic L(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic M(F)V
    .registers 2

    return-void
.end method

.method public final synthetic P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    return-void
.end method

.method public final synthetic R(Lc5/t0;I)V
    .registers 3

    return-void
.end method

.method public final synthetic S(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final synthetic Z(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic a(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic b(IFII)V
    .registers 5

    return-void
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/h;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v0, p1}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V

    return-void
.end method

.method public final synthetic f()V
    .registers 1

    return-void
.end method

.method public final synthetic g(I)V
    .registers 2

    return-void
.end method

.method public final synthetic h(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic i(Lc5/g1;Lc5/g1$c;)V
    .registers 3

    return-void
.end method

.method public final synthetic j(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final synthetic k(Lc5/u0;)V
    .registers 2

    return-void
.end method

.method public final synthetic m(Lc5/f1;)V
    .registers 2

    return-void
.end method

.method public final synthetic n(I)V
    .registers 2

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 2

    return-void
.end method

.method public final synthetic t(I)V
    .registers 2

    return-void
.end method

.method public final synthetic u(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic w(Lc5/g1$a;)V
    .registers 2

    return-void
.end method

.method public final synthetic x(Lc5/q1;I)V
    .registers 3

    return-void
.end method
