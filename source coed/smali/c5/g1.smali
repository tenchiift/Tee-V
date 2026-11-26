###### Class c5.g1 (c5.g1)
.class public interface abstract Lc5/g1;
.super Ljava/lang/Object;


# virtual methods
.method public abstract A()Lc5/g1$a;
.end method

.method public abstract B()Z
.end method

.method public abstract C(Z)V
.end method

.method public abstract D(Z)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract E()V
.end method

.method public abstract F()I
.end method

.method public abstract G()Le7/q;
.end method

.method public abstract H()I
.end method

.method public abstract I()J
.end method

.method public abstract J()J
.end method

.method public abstract K()J
.end method

.method public abstract L()Z
.end method

.method public abstract M()J
.end method

.method public abstract N()V
.end method

.method public abstract O()V
.end method

.method public abstract P()Lc5/u0;
.end method

.method public abstract Q()J
.end method

.method public abstract a()Z
.end method

.method public abstract b()J
.end method

.method public abstract c()Lc5/t0;
.end method

.method public abstract d(Lc5/g1$d;)V
.end method

.method public abstract f()Z
.end method

.method public abstract g()Z
.end method

.method public abstract getCurrentPosition()J
.end method

.method public abstract getDuration()J
.end method

.method public abstract getPlaybackParameters()Lc5/f1;
.end method

.method public abstract h()I
.end method

.method public abstract i()V
.end method

.method public abstract isPlaying()Z
.end method

.method public abstract j()V
.end method

.method public abstract k()I
.end method

.method public abstract l()Lc5/d1;
.end method

.method public abstract m(Z)V
.end method

.method public abstract n(Lc5/g1$d;)V
.end method

.method public abstract o()I
.end method

.method public abstract p(I)Z
.end method

.method public abstract q()I
.end method

.method public abstract r()Lcom/google/android/exoplayer2/source/TrackGroupArray;
.end method

.method public abstract s(J)V
.end method

.method public abstract setPlaybackParameters(Lc5/f1;)V
.end method

.method public abstract t()Lc5/q1;
.end method

.method public abstract u(I)V
.end method

.method public abstract v()Landroid/os/Looper;
.end method

.method public abstract w()I
.end method

.method public abstract x()V
.end method

.method public abstract y()Lb7/g;
.end method

.method public abstract z(IJ)V
.end method

###### Class c5.g1.a (c5.g1$a)
.class public final Lc5/g1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc5/g1$a$a;
    }
.end annotation


# instance fields
.field public final a:Ld7/i;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ld7/i$a;

    invoke-direct {v0}, Ld7/i$a;-><init>()V

    invoke-virtual {v0}, Ld7/i$a;->b()Ld7/i;

    return-void
.end method

