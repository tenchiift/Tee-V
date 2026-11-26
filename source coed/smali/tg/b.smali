###### Class tg.b (tg.b)
.class public final Ltg/b;
.super Ltg/h;


# instance fields
.field public final h:Z

.field public i:Lc5/n1;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 3

    invoke-direct {p0, p1}, Ltg/h;-><init>(Landroid/content/Context;)V

    iput-boolean p2, p0, Ltg/b;->h:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-nez v0, :cond_2b

    const/4 v5, 0x0

    const/16 v6, 0x30

    iget-object v1, p0, Ltg/h;->a:Landroid/content/Context;

    const/4 v2, 0x0

    iget-boolean v3, p0, Ltg/b;->h:Z

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lpg/e;->a(Landroid/content/Context;Lng/e;ZLjava/lang/String;ZI)Lpg/e$a;

    move-result-object v0

    iget-object v0, v0, Lpg/e$a;->a:Lc5/n1;

    iput-object v0, p0, Ltg/b;->i:Lc5/n1;

    new-instance v1, Ltg/b$a;

    invoke-direct {v1, p0}, Ltg/b$a;-><init>(Ltg/b;)V

    invoke-virtual {v0, v1}, Lc5/n1;->d(Lc5/g1$d;)V

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_2b

    new-instance v1, Ltg/b$b;

    invoke-direct {v1, p0}, Ltg/b$b;-><init>(Ltg/b;)V

    iget-object v0, v0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, v1}, Lc5/i0;->T(Lc5/g1$b;)V

    :cond_2b
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ltg/b;->i:Lc5/n1;

    return-void
.end method

