###### Class com.huawei.openalliance.ad.ppskit.mh (com.huawei.openalliance.ad.ppskit.mh)
.class public Lcom/huawei/openalliance/ad/ppskit/mh;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = 0xc8

.field private static final b:Ljava/lang/String; = "PPS-thread_media_player_ctrl"

.field private static final c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

.field private static final d:Ljava/lang/String; = "MediaPlayerAgent"

.field private static final e:I = -0x2710

.field private static final f:I = -0x3ec

.field private static final g:I = 0x14

.field private static final h:I = 0x325

.field private static final i:I = 0x324

.field private static final j:I = 0x12c

.field private static final k:I = 0x2

.field private static final m:I = 0x64

.field private static final n:I = 0x0

.field private static final o:Ljava/lang/String; = "progress_task"

.field private static final p:I = 0x64

.field private static final q:I


# instance fields
.field private A:Ljava/lang/String;

.field private B:I

.field private final C:Lcom/huawei/openalliance/ad/ppskit/mi;

.field private final D:[B

.field private final E:[B

.field private final F:[B

.field private G:I

.field private H:Landroid/media/AudioManager;

.field private I:Z

.field private J:Z

.field private K:I

.field private L:Z

.field private volatile M:I

.field private N:Ljava/lang/Object;

.field private O:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field private P:I

.field private Q:Z

.field private R:Landroid/content/Context;

.field private final S:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/nk;",
            ">;"
        }
    .end annotation
.end field

.field private final T:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/nh;",
            ">;"
        }
    .end annotation
.end field

.field private final U:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/ni;",
            ">;"
        }
    .end annotation
.end field

.field private final V:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/nl;",
            ">;"
        }
    .end annotation
.end field

.field private final W:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/nj;",
            ">;"
        }
    .end annotation
.end field

.field private final X:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/openalliance/ad/ppskit/nm;",
            ">;"
        }
    .end annotation
.end field

.field private Y:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private Z:Landroid/media/MediaPlayer$OnCompletionListener;

.field private aa:Landroid/media/MediaPlayer$OnInfoListener;

.field private ab:Landroid/media/MediaPlayer$OnPreparedListener;

.field private ac:Landroid/media/MediaPlayer$OnErrorListener;

.field private ad:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field private ae:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private af:Ljava/lang/Runnable;

.field private ag:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private l:Landroid/media/MediaPlayer;

.field private r:I

.field private s:Ljava/lang/String;

.field private volatile t:Ljava/lang/String;

.field private u:Z

.field private v:Z

.field private w:Z

.field private x:Z

