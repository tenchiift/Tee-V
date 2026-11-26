###### Class com.huawei.openalliance.ad.media.b (com.huawei.openalliance.ad.media.b)
.class public Lcom/huawei/openalliance/ad/media/b;
.super Ljava/lang/Object;


# static fields
.field private static final B:I = 0x14

.field private static final C:I = 0x325

.field private static final Code:Ljava/lang/String; = "thread_media_player_ctrl"

.field private static final F:I = 0x2

.field private static final I:Ljava/lang/String; = "MediaPlayerAgent"

.field private static final L:I = 0x64

.field private static final S:I = 0x12c

.field private static final V:Lcom/huawei/openalliance/ad/utils/t;

.field private static final Z:I = -0x2710

.field private static final a:I = 0x0

.field private static final b:Ljava/lang/String; = "progress_task"

.field private static final c:I = 0x64

.field private static final d:I = 0xc8

.field private static final e:I


# instance fields
.field private A:Ljava/lang/Object;

.field private D:Landroid/media/MediaPlayer;

.field private E:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/Surface;",
            ">;"
        }
    .end annotation
.end field

.field private G:I

.field private H:Z

.field private J:Landroid/content/Context;

.field private final K:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fk;",
            ">;"
        }
    .end annotation
.end field

.field private final M:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fg;",
            ">;"
        }
    .end annotation
.end field

.field private final N:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fh;",
            ">;"
        }
    .end annotation
.end field

.field private final O:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fl;",
            ">;"
        }
    .end annotation
.end field

.field private final P:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fi;",
            ">;"
        }
    .end annotation
.end field

.field private final Q:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Landroid/media/MediaPlayer$OnVideoSizeChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final R:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fm;",
            ">;"
        }
    .end annotation
.end field

.field private final T:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/huawei/hms/ads/fj;",
            ">;"
        }
    .end annotation
.end field

.field private final U:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private W:Landroid/media/MediaPlayer$OnCompletionListener;

.field private X:Landroid/media/MediaPlayer$OnInfoListener;

.field private Y:Landroid/media/MediaPlayer$OnPreparedListener;

.field private aa:Landroid/media/MediaPlayer$OnErrorListener;

.field private ab:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field private ac:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private ad:Ljava/lang/Runnable;

.field private ae:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field private f:I

.field private g:Ljava/lang/String;

.field private volatile h:Ljava/lang/String;

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:I

.field private n:I

.field private o:I

.field private final p:Lcom/huawei/openalliance/ad/media/c;

