###### Class e7.i (e7.i)
.class public final Le7/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Le7/b;

.field public final b:Le7/i$a;

.field public final c:Le7/i$d;

.field public d:Z

.field public e:Landroid/view/Surface;

.field public f:F

.field public g:F

.field public h:F

.field public i:F

.field public j:J

.field public k:J

.field public l:J

.field public m:J

.field public n:J

.field public o:J

.field public p:J


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Le7/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Le7/b$a;

    invoke-direct {v1}, Le7/b$a;-><init>()V

    iput-object v1, v0, Le7/b;->a:Le7/b$a;

    new-instance v1, Le7/b$a;

    invoke-direct {v1}, Le7/b$a;-><init>()V

    iput-object v1, v0, Le7/b;->b:Le7/b$a;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, v0, Le7/b;->d:J

    iput-object v0, p0, Le7/i;->a:Le7/b;

    const/4 v0, 0x0

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sget v3, Ld7/j0;->a:I

    const/16 v4, 0x11

    if-lt v3, v4, :cond_3c

    const-string v3, "display"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/display/DisplayManager;

    if-eqz v3, :cond_3c

    new-instance v4, Le7/i$c;

    invoke-direct {v4, v3}, Le7/i$c;-><init>(Landroid/hardware/display/DisplayManager;)V

    goto :goto_3d

    :cond_3c
    move-object v4, v0

    :goto_3d
    if-nez v4, :cond_50

    const-string v3, "window"

    invoke-virtual {p1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    if-eqz p1, :cond_4f

    new-instance v4, Le7/i$b;

    invoke-direct {v4, p1}, Le7/i$b;-><init>(Landroid/view/WindowManager;)V

    goto :goto_50

    :cond_4f
    move-object v4, v0

    :cond_50
    :goto_50
    iput-object v4, p0, Le7/i;->b:Le7/i$a;

    if-eqz v4, :cond_56

    sget-object v0, Le7/i$d;->e:Le7/i$d;

    :cond_56
    iput-object v0, p0, Le7/i;->c:Le7/i$d;

    iput-wide v1, p0, Le7/i;->j:J

    iput-wide v1, p0, Le7/i;->k:J

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Le7/i;->f:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Le7/i;->i:F

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_21

    iget-object v0, p0, Le7/i;->e:Landroid/view/Surface;

    if-eqz v0, :cond_21

    iget v1, p0, Le7/i;->h:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_12

    goto :goto_21

    :cond_12
    iput v2, p0, Le7/i;->h:F

    const/4 v1, 0x0

    :try_start_15
    invoke-virtual {v0, v2, v1}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_18
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v0

    const-string v1, "VideoFrameReleaseHelper"

    const-string v2, "Failed to call Surface.setFrameRate"

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_21
    :goto_21
    return-void
.end method

.method public final b()V
    .registers 10

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_8e

    iget-object v0, p0, Le7/i;->e:Landroid/view/Surface;

    if-nez v0, :cond_c

    goto/16 :goto_8e

    :cond_c
    iget-object v0, p0, Le7/i;->a:Le7/b;

    iget-object v2, v0, Le7/b;->a:Le7/b$a;

    invoke-virtual {v2}, Le7/b$a;->a()Z

    move-result v2

    const/high16 v3, -0x40800000    # -1.0f

    if-eqz v2, :cond_3a

    iget-object v2, v0, Le7/b;->a:Le7/b$a;

    invoke-virtual {v2}, Le7/b$a;->a()Z

    move-result v2

    if-eqz v2, :cond_37

    iget-object v2, v0, Le7/b;->a:Le7/b$a;

    iget-wide v4, v2, Le7/b$a;->e:J

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-nez v8, :cond_2b

    goto :goto_2e

    :cond_2b
    iget-wide v6, v2, Le7/b$a;->f:J

    div-long/2addr v6, v4

    :goto_2e
    long-to-double v4, v6

    const-wide v6, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v6, v4

    double-to-float v2, v6

    goto :goto_3c

    :cond_37
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_3c

    :cond_3a
    iget v2, p0, Le7/i;->f:F

    :goto_3c
    iget v4, p0, Le7/i;->g:F

    cmpl-float v5, v2, v4

    if-nez v5, :cond_43

    goto :goto_8e

    :cond_43
    cmpl-float v5, v2, v3

    if-eqz v5, :cond_81

    cmpl-float v3, v4, v3

    if-eqz v3, :cond_81

    iget-object v1, v0, Le7/b;->a:Le7/b$a;

    invoke-virtual {v1}, Le7/b$a;->a()Z

    move-result v1

    if-eqz v1, :cond_72

    iget-object v1, v0, Le7/b;->a:Le7/b$a;

    invoke-virtual {v1}, Le7/b$a;->a()Z

    move-result v1

    if-eqz v1, :cond_60

    iget-object v0, v0, Le7/b;->a:Le7/b$a;

    iget-wide v0, v0, Le7/b$a;->f:J

    goto :goto_65

    :cond_60
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    :goto_65
    const-wide v3, 0x12a05f200L

    cmp-long v5, v0, v3

    if-ltz v5, :cond_72

    const v0, 0x3ca3d70a    # 0.02f

    goto :goto_74

    :cond_72
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_74
    iget v1, p0, Le7/i;->g:F

    sub-float v1, v2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v1, v0

    if-ltz v0, :cond_8e

    goto :goto_88

    :cond_81
    if-eqz v5, :cond_84

    goto :goto_88

    :cond_84
    iget v0, v0, Le7/b;->e:I

    if-lt v0, v1, :cond_8e

    :goto_88
    iput v2, p0, Le7/i;->g:F

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Le7/i;->c(Z)V

    :cond_8e
    :goto_8e
    return-void
.end method

.method public final c(Z)V
    .registers 6

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_3c

    iget-object v0, p0, Le7/i;->e:Landroid/view/Surface;

    if-nez v0, :cond_b

    goto :goto_3c

    :cond_b
    iget-boolean v1, p0, Le7/i;->d:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    iget v1, p0, Le7/i;->g:F

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v3, v1, v3

    if-eqz v3, :cond_1d

    iget v3, p0, Le7/i;->i:F

    mul-float v1, v1, v3

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    if-nez p1, :cond_27

    iget p1, p0, Le7/i;->h:F

    cmpl-float p1, p1, v1

    if-nez p1, :cond_27

    goto :goto_3c

    :cond_27
    iput v1, p0, Le7/i;->h:F

    cmpl-float p1, v1, v2

    if-nez p1, :cond_2f

    const/4 p1, 0x0

    goto :goto_30

    :cond_2f
    const/4 p1, 0x1

    :goto_30
    :try_start_30
    invoke-virtual {v0, v1, p1}, Landroid/view/Surface;->setFrameRate(FI)V
    :try_end_33
    .catch Ljava/lang/IllegalStateException; {:try_start_30 .. :try_end_33} :catch_34

    return-void

    :catch_34
    move-exception p1

    const-string v0, "VideoFrameReleaseHelper"

    const-string v1, "Failed to call Surface.setFrameRate"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3c
    :goto_3c
    return-void
.end method

###### Class e7.i.a (e7.i$a)
.class public interface abstract Le7/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b(Lc5/d0;)V
.end method

###### Class e7.i.b (e7.i$b)
.class public final Le7/i$b;
.super Ljava/lang/Object;

# interfaces
.implements Le7/i$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>(Landroid/view/WindowManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/i$b;->a:Landroid/view/WindowManager;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Lc5/d0;)V
    .registers 3

    iget-object v0, p0, Le7/i$b;->a:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc5/d0;->b(Landroid/view/Display;)V

    return-void
.end method

###### Class e7.i.c (e7.i$c)
.class public final Le7/i$c;
.super Ljava/lang/Object;

# interfaces
.implements Le7/i$a;
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/hardware/display/DisplayManager;

.field public b:Lc5/d0;


# direct methods
.method public constructor <init>(Landroid/hardware/display/DisplayManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/i$c;->a:Landroid/hardware/display/DisplayManager;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Le7/i$c;->a:Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Le7/i$c;->b:Lc5/d0;

    return-void
.end method

.method public final b(Lc5/d0;)V
    .registers 4

    iput-object p1, p0, Le7/i$c;->b:Lc5/d0;

    const/4 v0, 0x0

    invoke-static {v0}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Le7/i$c;->a:Landroid/hardware/display/DisplayManager;

    invoke-virtual {v1, p0, v0}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    invoke-virtual {p1, v0}, Lc5/d0;->b(Landroid/view/Display;)V

    return-void
.end method

.method public final onDisplayAdded(I)V
    .registers 2

    return-void
.end method

.method public final onDisplayChanged(I)V
    .registers 4

    iget-object v0, p0, Le7/i$c;->b:Lc5/d0;

    if-eqz v0, :cond_10

    if-nez p1, :cond_10

    iget-object p1, p0, Le7/i$c;->a:Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc5/d0;->b(Landroid/view/Display;)V

    :cond_10
    return-void
.end method

.method public final onDisplayRemoved(I)V
    .registers 2

    return-void
.end method

###### Class e7.i.d (e7.i$d)
.class public final Le7/i$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# static fields
.field public static final e:Le7/i$d;


# instance fields
.field public volatile a:J

.field public final b:Landroid/os/Handler;

.field public c:Landroid/view/Choreographer;

.field public d:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Le7/i$d;

    invoke-direct {v0}, Le7/i$d;-><init>()V

    sput-object v0, Le7/i$d;->e:Le7/i$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Le7/i$d;->a:J

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "ExoPlayer:FrameReleaseChoreographer"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    sget v1, Ld7/j0;->a:I

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Le7/i$d;->b:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .registers 5

    iput-wide p1, p0, Le7/i$d;->a:J

    iget-object p1, p0, Le7/i$d;->c:Landroid/view/Choreographer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/Choreographer;->postFrameCallbackDelayed(Landroid/view/Choreographer$FrameCallback;J)V

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 5

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eqz p1, :cond_33

    if-eq p1, v0, :cond_23

    const/4 v1, 0x2

    if-eq p1, v1, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    iget p1, p0, Le7/i$d;->d:I

    sub-int/2addr p1, v0

    iput p1, p0, Le7/i$d;->d:I

    if-nez p1, :cond_22

    iget-object p1, p0, Le7/i$d;->c:Landroid/view/Choreographer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Le7/i$d;->a:J

    :cond_22
    return v0

    :cond_23
    iget p1, p0, Le7/i$d;->d:I

    add-int/2addr p1, v0

    iput p1, p0, Le7/i$d;->d:I

    if-ne p1, v0, :cond_32

    iget-object p1, p0, Le7/i$d;->c:Landroid/view/Choreographer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_32
    return v0

    :cond_33
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object p1

    iput-object p1, p0, Le7/i$d;->c:Landroid/view/Choreographer;

    return v0
.end method