.field private y:I

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/av;

    const-string v1, "PPS-thread_media_player_ctrl"

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->v:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->x:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->y:I

    const-string v1, "normal"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->A:Ljava/lang/String;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/mi;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->E:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->F:[B

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Q:Z

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->U:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->V:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->W:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->X:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Z:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$12;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$12;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->aa:Landroid/media/MediaPlayer$OnInfoListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$23;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$23;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ab:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$34;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$34;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ac:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$36;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$36;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ad:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ae:Ljava/util/concurrent/Callable;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$29;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$29;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->af:Ljava/lang/Runnable;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$35;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ag:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->R:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->H:Landroid/media/AudioManager;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "progress_task"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a()V

    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object p0

    return-object p0
.end method

.method private A()V
    .registers 2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(F)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer$OnCompletionListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Z:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method private B()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->v:Z

    if-eqz v0, :cond_5

    goto :goto_3e

    :cond_5
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->u:Z

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-lez v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_3e

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "MediaPlayerAgent"

    const-string v3, "notifyBufferingStart currentState: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->v:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$17;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$17;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method private C()V
    .registers 3

    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyRenderStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$18;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$18;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->u:Z

    return p0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->y:I

    return p0
.end method

.method private D()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->v:Z

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->u:Z

    if-nez v0, :cond_9

    goto :goto_22

    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->v:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyBufferingEnd currentState: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$19;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$19;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_22
    :goto_22
    return-void
.end method

.method public static synthetic E(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->af:Ljava/lang/Runnable;

    return-object p0
.end method

.method private E()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    const-string v1, "MediaPlayerAgent"

    if-eqz v0, :cond_c

    const-string v0, "already muted, don\'t notify"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const-string v0, "notifyMute"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$25;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$25;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private F()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    const-string v1, "MediaPlayerAgent"

    if-nez v0, :cond_c

    const-string v0, "already unmuted, don\'t notify"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const-string v0, "notifyUnmute"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$26;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$26;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->H()V

    return-void
.end method

.method private G()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-lez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->af:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    :cond_12
    return-void
.end method

.method public static synthetic G(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->I()V

    return-void
.end method

.method private H()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_12

    monitor-exit v0

    return-void

    :catchall_f
    move-exception v1

    goto/16 :goto_8c

    :cond_12
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    const-string v1, "MediaPlayerAgent"

    const-string v2, "release - agent: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->I()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_f

    const/4 v2, 0x0

    if-eqz v1, :cond_74

    :try_start_31
    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_34
    .catch Ljava/lang/IllegalStateException; {:try_start_31 .. :try_end_34} :catch_4a
    .catchall {:try_start_31 .. :try_end_34} :catchall_48

    :try_start_34
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    const-string v1, "MediaPlayerAgent"

    :goto_42
    const-string v3, "release media player"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_47
    .catchall {:try_start_34 .. :try_end_47} :catchall_f

    goto :goto_74

    :catchall_48
    move-exception v1

    goto :goto_60

    :catch_4a
    :try_start_4a
    const-string v1, "MediaPlayerAgent"

    const-string v3, "media player reset surface IllegalStateException"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_48

    :try_start_51
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    const-string v1, "MediaPlayerAgent"

    goto :goto_42

    :goto_60
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v3, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    const-string v2, "MediaPlayerAgent"

    const-string v3, "release media player"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    :cond_74
    :goto_74
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->U:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->V:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Y:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    monitor-exit v0

    return-void

    :goto_8c
    monitor-exit v0
    :try_end_8d
    .catchall {:try_start_51 .. :try_end_8d} :catchall_f

    throw v1
.end method

.method public static synthetic H(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->K()V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    return p0
.end method

.method private I()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "MediaPlayerAgent"

    const-string v2, "resetInternal - agent: %s"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_58

    :try_start_10
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_61

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->stop()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v2

    if-eqz v2, :cond_32

    const/4 v1, 0x0

    :cond_32
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->h(I)V

    invoke-direct {p0, v5, v5}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(II)V

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(I)V

    goto :goto_3e

    :catchall_3c
    move-exception v1

    goto :goto_44

    :cond_3e
    :goto_3e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->reset()V
    :try_end_43
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_43} :catch_5a
    .catchall {:try_start_10 .. :try_end_43} :catchall_3c

    goto :goto_61

    :goto_44
    :try_start_44
    const-string v2, "MediaPlayerAgent"

    const-string v4, "media player reset exception: %s"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v5

    invoke-static {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_61

    :catchall_58
    move-exception v1

    goto :goto_80

    :catch_5a
    const-string v1, "MediaPlayerAgent"

    const-string v2, "media player reset IllegalStateException"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_61
    :goto_61
    iput v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->y:I

    iput v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    iput v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    iput v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->P:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->D()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_80
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_44 .. :try_end_81} :catchall_58

    throw v1
.end method

.method private J()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->L()Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    if-nez v0, :cond_e

    const-string v0, "audio focus is not needed"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    :try_start_e
    const-string v0, "requestAudioFocus"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x2

    if-ge v0, v2, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->H:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ag:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    const/4 v4, 0x3

    invoke-virtual {v0, v2, v4, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    return-void

    :catch_23
    move-exception v0

    goto :goto_3e

    :cond_25
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    invoke-direct {v0, v3}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ag:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v2}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->N:Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->H:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I
    :try_end_3d
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_3d} :catch_44
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_3d} :catch_23

    return-void

    :goto_3e
    const-string v2, "requestAudioFocus "

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    :catch_44
    const-string v0, "requestAudioFocus IllegalStateException"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_49
    return-void
.end method

.method public static synthetic J(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Q:Z

    return p0
.end method

.method private K()V
    .registers 6

    const-string v0, "MediaPlayerAgent"

    const-string v1, "abandonAudioFocus "

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "abandonAudioFocus"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge v3, v4, :cond_1c

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->H:Landroid/media/AudioManager;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ag:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    goto :goto_30

    :catchall_18
    move-exception v0

    goto :goto_51

    :catch_1a
    move-exception v3

    goto :goto_37

    :cond_1c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->N:Ljava/lang/Object;

    invoke-static {v3}, Landroidx/transition/j;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->H:Landroid/media/AudioManager;

    invoke-static {v3}, La9/a;->c(Ljava/lang/Object;)Landroid/media/AudioFocusRequest;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :cond_2d
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->N:Ljava/lang/Object;
    :try_end_30
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_30} :catch_4d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_30} :catch_1a
    .catchall {:try_start_5 .. :try_end_30} :catchall_18

    :goto_30
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    return-void

    :goto_37
    :try_start_37
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_43
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_37 .. :try_end_46} :catchall_18

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    goto :goto_50

    :catch_4d
    :try_start_4d
    const-string v1, "abandonAudioFocus IllegalStateException"
    :try_end_4f
    .catchall {:try_start_4d .. :try_end_4f} :catchall_18

    goto :goto_43

    :goto_50
    return-void

    :goto_51
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    throw v0
.end method

