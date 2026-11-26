###### Class vh.k (vh.k)
.class public final Lvh/k;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/Integer;

.field public static volatile b:Ljava/lang/String;

.field public static c:Landroid/media/AudioManager;

.field public static final d:La0/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Lvh/b0;->a:Lcc/n;

    new-instance v0, La0/a;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, La0/a;-><init>(I)V

    sput-object v0, Lvh/k;->d:La0/a;

    return-void
.end method

.method public static a(ILog/i0;)Z
    .registers 6

    const-string v0, "121"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lkg/g3;->s1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_3a

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v2

    if-lez p0, :cond_1f

    add-int/lit8 v2, v2, 0x2

    goto :goto_21

    :cond_1f
    add-int/lit8 v2, v2, -0x2

    :goto_21
    const/16 p0, 0x64

    invoke-static {p0, v2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Log/i0;->s()V

    return v3

    :cond_3a
    sget-object p1, Lvh/k;->c:Landroid/media/AudioManager;

    if-nez p1, :cond_4a

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    sput-object p1, Lvh/k;->c:Landroid/media/AudioManager;

    :cond_4a
    sget-object p1, Lvh/k;->c:Landroid/media/AudioManager;

    invoke-virtual {p1}, Landroid/media/AudioManager;->isVolumeFixed()Z

    move-result p1

    if-eqz p1, :cond_53

    goto :goto_5a

    :cond_53
    sget-object p1, Lvh/k;->c:Landroid/media/AudioManager;

    const/4 v0, 0x3

    invoke-virtual {p1, v0, p0, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V
    :try_end_59
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_59} :catch_5a

    return v3

    :catch_5a
    :goto_5a
    return v1
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-static {p0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\ufffc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_19
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c()I
    .registers 3

    sget-object v0, Lvh/k;->a:Ljava/lang/Integer;

    if-nez v0, :cond_2a

    :try_start_4
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lvh/k;->a:Ljava/lang/Integer;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1b} :catch_1c

    goto :goto_2a

    :catch_1c
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v0, 0x18d3b70

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lvh/k;->a:Ljava/lang/Integer;

    :cond_2a
    :goto_2a
    sget-object v0, Lvh/k;->a:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static d(Lstudio/scillarium/ottnavigator/b;)Z
    .registers 7

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "/proc/"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_11

    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_11
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    const/4 v2, 0x0

    if-gtz v1, :cond_1a

    :catch_18
    :cond_18
    :goto_18
    move-object v0, v2

    goto :goto_57

    :cond_1a
    :try_start_1a
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/cmdline"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_35} :catch_48
    .catchall {:try_start_1a .. :try_end_35} :catchall_46

    :try_start_35
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3d} :catch_44
    .catchall {:try_start_35 .. :try_end_3d} :catchall_41

    :try_start_3d
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_40} :catch_57

    goto :goto_57

    :catchall_41
    move-exception p0

    move-object v2, v3

    goto :goto_4b

    :catch_44
    nop

    goto :goto_51

    :catchall_46
    move-exception p0

    goto :goto_4b

    :catch_48
    nop

    move-object v3, v2

    goto :goto_51

    :goto_4b
    if-eqz v2, :cond_50

    :try_start_4d
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_50

    :catch_50
    :cond_50
    throw p0

    :goto_51
    if-eqz v3, :cond_18

    :try_start_53
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_56} :catch_18

    goto :goto_18

    :catch_57
    :goto_57
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static e(Log/i0;)Z
    .registers 6

    const-string v0, "121"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lkg/g3;->s1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    const/16 v4, 0x64

    if-eqz v2, :cond_2f

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v2

    if-nez v2, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v4, 0x0

    :goto_20
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Log/i0;->s()V

    return v3

    :cond_2f
    sget-object p0, Lvh/k;->c:Landroid/media/AudioManager;

    if-nez p0, :cond_3f

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    sput-object p0, Lvh/k;->c:Landroid/media/AudioManager;

    :cond_3f
    sget-object p0, Lvh/k;->c:Landroid/media/AudioManager;

    invoke-virtual {p0}, Landroid/media/AudioManager;->isVolumeFixed()Z

    move-result p0

    if-eqz p0, :cond_48

    goto :goto_79

    :cond_48
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    const/4 v2, 0x3

    if-lt p0, v0, :cond_60

    sget-object p0, Lvh/k;->c:Landroid/media/AudioManager;

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result p0

    sget-object v0, Lvh/k;->c:Landroid/media/AudioManager;

    if-eqz p0, :cond_5a

    goto :goto_5c

    :cond_5a
    const/16 v4, -0x64

    :goto_5c
    invoke-virtual {v0, v2, v4, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    return v3

    :cond_60
    sget-object p0, Lvh/k;->c:Landroid/media/AudioManager;

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p0

    if-nez p0, :cond_6a

    const/4 p0, 0x1

    goto :goto_6b

    :cond_6a
    const/4 p0, 0x0

    :goto_6b
    sget-object v0, Lvh/k;->c:Landroid/media/AudioManager;

    if-eqz p0, :cond_74

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p0

    goto :goto_75

    :cond_74
    const/4 p0, 0x0

    :goto_75
    invoke-virtual {v0, v2, p0, v1}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_78
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_78} :catch_79

    return v3

    :catch_79
    :goto_79
    return v1
.end method

.method public static f()Ljava/lang/String;
    .registers 7

    sget-object v0, Lvh/k;->b:Ljava/lang/String;

    if-nez v0, :cond_4d

    const-class v0, Lvh/k;

    monitor-enter v0

    :try_start_7
    sget-object v1, Lkg/g3;->k1:Lkg/g3;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_18

    if-nez v4, :cond_1a

    monitor-exit v0

    goto :goto_48

    :catchall_18
    move-exception v1

    goto :goto_4b

    :cond_1a
    if-nez v3, :cond_47

    :try_start_1c
    sget-object v3, Lvh/k;->d:La0/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lvh/b0;->a:Lcc/n;

    const/4 v3, 0x3

    invoke-static {v2, v3}, Lvh/b0;->c(II)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const-wide v5, 0xbaea00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1, v2}, Lkg/g3$a;->a(Ljava/util/Map;Z)V

    sget-object v1, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v3}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxh/b;->c(Ljava/lang/String;)V
    :try_end_47
    .catchall {:try_start_1c .. :try_end_47} :catchall_18

    :cond_47
    monitor-exit v0

    :goto_48
    sput-object v3, Lvh/k;->b:Ljava/lang/String;

    goto :goto_4d

    :goto_4b
    :try_start_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_18

    throw v1

    :cond_4d
    :goto_4d
    sget-object v0, Lvh/k;->b:Ljava/lang/String;

    return-object v0
.end method
