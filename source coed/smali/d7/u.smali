###### Class d7.u (d7.u)
.class public final Ld7/u;
.super Ljava/lang/Object;


# static fields
.field public static e:Ld7/u;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Ld7/u$a;",
            ">;>;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/Object;

.field public d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ld7/u;->a:Landroid/os/Handler;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Ld7/u;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ld7/u;->c:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Ld7/u;->d:I

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Ld7/u$b;

    invoke-direct {v1, p0}, Ld7/u$b;-><init>(Ld7/u;)V

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public static a(Ld7/u;I)V
    .registers 5

    iget-object v0, p0, Ld7/u;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Ld7/u;->d:I

    if-ne v1, p1, :cond_b

    monitor-exit v0

    return-void

    :catchall_9
    move-exception p0

    goto :goto_33

    :cond_b
    iput p1, p0, Ld7/u;->d:I

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_9

    iget-object v0, p0, Ld7/u;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld7/u$a;

    if-eqz v2, :cond_2c

    invoke-interface {v2, p1}, Ld7/u$a;->a(I)V

    goto :goto_14

    :cond_2c
    iget-object v2, p0, Ld7/u;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_32
    return-void

    :goto_33
    :try_start_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_9

    throw p0
.end method


# virtual methods
.method public final b()I
    .registers 3

    iget-object v0, p0, Ld7/u;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Ld7/u;->d:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

###### Class d7.u.a (d7.u$a)
.class public interface abstract Ld7/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

###### Class d7.u.b (d7.u$b)
.class public final Ld7/u$b;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Ld7/u;


# direct methods
.method public constructor <init>(Ld7/u;)V
    .registers 2

    iput-object p1, p0, Ld7/u$b;->a:Ld7/u;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    const-string p2, "connectivity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/ConnectivityManager;

    const/16 v0, 0x1d

    const/4 v1, 0x1

    const/4 v2, 0x5

    const/4 v3, 0x0

    if-nez p2, :cond_10

    goto :goto_44

    :cond_10
    :try_start_10
    invoke-virtual {p2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p2
    :try_end_14
    .catch Ljava/lang/SecurityException; {:try_start_10 .. :try_end_14} :catch_50

    if-eqz p2, :cond_4e

    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v4

    if-nez v4, :cond_1d

    goto :goto_4e

    :cond_1d
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getType()I

    move-result v4

    const/16 v5, 0x9

    const/4 v6, 0x6

    const/4 v7, 0x4

    if-eqz v4, :cond_36

    if-eq v4, v1, :cond_46

    if-eq v4, v7, :cond_36

    if-eq v4, v2, :cond_36

    if-eq v4, v6, :cond_48

    if-eq v4, v5, :cond_34

    const/16 v5, 0x8

    goto :goto_52

    :cond_34
    const/4 v5, 0x7

    goto :goto_52

    :cond_36
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result p2

    packed-switch p2, :pswitch_data_80

    :pswitch_3d
    const/4 v5, 0x6

    goto :goto_52

    :pswitch_3f
    sget p2, Ld7/j0;->a:I

    if-lt p2, v0, :cond_44

    goto :goto_52

    :cond_44
    :goto_44
    const/4 v5, 0x0

    goto :goto_52

    :cond_46
    :pswitch_46
    const/4 v5, 0x2

    goto :goto_52

    :cond_48
    :pswitch_48
    const/4 v5, 0x5

    goto :goto_52

    :pswitch_4a
    const/4 v5, 0x4

    goto :goto_52

    :pswitch_4c
    const/4 v5, 0x3

    goto :goto_52

    :cond_4e
    :goto_4e
    const/4 v5, 0x1

    goto :goto_52

    :catch_50
    nop

    goto :goto_44

    :goto_52
    sget p2, Ld7/j0;->a:I

    iget-object v4, p0, Ld7/u$b;->a:Ld7/u;

    if-lt p2, v0, :cond_7b

    if-ne v5, v2, :cond_7b

    :try_start_5a
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ld7/u$c;

    invoke-direct {v0, v4}, Ld7/u$c;-><init>(Ld7/u;)V

    const/16 v2, 0x1f

    if-ge p2, v2, :cond_72

    invoke-virtual {p1, v0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    goto :goto_77

    :cond_72
    const/high16 p2, 0x100000

    invoke-virtual {p1, v0, p2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :goto_77
    invoke-virtual {p1, v0, v3}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_7a} :catch_7b

    return-void

    :catch_7b
    :cond_7b
    invoke-static {v4, v5}, Ld7/u;->a(Ld7/u;I)V

    return-void

    nop

    :pswitch_data_80
    .packed-switch 0x1
        :pswitch_4c
        :pswitch_4c
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_4a
        :pswitch_48
        :pswitch_4a
        :pswitch_4a
        :pswitch_3d
        :pswitch_4a
        :pswitch_46
        :pswitch_3d
        :pswitch_3f
    .end packed-switch
.end method

###### Class d7.u.c (d7.u$c)
.class public final Ld7/u$c;
.super Landroid/telephony/PhoneStateListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Ld7/u;


# direct methods
.method public constructor <init>(Ld7/u;)V
    .registers 2

    iput-object p1, p0, Ld7/u$c;->a:Ld7/u;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V
    .registers 3

    invoke-virtual {p1}, Landroid/telephony/TelephonyDisplayInfo;->getOverrideNetworkType()I

    move-result p1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_d

    const/4 v0, 0x4

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    if-eqz p1, :cond_13

    const/16 p1, 0xa

    goto :goto_14

    :cond_13
    const/4 p1, 0x5

    :goto_14
    iget-object v0, p0, Ld7/u$c;->a:Ld7/u;

    invoke-static {v0, p1}, Ld7/u;->a(Ld7/u;I)V

    return-void
.end method

.method public final onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 3

    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_9
    const-string v0, "nrState=CONNECTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string v0, "nrState=NOT_RESTRICTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 p1, 0x0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 p1, 0x1

    :goto_1d
    if-eqz p1, :cond_22

    const/16 p1, 0xa

    goto :goto_23

    :cond_22
    const/4 p1, 0x5

    :goto_23
    iget-object v0, p0, Ld7/u$c;->a:Ld7/u;

    invoke-static {v0, p1}, Ld7/u;->a(Ld7/u;I)V

    return-void
.end method