.method public final c()Ljava/lang/Integer;
    .registers 9

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Lc5/n1;->r()Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_34

    :cond_b
    iget v1, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_10
    if-ge v3, v1, :cond_2f

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v5, v5, v3

    iget v6, v5, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-lez v6, :cond_2c

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    if-eqz v5, :cond_2c

    const-string v7, "audio"

    invoke-static {v5, v7, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    const/4 v7, 0x1

    if-ne v5, v7, :cond_2c

    add-int/2addr v4, v6

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_2f
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_34
    :goto_34
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_8
    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lc5/n1;->X()V

    :cond_f
    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->m(Z)V

    :cond_8
    return-void
.end method

.method public final f()V
    .registers 3

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/n1;->m(Z)V

    :cond_8
    return-void
.end method

.method public final g()Lcc/o;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcc/o<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    iget-object v0, v0, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    if-nez v0, :cond_a

    goto :goto_29

    :cond_a
    new-instance v2, Lcc/o;

    iget v3, v0, Lcom/google/android/exoplayer2/Format;->q:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, v0, Lcom/google/android/exoplayer2/Format;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->s:F

    const/high16 v5, 0x41a00000    # 20.0f

    cmpl-float v5, v0, v5

    if-lez v5, :cond_25

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    :cond_25
    invoke-direct {v2, v3, v4, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :cond_29
    :goto_29
    return-object v1
.end method

.method public final i(Ljava/lang/String;Lng/e;)V
    .registers 14

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Ltg/h;->d:Landroid/widget/VideoView;

    if-eqz v0, :cond_b

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_b
    iput-object p1, p0, Ltg/b;->j:Ljava/lang/String;

    if-eqz p2, :cond_15

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    iput-object v0, p0, Ltg/b;->k:Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_20

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_20
    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lc5/n1;->U()V

    :cond_27
    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_30

    iget-object v1, p0, Ltg/h;->c:Landroid/view/SurfaceView;

    invoke-virtual {v0, v1}, Lc5/n1;->f0(Landroid/view/SurfaceView;)V

    :cond_30
    iget-boolean v0, p0, Ltg/h;->e:Z

    if-eqz v0, :cond_3c

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_3c

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->g0(F)V

    :cond_3c
    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_55

    sget-object v1, Lpg/p;->a:Lcc/n;

    const/4 v9, 0x0

    const/16 v10, 0xf0

    iget-object v2, p0, Ltg/h;->a:Landroid/content/Context;

    const-string v4, "?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p1

    move-object v5, p2

    invoke-static/range {v2 .. v10}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc5/n1;->a0(Lg6/q;)V

    :cond_55
    iget-object p1, p0, Ltg/b;->i:Lc5/n1;

    if-eqz p1, :cond_5c

    invoke-virtual {p1}, Lc5/n1;->j()V

    :cond_5c
    iget-object p1, p0, Ltg/b;->i:Lc5/n1;

    if-eqz p1, :cond_64

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lc5/n1;->m(Z)V

    :cond_64
    return-void
.end method

.method public final j()V
    .registers 3

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_8
    return-void
.end method

.method public final k()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final l()V
    .registers 4

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v1, v0, Lc5/n1;->D:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_12

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lc5/n1;->g0(F)V

    return-void

    :cond_12
    invoke-virtual {v0, v2}, Lc5/n1;->g0(F)V

    return-void
.end method

.method public final m(F)V
    .registers 3

    iget-object v0, p0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lc5/n1;->g0(F)V

    :cond_7
    return-void
.end method

###### Class tg.b.a (tg.b$a)
.class public final Ltg/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Ltg/b;


# direct methods
.method public constructor <init>(Ltg/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/b$a;->a:Ltg/b;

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

.method public final synthetic I(Le7/q;)V
    .registers 2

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

.method public final c()V
    .registers 2

    iget-object v0, p0, Ltg/b$a;->a:Ltg/b;

    iget-object v0, v0, Ltg/h;->b:Lpc/a;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public final synthetic e(Ljava/util/List;)V
    .registers 2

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

.method public final r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 8

    iget-object v0, p0, Ltg/b$a;->a:Ltg/b;

    iget-object v0, v0, Ltg/h;->g:Lsh/j2;

    if-nez v0, :cond_7

    goto :goto_45

    :cond_7
    iget-object v1, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v1, v1

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_45

    iget-object v3, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aget-object v3, v3, v2

    instance-of v4, v3, Lcom/google/android/exoplayer2/metadata/icy/IcyInfo;

    if-eqz v4, :cond_23

    check-cast v3, Lcom/google/android/exoplayer2/metadata/icy/IcyInfo;

    iget-object v3, v3, Lcom/google/android/exoplayer2/metadata/icy/IcyInfo;->b:Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_42

    invoke-virtual {v0, v3}, Lsh/j2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_42

    :cond_23
    instance-of v4, v3, Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    if-eqz v4, :cond_42

    instance-of v4, v3, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    if-eqz v4, :cond_42

    check-cast v3, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    iget-object v4, v3, Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;->a:Ljava/lang/String;

    const-string v5, "TIT2"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_42

    iget-object v3, v3, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;->c:Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_42

    invoke-virtual {v0, v3}, Lsh/j2;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_42
    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_45
    :goto_45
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

###### Class tg.b.C0366b (tg.b$b)
.class public final Ltg/b$b;
.super Lpg/e$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ltg/b;


# direct methods
.method public constructor <init>(Ltg/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/b$b;->a:Ltg/b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;Ljava/lang/Throwable;)V
    .registers 7

    sget-object p2, Lag/g0;->c:Lcc/n;

    iget-object p2, p0, Ltg/b$b;->a:Ltg/b;

    iget-object v0, p2, Ltg/b;->i:Lc5/n1;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_c
    instance-of v0, p1, Lc5/c1;

    const/4 v2, 0x1

    if-eqz v0, :cond_57

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_57

    const-string v0, "EXTM3U"

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-ne p1, v2, :cond_57

    const/16 p1, 0x1f4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-object p1, p2, Ltg/h;->c:Landroid/view/SurfaceView;

    if-eqz p1, :cond_33

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    new-instance p1, Ltg/b$b$a;

    invoke-direct {p1, v2, p2}, Ltg/b$b$a;-><init>(Ljava/lang/ref/WeakReference;Ltg/b;)V

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-gtz p2, :cond_4b

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_4b
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_57
    invoke-virtual {p2, v2}, Ltg/h;->h(Z)V

    return-void
.end method

###### Class tg.b.C0366b.a (tg.b$b$a)
.class public final Ltg/b$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ltg/b;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ltg/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ltg/b$b$a;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ltg/b$b$a;->b:Ltg/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget-object v0, p0, Ltg/b$b$a;->b:Ltg/b;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Ltg/b$b$a;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_10

    goto :goto_4e

    :cond_10
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_19

    goto :goto_4e

    :catch_17
    move-exception v0

    goto :goto_4f

    :cond_19
    iget-object v2, v0, Ltg/b;->i:Lc5/n1;

    if-eqz v2, :cond_3f

    sget-object v3, Lpg/p;->a:Lcc/n;

    iget-object v4, v0, Ltg/h;->a:Landroid/content/Context;

    iget-object v5, v0, Ltg/b;->j:Ljava/lang/String;

    const-string v6, "ts"

    iget-object v3, v0, Ltg/b;->k:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_31

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    move-object v7, v3

    goto :goto_32

    :cond_31
    move-object v7, v1

    :goto_32
    const/4 v11, 0x0

    const/16 v12, 0xf0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v4 .. v12}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object v3

    invoke-virtual {v2, v3}, Lc5/n1;->a0(Lg6/q;)V

    :cond_3f
    iget-object v2, v0, Ltg/b;->i:Lc5/n1;

    if-eqz v2, :cond_46

    invoke-virtual {v2}, Lc5/n1;->j()V

    :cond_46
    iget-object v0, v0, Ltg/b;->i:Lc5/n1;

    if-eqz v0, :cond_4e

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lc5/n1;->m(Z)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4e} :catch_17

    :cond_4e
    :goto_4e
    return-void

    :goto_4f
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
