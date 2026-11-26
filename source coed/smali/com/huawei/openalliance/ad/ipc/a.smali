###### Class com.huawei.openalliance.ad.ipc.a (com.huawei.openalliance.ad.ipc.a)
.class public Lcom/huawei/openalliance/ad/ipc/a;
.super Ljava/lang/Object;


# static fields
.field private static final Code:I = 0xea60

.field private static final I:Ljava/lang/String; = "Monitor"

.field private static final V:Ljava/lang/String; = "unbindTask"


# instance fields
.field private final B:Ljava/lang/String;

.field private C:I

.field private F:Landroid/content/Context;

.field private S:Ljava/lang/String;

.field private Z:Lcom/huawei/openalliance/ad/ipc/a$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/a$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unbindTask"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->B:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/a;->F:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ipc/a;->S:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ipc/a;->Z:Lcom/huawei/openalliance/ad/ipc/a$a;

    return-void
.end method

.method private B()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->F:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.huawei.intelligent"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x0

    return v0

    :cond_10
    const v0, 0xea60

    return v0
.end method

.method private C()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/a;->Z()Ljava/lang/String;

    move-result-object v0

    const-string v1, "unbindService"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->Z:Lcom/huawei/openalliance/ad/ipc/a$a;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ipc/a$a;->Code()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Monitor"

    const-string v2, "unbindService err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/a;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/a;->C()V

    return-void
.end method

.method private Z()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Monitor_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/a;->S:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public Code()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->F:Landroid/content/Context;

    return-object v0
.end method

.method public declared-synchronized I()V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    const/4 v2, 0x0

    if-gez v0, :cond_f

    iput v2, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    goto :goto_f

    :catchall_d
    move-exception v0

    goto :goto_37

    :cond_f
    :goto_f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/a;->Z()Ljava/lang/String;

    move-result-object v0

    const-string v3, "dec count: %d"

    iget v4, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v2

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    if-gtz v0, :cond_35

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/a$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ipc/a$1;-><init>(Lcom/huawei/openalliance/ad/ipc/a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/a;->B:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/a;->B()I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_d

    :cond_35
    monitor-exit p0

    return-void

    :goto_37
    :try_start_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_d

    throw v0
.end method

.method public declared-synchronized V()V
    .registers 4

    const-string v0, "inc count: "

    monitor-enter p0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/a;->B:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/a;->Z()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ipc/a;->C:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_25

    monitor-exit p0

    return-void

    :catchall_25
    move-exception v0

    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw v0
.end method

###### Class com.huawei.openalliance.ad.ipc.a.AnonymousClass1 (com.huawei.openalliance.ad.ipc.a$1)
.class Lcom/huawei/openalliance/ad/ipc/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/a$1;->Code:Lcom/huawei/openalliance/ad/ipc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/a$1;->Code:Lcom/huawei/openalliance/ad/ipc/a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/a;->Code(Lcom/huawei/openalliance/ad/ipc/a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.a.InterfaceC0144a (com.huawei.openalliance.ad.ipc.a$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ipc/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method
