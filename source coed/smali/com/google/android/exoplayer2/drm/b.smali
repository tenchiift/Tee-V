###### Class com.google.android.exoplayer2.drm.b (com.google.android.exoplayer2.drm.b)
.class public final Lcom/google/android/exoplayer2/drm/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/e;


# instance fields
.field public final b:Ljava/util/UUID;

.field public final c:La0/a;

.field public final d:Lcom/google/android/exoplayer2/drm/l;

.field public final e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Z

.field public final g:[I

.field public final h:Z

.field public final i:Lcom/google/android/exoplayer2/drm/b$e;

.field public final j:Lc7/s;

.field public final k:Lcom/google/android/exoplayer2/drm/b$f;

.field public final l:J

.field public final m:Ljava/util/ArrayList;

.field public final n:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/exoplayer2/drm/b$d;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/exoplayer2/drm/a;",
            ">;"
        }
    .end annotation
.end field

.field public p:I

.field public q:Lcom/google/android/exoplayer2/drm/h;

.field public r:Lcom/google/android/exoplayer2/drm/a;

.field public s:Lcom/google/android/exoplayer2/drm/a;

.field public t:Landroid/os/Looper;

.field public u:Landroid/os/Handler;

.field public volatile v:Lcom/google/android/exoplayer2/drm/b$b;


