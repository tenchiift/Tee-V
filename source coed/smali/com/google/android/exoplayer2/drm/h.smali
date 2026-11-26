###### Class com.google.android.exoplayer2.drm.h (com.google.android.exoplayer2.drm.h)
.class public interface abstract Lcom/google/android/exoplayer2/drm/h;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a()Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lh5/i;",
            ">;"
        }
    .end annotation
.end method

.method public abstract b([B)Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract c([B)Lh5/i;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/MediaCryptoException;
        }
    .end annotation
.end method

.method public abstract d()Lcom/google/android/exoplayer2/drm/h$b;
.end method

.method public abstract e()[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/MediaDrmException;
        }
    .end annotation
.end method

.method public abstract f([B[B)V
.end method

.method public abstract g([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/DeniedByServerException;
        }
    .end annotation
.end method

.method public abstract h(Lcom/google/android/exoplayer2/drm/b$a;)V
.end method

.method public abstract i([B)V
.end method

.method public abstract j([B[B)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;,
            Landroid/media/DeniedByServerException;
        }
    .end annotation
.end method

.method public abstract k([BLjava/util/List;ILjava/util/HashMap;)Lcom/google/android/exoplayer2/drm/h$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;I",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/google/android/exoplayer2/drm/h$a;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/media/NotProvisionedException;
        }
    .end annotation
.end method

.method public abstract release()V
.end method

###### Class com.google.android.exoplayer2.drm.h.a (com.google.android.exoplayer2.drm.h$a)
.class public final Lcom/google/android/exoplayer2/drm/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:[B

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/h$a;->a:[B

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/h$a;->b:Ljava/lang/String;

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.h.b (com.google.android.exoplayer2.drm.h$b)
.class public final Lcom/google/android/exoplayer2/drm/h$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:[B

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/h$b;->a:[B

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/h$b;->b:Ljava/lang/String;

    return-void
.end method