.method public static synthetic K(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    return p0
.end method

.method private L()Z
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const-string v1, "MediaPlayerAgent"

    const-string v5, "isNeedAudioFocus type: %s soundMute: %s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    if-nez v1, :cond_21

    return v0

    :cond_21
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    if-ne v1, v2, :cond_26

    return v4

    :cond_26
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    if-ne v1, v0, :cond_2f

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->L:Z

    if-eqz v1, :cond_2f

    return v4

    :cond_2f
    return v0
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    return p0
.end method

.method public static synthetic M(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    return-object p0
.end method

.method private a(III)V
    .registers 7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyError playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$24;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mh$24;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(F)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->e(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(II)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(III)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/view/Surface;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Landroid/view/Surface;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Runnable;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->v()I

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->y:I

    return p1
.end method

.method private b(II)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$14;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mh$14;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;II)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private b(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0

    :try_start_e
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Y:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1a

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    goto :goto_1a

    :catchall_18
    move-exception p1

    goto :goto_1c

    :cond_1a
    :goto_1a
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_e .. :try_end_1d} :catchall_18

    throw p1
.end method

.method private b(Landroid/view/Surface;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_44

    :cond_b
    const-string v0, "MediaPlayerAgent"

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_1b

    const-string p1, "setSurfaceInternal - surface is invalid"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->y()Landroid/view/Surface;

    move-result-object v1

    if-ne p1, v1, :cond_27

    const-string p1, "setSurfaceInternal - pass-in surface is the same as currentSurface"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_27
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->O:Ljava/lang/ref/WeakReference;

    :try_start_2e
    const-string v1, "setSurfaceInternal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_3a
    .catch Ljava/lang/IllegalStateException; {:try_start_2e .. :try_end_3a} :catch_41
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    const-string p1, "setSurface IllegalArgumentException"

    :goto_3d
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    :catch_41
    const-string p1, "setSurface IllegalStateException"

    goto :goto_3d

    :goto_44
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(II)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Z)V

    return-void
.end method

.method private static b(Ljava/lang/Runnable;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private b(Z)V
    .registers 5

    const-string v0, "MediaPlayerAgent"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_28

    :cond_d
    :try_start_d
    const-string v1, "prepareMediaPlayer"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V

    if-eqz p1, :cond_28

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->B()V
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_28} :catch_29

    :cond_28
    :goto_28
    return-void

    :catch_29
    const-string p1, "prepareMediaPlayer IllegalStateException"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    const/4 p1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(III)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh;F)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(F)Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/mh;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    return p1
.end method

.method private c(II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyVideoPictureNotPlaying"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, -0x2710

    if-lt p2, v0, :cond_f

    const/16 v0, -0x3ec

    if-ne p2, v0, :cond_2d

    :cond_f
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->P:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_21

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->P:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a()V

    goto :goto_2d

    :cond_21
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ac:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1, p1, p2}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    :cond_2d
    :goto_2d
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/mh$28;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/mh$28;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->D()V

    return-void
.end method

.method private c(Z)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$40;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$40;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Z)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private c(F)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    :cond_c
    :try_start_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_13
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_13} :catch_15

    const/4 p1, 0x1

    return p1

    :catch_15
    const-string p1, "MediaPlayerAgent"

    const-string v0, "mute IllegalStateException"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    return p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    return-object p0
.end method

.method private d(F)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(F)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->F()V

    :cond_c
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->x()Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->J()V

    :cond_1a
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->j(I)V

    return-void
.end method