# direct methods
.method public constructor <init>(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/l;Ljava/util/HashMap;Z[IZLc7/s;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lc5/f;->b:Ljava/util/UUID;

    invoke-virtual {v0, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Use C.CLEARKEY_UUID instead"

    invoke-static {v1, v0}, Ld7/a;->a(Ljava/lang/String;Z)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    sget-object p1, Lcom/google/android/exoplayer2/drm/i;->d:La0/a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->c:La0/a;

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/b;->d:Lcom/google/android/exoplayer2/drm/l;

    iput-object p3, p0, Lcom/google/android/exoplayer2/drm/b;->e:Ljava/util/HashMap;

    iput-boolean p4, p0, Lcom/google/android/exoplayer2/drm/b;->f:Z

    iput-object p5, p0, Lcom/google/android/exoplayer2/drm/b;->g:[I

    iput-boolean p6, p0, Lcom/google/android/exoplayer2/drm/b;->h:Z

    iput-object p7, p0, Lcom/google/android/exoplayer2/drm/b;->j:Lc7/s;

    new-instance p1, Lcom/google/android/exoplayer2/drm/b$e;

    invoke-direct {p1}, Lcom/google/android/exoplayer2/drm/b$e;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->i:Lcom/google/android/exoplayer2/drm/b$e;

    new-instance p1, Lcom/google/android/exoplayer2/drm/b$f;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/drm/b$f;-><init>(Lcom/google/android/exoplayer2/drm/b;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->k:Lcom/google/android/exoplayer2/drm/b$f;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->o:Ljava/util/Set;

    const-wide/32 p1, 0x493e0

    iput-wide p1, p0, Lcom/google/android/exoplayer2/drm/b;->l:J

    return-void
.end method

.method public static e(Lcom/google/android/exoplayer2/drm/a;)Z
    .registers 4

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    sget v0, Ld7/j0;->a:I

    const/16 v2, 0x13

    if-lt v0, v2, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/drm/a;->getError()Lcom/google/android/exoplayer2/drm/c$a;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    instance-of p0, p0, Landroid/media/ResourceBusyException;

    if-eqz p0, :cond_1b

    :cond_1a
    return v1

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public static h(Lcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/ArrayList;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lcom/google/android/exoplayer2/drm/DrmInitData;->d:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_8
    iget v2, p0, Lcom/google/android/exoplayer2/drm/DrmInitData;->d:I

    if-ge v1, v2, :cond_32

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/DrmInitData;->a:[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->a(Ljava/util/UUID;)Z

    move-result v3

    if-nez v3, :cond_26

    sget-object v3, Lc5/f;->c:Ljava/util/UUID;

    invoke-virtual {v3, p1}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    sget-object v3, Lc5/f;->b:Ljava/util/UUID;

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->a(Ljava/util/UUID;)Z

    move-result v3

    if-eqz v3, :cond_2f

    :cond_26
    iget-object v3, v2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->e:[B

    if-nez v3, :cond_2c

    if-eqz p2, :cond_2f

    :cond_2c
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_32
    return-object v0
.end method


# virtual methods
.method public final a(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/drm/c;
    .registers 6

    iget v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    const/4 v1, 0x1

    if-lez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ld7/a;->d(Z)V

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/drm/b;->i(Landroid/os/Looper;)V

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/google/android/exoplayer2/drm/b;->d(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/drm/c;

    move-result-object p1

    return-object p1
.end method

.method public final b(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/drm/e$b;
    .registers 6

    iget v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-lez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ld7/a;->d(Z)V

    invoke-virtual {p0, p1}, Lcom/google/android/exoplayer2/drm/b;->i(Landroid/os/Looper;)V

    new-instance p1, Lcom/google/android/exoplayer2/drm/b$d;

    invoke-direct {p1, p0, p2}, Lcom/google/android/exoplayer2/drm/b$d;-><init>(Lcom/google/android/exoplayer2/drm/b;Lcom/google/android/exoplayer2/drm/d$a;)V

    iget-object p2, p0, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/applovin/impl/sdk/b0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1, p3}, Lcom/applovin/impl/sdk/b0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object p1
.end method

.method public final c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/exoplayer2/Format;",
            ")",
            "Ljava/lang/Class<",
            "+",
            "Lh5/i;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/h;->a()Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v2, 0x0

    if-nez v1, :cond_2a

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {p1}, Ld7/s;->h(Ljava/lang/String;)I

    move-result p1

    sget v1, Ld7/j0;->a:I

    :goto_16
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->g:[I

    array-length v3, v1

    const/4 v4, -0x1

    if-ge v2, v3, :cond_24

    aget v1, v1, v2

    if-ne v1, p1, :cond_21

    goto :goto_25

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_24
    const/4 v2, -0x1

    :goto_25
    if-eq v2, v4, :cond_28

    goto :goto_89

    :cond_28
    const/4 p1, 0x0

    return-object p1

    :cond_2a
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    const/4 v3, 0x1

    invoke-static {v1, p1, v3}, Lcom/google/android/exoplayer2/drm/b;->h(Lcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5a

    iget v4, v1, Lcom/google/android/exoplayer2/drm/DrmInitData;->d:I

    if-ne v4, v3, :cond_86

    iget-object v3, v1, Lcom/google/android/exoplayer2/drm/DrmInitData;->a:[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    aget-object v2, v3, v2

    sget-object v3, Lc5/f;->b:Ljava/util/UUID;

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->a(Ljava/util/UUID;)Z

    move-result v2

    if-eqz v2, :cond_86

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "DrmInitData only contains common PSSH SchemeData. Assuming support for: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "DefaultDrmSessionMgr"

    invoke-static {v2, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5a
    iget-object p1, v1, Lcom/google/android/exoplayer2/drm/DrmInitData;->c:Ljava/lang/String;

    if-eqz p1, :cond_89

    const-string v1, "cenc"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    goto :goto_89

    :cond_67
    const-string v1, "cbcs"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    sget p1, Ld7/j0;->a:I

    const/16 v1, 0x19

    if-lt p1, v1, :cond_86

    goto :goto_89

    :cond_76
    const-string v1, "cbc1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_86

    const-string v1, "cens"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_89

    :cond_86
    const-class p1, Lh5/o;

    return-object p1

    :cond_89
    :goto_89
    return-object v0
.end method

.method public final d(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/drm/c;
    .registers 11

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->v:Lcom/google/android/exoplayer2/drm/b$b;

    if-nez v0, :cond_b

    new-instance v0, Lcom/google/android/exoplayer2/drm/b$b;

    invoke-direct {v0, p0, p1}, Lcom/google/android/exoplayer2/drm/b$b;-><init>(Lcom/google/android/exoplayer2/drm/b;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->v:Lcom/google/android/exoplayer2/drm/b$b;

    :cond_b
    iget-object p1, p3, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p1, :cond_69

    iget-object p1, p3, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {p1}, Ld7/s;->h(Ljava/lang/String;)I

    move-result p1

    iget-object p2, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-class p3, Lh5/j;

    invoke-interface {p2}, Lcom/google/android/exoplayer2/drm/h;->a()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2d

    sget-boolean p3, Lh5/j;->d:Z

    if-eqz p3, :cond_2d

    goto :goto_68

    :cond_2d
    iget-object p3, p0, Lcom/google/android/exoplayer2/drm/b;->g:[I

    sget v2, Ld7/j0;->a:I

    :goto_31
    array-length v2, p3

    const/4 v3, -0x1

    if-ge v0, v2, :cond_3d

    aget v2, p3, v0

    if-ne v2, p1, :cond_3a

    goto :goto_3e

    :cond_3a
    add-int/lit8 v0, v0, 0x1

    goto :goto_31

    :cond_3d
    const/4 v0, -0x1

    :goto_3e
    if-eq v0, v3, :cond_68

    const-class p1, Lh5/o;

    invoke-interface {p2}, Lcom/google/android/exoplayer2/drm/h;->a()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4d

    goto :goto_68

    :cond_4d
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->r:Lcom/google/android/exoplayer2/drm/a;

    if-nez p1, :cond_62

    sget-object p1, Lq9/r;->b:Lq9/r$b;

    sget-object p1, Lq9/l0;->e:Lq9/l0;

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2, v1, p4}, Lcom/google/android/exoplayer2/drm/b;->g(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;Z)Lcom/google/android/exoplayer2/drm/a;

    move-result-object p1

    iget-object p2, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->r:Lcom/google/android/exoplayer2/drm/a;

    goto :goto_65

    :cond_62
    invoke-virtual {p1, v1}, Lcom/google/android/exoplayer2/drm/a;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    :goto_65
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->r:Lcom/google/android/exoplayer2/drm/a;

    return-object p1

    :cond_68
    :goto_68
    return-object v1

    :cond_69
    iget-object p3, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    invoke-static {p1, p3, v0}, Lcom/google/android/exoplayer2/drm/b;->h(Lcom/google/android/exoplayer2/drm/DrmInitData;Ljava/util/UUID;Z)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_a3

    new-instance p1, Lcom/google/android/exoplayer2/drm/b$c;

    iget-object p3, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Media does not support uuid: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string p3, "DefaultDrmSessionMgr"

    const-string p4, "DRM error"

    invoke-static {p3, p4, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz p2, :cond_96

    invoke-virtual {p2, p1}, Lcom/google/android/exoplayer2/drm/d$a;->d(Ljava/lang/Exception;)V

    :cond_96
    new-instance p2, Lcom/google/android/exoplayer2/drm/g;

    new-instance p3, Lcom/google/android/exoplayer2/drm/c$a;

    const/16 p4, 0x1773

    invoke-direct {p3, p1, p4}, Lcom/google/android/exoplayer2/drm/c$a;-><init>(Ljava/lang/Exception;I)V

    invoke-direct {p2, p3}, Lcom/google/android/exoplayer2/drm/g;-><init>(Lcom/google/android/exoplayer2/drm/c$a;)V

    return-object p2

    :cond_a3
    iget-boolean p3, p0, Lcom/google/android/exoplayer2/drm/b;->f:Z

    if-nez p3, :cond_aa

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->s:Lcom/google/android/exoplayer2/drm/a;

    goto :goto_c4

    :cond_aa
    iget-object p3, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_b1
    if-ge v3, v2, :cond_c4

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/google/android/exoplayer2/drm/a;

    iget-object v5, v4, Lcom/google/android/exoplayer2/drm/a;->a:Ljava/util/List;

    invoke-static {v5, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b1

    move-object v1, v4

    :cond_c4
    :goto_c4
    if-nez v1, :cond_d6

    invoke-virtual {p0, p1, v0, p2, p4}, Lcom/google/android/exoplayer2/drm/b;->g(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;Z)Lcom/google/android/exoplayer2/drm/a;

    move-result-object p1

    iget-boolean p2, p0, Lcom/google/android/exoplayer2/drm/b;->f:Z

    if-nez p2, :cond_d0

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->s:Lcom/google/android/exoplayer2/drm/a;

    :cond_d0
    iget-object p2, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p1

    :cond_d6
    invoke-virtual {v1, p2}, Lcom/google/android/exoplayer2/drm/a;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    return-object v1
.end method

.method public final f(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;)Lcom/google/android/exoplayer2/drm/a;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;Z",
            "Lcom/google/android/exoplayer2/drm/d$a;",
            ")",
            "Lcom/google/android/exoplayer2/drm/a;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/drm/b;->h:Z

    or-int v7, v0, p2

    new-instance v1, Lcom/google/android/exoplayer2/drm/a;

    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    iget-object v12, p0, Lcom/google/android/exoplayer2/drm/b;->t:Landroid/os/Looper;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v13, p0, Lcom/google/android/exoplayer2/drm/b;->j:Lc7/s;

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    iget-object v4, p0, Lcom/google/android/exoplayer2/drm/b;->i:Lcom/google/android/exoplayer2/drm/b$e;

    iget-object v5, p0, Lcom/google/android/exoplayer2/drm/b;->k:Lcom/google/android/exoplayer2/drm/b$f;

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/google/android/exoplayer2/drm/b;->e:Ljava/util/HashMap;

    iget-object v11, p0, Lcom/google/android/exoplayer2/drm/b;->d:Lcom/google/android/exoplayer2/drm/l;

    move-object v6, p1

    move/from16 v8, p2

    invoke-direct/range {v1 .. v13}, Lcom/google/android/exoplayer2/drm/a;-><init>(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h;Lcom/google/android/exoplayer2/drm/a$a;Lcom/google/android/exoplayer2/drm/a$b;Ljava/util/List;ZZ[BLjava/util/HashMap;Lcom/google/android/exoplayer2/drm/l;Landroid/os/Looper;Lc7/s;)V

    move-object/from16 p1, p3

    invoke-virtual {v1, p1}, Lcom/google/android/exoplayer2/drm/a;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    iget-wide v2, p0, Lcom/google/android/exoplayer2/drm/b;->l:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v2, v4

    if-eqz p1, :cond_39

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lcom/google/android/exoplayer2/drm/a;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_39
    return-object v1
.end method

.method public final g(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;Z)Lcom/google/android/exoplayer2/drm/a;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;Z",
            "Lcom/google/android/exoplayer2/drm/d$a;",
            "Z)",
            "Lcom/google/android/exoplayer2/drm/a;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/exoplayer2/drm/b;->f(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;)Lcom/google/android/exoplayer2/drm/a;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/exoplayer2/drm/b;->e(Lcom/google/android/exoplayer2/drm/a;)Z

    move-result v1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v4, p0, Lcom/google/android/exoplayer2/drm/b;->l:J

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/google/android/exoplayer2/drm/b;->o:Ljava/util/Set;

    if-eqz v1, :cond_59

    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_59

    sget v1, Lq9/v;->c:I

    instance-of v1, v7, Lq9/v;

    if-eqz v1, :cond_2e

    instance-of v1, v7, Ljava/util/SortedSet;

    if-nez v1, :cond_2e

    move-object v1, v7

    check-cast v1, Lq9/v;

    invoke-virtual {v1}, Lq9/p;->E()Z

    move-result v8

    if-nez v8, :cond_2e

    goto :goto_37

    :cond_2e
    invoke-interface {v7}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v1

    array-length v8, v1

    invoke-static {v8, v1}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object v1

    :goto_37
    invoke-virtual {v1}, Lq9/p;->F()Lq9/v0;

    move-result-object v1

    :goto_3b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v8, v6}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    goto :goto_3b

    :cond_4b
    invoke-virtual {v0, p3}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    cmp-long v1, v4, v2

    if-eqz v1, :cond_55

    invoke-virtual {v0, v6}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_55
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/exoplayer2/drm/b;->f(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;)Lcom/google/android/exoplayer2/drm/a;

    move-result-object v0

    :cond_59
    invoke-static {v0}, Lcom/google/android/exoplayer2/drm/b;->e(Lcom/google/android/exoplayer2/drm/a;)Z

    move-result v1

    if-eqz v1, :cond_e0

    if-eqz p4, :cond_e0

    iget-object p4, p0, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    invoke-interface {p4}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e0

    sget v1, Lq9/v;->c:I

    instance-of v1, p4, Lq9/v;

    if-eqz v1, :cond_7d

    instance-of v1, p4, Ljava/util/SortedSet;

    if-nez v1, :cond_7d

    move-object v1, p4

    check-cast v1, Lq9/v;

    invoke-virtual {v1}, Lq9/p;->E()Z

    move-result v8

    if-nez v8, :cond_7d

    goto :goto_86

    :cond_7d
    invoke-interface {p4}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p4

    array-length v1, p4

    invoke-static {v1, p4}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object v1

    :goto_86
    invoke-virtual {v1}, Lq9/p;->F()Lq9/v0;

    move-result-object p4

    :goto_8a
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9a

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/b$d;

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/drm/b$d;->release()V

    goto :goto_8a

    :cond_9a
    invoke-interface {v7}, Ljava/util/Set;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_d1

    sget p4, Lq9/v;->c:I

    instance-of p4, v7, Lq9/v;

    if-eqz p4, :cond_b4

    instance-of p4, v7, Ljava/util/SortedSet;

    if-nez p4, :cond_b4

    move-object p4, v7

    check-cast p4, Lq9/v;

    invoke-virtual {p4}, Lq9/p;->E()Z

    move-result v1

    if-nez v1, :cond_b4

    goto :goto_bd

    :cond_b4
    invoke-interface {v7}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p4

    array-length v1, p4

    invoke-static {v1, p4}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object p4

    :goto_bd
    invoke-virtual {p4}, Lq9/p;->F()Lq9/v0;

    move-result-object p4

    :goto_c1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d1

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v1, v6}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    goto :goto_c1

    :cond_d1
    invoke-virtual {v0, p3}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    cmp-long p4, v4, v2

    if-eqz p4, :cond_db

    invoke-virtual {v0, v6}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_db
    invoke-virtual {p0, p1, p2, p3}, Lcom/google/android/exoplayer2/drm/b;->f(Ljava/util/List;ZLcom/google/android/exoplayer2/drm/d$a;)Lcom/google/android/exoplayer2/drm/a;

    move-result-object p1

    return-object p1

    :cond_e0
    return-object v0
.end method

.method public final declared-synchronized i(Landroid/os/Looper;)V
    .registers 3
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "this.playbackLooper",
            "this.playbackHandler"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->t:Landroid/os/Looper;

    if-nez v0, :cond_11

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->t:Landroid/os/Looper;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    goto :goto_1e

    :catchall_f
    move-exception p1

    goto :goto_20

    :cond_11
    if-ne v0, p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    invoke-static {p1}, Ld7/a;->d(Z)V

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_f

    :goto_1e
    monitor-exit p0

    return-void

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_f

    throw p1
.end method

.method public final j()V
    .registers 6

    iget v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-eqz v0, :cond_9

    goto :goto_73

    :cond_9
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    if-nez v0, :cond_52

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->b:Ljava/util/UUID;

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->c:La0/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_14
    new-instance v1, Lcom/google/android/exoplayer2/drm/i;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/drm/i;-><init>(Ljava/util/UUID;)V
    :try_end_19
    .catch Landroid/media/UnsupportedSchemeException; {:try_start_14 .. :try_end_19} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_19} :catch_1a

    goto :goto_47

    :catch_1a
    move-exception v1

    goto :goto_1e

    :catch_1c
    move-exception v1

    goto :goto_24

    :goto_1e
    :try_start_1e
    new-instance v2, Lh5/n;

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :goto_24
    new-instance v2, Lh5/n;

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_2a
    .catch Lh5/n; {:try_start_1e .. :try_end_2a} :catch_2a

    :catch_2a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to instantiate a FrameworkMediaDrm for uuid: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FrameworkMediaDrm"

    invoke-static {v1, v0}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/google/android/exoplayer2/drm/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    :goto_47
    iput-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    new-instance v0, Lcom/google/android/exoplayer2/drm/b$a;

    invoke-direct {v0, p0}, Lcom/google/android/exoplayer2/drm/b$a;-><init>(Lcom/google/android/exoplayer2/drm/b;)V

    invoke-interface {v1, v0}, Lcom/google/android/exoplayer2/drm/h;->h(Lcom/google/android/exoplayer2/drm/b$a;)V

    return-void

    :cond_52
    iget-wide v0, p0, Lcom/google/android/exoplayer2/drm/b;->l:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_73

    const/4 v0, 0x0

    :goto_5e
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_73

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/a;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/google/android/exoplayer2/drm/a;->a(Lcom/google/android/exoplayer2/drm/d$a;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5e

    :cond_73
    :goto_73
    return-void
.end method

.method public final k()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    if-eqz v0, :cond_23

    iget v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/h;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->q:Lcom/google/android/exoplayer2/drm/h;

    :cond_23
    return-void
.end method

.method public final release()V
    .registers 6

    iget v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-wide v0, p0, Lcom/google/android/exoplayer2/drm/b;->l:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2f

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v1, 0x0

    :goto_1c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2f

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/exoplayer2/drm/a;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/drm/a;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_2f
    sget v0, Lq9/v;->c:I

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b;->n:Ljava/util/Set;

    instance-of v1, v0, Lq9/v;

    if-eqz v1, :cond_45

    instance-of v1, v0, Ljava/util/SortedSet;

    if-nez v1, :cond_45

    move-object v1, v0

    check-cast v1, Lq9/v;

    invoke-virtual {v1}, Lq9/p;->E()Z

    move-result v2

    if-nez v2, :cond_45

    goto :goto_4e

    :cond_45
    invoke-interface {v0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    array-length v1, v0

    invoke-static {v1, v0}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object v1

    :goto_4e
    invoke-virtual {v1}, Lq9/p;->F()Lq9/v0;

    move-result-object v0

    :goto_52
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/b$d;

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/drm/b$d;->release()V

    goto :goto_52

    :cond_62
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/drm/b;->k()V

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.b.a (com.google.android.exoplayer2.drm.b$a)
.class public final Lcom/google/android/exoplayer2/drm/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/drm/b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b$a;->a:Lcom/google/android/exoplayer2/drm/b;

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.b.HandlerC0083b (com.google.android.exoplayer2.drm.b$b)
.class public final Lcom/google/android/exoplayer2/drm/b$b;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/exoplayer2/drm/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/drm/b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/b;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b$b;->a:Lcom/google/android/exoplayer2/drm/b;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 9

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [B

    if-nez v0, :cond_7

    goto :goto_33

    :cond_7
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/b$b;->a:Lcom/google/android/exoplayer2/drm/b;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_11
    if-ge v4, v2, :cond_33

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/google/android/exoplayer2/drm/a;

    iget-object v6, v5, Lcom/google/android/exoplayer2/drm/a;->s:[B

    invoke-static {v6, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v6

    if-eqz v6, :cond_11

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_29

    goto :goto_33

    :cond_29
    iget p1, v5, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_33

    sget p1, Ld7/j0;->a:I

    invoke-virtual {v5, v3}, Lcom/google/android/exoplayer2/drm/a;->f(Z)V

    :cond_33
    :goto_33
    return-void
.end method

###### Class com.google.android.exoplayer2.drm.b.c (com.google.android.exoplayer2.drm.b$c)
.class public final Lcom/google/android/exoplayer2/drm/b$c;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

###### Class com.google.android.exoplayer2.drm.b.d (com.google.android.exoplayer2.drm.b$d)
.class public final Lcom/google/android/exoplayer2/drm/b$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/e$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/drm/d$a;

.field public b:Lcom/google/android/exoplayer2/drm/c;

.field public c:Z

.field public final synthetic d:Lcom/google/android/exoplayer2/drm/b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/b;Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b$d;->d:Lcom/google/android/exoplayer2/drm/b;

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/b$d;->a:Lcom/google/android/exoplayer2/drm/d$a;

    return-void
.end method


# virtual methods
.method public final release()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b$d;->d:Lcom/google/android/exoplayer2/drm/b;

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/applovin/impl/ia;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/ia;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Ld7/j0;->I(Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.b.e (com.google.android.exoplayer2.drm.b$e)
.class public final Lcom/google/android/exoplayer2/drm/b$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/util/HashSet;

.field public b:Lcom/google/android/exoplayer2/drm/a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;Z)V
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    invoke-static {v0}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    :goto_11
    invoke-virtual {v0}, Lq9/a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {v0}, Lq9/a;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_24

    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    const/4 v2, 0x3

    :goto_25
    invoke-virtual {v1, p1, v2}, Lcom/google/android/exoplayer2/drm/a;->h(Ljava/lang/Exception;I)V

    goto :goto_11

    :cond_29
    return-void
.end method

###### Class com.google.android.exoplayer2.drm.b.f (com.google.android.exoplayer2.drm.b$f)
.class public final Lcom/google/android/exoplayer2/drm/b$f;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/drm/b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/b$f;->a:Lcom/google/android/exoplayer2/drm/b;

    return-void
.end method
