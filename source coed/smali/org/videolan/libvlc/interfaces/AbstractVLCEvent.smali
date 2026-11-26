###### Class org.videolan.libvlc.interfaces.AbstractVLCEvent (org.videolan.libvlc.interfaces.AbstractVLCEvent)
.class public abstract Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;
.super Ljava/lang/Object;


# instance fields
.field protected final arg1:J

.field protected final arg2:J

.field protected final argf1:F

.field protected final args1:Ljava/lang/String;

.field public final type:I


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    const/4 p1, 0x0

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IF)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    iput-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    iput p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    const/4 p1, 0x0

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IJJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    iput-wide p4, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    const/4 p1, 0x0

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    const/4 p1, 0x0

    iput-object p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->type:I

    iput-wide p2, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg2:J

    const/4 p1, 0x0

    iput p1, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->argf1:F

    iput-object p4, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->args1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public release()V
    .registers 1

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener (org.videolan.libvlc.interfaces.AbstractVLCEvent$Listener)
.class public interface abstract Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract onEvent(Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