.field private final q:[B

.field private final r:[B

.field private final s:[B

.field private t:I

.field private u:Landroid/media/AudioManager;

.field private v:Z

.field private w:Z

.field private x:I

.field private y:Z

.field private volatile z:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/utils/t;

    const-string v1, "thread_media_player_ctrl"

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/utils/t;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->l:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->m:I

    new-instance v1, Lcom/huawei/openalliance/ad/media/c;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/media/c;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->r:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->s:[B

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->H:Z

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->N:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->O:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->P:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->Q:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->R:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$1;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->U:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$12;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$12;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->W:Landroid/media/MediaPlayer$OnCompletionListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$23;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$23;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->X:Landroid/media/MediaPlayer$OnInfoListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$34;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$34;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->Y:Landroid/media/MediaPlayer$OnPreparedListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$38;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$38;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->aa:Landroid/media/MediaPlayer$OnErrorListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$39;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$39;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ab:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$7;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ac:Ljava/util/concurrent/Callable;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$30;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$30;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ad:Ljava/lang/Runnable;

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$36;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$36;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ae:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->J:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b;->u:Landroid/media/AudioManager;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "progress_task"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    sget-object p1, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/utils/t;->Code()V

    return-void
.end method

.method private A()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->G()Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    if-nez v0, :cond_e

    const-string v0, "audio focus is not needed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    :try_start_e
    const-string v0, "requestAudioFocus"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    const/4 v3, 0x2

    if-ge v0, v2, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->u:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->ae:Landroid/media/AudioManager$OnAudioFocusChangeListener;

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

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->ae:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v2}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->A:Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->u:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I
    :try_end_3d
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_3d} :catch_50
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_3d} :catch_23

    return-void

    :goto_3e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "requestAudioFocus "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_4c
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_53

    :catch_50
    const-string v0, "requestAudioFocus IllegalStateException"

    goto :goto_4c

    :goto_53
    return-void
.end method

.method public static synthetic A(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->H:Z

    return p0
.end method

.method private B(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaCompletion playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$15;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$15;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->r()V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->B(I)V

    return-void
.end method

.method public static synthetic B(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/media/b;->F(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/media/b;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->m:I

    return p1
.end method

.method private C(I)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->i:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/media/b$16;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$16;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->s()V

    return-void
.end method

.method private C(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_6e

    :cond_b
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "MediaPlayerAgent"

    const-string v4, "setMediaFileUrl: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v2

    :try_start_20
    iget-object v4, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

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

    invoke-static {v0, v4, v5}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_44

    :catch_3f
    const-string v4, "setMediaFileUrl stop IllegalStateException"

    invoke-static {v0, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_44
    :goto_44
    :try_start_44
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->reset()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v4, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V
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

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_61
    iput v3, p0, Lcom/huawei/openalliance/ad/media/b;->G:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_81

    :try_start_6b
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->S(Ljava/lang/String;)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_6e} :catch_6f

    :goto_6e
    return-void

    :catch_6f
    const-string p1, "setMediaFileUrl Exception"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    new-instance v0, Lcom/huawei/hms/ads/dr;

    invoke-direct {v0, p1}, Lcom/huawei/hms/ads/dr;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_81
    const-string p1, "media file url is empty"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    new-instance v0, Lcom/huawei/hms/ads/dr;

    invoke-direct {v0, p1}, Lcom/huawei/hms/ads/dr;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    return-object p0
.end method

.method private Code(II)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$14;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/media/b$14;-><init>(Lcom/huawei/openalliance/ad/media/b;II)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Code(III)V
    .registers 7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyError playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$25;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b$25;-><init>(Lcom/huawei/openalliance/ad/media/b;III)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Code(Landroid/media/MediaPlayer;II)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->Q:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-interface {v1, p1, p2, p3}, Landroid/media/MediaPlayer$OnVideoSizeChangedListener;->onVideoSizeChanged(Landroid/media/MediaPlayer;II)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static synthetic Code(Landroid/media/MediaPlayer;JI)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->V(Landroid/media/MediaPlayer;JI)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/media/b;->Code(II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;JI)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->V(JI)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;Landroid/media/MediaPlayer;II)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/media/MediaPlayer;II)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;Landroid/view/Surface;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(Landroid/view/Surface;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->C(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Ljava/lang/Runnable;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;F)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->I(F)Z

    move-result p0

    return p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    return p1
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/media/b;->o:I

    return p0
.end method

.method private D(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaPause playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$24;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$24;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->L(I)V

    return-void
.end method

.method private E()V
    .registers 6

    const-string v0, "MediaPlayerAgent"

    const-string v1, "abandonAudioFocus "

    const/4 v2, 0x0

    :try_start_5
    const-string v3, "abandonAudioFocus"

    invoke-static {v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1a

    if-ge v3, v4, :cond_1c

    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->u:Landroid/media/AudioManager;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/media/b;->ae:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v3, v4}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    goto :goto_30

    :catchall_18
    move-exception v0

    goto :goto_51

    :catch_1a
    move-exception v3

    goto :goto_37

    :cond_1c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->A:Ljava/lang/Object;

    invoke-static {v3}, Landroidx/transition/j;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    iget-object v4, p0, Lcom/huawei/openalliance/ad/media/b;->u:Landroid/media/AudioManager;

    invoke-static {v3}, La9/a;->c(Ljava/lang/Object;)Landroid/media/AudioFocusRequest;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    :cond_2d
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->A:Ljava/lang/Object;
    :try_end_30
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_30} :catch_4d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_30} :catch_1a
    .catchall {:try_start_5 .. :try_end_30} :catchall_18

    :goto_30
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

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
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_46
    .catchall {:try_start_37 .. :try_end_46} :catchall_18

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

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
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

    throw v0
.end method

.method public static synthetic E(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    return p0
.end method

.method private F(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaStop playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$22;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$22;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->a(I)V

    return-void
.end method

.method private static F(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/t;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->l:Z

    return p0
.end method

.method private G()Z
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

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

    invoke-static {v1, v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    if-nez v1, :cond_21

    return v0

    :cond_21
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    if-ne v1, v2, :cond_26

    return v4

    :cond_26
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    if-ne v1, v0, :cond_2f

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    if-eqz v1, :cond_2f

    return v4

    :cond_2f
    return v0
.end method

.method public static synthetic G(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    return p0
.end method

.method public static synthetic H(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->u()V

    return-void
.end method

.method private I(F)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    :cond_c
    :try_start_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_13
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_13} :catch_15

    const/4 p1, 0x1

    return p1

    :catch_15
    const-string p1, "MediaPlayerAgent"

    const-string v0, "mute IllegalStateException"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/media/b;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    return p1
.end method

.method private L(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyDurationReady: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$28;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$28;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->x()V

    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->S(I)V

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/media/b;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    return p1
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer$OnInfoListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->X:Landroid/media/MediaPlayer$OnInfoListener;

    return-object p0
.end method

.method private S(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "notifyMediaStart playTime: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->A()V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$21;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$21;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private S(Ljava/lang/String;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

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

    goto :goto_6e

    :cond_1a
    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->I:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    :cond_33
    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Ljava/lang/String;Landroid/media/MediaPlayer;)Z

    move-result p1

    if-eqz p1, :cond_46

    goto :goto_6e

    :cond_46
    const-string p1, "MediaPlayerAgent"

    const-string v0, "set remote media fail"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/hms/ads/dr;

    invoke-direct {p1}, Lcom/huawei/hms/ads/dr;-><init>()V

    throw p1

    :cond_53
    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->Code:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6b

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->V:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_6b
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->i:Z

    goto :goto_16

    :goto_6e
    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setVideoScalingMode(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->l()I

    move-result p0

    return p0
.end method

.method private V(JI)V
    .registers 8

    const-string v0, "seekToMillis "

    :try_start_2
    const-string v1, "MediaPlayerAgent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0
    :try_end_1e
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_1e} :catch_3e

    :try_start_1e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_3a

    :try_start_21
    invoke-static {v1, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->V(Landroid/media/MediaPlayer;JI)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->l()I

    move-result p3

    int-to-long v0, p3

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-lez p3, :cond_3d

    const-wide/16 v2, 0x64

    mul-long v2, v2, p1

    div-long/2addr v2, v0

    long-to-int p3, v2

    long-to-int p2, p1

    invoke-direct {p0, p3, p2}, Lcom/huawei/openalliance/ad/media/b;->Code(II)V
    :try_end_39
    .catch Ljava/lang/IllegalStateException; {:try_start_21 .. :try_end_39} :catch_3e

    return-void

    :catchall_3a
    move-exception p1

    :try_start_3b
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_3a

    :try_start_3c
    throw p1
    :try_end_3d
    .catch Ljava/lang/IllegalStateException; {:try_start_3c .. :try_end_3d} :catch_3e

    :cond_3d
    return-void

    :catch_3e
    const-string p1, "MediaPlayerAgent"

    const-string p2, "seekTo IllegalStateException"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static V(Landroid/media/MediaPlayer;JI)V
    .registers 6

    if-eqz p0, :cond_10

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_c

    invoke-virtual {p0, p1, p2, p3}, Landroid/media/MediaPlayer;->seekTo(JI)V

    return-void

    :cond_c
    long-to-int p2, p1

    invoke-virtual {p0, p2}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_10
    return-void
.end method

.method private V(Landroid/view/Surface;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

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

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->o()Landroid/view/Surface;

    move-result-object v1

    if-ne p1, v1, :cond_27

    const-string p1, "setSurfaceInternal - pass-in surface is the same as currentSurface"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_27
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->E:Ljava/lang/ref/WeakReference;

    :try_start_2e
    const-string v1, "setSurfaceInternal"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_3a
    .catch Ljava/lang/IllegalStateException; {:try_start_2e .. :try_end_3a} :catch_41
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    const-string p1, "setSurface IllegalArgumentException"

    :goto_3d
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_44

    :catch_41
    const-string p1, "setSurface IllegalStateException"

    goto :goto_3d

    :goto_44
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/media/b;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->Z(F)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->Code(III)V

    return-void
.end method

.method private static V(Ljava/lang/Runnable;)V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/t;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static V(Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/t;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private V(Z)V
    .registers 5

    const-string v0, "MediaPlayerAgent"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_28

    :cond_d
    :try_start_d
    const-string v1, "prepareMediaPlayer"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepareAsync()V

    if-eqz p1, :cond_28

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->r()V
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_28} :catch_29

    :cond_28
    :goto_28
    return-void

    :catch_29
    const-string p1, "prepareMediaPlayer IllegalStateException"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    const/4 p1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(III)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/media/b;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    return-object p0
.end method

.method private Z(F)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->I(F)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->w()V

    :cond_c
    iget p1, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->n()Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->A()V

    :cond_1a
    return-void
.end method

.method private a(I)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyVideoPictureNotPlaying"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, -0x2710

    if-ge p1, v0, :cond_2a

    iget v0, p0, Lcom/huawei/openalliance/ad/media/b;->G:I

    const/16 v1, 0x14

    if-ge v0, v1, :cond_1c

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/media/b;->G:I

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->Code()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->V()V

    goto :goto_2a

    :cond_1c
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->Code()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->aa:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v1

    const/16 v2, 0x325

    invoke-interface {v0, v1, v2, p1}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    :cond_2a
    :goto_2a
    new-instance v0, Lcom/huawei/openalliance/ad/media/b$29;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$29;-><init>(Lcom/huawei/openalliance/ad/media/b;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->g()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->C(I)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/media/b;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->h()V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->i()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->j()V

    return-void
.end method

.method private f()Landroid/media/MediaPlayer;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    if-nez v1, :cond_32

    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->W:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->Y:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->aa:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->ab:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->U:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setLooping(Z)V

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    goto :goto_32

    :catchall_30
    move-exception v1

    goto :goto_36

    :cond_32
    :goto_32
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    monitor-exit v0

    return-object v1

    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_30

    throw v1
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->n()Z

    move-result p0

    return p0
.end method

.method private g()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-string v3, "play - current state: %s - agent: %s"

    const/4 v4, 0x0

    const-string v5, "MediaPlayerAgent"

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {v5, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v6, v2, [Ljava/lang/Object;

    aput-object v0, v6, v4

    const-string v0, "play file: %s"

    invoke-static {v5, v0, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/media/b;->l:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v6, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    const-string v6, "set media file error:"

    const-string v7, "set media file error:%s"

    const/4 v8, -0x1

    if-nez v0, :cond_11f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v9, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_11f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v9, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_53

    goto/16 :goto_11f

    :cond_53
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    aput-object p0, v1, v2

    const-string v3, "play - state before play: %s - agent: %s"

    invoke-static {v5, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    if-nez v1, :cond_db

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->F:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-nez v1, :cond_86

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-nez v1, :cond_86

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_db

    :cond_86
    :try_start_86
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_a6

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_a1

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->o:I

    int-to-long v6, v1

    const/4 v1, 0x3

    invoke-virtual {v0, v6, v7, v1}, Landroid/media/MediaPlayer;->seekTo(JI)V

    goto :goto_a6

    :cond_a1
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->o:I

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_a6
    :goto_a6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_b2

    const/4 v1, 0x0

    goto :goto_b6

    :cond_b2
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    :goto_b6
    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v3, v9}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/media/b;->S(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->x()V
    :try_end_c1
    .catch Ljava/lang/IllegalStateException; {:try_start_86 .. :try_end_c1} :catch_c2

    goto :goto_113

    :catch_c2
    const-string v1, "play - start IllegalStateException"

    invoke-static {v5, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    const/16 v1, -0x64

    invoke-direct {p0, v0, v1, v4}, Lcom/huawei/openalliance/ad/media/b;->Code(III)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->u()V

    goto :goto_113

    :cond_db
    :try_start_db
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/media/b;->C(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_113

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Z)V
    :try_end_ed
    .catch Lcom/huawei/hms/ads/dr; {:try_start_db .. :try_end_ed} :catch_ee

    goto :goto_113

    :catch_ee
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-static {v5, v7, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-direct {p0, v4, v8, v8}, Lcom/huawei/openalliance/ad/media/b;->Code(III)V

    :cond_113
    :goto_113
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "play - current state: %s"

    invoke-static {v5, v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_11f
    :goto_11f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p0, v1, v2

    invoke-static {v5, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_143

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/media/b;->S(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->x()V

    return-void

    :cond_143
    :try_start_143
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/media/b;->C(Ljava/lang/String;)V

    const-string v0, "play - current state after set file: %s"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v1, v3, v4

    invoke-static {v5, v0, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_163

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Z)V
    :try_end_160
    .catch Lcom/huawei/hms/ads/dr; {:try_start_143 .. :try_end_160} :catch_161

    return-void

    :catch_161
    move-exception v0

    goto :goto_164

    :cond_163
    return-void

    :goto_164
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    invoke-static {v5, v7, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-direct {p0, v4, v8, v8}, Lcom/huawei/openalliance/ad/media/b;->Code(III)V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->p()V

    return-void
.end method

.method private h()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const-string v3, "MediaPlayerAgent"

    const-string v4, "prepareInternal - current state: %s - agent: %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v4, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_37

    :cond_1d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    new-array v4, v0, [Ljava/lang/Object;

    aput-object v1, v4, v2

    const-string v1, "prepareInternal - current state after set file: %s"

    invoke-static {v3, v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_37

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->l:Z

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/media/b;->V(Z)V

    :cond_37
    :goto_37
    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->q()V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private i()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_20

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_20

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_21

    :goto_20
    return-void

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    const/4 v2, 0x0

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_72

    :cond_36
    :try_start_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v4

    if-eqz v4, :cond_4d

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    if-nez v4, :cond_4d

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v4, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_58

    const/4 v3, 0x0

    :cond_58
    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/media/b;->F(I)V

    invoke-direct {p0, v2, v2}, Lcom/huawei/openalliance/ad/media/b;->Code(II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V
    :try_end_65
    .catch Ljava/lang/IllegalStateException; {:try_start_36 .. :try_end_65} :catch_66

    goto :goto_72

    :catch_66
    const-string v0, "stop IllegalStateException"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    :cond_72
    :goto_72
    iput v2, p0, Lcom/huawei/openalliance/ad/media/b;->m:I

    iput v2, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->u()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->F(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v2

    const-string v2, "stop - agent: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private j()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const-string v0, "MediaPlayerAgent"

    const-string v3, "pauseInternal before State: %s - agent: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->k()Z

    move-result v1

    if-eqz v1, :cond_1b

    return-void

    :cond_1b
    :try_start_1b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V

    :cond_28
    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->F:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/media/b;->D(I)V
    :try_end_36
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_36} :catch_37

    goto :goto_43

    :catch_37
    const-string v1, "pause IllegalStateException"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    :goto_43
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->u()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->F(Ljava/lang/String;)V

    const-string v1, "pause"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->R:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private k()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->F:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Z:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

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

.method private l()I
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->m()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v1

    if-eqz v1, :cond_35

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    if-nez v1, :cond_35

    :try_start_1c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v1
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_1c .. :try_end_1f} :catch_2e

    :try_start_1f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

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

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    return v0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private m()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->r:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->n:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->N:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->O:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method private n()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    if-eqz v0, :cond_1f

    :try_start_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0
    :try_end_b
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_b} :catch_18

    :try_start_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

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

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method private o()Landroid/view/Surface;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->E:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Surface;

    return-object v0
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->P:Ljava/util/concurrent/CopyOnWriteArraySet;

    return-object p0
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    return v0
.end method

.method private p()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/media/b;->I(F)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->v()V

    :cond_d
    iget v0, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->n()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b;->e()V

    :cond_1b
    return-void
.end method

.method public static synthetic q(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    return p0
.end method

.method private q()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/media/b;->I(F)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->w()V

    :cond_e
    iget v0, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->n()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->A()V

    :cond_1c
    return-void
.end method

.method public static synthetic r(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->f()Landroid/media/MediaPlayer;

    move-result-object p0

    return-object p0
.end method

.method private r()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->j:Z

    if-eqz v0, :cond_5

    goto :goto_3e

    :cond_5
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->i:Z

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-lez v0, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_3e

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "MediaPlayerAgent"

    const-string v3, "notifyBufferingStart currentState: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/media/b;->j:Z

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$17;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$17;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method public static synthetic s(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer$OnCompletionListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->W:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method private s()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->R:Ljava/util/concurrent/CopyOnWriteArraySet;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1a

    :cond_b
    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyRenderStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$18;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$18;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method private t()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1a

    :cond_b
    const-string v0, "MediaPlayerAgent"

    const-string v1, "notify player release"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$19;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$19;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public static synthetic t(Lcom/huawei/openalliance/ad/media/b;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/media/b;->i:Z

    return p0
.end method

.method public static synthetic u(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/media/b;->m:I

    return p0
.end method

.method private u()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->j:Z

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->i:Z

    if-nez v0, :cond_9

    goto :goto_22

    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->j:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "MediaPlayerAgent"

    const-string v1, "notifyBufferingEnd currentState: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$20;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$20;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_22
    :goto_22
    return-void
.end method

.method public static synthetic v(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/media/b;->ad:Ljava/lang/Runnable;

    return-object p0
.end method

.method private v()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    const-string v1, "MediaPlayerAgent"

    if-eqz v0, :cond_c

    const-string v0, "already muted, don\'t notify"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const-string v0, "notifyMute"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$26;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$26;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private w()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    const-string v1, "MediaPlayerAgent"

    if-nez v0, :cond_c

    const-string v0, "already unmuted, don\'t notify"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const-string v0, "notifyUnmute"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->y:Z

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$27;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$27;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic w(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->y()V

    return-void
.end method

.method private x()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->F(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v0

    if-lez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ad:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    :cond_12
    return-void
.end method

.method public static synthetic x(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->z()V

    return-void
.end method

.method private y()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_12

    monitor-exit v0

    return-void

    :catchall_f
    move-exception v1

    goto/16 :goto_93

    :cond_12
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    const-string v1, "MediaPlayerAgent"

    const-string v2, "release - agent: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v1, Lcom/huawei/openalliance/ad/media/b;->V:Lcom/huawei/openalliance/ad/utils/t;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/utils/t;->V()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->z()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_f

    if-eqz v1, :cond_7d

    const/4 v2, 0x0

    :try_start_31
    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_34
    .catch Ljava/lang/IllegalStateException; {:try_start_31 .. :try_end_34} :catch_4b
    .catchall {:try_start_31 .. :try_end_34} :catchall_49

    :try_start_34
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    const-string v1, "MediaPlayerAgent"

    const-string v2, "release media player"

    goto :goto_62

    :goto_45
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->t()V
    :try_end_48
    .catchall {:try_start_34 .. :try_end_48} :catchall_f

    goto :goto_7d

    :catchall_49
    move-exception v1

    goto :goto_66

    :catch_4b
    :try_start_4b
    const-string v1, "MediaPlayerAgent"

    const-string v3, "media player reset surface IllegalStateException"

    invoke-static {v1, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_52
    .catchall {:try_start_4b .. :try_end_52} :catchall_49

    :try_start_52
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    const-string v1, "MediaPlayerAgent"

    const-string v2, "release media player"

    :goto_62
    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_45

    :goto_66
    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v3, v2}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->release()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    const-string v2, "MediaPlayerAgent"

    const-string v3, "release media player"

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->t()V

    throw v1

    :cond_7d
    :goto_7d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->N:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->O:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    monitor-exit v0

    return-void

    :goto_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_52 .. :try_end_94} :catchall_f

    throw v1
.end method

.method public static synthetic y(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->E()V

    return-void
.end method

.method public static synthetic z(Lcom/huawei/openalliance/ad/media/b;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

    return p0
.end method

.method private z()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0

    :try_start_3
    const-string v1, "MediaPlayerAgent"

    const-string v2, "resetInternal - agent: %s"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_58

    :try_start_10
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_61

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->stop()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v4, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v2

    if-eqz v2, :cond_32

    const/4 v1, 0x0

    :cond_32
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/media/b;->F(I)V

    invoke-direct {p0, v5, v5}, Lcom/huawei/openalliance/ad/media/b;->Code(II)V

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/media/b;->C(I)V

    goto :goto_3e

    :catchall_3c
    move-exception v1

    goto :goto_44

    :cond_3e
    :goto_3e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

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

    invoke-static {v2, v4, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_61

    :catchall_58
    move-exception v1

    goto :goto_80

    :catch_5a
    const-string v1, "MediaPlayerAgent"

    const-string v2, "media player reset IllegalStateException"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_61
    :goto_61
    iput v5, p0, Lcom/huawei/openalliance/ad/media/b;->m:I

    iput v5, p0, Lcom/huawei/openalliance/ad/media/b;->t:I

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/media/b;->w:Z

    iput-boolean v5, p0, Lcom/huawei/openalliance/ad/media/b;->v:Z

    iput v5, p0, Lcom/huawei/openalliance/ad/media/b;->x:I

    iput v5, p0, Lcom/huawei/openalliance/ad/media/b;->G:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->u()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->g:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->F(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_80
    monitor-exit v0
    :try_end_81
    .catchall {:try_start_44 .. :try_end_81} :catchall_58

    throw v1
.end method


# virtual methods
.method public B()I
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->I:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_37

    :cond_20
    :try_start_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0
    :try_end_23
    .catch Ljava/lang/IllegalStateException; {:try_start_20 .. :try_end_23} :catch_30

    :try_start_23
    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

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

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    :goto_37
    return v1
.end method

.method public C()Lcom/huawei/openalliance/ad/media/c;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    return-object v0
.end method

.method public Code()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$2;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(F)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$13;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$13;-><init>(Lcom/huawei/openalliance/ad/media/b;F)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(I)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/media/b;->V(II)V

    return-void
.end method

.method public Code(JI)V
    .registers 5
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b$6;-><init>(Lcom/huawei/openalliance/ad/media/b;JI)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    return-void
.end method

.method public Code(Landroid/view/Surface;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$9;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$9;-><init>(Lcom/huawei/openalliance/ad/media/b;Landroid/view/Surface;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fg;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fh;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->N:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fi;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->P:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fj;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fj;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fk;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->O:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fm;)V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/hms/ads/fm;)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$41;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$41;-><init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/media/b;->H:Z

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/media/MediaPlayer;)Z
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->J:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "*/*"

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/ContentResolver;->openTypedAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    if-eqz p1, :cond_41

    :try_start_13
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_28

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;)V

    goto :goto_38

    :catchall_25
    move-exception v0

    move-object p2, v0

    goto :goto_3d

    :cond_28
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getDeclaredLength()J

    move-result-wide v4

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_25

    :goto_38
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    const/4 p1, 0x1

    return p1

    :goto_3d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    throw p2

    :cond_41
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public D()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$10;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    return-object v0
.end method

.method public I()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$42;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$42;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public I(I)V
    .registers 5
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "MediaPlayerAgent"

    const-string v2, "setPreferStartPlayTime %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->o:I

    return-void
.end method

.method public I(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->Q:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public I(Lcom/huawei/hms/ads/fj;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public I(Lcom/huawei/hms/ads/fm;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->R:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$5;-><init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public L()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$11;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public S()Z
    .registers 5
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->Code:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->ac:Ljava/util/concurrent/Callable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-wide/16 v2, 0x12c

    invoke-static {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public V()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$40;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$40;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V(F)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$37;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$37;-><init>(Lcom/huawei/openalliance/ad/media/b;F)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V(I)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->r:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->n:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public V(II)V
    .registers 7
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->p:Lcom/huawei/openalliance/ad/media/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/media/b;->k:Z

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->q:[B

    monitor-enter v0
    :try_end_f
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_f} :catch_26

    :try_start_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->D:Landroid/media/MediaPlayer;

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_22

    :try_start_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b;->l()I

    move-result v0

    mul-int v0, v0, p1

    div-int/lit8 v0, v0, 0x64

    int-to-long v2, v0

    invoke-static {v1, v2, v3, p2}, Lcom/huawei/openalliance/ad/media/b;->V(Landroid/media/MediaPlayer;JI)V

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(II)V
    :try_end_21
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_21} :catch_26

    return-void

    :catchall_22
    move-exception p1

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    :try_start_24
    throw p1
    :try_end_25
    .catch Ljava/lang/IllegalStateException; {:try_start_24 .. :try_end_25} :catch_26

    :cond_25
    return-void

    :catch_26
    const-string p1, "MediaPlayerAgent"

    const-string p2, "seekTo IllegalStateException"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public V(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->Q:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fg;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->M:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fh;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->N:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fi;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->P:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fj;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->T:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fk;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->K:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->O:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/fm;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->R:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$3;-><init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Z()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$4;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/media/b;->z:I

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$8;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$8;-><init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a()V
    .registers 8
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->s:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    const/4 v3, 0x0

    if-gez v1, :cond_11

    iput v3, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_39

    :cond_11
    :goto_11
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_2b

    const-string v1, "MediaPlayerAgent"

    const-string v4, "release - instanceRefCount: %d - agent: %s"

    iget v5, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v5, v6, v3

    aput-object p0, v6, v2

    invoke-static {v1, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2b
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    if-nez v1, :cond_37

    new-instance v1, Lcom/huawei/openalliance/ad/media/b$31;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/media/b$31;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    :cond_37
    monitor-exit v0

    return-void

    :goto_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_f

    throw v1
.end method

.method public b()V
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$33;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$33;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c()V
    .registers 8
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->s:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_27

    const-string v1, "MediaPlayerAgent"

    const-string v3, "acquire - instanceRefCount: %d - agent: %s"

    iget v4, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    aput-object p0, v5, v2

    invoke-static {v1, v3, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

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

.method public d()I
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b;->s:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/media/b;->f:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public e()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$35;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$35;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

    return-void
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$32;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/media/b$32;-><init>(Lcom/huawei/openalliance/ad/media/b;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Ljava/lang/Runnable;)V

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b;->h:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass1 (com.huawei.openalliance.ad.media.b$1)
.class Lcom/huawei/openalliance/ad/media/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$1;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$1;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;Landroid/media/MediaPlayer;II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass10 (com.huawei.openalliance.ad.media.b$10)
.class Lcom/huawei/openalliance/ad/media/b$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$10;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$10;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->g(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass11 (com.huawei.openalliance.ad.media.b$11)
.class Lcom/huawei/openalliance/ad/media/b$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$11;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$11;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->h(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass12 (com.huawei.openalliance.ad.media.b$12)
.class Lcom/huawei/openalliance/ad/media/b$12;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_74

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->D:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_74

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;)I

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

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/16 v1, 0x64

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->B(Lcom/huawei/openalliance/ad/media/b;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/openalliance/ad/media/b;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->Z(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->B(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->C(Lcom/huawei/openalliance/ad/media/b;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$12;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->S(Lcom/huawei/openalliance/ad/media/b;I)I

    :cond_74
    :goto_74
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass13 (com.huawei.openalliance.ad.media.b$13)
.class Lcom/huawei/openalliance/ad/media/b$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:F

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;F)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$13;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$13;->Code:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$13;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b$13;->Code:F

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;F)Z

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b$13;->Code:F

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

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass14 (com.huawei.openalliance.ad.media.b$14)
.class Lcom/huawei/openalliance/ad/media/b$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic I:Lcom/huawei/openalliance/ad/media/b;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$14;->I:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$14;->Code:I

    iput p3, p0, Lcom/huawei/openalliance/ad/media/b$14;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$14;->I:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fk;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/media/b$14;->Code:I

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$14;->V:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/fk;->Code(II)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass15 (com.huawei.openalliance.ad.media.b$15)
.class Lcom/huawei/openalliance/ad/media/b$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$15;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$15;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$15;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$15;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$15;->Code:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/fk;->Z(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass16 (com.huawei.openalliance.ad.media.b$16)
.class Lcom/huawei/openalliance/ad/media/b$16;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$16;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$16;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$16;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->j(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fg;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/media/b$16;->Code:I

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/fg;->Code(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass17 (com.huawei.openalliance.ad.media.b$17)
.class Lcom/huawei/openalliance/ad/media/b$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$17;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$17;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->j(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fg;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fg;->Code()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass18 (com.huawei.openalliance.ad.media.b$18)
.class Lcom/huawei/openalliance/ad/media/b$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$18;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$18;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->k(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fm;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fm;->Code()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass19 (com.huawei.openalliance.ad.media.b$19)
.class Lcom/huawei/openalliance/ad/media/b$19;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$19;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$19;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->l(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fj;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fj;->Code()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass2 (com.huawei.openalliance.ad.media.b$2)
.class Lcom/huawei/openalliance/ad/media/b$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$2;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$2;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->d(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass20 (com.huawei.openalliance.ad.media.b$20)
.class Lcom/huawei/openalliance/ad/media/b$20;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$20;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$20;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->j(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fg;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fg;->V()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass21 (com.huawei.openalliance.ad.media.b$21)
.class Lcom/huawei/openalliance/ad/media/b$21;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$21;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$21;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$21;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$21;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$21;->Code:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/fk;->Code(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass22 (com.huawei.openalliance.ad.media.b$22)
.class Lcom/huawei/openalliance/ad/media/b$22;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$22;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$22;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$22;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$22;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$22;->Code:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/fk;->I(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass23 (com.huawei.openalliance.ad.media.b$23)
.class Lcom/huawei/openalliance/ad/media/b$23;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$23;->Code:Lcom/huawei/openalliance/ad/media/b;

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

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x3

    if-eq p2, v0, :cond_3a

    const/16 v0, 0x325

    if-eq p2, v0, :cond_34

    const/16 p3, 0x2bd

    if-eq p2, p3, :cond_2e

    const/16 p3, 0x2be

    if-eq p2, p3, :cond_28

    goto :goto_40

    :cond_28
    :goto_28
    iget-object p2, p0, Lcom/huawei/openalliance/ad/media/b$23;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/openalliance/ad/media/b;)V

    goto :goto_40

    :cond_2e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/media/b$23;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/media/b;->B(Lcom/huawei/openalliance/ad/media/b;)V

    goto :goto_40

    :cond_34
    iget-object p2, p0, Lcom/huawei/openalliance/ad/media/b$23;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/media/b;->F(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_40

    :cond_3a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/media/b$23;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/media/b;->C(Lcom/huawei/openalliance/ad/media/b;)V

    goto :goto_28

    :goto_40
    return p1
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass24 (com.huawei.openalliance.ad.media.b$24)
.class Lcom/huawei/openalliance/ad/media/b$24;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$24;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$24;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$24;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fk;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$24;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$24;->Code:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/fk;->V(Lcom/huawei/openalliance/ad/media/b;I)V

    goto :goto_a

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass25 (com.huawei.openalliance.ad.media.b$25)
.class Lcom/huawei/openalliance/ad/media/b$25;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic I:I

.field final synthetic V:I

.field final synthetic Z:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$25;->Z:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$25;->Code:I

    iput p3, p0, Lcom/huawei/openalliance/ad/media/b$25;->V:I

    iput p4, p0, Lcom/huawei/openalliance/ad/media/b$25;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$25;->Z:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->m(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fh;

    if-eqz v1, :cond_a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$25;->Z:Lcom/huawei/openalliance/ad/media/b;

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$25;->Code:I

    iget v4, p0, Lcom/huawei/openalliance/ad/media/b$25;->V:I

    iget v5, p0, Lcom/huawei/openalliance/ad/media/b$25;->I:I

    invoke-interface {v1, v2, v3, v4, v5}, Lcom/huawei/hms/ads/fh;->Code(Lcom/huawei/openalliance/ad/media/b;III)V

    goto :goto_a

    :cond_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass26 (com.huawei.openalliance.ad.media.b$26)
.class Lcom/huawei/openalliance/ad/media/b$26;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$26;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$26;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->n(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fl;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fl;->Code()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass27 (com.huawei.openalliance.ad.media.b$27)
.class Lcom/huawei/openalliance/ad/media/b$27;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$27;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$27;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->n(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fl;

    if-eqz v1, :cond_a

    invoke-interface {v1}, Lcom/huawei/hms/ads/fl;->V()V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass28 (com.huawei.openalliance.ad.media.b$28)
.class Lcom/huawei/openalliance/ad/media/b$28;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$28;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$28;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$28;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->o(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fi;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/media/b$28;->Code:I

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/fi;->Code(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass29 (com.huawei.openalliance.ad.media.b$29)
.class Lcom/huawei/openalliance/ad/media/b$29;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$29;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$29;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$29;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->o(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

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

    check-cast v1, Lcom/huawei/hms/ads/fi;

    if-eqz v1, :cond_a

    iget v2, p0, Lcom/huawei/openalliance/ad/media/b$29;->Code:I

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/fi;->V(I)V

    goto :goto_a

    :cond_1e
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass3 (com.huawei.openalliance.ad.media.b$3)
.class Lcom/huawei/openalliance/ad/media/b$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$3;->V:Lcom/huawei/openalliance/ad/media/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/media/b$3;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$3;->Code:Ljava/lang/String;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$3;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->b(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_16

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$3;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->d(Lcom/huawei/openalliance/ad/media/b;)V

    :cond_16
    :goto_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass30 (com.huawei.openalliance.ad.media.b$30)
.class Lcom/huawei/openalliance/ad/media/b$30;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Z(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->B(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_34

    return-void

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->B()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->i(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v1

    const/16 v2, 0x64

    if-lez v1, :cond_8d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;)I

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
    iget-object v4, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v4, v3, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;II)V

    if-lt v0, v1, :cond_8d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->p(Lcom/huawei/openalliance/ad/media/b;)I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->q(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v1

    const/4 v3, 0x2

    if-le v1, v3, :cond_8d

    const-string v0, "MediaPlayerAgent"

    const-string v1, "reach end count exceeds"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->s(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->r(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    return-void

    :cond_8d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->t(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v1

    if-eqz v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->j(Lcom/huawei/openalliance/ad/media/b;)Ljava/util/concurrent/CopyOnWriteArraySet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->size()I

    move-result v1

    if-lez v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->q(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v1

    if-nez v1, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->u(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v1

    sub-int v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v2, :cond_bd

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->B(Lcom/huawei/openalliance/ad/media/b;)V

    goto :goto_c7

    :cond_bd
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/openalliance/ad/media/b;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/media/b;->C(Lcom/huawei/openalliance/ad/media/b;I)I

    :cond_c7
    :goto_c7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->v(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$30;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->Z(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/media/b;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass31 (com.huawei.openalliance.ad.media.b$31)
.class Lcom/huawei/openalliance/ad/media/b$31;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$31;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$31;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->w(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass32 (com.huawei.openalliance.ad.media.b$32)
.class Lcom/huawei/openalliance/ad/media/b$32;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$32;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$32;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->w(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass33 (com.huawei.openalliance.ad.media.b$33)
.class Lcom/huawei/openalliance/ad/media/b$33;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$33;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$33;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->x(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass34 (com.huawei.openalliance.ad.media.b$34)
.class Lcom/huawei/openalliance/ad/media/b$34;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 7

    const-string v0, "onPrepared"

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->S(Lcom/huawei/openalliance/ad/media/b;)Landroid/media/MediaPlayer$OnInfoListener;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->F(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->V(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_9a

    :cond_2d
    :try_start_2d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->D(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    int-to-long v3, v0

    const/4 v0, 0x3

    invoke-static {p1, v3, v4, v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Landroid/media/MediaPlayer;JI)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v3, Lcom/huawei/openalliance/ad/media/e;->S:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_6b

    const-string v0, "seek to prefer pos: %d"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/media/b;->D(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-static {v1, v0, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/media/b;->L(Lcom/huawei/openalliance/ad/media/b;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->D(Lcom/huawei/openalliance/ad/media/b;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->L(Lcom/huawei/openalliance/ad/media/b;)V
    :try_end_82
    .catch Ljava/lang/IllegalStateException; {:try_start_2d .. :try_end_82} :catch_83

    return-void

    :catch_83
    const-string p1, "onPrepared - IllegalStateException"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/4 v0, -0x1

    invoke-static {p1, v2, v0, v0}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;III)V

    return-void

    :cond_9a
    :goto_9a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/media/e;->C:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$34;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/media/b;->D(Lcom/huawei/openalliance/ad/media/b;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass35 (com.huawei.openalliance.ad.media.b$35)
.class Lcom/huawei/openalliance/ad/media/b$35;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$35;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$35;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->y(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass36 (com.huawei.openalliance.ad.media.b$36)
.class Lcom/huawei/openalliance/ad/media/b$36;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->A(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    const-string v1, "MediaPlayerAgent"

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "handleAudioFocusLoss muteOnlyOnLostAudioFocus: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/media/b;->A(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b$36;->V()V

    return-void

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->f(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "handleAudioFocusLoss isPlaying: %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/b;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;Z)Z

    :cond_46
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/media/b$36;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b$36;->I()V

    return-void
.end method

.method private I()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleAudioFocusGain - muteOnlyOnLostAudioFocus: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->A(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->A(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->G(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->h(Lcom/huawei/openalliance/ad/media/b;)V

    return-void

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->z(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    const/4 v1, -0x2

    if-eq v0, v1, :cond_59

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->z(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_42

    goto :goto_59

    :cond_42
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->z(Lcom/huawei/openalliance/ad/media/b;)I

    move-result v0

    const/4 v1, -0x3

    if-ne v0, v1, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->G(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->h(Lcom/huawei/openalliance/ad/media/b;)V

    return-void

    :cond_59
    :goto_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->H(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->a(Lcom/huawei/openalliance/ad/media/b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;Z)Z

    :cond_6c
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/media/b$36;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b$36;->V()V

    return-void
.end method

.method private V()V
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleAudioFocusLossTransientCanDuck soundMuted: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->E(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MediaPlayerAgent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->E(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    if-nez v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->g(Lcom/huawei/openalliance/ad/media/b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/openalliance/ad/media/b;Z)Z

    :cond_2c
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/media/b$36;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/media/b$36;->Code()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/media/b$36$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/media/b$36$1;-><init>(Lcom/huawei/openalliance/ad/media/b$36;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass36.AnonymousClass1 (com.huawei.openalliance.ad.media.b$36$1)
.class Lcom/huawei/openalliance/ad/media/b$36$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b$36;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b$36;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->Code:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->z(Lcom/huawei/openalliance/ad/media/b;)I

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

    invoke-static {v1, v4, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->Code:I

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
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b$36;->Code(Lcom/huawei/openalliance/ad/media/b$36;)V

    goto :goto_43

    :cond_38
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b$36;->V(Lcom/huawei/openalliance/ad/media/b$36;)V

    goto :goto_43

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b$36;->I(Lcom/huawei/openalliance/ad/media/b$36;)V

    :goto_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->V:Lcom/huawei/openalliance/ad/media/b$36;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/media/b$36;->Code:Lcom/huawei/openalliance/ad/media/b;

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b$36$1;->Code:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->b(Lcom/huawei/openalliance/ad/media/b;I)I

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass37 (com.huawei.openalliance.ad.media.b$37)
.class Lcom/huawei/openalliance/ad/media/b$37;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:F

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;F)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$37;->V:Lcom/huawei/openalliance/ad/media/b;

    iput p2, p0, Lcom/huawei/openalliance/ad/media/b$37;->Code:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$37;->V:Lcom/huawei/openalliance/ad/media/b;

    iget v1, p0, Lcom/huawei/openalliance/ad/media/b$37;->Code:F

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;F)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass38 (com.huawei.openalliance.ad.media.b$38)
.class Lcom/huawei/openalliance/ad/media/b$38;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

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

    iget-object v2, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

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

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->I(Lcom/huawei/openalliance/ad/media/b;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v1

    sget-object v2, Lcom/huawei/openalliance/ad/media/e;->V:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v1

    if-eqz v1, :cond_3a

    return v0

    :cond_3a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/media/c;->I(Lcom/huawei/openalliance/ad/media/e;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$38;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result p1

    invoke-static {v1, p1, p2, p3}, Lcom/huawei/openalliance/ad/media/b;->V(Lcom/huawei/openalliance/ad/media/b;III)V

    return v0
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass39 (com.huawei.openalliance.ad.media.b$39)
.class Lcom/huawei/openalliance/ad/media/b$39;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$39;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$39;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;)Lcom/huawei/openalliance/ad/media/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result p1

    if-eqz p1, :cond_1a

    if-gez p2, :cond_f

    const/4 p2, 0x0

    :cond_f
    const/16 p1, 0x64

    if-le p2, p1, :cond_15

    const/16 p2, 0x64

    :cond_15
    iget-object p1, p0, Lcom/huawei/openalliance/ad/media/b$39;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/media/b;->a(Lcom/huawei/openalliance/ad/media/b;I)V

    :cond_1a
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass4 (com.huawei.openalliance.ad.media.b$4)
.class Lcom/huawei/openalliance/ad/media/b$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$4;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$4;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->e(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass40 (com.huawei.openalliance.ad.media.b$40)
.class Lcom/huawei/openalliance/ad/media/b$40;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$40;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$40;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->a(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass41 (com.huawei.openalliance.ad.media.b$41)
.class Lcom/huawei/openalliance/ad/media/b$41;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$41;->V:Lcom/huawei/openalliance/ad/media/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/media/b$41;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$41;->Code:Ljava/lang/String;

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$41;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->b(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_17

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$41;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->a(Lcom/huawei/openalliance/ad/media/b;)V

    return-void

    :cond_17
    :goto_17
    const-string v0, "MediaPlayerAgent"

    const-string v1, "playWhenUrlMatchs - url not match"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass42 (com.huawei.openalliance.ad.media.b$42)
.class Lcom/huawei/openalliance/ad/media/b$42;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$42;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$42;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->c(Lcom/huawei/openalliance/ad/media/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass5 (com.huawei.openalliance.ad.media.b$5)
.class Lcom/huawei/openalliance/ad/media/b$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$5;->V:Lcom/huawei/openalliance/ad/media/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/media/b$5;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$5;->Code:Ljava/lang/String;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$5;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/media/b;->b(Lcom/huawei/openalliance/ad/media/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_16

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$5;->V:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->e(Lcom/huawei/openalliance/ad/media/b;)V

    :cond_16
    :goto_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass6 (com.huawei.openalliance.ad.media.b$6)
.class Lcom/huawei/openalliance/ad/media/b$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:J

.field final synthetic I:Lcom/huawei/openalliance/ad/media/b;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;JI)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$6;->I:Lcom/huawei/openalliance/ad/media/b;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/media/b$6;->Code:J

    iput p4, p0, Lcom/huawei/openalliance/ad/media/b$6;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$6;->I:Lcom/huawei/openalliance/ad/media/b;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/media/b$6;->Code:J

    iget v3, p0, Lcom/huawei/openalliance/ad/media/b$6;->V:I

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;JI)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass7 (com.huawei.openalliance.ad.media.b$7)
.class Lcom/huawei/openalliance/ad/media/b$7;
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
.field final synthetic Code:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$7;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$7;->Code:Lcom/huawei/openalliance/ad/media/b;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/media/b;->f(Lcom/huawei/openalliance/ad/media/b;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/media/b$7;->Code()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass8 (com.huawei.openalliance.ad.media.b$8)
.class Lcom/huawei/openalliance/ad/media/b$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$8;->V:Lcom/huawei/openalliance/ad/media/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/media/b$8;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$8;->V:Lcom/huawei/openalliance/ad/media/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$8;->Code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;Ljava/lang/String;)V
    :try_end_7
    .catch Lcom/huawei/hms/ads/dr; {:try_start_0 .. :try_end_7} :catch_8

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

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "set media file error:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.media.b.AnonymousClass9 (com.huawei.openalliance.ad.media.b$9)
.class Lcom/huawei/openalliance/ad/media/b$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/view/Surface;

.field final synthetic V:Lcom/huawei/openalliance/ad/media/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/media/b;Landroid/view/Surface;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/media/b$9;->V:Lcom/huawei/openalliance/ad/media/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/media/b$9;->Code:Landroid/view/Surface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/media/b$9;->V:Lcom/huawei/openalliance/ad/media/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/media/b$9;->Code:Landroid/view/Surface;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/media/b;->Code(Lcom/huawei/openalliance/ad/media/b;Landroid/view/Surface;)V

    return-void
.end method
