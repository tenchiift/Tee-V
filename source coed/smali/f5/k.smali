###### Class f5.k (f5.k)
.class public final Lf5/k;
.super Lf5/i;


# instance fields
.field public final d:Lcom/google/android/exoplayer2/ext/ffmpeg/a;

.field public e:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/ext/ffmpeg/a;)V
    .registers 2

    invoke-direct {p0}, Lf5/i;-><init>()V

    iput-object p1, p0, Lf5/k;->d:Lcom/google/android/exoplayer2/ext/ffmpeg/a;

    return-void
.end method


# virtual methods
.method public final f()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lf5/a;->a:I

    iget-object v0, p0, Lf5/k;->e:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    :cond_a
    return-void
.end method

.method public final h()V
    .registers 2

    iget-object v0, p0, Lf5/k;->d:Lcom/google/android/exoplayer2/ext/ffmpeg/a;

    invoke-virtual {v0, p0}, Lcom/google/android/exoplayer2/ext/ffmpeg/a;->a(Lf5/i;)V

    return-void
.end method
