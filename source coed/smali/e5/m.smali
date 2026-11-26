###### Class e5.m (e5.m)
.class public interface abstract Le5/m;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a()Z
.end method

.method public abstract b(Le5/p;)V
.end method

.method public abstract c(I)V
.end method

.method public abstract d(Lcom/google/android/exoplayer2/Format;[I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$a;
        }
    .end annotation
.end method

.method public abstract e()V
.end method

.method public abstract f(Le5/m$c;)V
.end method

.method public abstract flush()V
.end method

.method public abstract g(Ljava/nio/ByteBuffer;JI)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$b;,
            Le5/m$e;
        }
    .end annotation
.end method

.method public abstract getPlaybackParameters()Lc5/f1;
.end method

.method public abstract h(Lcom/google/android/exoplayer2/Format;)I
.end method

.method public abstract i(Le5/d;)V
.end method

.method public abstract isEnded()Z
.end method

.method public abstract j()V
.end method

.method public abstract k()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/m$e;
        }
    .end annotation
.end method

.method public abstract l(Z)J
.end method

.method public abstract m()V
.end method

.method public abstract n(F)V
.end method

.method public abstract o()V
.end method

.method public abstract p(Z)V
.end method

.method public abstract pause()V
.end method

.method public abstract play()V
.end method

.method public abstract reset()V
.end method

.method public abstract setPlaybackParameters(Lc5/f1;)V
.end method

.method public abstract supportsFormat(Lcom/google/android/exoplayer2/Format;)Z
.end method

###### Class e5.m.a (e5.m$a)
.class public final Le5/m$a;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;


# direct methods
.method public constructor <init>(Le5/g$b;Lcom/google/android/exoplayer2/Format;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    iput-object p2, p0, Le5/m$a;->a:Lcom/google/android/exoplayer2/Format;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;)V
    .registers 3

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Le5/m$a;->a:Lcom/google/android/exoplayer2/Format;

    return-void
.end method

###### Class e5.m.b (e5.m$b)
.class public final Le5/m$b;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Lcom/google/android/exoplayer2/Format;


# direct methods
.method public constructor <init>(IIIILcom/google/android/exoplayer2/Format;ZLjava/lang/RuntimeException;)V
    .registers 11

    const-string v0, "AudioTrack init failed "

    const-string v1, " Config("

    const-string v2, ", "

    invoke-static {v0, p1, v1, p2, v2}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p6, :cond_1d

    const-string p2, " (recoverable)"

    goto :goto_1f

    :cond_1d
    const-string p2, ""

    :goto_1f
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p7}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-boolean p6, p0, Le5/m$b;->a:Z

    iput-object p5, p0, Le5/m$b;->b:Lcom/google/android/exoplayer2/Format;

    return-void
.end method

###### Class e5.m.c (e5.m$c)
.class public interface abstract Le5/m$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Z)V
.end method

.method public abstract b(J)V
.end method

.method public abstract c(J)V
.end method

.method public abstract d(Ljava/lang/Exception;)V
.end method

.method public abstract e()V
.end method

.method public abstract f(IJJ)V
.end method

.method public abstract g()V
.end method

###### Class e5.m.d (e5.m$d)
.class public final Le5/m$d;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation

###### Class e5.m.e (e5.m$e)
.class public final Le5/m$e;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Lcom/google/android/exoplayer2/Format;


# direct methods
.method public constructor <init>(ILcom/google/android/exoplayer2/Format;Z)V
    .registers 5

    const-string v0, "AudioTrack write failed: "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-boolean p3, p0, Le5/m$e;->a:Z

    iput-object p2, p0, Le5/m$e;->b:Lcom/google/android/exoplayer2/Format;

    return-void
.end method
