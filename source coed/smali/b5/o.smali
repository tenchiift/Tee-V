###### Class b5.o (b5.o)
.class public final Lb5/o;
.super Landroid/os/HandlerThread;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "ExoPlayerImplInternal:Handler"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    const/16 v0, -0x10

    iput v0, p0, Lb5/o;->a:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget v0, p0, Lb5/o;->a:I

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    invoke-super {p0}, Landroid/os/HandlerThread;->run()V

    return-void
.end method