.method private d(Z)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_20

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_20

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_21

    :goto_20
    return-void

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    const/4 v2, 0x0

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_74

    :cond_36
    :try_start_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v4

    if-eqz v4, :cond_4d

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    if-nez v4, :cond_4d

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_58

    const/4 v3, 0x0

    :cond_58
    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->h(I)V

    if-eqz p1, :cond_60

    invoke-direct {p0, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(II)V

    :cond_60
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V
    :try_end_67
    .catch Ljava/lang/IllegalStateException; {:try_start_36 .. :try_end_67} :catch_68

    goto :goto_74

    :catch_68
    const-string p1, "stop IllegalStateException"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    :cond_74
    :goto_74
    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->y:I

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->D()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Ljava/lang/String;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string v0, "stop - agent: %s"

    invoke-static {v1, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    return p1
.end method

.method private e(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaCompletion playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$15;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$15;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->B()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(I)V

    return-void
.end method

.method private f(I)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->u:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$16;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$16;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->C()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(I)V

    return-void
.end method

.method public static synthetic f(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/mh;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->K:I

    return p1
.end method

.method private g(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaStart playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->J()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$20;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$20;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private g(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_6c

    :cond_b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "MediaPlayerAgent"

    const-string v4, "setMediaFileUrl: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v2

    :try_start_20
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->stop()V
    :try_end_2b
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_2b} :catch_3f
    .catchall {:try_start_20 .. :try_end_2b} :catchall_2c

    goto :goto_44

    :catchall_2c
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const-string v4, "setMediaFileUrl exception: %s"

    invoke-static {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_44

    :catch_3f
    const-string v4, "setMediaFileUrl stop IllegalStateException"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_44
    :goto_44
    :try_start_44
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->reset()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V
    :try_end_4e
    .catchall {:try_start_44 .. :try_end_4e} :catchall_4f

    goto :goto_61

    :catchall_4f
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v3

    const-string v2, "mediaPlayer reset exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_61
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7f

    :try_start_69
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->h(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6c} :catch_6d

    :goto_6c
    return-void

    :catch_6d
    const-string p1, "setMediaFileUrl Exception"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jd;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jd;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7f
    const-string p1, "media file url is empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jd;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jd;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->x:Z

    return p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer$OnInfoListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->aa:Landroid/media/MediaPlayer$OnInfoListener;

    return-object p0
.end method

.method private h(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaStop playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$21;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$21;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private h(Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_1a

    :cond_16
    :goto_16
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_5e

    :cond_1a
    const-string v1, "file://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_28

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    :cond_28
    const-string v1, "diskcache://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->A:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3c

    const-string v1, "normal"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->A:Ljava/lang/String;

    :cond_3c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->R:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->A:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->R:Landroid/content/Context;

    invoke-virtual {v1, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    :cond_4b
    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_5b
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->u:Z

    goto :goto_16

    :goto_5e
    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setVideoScalingMode(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->B:I

    return p0
.end method

.method private i(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaPause playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$22;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$22;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static i(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mh;->c:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/String;)V

    return-void
.end method

.method private j(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyDurationReady: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$27;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$27;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->G()V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->q()V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->r()V

    return-void
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s()V

    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->t()V

    return-void
.end method

.method private p()Landroid/media/MediaPlayer;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    if-nez v1, :cond_32

    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Z:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ab:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ac:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ad:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Y:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    goto :goto_32

    :catchall_30
    move-exception v1

    goto :goto_36

    :cond_32
    :goto_32
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    monitor-exit v0

    return-object v1

    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_30

    throw v1
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/mh;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->x()Z

    move-result p0

    return p0
.end method

.method private q()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-string v3, "play - current state: %s - agent: %s"

    const/4 v4, 0x0

    const-string v5, "MediaPlayerAgent"

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {v5, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v0, v6, v4

    const-string v0, "play file: %s"

    invoke-static {v5, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->x:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v6, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    const-string v6, "set media file error:"

    const-string v7, "set media file error:%s"

    const/4 v8, -0x1

    if-nez v0, :cond_108

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v9, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_108

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v9, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_59

    goto/16 :goto_108

    :cond_59
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    aput-object p0, v1, v2

    const-string v3, "play - state before play: %s - agent: %s"

    invoke-static {v5, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    if-nez v1, :cond_c4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-nez v1, :cond_8c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-nez v1, :cond_8c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_c4

    :cond_8c
    :try_start_8c
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_9b

    const/4 v1, 0x0

    goto :goto_9f

    :cond_9b
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    :goto_9f
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v3, v9}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->G()V
    :try_end_aa
    .catch Ljava/lang/IllegalStateException; {:try_start_8c .. :try_end_aa} :catch_ab

    goto :goto_fc

    :catch_ab
    const-string v1, "play - start IllegalStateException"

    invoke-static {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    const/16 v1, -0x64

    invoke-direct {p0, v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(III)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->D()V

    goto :goto_fc

    :cond_c4
    :try_start_c4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_fc

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Z)V
    :try_end_d6
    .catch Lcom/huawei/openalliance/ad/ppskit/jd; {:try_start_c4 .. :try_end_d6} :catch_d7

    goto :goto_fc

    :catch_d7
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-static {v5, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-direct {p0, v4, v8, v8}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(III)V

    :cond_fc
    :goto_fc
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "play - current state: %s"

    invoke-static {v5, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_108
    :goto_108
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {v5, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_12c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->G()V

    return-void

    :cond_12c
    :try_start_12c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(Ljava/lang/String;)V

    const-string v0, "play - current state after set file: %s"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-static {v5, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_14c

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Z)V
    :try_end_149
    .catch Lcom/huawei/openalliance/ad/ppskit/jd; {:try_start_12c .. :try_end_149} :catch_14a

    return-void

    :catch_14a
    move-exception v0

    goto :goto_14d

    :cond_14c
    return-void

    :goto_14d
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    invoke-static {v5, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x6

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-direct {p0, v4, v8, v8}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(III)V

    return-void
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->z()V

    return-void
.end method

.method private r()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const-string v3, "MediaPlayerAgent"

    const-string v4, "prepareInternal - current state: %s - agent: %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_2c

    :cond_1d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->x:Z

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Z)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->A()V

    return-void
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private s()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Z)V

    return-void
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private t()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const-string v0, "MediaPlayerAgent"

    const-string v3, "pauseInternal before State: %s - agent: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->I:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->u()Z

    move-result v1

    if-eqz v1, :cond_1b

    return-void

    :cond_1b
    :try_start_1b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    :cond_28
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(I)V
    :try_end_36
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_36} :catch_37

    goto :goto_43

    :catch_37
    const-string v1, "pause IllegalStateException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    :goto_43
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->D()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->s:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Ljava/lang/String;)V

    const-string v1, "pause"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->X:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private u()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->h:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->d:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_3d

    goto :goto_3f

    :cond_3d
    const/4 v0, 0x0

    return v0

    :cond_3f
    :goto_3f
    const/4 v0, 0x1

    return v0
.end method

.method private v()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->w()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v1

    if-eqz v1, :cond_35

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    if-nez v1, :cond_35

    :try_start_1c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v1
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_1c .. :try_end_1f} :catch_2e

    :try_start_1f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_2b

    if-eqz v2, :cond_35

    :try_start_24
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_24 .. :try_end_28} :catch_2e

    if-lez v1, :cond_35

    return v1

    :catchall_2b
    move-exception v2

    :try_start_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    :try_start_2d
    throw v2
    :try_end_2e
    .catch Ljava/lang/IllegalStateException; {:try_start_2d .. :try_end_2e} :catch_2e

    :catch_2e
    const-string v1, "MediaPlayerAgent"

    const-string v2, "getDuration IllegalStateException"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    return v0
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->U:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private w()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->E:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->z:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->V:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->W:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private x()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-eqz v0, :cond_1f

    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0
    :try_end_b
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_b} :catch_18

    :try_start_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_15

    if-eqz v1, :cond_1f

    :try_start_10
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0
    :try_end_14
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_14} :catch_18

    return v0

    :catchall_15
    move-exception v1

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    :try_start_17
    throw v1
    :try_end_18
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_18} :catch_18

    :catch_18
    const-string v0, "MediaPlayerAgent"

    const-string v1, "isPlaying IllegalStateException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    return v0
.end method

.method private y()Landroid/view/Surface;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->O:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    return-object v0
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/ppskit/mh;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->G:I

    return p0
.end method

.method private z()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->J:Z

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(F)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->E()V

    :cond_d
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->x()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o()V

    :cond_1b
    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$37;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$37;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(F)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$10;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;F)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(II)V

    return-void
.end method

.method public a(II)V
    .registers 7

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-eqz v0, :cond_31

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->w:Z

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0
    :try_end_f
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_f} :catch_32

    :try_start_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_2e

    :try_start_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh;->v()I

    move-result v0

    mul-int v0, v0, p1

    div-int/lit8 v0, v0, 0x64

    if-eqz v1, :cond_2a

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_27

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3, p2}, Landroid/media/MediaPlayer;->seekTo(JI)V

    goto :goto_2a

    :cond_27
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_2a
    :goto_2a
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(II)V
    :try_end_2d
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_2d} :catch_32

    return-void

    :catchall_2e
    move-exception p1

    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    :try_start_30
    throw p1
    :try_end_31
    .catch Ljava/lang/IllegalStateException; {:try_start_30 .. :try_end_31} :catch_32

    :cond_31
    return-void

    :catch_32
    const-string p1, "MediaPlayerAgent"

    const-string p2, "seekTo IllegalStateException"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$13;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$13;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/view/Surface;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/view/Surface;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->U:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->W:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->V:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nm;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->X:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$38;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$38;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->Q:Z

    return-void
.end method

.method public b()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$39;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$39;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(F)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$11;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;F)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->E:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->z:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nh;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ni;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->U:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->W:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nk;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->S:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nl;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->V:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nm;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->X:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Z)V

    return-void
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->B:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->M:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$6;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public e()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_37

    :cond_20
    :try_start_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->D:[B

    monitor-enter v0
    :try_end_23
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_23} :catch_30

    :try_start_23
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->l:Landroid/media/MediaPlayer;

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_2d

    if-eqz v2, :cond_37

    :try_start_28
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0
    :try_end_2c
    .catch Ljava/lang/IllegalStateException; {:try_start_28 .. :try_end_2c} :catch_30

    return v0

    :catchall_2d
    move-exception v2

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    :try_start_2f
    throw v2
    :try_end_30
    .catch Ljava/lang/IllegalStateException; {:try_start_2f .. :try_end_30} :catch_30

    :catch_30
    const-string v0, "MediaPlayerAgent"

    const-string v2, "getCurrentPlayPosition IllegalStateException"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    :goto_37
    return v1
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->A:Ljava/lang/String;

    return-void
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/mi;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    return-object v0
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$31;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$31;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public g()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->a:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->ae:Ljava/util/concurrent/Callable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->C:Lcom/huawei/openalliance/ad/ppskit/mi;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-static {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    return-object v0
.end method

.method public i()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public j()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public k()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->F:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    const/4 v3, 0x0

    if-gez v1, :cond_11

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_39

    :cond_11
    :goto_11
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_2b

    const-string v1, "MediaPlayerAgent"

    const-string v4, "release - instanceRefCount: %d - agent: %s"

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v5, v6, v3

    aput-object p0, v6, v2

    invoke-static {v1, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    if-nez v1, :cond_37

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/mh$30;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$30;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    :cond_37
    monitor-exit v0

    return-void

    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_f

    throw v1
.end method

.method public l()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$32;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$32;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public m()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->F:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v1, "MediaPlayerAgent"

    const-string v3, "acquire - instanceRefCount: %d - agent: %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    aput-object p0, v5, v2

    invoke-static {v1, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_27

    :catchall_25
    move-exception v1

    goto :goto_29

    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_25

    throw v1
.end method

.method public n()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->F:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->r:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public o()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$33;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mh$33;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaPlayerAgent@"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh;->t:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mh$1)
.class Lcom/huawei/openalliance/ad/ppskit/mh$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-nez v0, :cond_74

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_74

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onCompletion "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " duration: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MediaPlayerAgent"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/16 v1, 0x64

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$1;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;I)I

    :cond_74
    :goto_74
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.mh$10)
.class Lcom/huawei/openalliance/ad/ppskit/mh$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:F

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;F)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$10;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$10;->a:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$10;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$10;->a:F

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.mh$11)
.class Lcom/huawei/openalliance/ad/ppskit/mh$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:F

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;F)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$11;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$11;->a:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$11;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$11;->a:F

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;F)Z

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$11;->a:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    const-string v0, "MediaPlayerAgent"

    const-string v1, "setSoundVolume %f result: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.mh$12)
.class Lcom/huawei/openalliance/ad/ppskit/mh$12;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$12;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object v0, v1, p1

    const-string v0, "MediaPlayerAgent"

    const-string v2, "onInfo what: %d extra: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x3

    if-eq p2, v0, :cond_3e

    const/16 v0, 0x2bd

    if-eq p2, v0, :cond_38

    const/16 v0, 0x2be

    if-eq p2, v0, :cond_32

    const/16 v0, 0x324

    if-eq p2, v0, :cond_2c

    const/16 v0, 0x325

    if-eq p2, v0, :cond_2c

    goto :goto_44

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$12;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;II)V

    goto :goto_44

    :cond_32
    :goto_32
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$12;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    goto :goto_44

    :cond_38
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$12;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->e(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    goto :goto_44

    :cond_3e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$12;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    goto :goto_32

    :goto_44
    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass13 (com.huawei.openalliance.ad.ppskit.mh$13)
.class Lcom/huawei/openalliance/ad/ppskit/mh$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$13;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$13;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$13;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$13;->a:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass14 (com.huawei.openalliance.ad.ppskit.mh$14)
.class Lcom/huawei/openalliance/ad/ppskit/mh$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->c:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->a:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->c:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->a:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$14;->b:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(II)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass15 (com.huawei.openalliance.ad.ppskit.mh$15)
.class Lcom/huawei/openalliance/ad/ppskit/mh$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$15;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$15;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$15;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$15;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$15;->a:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nk;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass16 (com.huawei.openalliance.ad.ppskit.mh$16)
.class Lcom/huawei/openalliance/ad/ppskit/mh$16;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$16;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$16;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$16;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->t(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$16;->a:I

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/nh;->a(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass17 (com.huawei.openalliance.ad.ppskit.mh$17)
.class Lcom/huawei/openalliance/ad/ppskit/mh$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$17;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$17;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->t(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nh;->a()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass18 (com.huawei.openalliance.ad.ppskit.mh$18)
.class Lcom/huawei/openalliance/ad/ppskit/mh$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$18;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$18;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->u(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nm;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nm;->a()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass19 (com.huawei.openalliance.ad.ppskit.mh$19)
.class Lcom/huawei/openalliance/ad/ppskit/mh$19;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$19;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$19;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->t(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nh;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nh;->b()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.mh$2)
.class Lcom/huawei/openalliance/ad/ppskit/mh$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$2;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$2;->a:Ljava/lang/String;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$2;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->l(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_16

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$2;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->n(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    :cond_16
    :goto_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass20 (com.huawei.openalliance.ad.ppskit.mh$20)
.class Lcom/huawei/openalliance/ad/ppskit/mh$20;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$20;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$20;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$20;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$20;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$20;->a:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nk;->a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass21 (com.huawei.openalliance.ad.ppskit.mh$21)
.class Lcom/huawei/openalliance/ad/ppskit/mh$21;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$21;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$21;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$21;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$21;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$21;->a:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nk;->c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass22 (com.huawei.openalliance.ad.ppskit.mh$22)
.class Lcom/huawei/openalliance/ad/ppskit/mh$22;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$22;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$22;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$22;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$22;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$22;->a:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nk;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass23 (com.huawei.openalliance.ad.ppskit.mh$23)
.class Lcom/huawei/openalliance/ad/ppskit/mh$23;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 7

    const-string v0, "onPrepared"

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-nez v0, :cond_ab

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_ab

    :cond_25
    :try_start_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->h(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer$OnInfoListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v0, v3, :cond_4e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    int-to-long v3, v0

    const/4 v0, 0x3

    invoke-virtual {p1, v3, v4, v0}, Landroid/media/MediaPlayer;->seekTo(JI)V

    goto :goto_57

    :cond_4e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    :goto_57
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_7c

    const-string v0, "seek to prefer pos: %d"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->i(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-static {v1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->e(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->j(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    :try_end_93
    .catch Ljava/lang/IllegalStateException; {:try_start_25 .. :try_end_93} :catch_94

    return-void

    :catch_94
    const-string p1, "onPrepared - IllegalStateException"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v0, -0x1

    invoke-static {p1, v2, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    return-void

    :cond_ab
    :goto_ab
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$23;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass24 (com.huawei.openalliance.ad.ppskit.mh$24)
.class Lcom/huawei/openalliance/ad/ppskit/mh$24;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->d:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->a:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->b:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->d:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->v(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ni;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->d:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->a:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->b:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/mh$24;->c:I

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ni;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    goto :goto_a

    :cond_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass25 (com.huawei.openalliance.ad.ppskit.mh$25)
.class Lcom/huawei/openalliance/ad/ppskit/mh$25;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$25;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$25;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->w(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nl;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nl;->a()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass26 (com.huawei.openalliance.ad.ppskit.mh$26)
.class Lcom/huawei/openalliance/ad/ppskit/mh$26;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$26;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$26;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->w(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nl;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/nl;->b()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass27 (com.huawei.openalliance.ad.ppskit.mh$27)
.class Lcom/huawei/openalliance/ad/ppskit/mh$27;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$27;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$27;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$27;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->x(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nj;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$27;->a:I

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/nj;->a(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass28 (com.huawei.openalliance.ad.ppskit.mh$28)
.class Lcom/huawei/openalliance/ad/ppskit/mh$28;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$28;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$28;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$28;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->x(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nj;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$28;->a:I

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/nj;->b(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass29 (com.huawei.openalliance.ad.ppskit.mh$29)
.class Lcom/huawei/openalliance/ad/ppskit/mh$29;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->f:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_34

    return-void

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->e()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->s(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v1

    const/16 v2, 0x64

    if-lez v1, :cond_8d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v1

    if-lez v1, :cond_8d

    int-to-float v3, v0

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float v3, v3, v4

    int-to-float v4, v1

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    if-le v3, v2, :cond_61

    const/16 v3, 0x64

    :cond_61
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v4, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;II)V

    if-lt v0, v1, :cond_8d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->y(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->z(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_8d

    const-string v0, "MediaPlayerAgent"

    const-string v1, "reach end count exceeds"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->B(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->A(Lcom/huawei/openalliance/ad/ppskit/mh;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    return-void

    :cond_8d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->C(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v1

    if-eqz v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->t(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v1

    if-lez v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->z(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v1

    if-nez v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->D(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v1

    sub-int v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v2, :cond_bd

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->e(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    goto :goto_c7

    :cond_bd
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;I)I

    :cond_c7
    :goto_c7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->E(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$29;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.mh$3)
.class Lcom/huawei/openalliance/ad/ppskit/mh$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$3;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$3;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass30 (com.huawei.openalliance.ad.ppskit.mh$30)
.class Lcom/huawei/openalliance/ad/ppskit/mh$30;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$30;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$30;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->F(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass31 (com.huawei.openalliance.ad.ppskit.mh$31)
.class Lcom/huawei/openalliance/ad/ppskit/mh$31;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$31;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$31;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->F(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass32 (com.huawei.openalliance.ad.ppskit.mh$32)
.class Lcom/huawei/openalliance/ad/ppskit/mh$32;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$32;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$32;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->G(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass33 (com.huawei.openalliance.ad.ppskit.mh$33)
.class Lcom/huawei/openalliance/ad/ppskit/mh$33;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$33;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$33;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->H(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass34 (com.huawei.openalliance.ad.ppskit.mh$34)
.class Lcom/huawei/openalliance/ad/ppskit/mh$34;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 10

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v1, 0x2

    aput-object v2, v4, v1

    const/4 v1, 0x3

    aput-object v3, v4, v1

    const-string v1, "MediaPlayerAgent"

    const-string v2, "onError - what: %d extra: %d currentState: %s - agent: %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v1

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_3a

    return v0

    :cond_3a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->c(Lcom/huawei/openalliance/ad/ppskit/mi$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$34;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    invoke-static {v1, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass35 (com.huawei.openalliance.ad.ppskit.mh$35)
.class Lcom/huawei/openalliance/ad/ppskit/mh$35;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->J(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handleAudioFocusLoss muteOnlyOnLostAudioFocus: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/mh;->J(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->b()V

    return-void

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "handleAudioFocusLoss isPlaying: %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z

    :cond_46
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->c()V

    return-void
.end method

.method private b()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleAudioFocusLossTransientCanDuck soundMuted: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->K(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->K(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->q(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->d(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z

    :cond_2c
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a()V

    return-void
.end method

.method private c()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleAudioFocusGain - muteOnlyOnLostAudioFocus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->J(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->J(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->L(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->r(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->I(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    const/4 v1, -0x2

    if-eq v0, v1, :cond_59

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->I(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_42

    goto :goto_59

    :cond_42
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->I(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->L(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->r(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void

    :cond_59
    :goto_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->M(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->k(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->c(Lcom/huawei/openalliance/ad/ppskit/mh;Z)Z

    :cond_6c
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->b()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/mh$35;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass35.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mh$35$1)
.class Lcom/huawei/openalliance/ad/ppskit/mh$35$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh$35;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh$35;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->I(Lcom/huawei/openalliance/ad/ppskit/mh;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const-string v1, "MediaPlayerAgent"

    const-string v4, "onAudioFocusChange %d previous: %d"

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->a:I

    const/4 v3, -0x3

    if-eq v1, v3, :cond_3e

    const/4 v3, -0x2

    if-eq v1, v3, :cond_38

    const/4 v3, -0x1

    if-eq v1, v3, :cond_38

    if-eq v1, v0, :cond_32

    if-eq v1, v2, :cond_32

    goto :goto_43

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V

    goto :goto_43

    :cond_38
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->b(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V

    goto :goto_43

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh$35;->c(Lcom/huawei/openalliance/ad/ppskit/mh$35;)V

    :goto_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->b:Lcom/huawei/openalliance/ad/ppskit/mh$35;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/mh$35;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$35$1;->a:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->g(Lcom/huawei/openalliance/ad/ppskit/mh;I)I

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass36 (com.huawei.openalliance.ad.ppskit.mh$36)
.class Lcom/huawei/openalliance/ad/ppskit/mh$36;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$36;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$36;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;)Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result p1

    if-eqz p1, :cond_1a

    if-gez p2, :cond_f

    const/4 p2, 0x0

    :cond_f
    const/16 p1, 0x64

    if-le p2, p1, :cond_15

    const/16 p2, 0x64

    :cond_15
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$36;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mh;->f(Lcom/huawei/openalliance/ad/ppskit/mh;I)V

    :cond_1a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass37 (com.huawei.openalliance.ad.ppskit.mh$37)
.class Lcom/huawei/openalliance/ad/ppskit/mh$37;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$37;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$37;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->k(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass38 (com.huawei.openalliance.ad.ppskit.mh$38)
.class Lcom/huawei/openalliance/ad/ppskit/mh$38;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$38;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$38;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$38;->a:Ljava/lang/String;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$38;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->l(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_17

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$38;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->k(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void

    :cond_17
    :goto_17
    const-string v0, "MediaPlayerAgent"

    const-string v1, "playWhenUrlMatchs - url not match"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass39 (com.huawei.openalliance.ad.ppskit.mh$39)
.class Lcom/huawei/openalliance/ad/ppskit/mh$39;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$39;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$39;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->m(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.mh$4)
.class Lcom/huawei/openalliance/ad/ppskit/mh$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$4;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$4;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$4;->a:Ljava/lang/String;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$4;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->l(Lcom/huawei/openalliance/ad/ppskit/mh;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_16

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$4;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->o(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    :cond_16
    :goto_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass40 (com.huawei.openalliance.ad.ppskit.mh$40)
.class Lcom/huawei/openalliance/ad/ppskit/mh$40;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$40;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$40;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$40;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$40;->a:Z

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->b(Lcom/huawei/openalliance/ad/ppskit/mh;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.mh$5)
.class Lcom/huawei/openalliance/ad/ppskit/mh$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$5;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$5;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->p(Lcom/huawei/openalliance/ad/ppskit/mh;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/mh$5;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.mh$6)
.class Lcom/huawei/openalliance/ad/ppskit/mh$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$6;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$6;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$6;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$6;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;Ljava/lang/String;)V
    :try_end_7
    .catch Lcom/huawei/openalliance/ad/ppskit/jd; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "MediaPlayerAgent"

    const-string v3, "set media file error:%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "set media file error:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.mh$7)
.class Lcom/huawei/openalliance/ad/ppskit/mh$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/Surface;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/view/Surface;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$7;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mh$7;->a:Landroid/view/Surface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$7;->b:Lcom/huawei/openalliance/ad/ppskit/mh;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$7;->a:Landroid/view/Surface;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mh;->a(Lcom/huawei/openalliance/ad/ppskit/mh;Landroid/view/Surface;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.mh$8)
.class Lcom/huawei/openalliance/ad/ppskit/mh$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$8;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$8;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->q(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mh.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.mh$9)
.class Lcom/huawei/openalliance/ad/ppskit/mh$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mh;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mh$9;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mh$9;->a:Lcom/huawei/openalliance/ad/ppskit/mh;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mh;->r(Lcom/huawei/openalliance/ad/ppskit/mh;)V

    return-void
.end method
