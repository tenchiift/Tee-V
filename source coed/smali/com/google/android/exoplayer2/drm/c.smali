###### Class com.google.android.exoplayer2.drm.c (com.google.android.exoplayer2.drm.c)
.class public interface abstract Lcom/google/android/exoplayer2/drm/c;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Lcom/google/android/exoplayer2/drm/d$a;)V
.end method

.method public abstract b(Lcom/google/android/exoplayer2/drm/d$a;)V
.end method

.method public abstract c()Ljava/util/UUID;
.end method

.method public abstract d()Z
.end method

.method public abstract e()Lh5/i;
.end method

.method public abstract getError()Lcom/google/android/exoplayer2/drm/c$a;
.end method

.method public abstract getState()I
.end method

###### Class com.google.android.exoplayer2.drm.c.a (com.google.android.exoplayer2.drm.c$a)
.class public final Lcom/google/android/exoplayer2/drm/c$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(Ljava/lang/Exception;I)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    iput p2, p0, Lcom/google/android/exoplayer2/drm/c$a;->a:I

    return-void
.end method
