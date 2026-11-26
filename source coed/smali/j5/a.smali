###### Class j5.a (j5.a)
.class public final Lj5/a;
.super Ljava/lang/Object;


# static fields
.field public static final l:Landroid/support/v4/media/MediaMetadataCompat;


# instance fields
.field public final a:Landroid/support/v4/media/session/MediaSessionCompat;

.field public final b:Landroid/os/Looper;

.field public final c:Lj5/a$b;

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lj5/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lj5/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lc5/h;

.field public final g:[Lj5/a$c;

.field public h:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lj5/a$c;",
            ">;"
        }
    .end annotation
.end field

.field public i:Lj5/a$e;

.field public j:Lc5/g1;

.field public k:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "goog.exo.mediasession"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Landroid/support/v4/media/MediaMetadataCompat;

    invoke-direct {v1, v0}, Landroid/support/v4/media/MediaMetadataCompat;-><init>(Landroid/os/Bundle;)V

    sput-object v1, Lj5/a;->l:Landroid/support/v4/media/MediaMetadataCompat;

    return-void
.end method

.method public constructor <init>(Landroid/support/v4/media/session/MediaSessionCompat;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj5/a;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    sget v0, Ld7/j0;->a:I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_e

    goto :goto_12

    :cond_e
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    :goto_12
    iput-object v0, p0, Lj5/a;->b:Landroid/os/Looper;

    new-instance v1, Lj5/a$b;

    invoke-direct {v1, p0}, Lj5/a$b;-><init>(Lj5/a;)V

    iput-object v1, p0, Lj5/a;->c:Lj5/a$b;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lj5/a;->d:Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lj5/a;->e:Ljava/util/ArrayList;

    new-instance v2, Lc5/h;

    invoke-direct {v2}, Lc5/h;-><init>()V

    iput-object v2, p0, Lj5/a;->f:Lc5/h;

    const/4 v2, 0x0

    new-array v2, v2, [Lj5/a$c;

    iput-object v2, p0, Lj5/a;->g:[Lj5/a$c;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object v2, p0, Lj5/a;->h:Ljava/util/Map;

    new-instance v2, Lj5/a$d;

    iget-object v3, p1, Landroid/support/v4/media/session/MediaSessionCompat;->b:Landroid/support/v4/media/session/MediaControllerCompat;

    invoke-direct {v2, v3}, Lj5/a$d;-><init>(Landroid/support/v4/media/session/MediaControllerCompat;)V

    iput-object v2, p0, Lj5/a;->i:Lj5/a$e;

    const-wide/32 v2, 0x24034f

    iput-wide v2, p0, Lj5/a;->k:J

    iget-object v2, p1, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v2, v2, Landroid/support/v4/media/session/MediaSessionCompat$c;->a:Landroid/media/session/MediaSession;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession;->setFlags(I)V

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p1, v1, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->e(Landroid/support/v4/media/session/MediaSessionCompat$a;Landroid/os/Handler;)V

    return-void
.end method

.method public static a(Lj5/a;J)Z
    .registers 5

    iget-object v0, p0, Lj5/a;->j:Lc5/g1;

    if-eqz v0, :cond_10

    iget-wide v0, p0, Lj5/a;->k:J

    and-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-nez p0, :cond_e

    goto :goto_10

    :cond_e
    const/4 p0, 0x1

    return p0

    :cond_10
    :goto_10
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b()V
    .registers 3

    iget-object v0, p0, Lj5/a;->i:Lj5/a$e;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lj5/a;->j:Lc5/g1;

    if-eqz v1, :cond_d

    invoke-interface {v0, v1}, Lj5/a$e;->b(Lc5/g1;)Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v0

    goto :goto_f

    :cond_d
    sget-object v0, Lj5/a;->l:Landroid/support/v4/media/MediaMetadataCompat;

    :goto_f
    iget-object v1, p0, Lj5/a;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->f(Landroid/support/v4/media/MediaMetadataCompat;)V

    return-void
.end method

.method public final c()V
    .registers 20

    move-object/from16 v0, p0

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v0, Lj5/a;->j:Lc5/g1;

    const/4 v2, 0x0

    iget-object v3, v0, Lj5/a;->a:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v11, 0x0

    const/4 v10, 0x0

    if-nez v1, :cond_39

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    invoke-virtual {v3, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->h(I)V

    invoke-virtual {v3, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->i(I)V

    new-instance v1, Landroid/support/v4/media/session/PlaybackStateCompat;

    const/4 v2, 0x0

    move-object v5, v3

    const-wide/16 v3, 0x0

    move-object v7, v5

    const-wide/16 v5, 0x0

    move-object v8, v7

    const/4 v7, 0x0

    move-object v15, v8

    const-wide/16 v8, 0x0

    move-object/from16 v17, v15

    const-wide/16 v15, -0x1

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v0, v18

    invoke-direct/range {v1 .. v17}, Landroid/support/v4/media/session/PlaybackStateCompat;-><init>(IJJFJILjava/lang/CharSequence;JLjava/util/ArrayList;JLandroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->g(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    return-void

    :cond_39
    move-object v0, v3

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v4, p0

    iget-object v5, v4, Lj5/a;->g:[Lj5/a$c;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_45
    if-ge v7, v6, :cond_5a

    aget-object v8, v5, v7

    invoke-interface {v8}, Lj5/a$c;->a()Landroid/support/v4/media/session/PlaybackStateCompat$CustomAction;

    move-result-object v9

    if-eqz v9, :cond_57

    iget-object v12, v9, Landroid/support/v4/media/session/PlaybackStateCompat$CustomAction;->a:Ljava/lang/String;

    invoke-virtual {v3, v12, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_57
    add-int/lit8 v7, v7, 0x1

    goto :goto_45

    :cond_5a
    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    iput-object v3, v4, Lj5/a;->h:Ljava/util/Map;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-interface {v1}, Lc5/g1;->l()Lc5/d1;

    move-result-object v5

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-nez v5, :cond_8a

    invoke-interface {v1}, Lc5/g1;->k()I

    move-result v5

    invoke-interface {v1}, Lc5/g1;->B()Z

    move-result v9

    if-eq v5, v7, :cond_86

    const/4 v12, 0x3

    if-eq v5, v12, :cond_81

    if-eq v5, v6, :cond_7f

    const/4 v12, 0x0

    goto :goto_8b

    :cond_7f
    const/4 v12, 0x1

    goto :goto_8b

    :cond_81
    if-eqz v9, :cond_84

    goto :goto_8b

    :cond_84
    const/4 v12, 0x2

    goto :goto_8b

    :cond_86
    if-eqz v9, :cond_84

    const/4 v12, 0x6

    goto :goto_8b

    :cond_8a
    const/4 v12, 0x7

    :goto_8b
    invoke-interface {v1}, Lc5/g1;->getPlaybackParameters()Lc5/f1;

    move-result-object v5

    iget v5, v5, Lc5/f1;->a:F

    const-string v9, "EXO_SPEED"

    invoke-virtual {v3, v9, v5}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    invoke-interface {v1}, Lc5/g1;->isPlaying()Z

    move-result v9

    if-eqz v9, :cond_9d

    goto :goto_9e

    :cond_9d
    const/4 v5, 0x0

    :goto_9e
    invoke-interface {v1}, Lc5/g1;->c()Lc5/t0;

    move-result-object v9

    if-eqz v9, :cond_b3

    iget-object v9, v9, Lc5/t0;->a:Ljava/lang/String;

    const-string v13, ""

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_b3

    const-string v13, "androidx.media.PlaybackStateCompat.Extras.KEY_MEDIA_ID"

    invoke-virtual {v3, v13, v9}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b3
    invoke-interface {v1, v6}, Lc5/g1;->p(I)Z

    move-result v6

    const/16 v9, 0xa

    invoke-interface {v1, v9}, Lc5/g1;->p(I)Z

    move-result v9

    iget-object v13, v4, Lj5/a;->f:Lc5/h;

    if-eqz v9, :cond_c9

    invoke-virtual {v13}, Lc5/h;->h()Z

    move-result v9

    if-eqz v9, :cond_c9

    const/4 v9, 0x1

    goto :goto_ca

    :cond_c9
    const/4 v9, 0x0

    :goto_ca
    const/16 v15, 0xb

    invoke-interface {v1, v15}, Lc5/g1;->p(I)Z

    move-result v15

    if-eqz v15, :cond_da

    invoke-virtual {v13}, Lc5/h;->k()Z

    move-result v13

    if-eqz v13, :cond_da

    const/4 v13, 0x1

    goto :goto_db

    :cond_da
    const/4 v13, 0x0

    :goto_db
    invoke-interface {v1}, Lc5/g1;->t()Lc5/q1;

    move-result-object v15

    invoke-virtual {v15}, Lc5/q1;->p()Z

    move-result v15

    if-nez v15, :cond_e9

    invoke-interface {v1}, Lc5/g1;->a()Z

    move-result v15

    :cond_e9
    if-eqz v6, :cond_ef

    const-wide/32 v15, 0x640307

    goto :goto_f2

    :cond_ef
    const-wide/32 v15, 0x640207

    :goto_f2
    if-eqz v13, :cond_f8

    const-wide/16 v17, 0x40

    or-long v15, v15, v17

    :cond_f8
    if-eqz v9, :cond_fe

    const-wide/16 v17, 0x8

    or-long v15, v15, v17

    :cond_fe
    move-object/from16 v17, v3

    iget-wide v2, v4, Lj5/a;->k:J

    and-long/2addr v2, v15

    move v9, v5

    const/4 v13, 0x0

    invoke-interface {v1}, Lc5/g1;->K()J

    move-result-wide v5

    move-wide v15, v2

    invoke-interface {v1}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v3

    move v2, v12

    const/16 v18, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    invoke-interface {v1}, Lc5/g1;->w()I

    move-result v10

    if-ne v10, v8, :cond_11d

    const/4 v7, 0x1

    goto :goto_121

    :cond_11d
    if-ne v10, v7, :cond_120

    goto :goto_121

    :cond_120
    const/4 v7, 0x0

    :goto_121
    invoke-virtual {v0, v7}, Landroid/support/v4/media/session/MediaSessionCompat;->h(I)V

    invoke-interface {v1}, Lc5/g1;->L()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->i(I)V

    new-instance v1, Landroid/support/v4/media/session/PlaybackStateCompat;

    move v7, v9

    move-wide v8, v15

    const-wide/16 v15, -0x1

    const/4 v10, 0x0

    invoke-direct/range {v1 .. v17}, Landroid/support/v4/media/session/PlaybackStateCompat;-><init>(IJJFJILjava/lang/CharSequence;JLjava/util/ArrayList;JLandroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->g(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    return-void
.end method

.method public final d(Lc5/g1;)V
    .registers 4

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lc5/g1;->v()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lj5/a;->b:Landroid/os/Looper;

    if-ne v0, v1, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    invoke-static {v0}, Ld7/a;->b(Z)V

    iget-object v0, p0, Lj5/a;->j:Lc5/g1;

    iget-object v1, p0, Lj5/a;->c:Lj5/a$b;

    if-eqz v0, :cond_1a

    invoke-interface {v0, v1}, Lc5/g1;->n(Lc5/g1$d;)V

    :cond_1a
    iput-object p1, p0, Lj5/a;->j:Lc5/g1;

    if-eqz p1, :cond_21

    invoke-interface {p1, v1}, Lc5/g1;->d(Lc5/g1$d;)V

    :cond_21
    invoke-virtual {p0}, Lj5/a;->c()V

    invoke-virtual {p0}, Lj5/a;->b()V

    return-void
.end method

###### Class j5.a.InterfaceC0255a (j5.a$a)
.class public interface abstract Lj5/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()Z
.end method

###### Class j5.a.b (j5.a$b)
.class public final Lj5/a$b;
.super Landroid/support/v4/media/session/MediaSessionCompat$a;

# interfaces
.implements Lc5/g1$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public f:I

.field public g:I

.field public final synthetic h:Lj5/a;


# direct methods
.method public constructor <init>(Lj5/a;)V
    .registers 2

    iput-object p1, p0, Lj5/a$b;->h:Lj5/a;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final synthetic A(II)V
    .registers 3

    return-void
.end method

.method public final B()V
    .registers 8

    iget-object v0, p0, Lj5/a$b;->h:Lj5/a;

    iget-object v1, v0, Lj5/a;->f:Lc5/h;

    const-wide/16 v2, 0x4

    invoke-static {v0, v2, v3}, Lj5/a;->a(Lj5/a;J)Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v2, v0, Lj5/a;->j:Lc5/g1;

    invoke-interface {v2}, Lc5/g1;->k()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    iget-object v2, v0, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2}, Lc5/g1;->j()V

    goto :goto_38

    :cond_1e
    iget-object v2, v0, Lj5/a;->j:Lc5/g1;

    invoke-interface {v2}, Lc5/g1;->k()I

    move-result v2

    const/4 v4, 0x4

    if-ne v2, v4, :cond_38

    iget-object v2, v0, Lj5/a;->j:Lc5/g1;

    invoke-interface {v2}, Lc5/g1;->h()I

    move-result v4

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-interface {v2, v4, v5, v6}, Lc5/g1;->z(IJ)V

    :cond_38
    :goto_38
    iget-object v0, v0, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v3}, Lc5/g1;->m(Z)V

    :cond_43
    return-void
.end method

.method public final synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final D()V
    .registers 1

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

.method public final G()V
    .registers 1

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

.method public final K()V
    .registers 1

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

.method public final N()V
    .registers 2

    iget-object v0, p0, Lj5/a$b;->h:Lj5/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final O()V
    .registers 1

    return-void
.end method

.method public final synthetic P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    return-void
.end method

.method public final Q()V
    .registers 1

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

.method public final T()V
    .registers 1

    return-void
.end method

.method public final U()V
    .registers 1

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final W()V
    .registers 4

    const-wide/16 v0, 0x8

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v0, v1}, Lc5/h;->i(Lc5/g1;)V

    :cond_11
    return-void
.end method

.method public final X(J)V
    .registers 6

    const-wide/16 v0, 0x100

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, v2, Lj5/a;->j:Lc5/g1;

    invoke-interface {v0}, Lc5/g1;->h()I

    move-result v1

    iget-object v2, v2, Lj5/a;->f:Lc5/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v1, p1, p2}, Lc5/g1;->z(IJ)V

    :cond_18
    return-void
.end method

.method public final Y()V
    .registers 1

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

.method public final a0(F)V
    .registers 6

    const-wide/32 v0, 0x400000

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_25

    iget-object v0, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-interface {v1}, Lc5/g1;->getPlaybackParameters()Lc5/f1;

    move-result-object v2

    new-instance v3, Lc5/f1;

    iget v2, v2, Lc5/f1;->b:F

    invoke-direct {v3, p1, v2}, Lc5/f1;-><init>(FF)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v3}, Lc5/g1;->setPlaybackParameters(Lc5/f1;)V

    :cond_25
    return-void
.end method

.method public final synthetic b(IFII)V
    .registers 5

    return-void
.end method

.method public final b0()V
    .registers 1

    return-void
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final c0()V
    .registers 1

    return-void
.end method

.method public final d0(I)V
    .registers 5

    const-wide/32 v0, 0x40000

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    if-eq p1, v0, :cond_15

    const/4 v0, 0x2

    if-eq p1, v0, :cond_15

    const/4 v1, 0x3

    if-eq p1, v1, :cond_15

    const/4 v0, 0x0

    :cond_15
    iget-object p1, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v0}, Lc5/g1;->u(I)V

    :cond_1f
    return-void
.end method

.method public final synthetic e(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final e0(I)V
    .registers 5

    const-wide/32 v0, 0x200000

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_12

    const/4 v1, 0x2

    if-eq p1, v1, :cond_12

    const/4 v0, 0x0

    :cond_12
    iget-object p1, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v1, v0}, Lc5/g1;->C(Z)V

    :cond_1c
    return-void
.end method

.method public final synthetic f()V
    .registers 1

    return-void
.end method

.method public final f0()V
    .registers 2

    iget-object v0, p0, Lj5/a$b;->h:Lj5/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final synthetic g(I)V
    .registers 2

    return-void
.end method

.method public final g0()V
    .registers 2

    iget-object v0, p0, Lj5/a$b;->h:Lj5/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final synthetic h(Z)V
    .registers 2

    return-void
.end method

.method public final h0()V
    .registers 1

    return-void
.end method

.method public final i(Lc5/g1;Lc5/g1$c;)V
    .registers 10

    iget-object v0, p2, Lc5/g1$c;->a:Ld7/i;

    iget-object v1, v0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1b

    iget v1, p0, Lj5/a$b;->f:I

    invoke-interface {p1}, Lc5/g1;->h()I

    move-result v4

    if-eq v1, v4, :cond_18

    const/4 v1, 0x1

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    const/4 v4, 0x1

    goto :goto_1d

    :cond_1b
    const/4 v1, 0x0

    const/4 v4, 0x0

    :goto_1d
    iget-object v0, v0, Ld7/i;->a:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {p1}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-virtual {v0}, Lc5/q1;->o()I

    move-result v0

    invoke-interface {p1}, Lc5/g1;->h()I

    move-result v1

    iget v3, p0, Lj5/a$b;->g:I

    if-ne v3, v0, :cond_39

    iget v3, p0, Lj5/a$b;->f:I

    if-eq v3, v1, :cond_3a

    :cond_39
    const/4 v4, 0x1

    :cond_3a
    iput v0, p0, Lj5/a$b;->g:I

    const/4 v1, 0x1

    :cond_3d
    invoke-interface {p1}, Lc5/g1;->h()I

    move-result p1

    iput p1, p0, Lj5/a$b;->f:I

    const/16 p1, 0x9

    const/16 v0, 0xd

    const/4 v3, 0x5

    const/4 v5, 0x6

    const/16 v6, 0x8

    filled-new-array {v3, v5, v6, p1, v0}, [I

    move-result-object p1

    invoke-virtual {p2, p1}, Lc5/g1$c;->a([I)Z

    move-result p1

    if-eqz p1, :cond_56

    const/4 v4, 0x1

    :cond_56
    const/16 p1, 0xa

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p2, p1}, Lc5/g1$c;->a([I)Z

    move-result p1

    if-eqz p1, :cond_63

    goto :goto_64

    :cond_63
    move v2, v4

    :goto_64
    iget-object p1, p0, Lj5/a$b;->h:Lj5/a;

    if-eqz v2, :cond_6b

    invoke-virtual {p1}, Lj5/a;->c()V

    :cond_6b
    if-eqz v1, :cond_70

    invoke-virtual {p1}, Lj5/a;->b()V

    :cond_70
    return-void
.end method

.method public final i0()V
    .registers 4

    const-wide/16 v0, 0x1

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    invoke-interface {v1, v0}, Lc5/g1;->D(Z)V

    :cond_15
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

.method public final l()V
    .registers 1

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

.method public final o()V
    .registers 1

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final q(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V
    .registers 6

    iget-object p1, p0, Lj5/a$b;->h:Lj5/a;

    iget-object p2, p1, Lj5/a;->e:Ljava/util/ArrayList;

    iget-object p3, p1, Lj5/a;->d:Ljava/util/ArrayList;

    iget-object p1, p1, Lj5/a;->j:Lc5/g1;

    if-eqz p1, :cond_38

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_c
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_22

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj5/a$a;

    invoke-interface {v1}, Lj5/a$a;->a()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_38

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_22
    :goto_22
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p1, p3, :cond_38

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lj5/a$a;

    invoke-interface {p3}, Lj5/a$a;->a()Z

    move-result p3

    if-eqz p3, :cond_35

    goto :goto_38

    :cond_35
    add-int/lit8 p1, p1, 0x1

    goto :goto_22

    :cond_38
    :goto_38
    return-void
.end method

.method public final synthetic r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 2

    return-void
.end method

.method public final s(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 4

    iget-object p2, p0, Lj5/a$b;->h:Lj5/a;

    iget-object v0, p2, Lj5/a;->j:Lc5/g1;

    if-eqz v0, :cond_1c

    iget-object v0, p2, Lj5/a;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p2, Lj5/a;->h:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj5/a$c;

    invoke-interface {p1}, Lj5/a$c;->b()V

    invoke-virtual {p2}, Lj5/a;->c()V

    :cond_1c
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

.method public final v()V
    .registers 4

    const-wide/16 v0, 0x40

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v0, v1}, Lc5/h;->d(Lc5/g1;)V

    :cond_11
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

.method public final y(Landroid/content/Intent;)Z
    .registers 3

    iget-object v0, p0, Lj5/a$b;->h:Lj5/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1}, Landroid/support/v4/media/session/MediaSessionCompat$a;->y(Landroid/content/Intent;)Z

    move-result p1

    if-eqz p1, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public final z()V
    .registers 4

    const-wide/16 v0, 0x2

    iget-object v2, p0, Lj5/a$b;->h:Lj5/a;

    invoke-static {v2, v0, v1}, Lj5/a;->a(Lj5/a;J)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, v2, Lj5/a;->f:Lc5/h;

    iget-object v1, v2, Lj5/a;->j:Lc5/g1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-interface {v1, v0}, Lc5/g1;->m(Z)V

    :cond_15
    return-void
.end method

###### Class j5.a.c (j5.a$c)
.class public interface abstract Lj5/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a()Landroid/support/v4/media/session/PlaybackStateCompat$CustomAction;
.end method

.method public abstract b()V
.end method

###### Class j5.a.d (j5.a$d)
.class public final Lj5/a$d;
.super Ljava/lang/Object;

# interfaces
.implements Lj5/a$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/support/v4/media/session/MediaControllerCompat;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/support/v4/media/session/MediaControllerCompat;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj5/a$d;->a:Landroid/support/v4/media/session/MediaControllerCompat;

    const-string p1, ""

    iput-object p1, p0, Lj5/a$d;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b(Lc5/g1;)Landroid/support/v4/media/MediaMetadataCompat;
    .registers 18

    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Lc5/g1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_f

    sget-object v1, Lj5/a;->l:Landroid/support/v4/media/MediaMetadataCompat;

    return-object v1

    :cond_f
    new-instance v1, Landroid/support/v4/media/MediaMetadataCompat$b;

    invoke-direct {v1}, Landroid/support/v4/media/MediaMetadataCompat$b;-><init>()V

    invoke-interface/range {p1 .. p1}, Lc5/g1;->a()Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "android.media.metadata.ADVERTISEMENT"

    const-wide/16 v3, 0x1

    invoke-virtual {v1, v2, v3, v4}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)V

    :cond_21
    invoke-interface/range {p1 .. p1}, Lc5/g1;->g()Z

    move-result v2

    const-wide/16 v3, -0x1

    if-nez v2, :cond_3c

    invoke-interface/range {p1 .. p1}, Lc5/g1;->getDuration()J

    move-result-wide v5

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v5, v7

    if-nez v2, :cond_37

    goto :goto_3c

    :cond_37
    invoke-interface/range {p1 .. p1}, Lc5/g1;->getDuration()J

    move-result-wide v5

    goto :goto_3d

    :cond_3c
    :goto_3c
    move-wide v5, v3

    :goto_3d
    const-string v2, "android.media.metadata.DURATION"

    invoke-virtual {v1, v2, v5, v6}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)V

    iget-object v2, v0, Lj5/a$d;->a:Landroid/support/v4/media/session/MediaControllerCompat;

    invoke-virtual {v2}, Landroid/support/v4/media/session/MediaControllerCompat;->a()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v5

    iget-wide v5, v5, Landroid/support/v4/media/session/PlaybackStateCompat;->j:J

    cmp-long v7, v5, v3

    if-eqz v7, :cond_203

    iget-object v2, v2, Landroid/support/v4/media/session/MediaControllerCompat;->a:Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;

    iget-object v2, v2, Landroid/support/v4/media/session/MediaControllerCompat$MediaControllerImplApi21;->a:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getQueue()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_5d

    invoke-static {v2}, Landroid/support/v4/media/session/MediaSessionCompat$QueueItem;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_5e

    :cond_5d
    const/4 v2, 0x0

    :goto_5e
    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_60
    if-eqz v2, :cond_203

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_203

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/support/v4/media/session/MediaSessionCompat$QueueItem;

    iget-wide v9, v8, Landroid/support/v4/media/session/MediaSessionCompat$QueueItem;->b:J

    cmp-long v11, v9, v5

    if-nez v11, :cond_1ff

    iget-object v2, v8, Landroid/support/v4/media/session/MediaSessionCompat$QueueItem;->a:Landroid/support/v4/media/MediaDescriptionCompat;

    iget-object v5, v2, Landroid/support/v4/media/MediaDescriptionCompat;->g:Landroid/os/Bundle;

    if-eqz v5, :cond_1a6

    invoke-virtual {v5}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_82
    :goto_82
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1a6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Ljava/lang/String;

    iget-object v10, v0, Lj5/a$d;->b:Ljava/lang/String;

    if-eqz v9, :cond_a2

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v1, v7, v8}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_82

    :cond_a2
    instance-of v9, v8, Ljava/lang/CharSequence;

    const-string v11, "The "

    const/4 v12, 0x1

    iget-object v13, v1, Landroid/support/v4/media/MediaMetadataCompat$b;->a:Landroid/os/Bundle;

    if-eqz v9, :cond_d6

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Ljava/lang/CharSequence;

    sget-object v9, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    invoke-virtual {v9, v7}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_d2

    invoke-virtual {v9, v7}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v12, :cond_c6

    goto :goto_d2

    :cond_c6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, " key cannot be used to put a CharSequence"

    invoke-static {v11, v7, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d2
    :goto_d2
    invoke-virtual {v13, v7, v8}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    goto :goto_82

    :cond_d6
    instance-of v9, v8, Ljava/lang/Long;

    if-eqz v9, :cond_e8

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v1, v7, v8, v9}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)V

    goto :goto_82

    :cond_e8
    instance-of v9, v8, Ljava/lang/Integer;

    if-eqz v9, :cond_fb

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v1, v7, v8, v9}, Landroid/support/v4/media/MediaMetadataCompat$b;->c(Ljava/lang/String;J)V

    goto :goto_82

    :cond_fb
    instance-of v9, v8, Landroid/graphics/Bitmap;

    if-eqz v9, :cond_10a

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Landroid/graphics/Bitmap;

    invoke-virtual {v1, v7, v8}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto/16 :goto_82

    :cond_10a
    instance-of v9, v8, Landroid/support/v4/media/RatingCompat;

    if-eqz v9, :cond_82

    invoke-static {v10, v7}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    check-cast v8, Landroid/support/v4/media/RatingCompat;

    iget v9, v8, Landroid/support/v4/media/RatingCompat;->b:F

    iget v10, v8, Landroid/support/v4/media/RatingCompat;->a:I

    sget-object v14, Landroid/support/v4/media/MediaMetadataCompat;->d:Lv/a;

    invoke-virtual {v14, v7}, Lv/g;->containsKey(Ljava/lang/Object;)Z

    move-result v15

    const/4 v3, 0x3

    if-eqz v15, :cond_13a

    invoke-virtual {v14, v7}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-ne v14, v3, :cond_12e

    goto :goto_13a

    :cond_12e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, " key cannot be used to put a Rating"

    invoke-static {v11, v7, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_13a
    :goto_13a
    iget-object v11, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    if-nez v11, :cond_19d

    invoke-virtual {v8}, Landroid/support/v4/media/RatingCompat;->a()Z

    move-result v11

    if-eqz v11, :cond_197

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v14, -0x40800000    # -1.0f

    packed-switch v10, :pswitch_data_208

    const/4 v3, 0x0

    goto :goto_19f

    :pswitch_14d
    const/4 v3, 0x6

    if-ne v10, v3, :cond_156

    invoke-virtual {v8}, Landroid/support/v4/media/RatingCompat;->a()Z

    move-result v3

    if-nez v3, :cond_158

    :cond_156
    const/high16 v9, -0x40800000    # -1.0f

    :cond_158
    invoke-static {v9}, Landroid/media/Rating;->newPercentageRating(F)Landroid/media/Rating;

    move-result-object v3

    iput-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    goto :goto_19d

    :pswitch_15f
    if-eq v10, v3, :cond_168

    const/4 v3, 0x4

    if-eq v10, v3, :cond_168

    const/4 v3, 0x5

    if-eq v10, v3, :cond_168

    goto :goto_16f

    :cond_168
    invoke-virtual {v8}, Landroid/support/v4/media/RatingCompat;->a()Z

    move-result v3

    if-eqz v3, :cond_16f

    goto :goto_171

    :cond_16f
    :goto_16f
    const/high16 v9, -0x40800000    # -1.0f

    :goto_171
    invoke-static {v10, v9}, Landroid/media/Rating;->newStarRating(IF)Landroid/media/Rating;

    move-result-object v3

    iput-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    goto :goto_19d

    :pswitch_178
    const/4 v3, 0x2

    if-eq v10, v3, :cond_17d

    :cond_17b
    const/4 v12, 0x0

    goto :goto_181

    :cond_17d
    cmpl-float v3, v9, v11

    if-nez v3, :cond_17b

    :goto_181
    invoke-static {v12}, Landroid/media/Rating;->newThumbRating(Z)Landroid/media/Rating;

    move-result-object v3

    iput-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    goto :goto_19d

    :pswitch_188
    if-eq v10, v12, :cond_18c

    :cond_18a
    const/4 v12, 0x0

    goto :goto_190

    :cond_18c
    cmpl-float v3, v9, v11

    if-nez v3, :cond_18a

    :goto_190
    invoke-static {v12}, Landroid/media/Rating;->newHeartRating(Z)Landroid/media/Rating;

    move-result-object v3

    iput-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    goto :goto_19d

    :cond_197
    invoke-static {v10}, Landroid/media/Rating;->newUnratedRating(I)Landroid/media/Rating;

    move-result-object v3

    iput-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    :cond_19d
    :goto_19d
    iget-object v3, v8, Landroid/support/v4/media/RatingCompat;->c:Ljava/lang/Object;

    :goto_19f
    check-cast v3, Landroid/os/Parcelable;

    invoke-virtual {v13, v7, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto/16 :goto_82

    :cond_1a6
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->b:Ljava/lang/CharSequence;

    if-eqz v3, :cond_1b8

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.media.metadata.TITLE"

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b8
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->c:Ljava/lang/CharSequence;

    if-eqz v3, :cond_1c5

    const-string v4, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c5
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->d:Ljava/lang/CharSequence;

    if-eqz v3, :cond_1d2

    const-string v4, "android.media.metadata.DISPLAY_DESCRIPTION"

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d2
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->e:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1db

    const-string v4, "android.media.metadata.DISPLAY_ICON"

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->b(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_1db
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->f:Landroid/net/Uri;

    if-eqz v3, :cond_1e8

    const-string v4, "android.media.metadata.DISPLAY_ICON_URI"

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e8
    iget-object v3, v2, Landroid/support/v4/media/MediaDescriptionCompat;->a:Ljava/lang/String;

    if-eqz v3, :cond_1f1

    const-string v4, "android.media.metadata.MEDIA_ID"

    invoke-virtual {v1, v4, v3}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f1
    iget-object v2, v2, Landroid/support/v4/media/MediaDescriptionCompat;->h:Landroid/net/Uri;

    if-eqz v2, :cond_203

    const-string v3, "android.media.metadata.MEDIA_URI"

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/support/v4/media/MediaMetadataCompat$b;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_203

    :cond_1ff
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_60

    :cond_203
    :goto_203
    invoke-virtual {v1}, Landroid/support/v4/media/MediaMetadataCompat$b;->a()Landroid/support/v4/media/MediaMetadataCompat;

    move-result-object v1

    return-object v1

    :pswitch_data_208
    .packed-switch 0x1
        :pswitch_188
        :pswitch_178
        :pswitch_15f
        :pswitch_15f
        :pswitch_15f
        :pswitch_14d
    .end packed-switch
.end method

###### Class j5.a.e (j5.a$e)
.class public interface abstract Lj5/a$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract b(Lc5/g1;)Landroid/support/v4/media/MediaMetadataCompat;
.end method