.method public constructor <init>(Ld7/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/g1$a;->a:Ld7/i;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lc5/g1$a;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lc5/g1$a;

    iget-object v0, p0, Lc5/g1$a;->a:Ld7/i;

    iget-object p1, p1, Lc5/g1$a;->a:Ld7/i;

    invoke-virtual {v0, p1}, Ld7/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lc5/g1$a;->a:Ld7/i;

    invoke-virtual {v0}, Ld7/i;->hashCode()I

    move-result v0

    return v0
.end method

###### Class c5.g1.a.C0051a (c5.g1$a$a)
.class public final Lc5/g1$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ld7/i$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/i$a;

    invoke-direct {v0}, Ld7/i$a;-><init>()V

    iput-object v0, p0, Lc5/g1$a$a;->a:Ld7/i$a;

    return-void
.end method


# virtual methods
.method public final a(IZ)V
    .registers 4

    iget-object v0, p0, Lc5/g1$a$a;->a:Ld7/i$a;

    if-eqz p2, :cond_8

    invoke-virtual {v0, p1}, Ld7/i$a;->a(I)V

    return-void

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

###### Class c5.g1.b (c5.g1$b)
.class public interface abstract Lc5/g1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# virtual methods
.method public abstract C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
.end method

.method public abstract E(I)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract H(Lc5/d1;)V
.end method

.method public abstract J(Z)V
.end method

.method public abstract L(IZ)V
.end method

.method public abstract P(ILc5/g1$e;Lc5/g1$e;)V
.end method

.method public abstract R(Lc5/t0;I)V
.end method

.method public abstract S(IZ)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract V(Lc5/d1;)V
.end method

.method public abstract Z(Z)V
.end method

.method public abstract f()V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract g(I)V
.end method

.method public abstract h(Z)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract i(Lc5/g1;Lc5/g1$c;)V
.end method

.method public abstract j(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/Metadata;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract k(Lc5/u0;)V
.end method

.method public abstract m(Lc5/f1;)V
.end method

.method public abstract n(I)V
.end method

.method public abstract p(Z)V
.end method

.method public abstract t(I)V
.end method

.method public abstract w(Lc5/g1$a;)V
.end method

.method public abstract x(Lc5/q1;I)V
.end method

###### Class c5.g1.c (c5.g1$c)
.class public final Lc5/g1$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ld7/i;


# direct methods
.method public constructor <init>(Ld7/i;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/g1$c;->a:Ld7/i;

    return-void
.end method


# virtual methods
.method public final varargs a([I)Z
    .registers 7

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_16

    aget v3, p1, v2

    iget-object v4, p0, Lc5/g1$c;->a:Ld7/i;

    iget-object v4, v4, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    if-eqz v3, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_16
    return v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lc5/g1$c;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lc5/g1$c;

    iget-object v0, p0, Lc5/g1$c;->a:Ld7/i;

    iget-object p1, p1, Lc5/g1$c;->a:Ld7/i;

    invoke-virtual {v0, p1}, Ld7/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lc5/g1$c;->a:Ld7/i;

    invoke-virtual {v0}, Ld7/i;->hashCode()I

    move-result v0

    return v0
.end method

###### Class c5.g1.d (c5.g1$d)
.class public interface abstract Lc5/g1$d;
.super Ljava/lang/Object;

# interfaces
.implements Le7/j;
.implements Le5/f;
.implements Lr6/j;
.implements Ly5/c;
.implements Lg5/b;
.implements Lc5/g1$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation

###### Class c5.g1.e (c5.g1$e)
.class public final Lc5/g1$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:I

.field public final c:Ljava/lang/Object;

.field public final d:I

.field public final e:J

.field public final f:J

.field public final g:I

.field public final h:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;ILjava/lang/Object;IJJII)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/g1$e;->a:Ljava/lang/Object;

    iput p2, p0, Lc5/g1$e;->b:I

    iput-object p3, p0, Lc5/g1$e;->c:Ljava/lang/Object;

    iput p4, p0, Lc5/g1$e;->d:I

    iput-wide p5, p0, Lc5/g1$e;->e:J

    iput-wide p7, p0, Lc5/g1$e;->f:J

    iput p9, p0, Lc5/g1$e;->g:I

    iput p10, p0, Lc5/g1$e;->h:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_4f

    const-class v2, Lc5/g1$e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_4f

    :cond_10
    check-cast p1, Lc5/g1$e;

    iget v2, p0, Lc5/g1$e;->b:I

    iget v3, p1, Lc5/g1$e;->b:I

    if-ne v2, v3, :cond_4f

    iget v2, p0, Lc5/g1$e;->d:I

    iget v3, p1, Lc5/g1$e;->d:I

    if-ne v2, v3, :cond_4f

    iget-wide v2, p0, Lc5/g1$e;->e:J

    iget-wide v4, p1, Lc5/g1$e;->e:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_4f

    iget-wide v2, p0, Lc5/g1$e;->f:J

    iget-wide v4, p1, Lc5/g1$e;->f:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_4f

    iget v2, p0, Lc5/g1$e;->g:I

    iget v3, p1, Lc5/g1$e;->g:I

    if-ne v2, v3, :cond_4f

    iget v2, p0, Lc5/g1$e;->h:I

    iget v3, p1, Lc5/g1$e;->h:I

    if-ne v2, v3, :cond_4f

    iget-object v2, p0, Lc5/g1$e;->a:Ljava/lang/Object;

    iget-object v3, p1, Lc5/g1$e;->a:Ljava/lang/Object;

    invoke-static {v2, v3}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    iget-object v2, p0, Lc5/g1$e;->c:Ljava/lang/Object;

    iget-object p1, p1, Lc5/g1$e;->c:Ljava/lang/Object;

    invoke-static {v2, p1}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    return v0

    :cond_4f
    :goto_4f
    return v1
.end method

.method public final hashCode()I
    .registers 11

    iget v0, p0, Lc5/g1$e;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lc5/g1$e;->d:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v3, p0, Lc5/g1$e;->e:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-wide v4, p0, Lc5/g1$e;->f:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget v5, p0, Lc5/g1$e;->g:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, p0, Lc5/g1$e;->h:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x9

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    iget-object v9, p0, Lc5/g1$e;->a:Ljava/lang/Object;

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object v1, v7, v8

    const/4 v1, 0x2

    iget-object v8, p0, Lc5/g1$e;->c:Ljava/lang/Object;

    aput-object v8, v7, v1

    const/4 v1, 0x3

    aput-object v2, v7, v1

    const/4 v1, 0x4

    aput-object v0, v7, v1

    const/4 v0, 0x5

    aput-object v3, v7, v0

    const/4 v0, 0x6

    aput-object v4, v7, v0

    const/4 v0, 0x7

    aput-object v5, v7, v0

    const/16 v0, 0x8

    aput-object v6, v7, v0

    invoke-static {v7}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
