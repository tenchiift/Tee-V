###### Class androidx.profileinstaller.d (androidx.profileinstaller.d)
.class public final Landroidx/profileinstaller/d;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lx/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lx/b<",
            "Landroidx/profileinstaller/d$c;",
            ">;"
        }
    .end annotation
.end field

.field public static final b:Ljava/lang/Object;

.field public static c:Landroidx/profileinstaller/d$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lx/b;

    invoke-direct {v0}, Lx/a;-><init>()V

    sput-object v0, Landroidx/profileinstaller/d;->a:Lx/b;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/profileinstaller/d;->b:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Landroidx/profileinstaller/d;->c:Landroidx/profileinstaller/d$c;

    return-void
.end method

.method public static a(Landroid/content/Context;)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_15

    invoke-static {v0, p0}, Landroidx/profileinstaller/d$a;->a(Landroid/content/pm/PackageManager;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-wide v0, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    return-wide v0

    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-wide v0, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    return-wide v0
.end method

.method public static b()Landroidx/profileinstaller/d$c;
    .registers 4

    new-instance v0, Landroidx/profileinstaller/d$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/profileinstaller/d;->c:Landroidx/profileinstaller/d$c;

    sget-object v1, Landroidx/profileinstaller/d;->a:Lx/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lx/a;->f:Lx/a$a;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3, v0}, Lx/a$a;->b(Lx/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {v1}, Lx/a;->c(Lx/a;)V

    :cond_18
    sget-object v0, Landroidx/profileinstaller/d;->c:Landroidx/profileinstaller/d$c;

    return-object v0
.end method

.method public static c(Landroid/content/Context;Z)V
    .registers 21

    if-nez p1, :cond_8

    sget-object v0, Landroidx/profileinstaller/d;->c:Landroidx/profileinstaller/d$c;

    if-eqz v0, :cond_8

    goto/16 :goto_10a

    :cond_8
    sget-object v1, Landroidx/profileinstaller/d;->b:Ljava/lang/Object;

    monitor-enter v1

    if-nez p1, :cond_16

    :try_start_d
    sget-object v0, Landroidx/profileinstaller/d;->c:Landroidx/profileinstaller/d$c;

    if-eqz v0, :cond_16

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception v0

    goto/16 :goto_10b

    :cond_16
    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_1a
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v6, "dexopt/baseline.prof"

    invoke-virtual {v0, v6}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v6
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_24} :catch_40
    .catchall {:try_start_1a .. :try_end_24} :catchall_13

    :try_start_24
    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_33

    cmp-long v0, v7, v2

    if-lez v0, :cond_2e

    const/4 v0, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    :try_start_2f
    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_40
    .catchall {:try_start_2f .. :try_end_32} :catchall_13

    goto :goto_41

    :catchall_33
    move-exception v0

    move-object v7, v0

    if-eqz v6, :cond_3f

    :try_start_37
    invoke-virtual {v6}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception v0

    :try_start_3c
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3f
    :goto_3f
    throw v7
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_40} :catch_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_13

    :catch_40
    const/4 v0, 0x0

    :goto_41
    :try_start_41
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt v6, v7, :cond_106

    const/16 v7, 0x1e

    if-ne v6, v7, :cond_4d

    goto/16 :goto_106

    :cond_4d
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/io/File;

    const-string v8, "/data/misc/profiles/ref/"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "primary.prof"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_6f

    cmp-long v6, v7, v2

    if-lez v6, :cond_6f

    const/4 v6, 0x1

    goto :goto_70

    :cond_6f
    const/4 v6, 0x0

    :goto_70
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/io/File;

    const-string v11, "/data/misc/profiles/cur/0/"

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v11, "primary.prof"

    invoke-direct {v9, v10, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v15

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9
    :try_end_8a
    .catchall {:try_start_41 .. :try_end_8a} :catchall_13

    if-eqz v9, :cond_92

    cmp-long v9, v15, v2

    if-lez v9, :cond_92

    const/4 v2, 0x1

    goto :goto_93

    :cond_92
    const/4 v2, 0x0

    :goto_93
    :try_start_93
    invoke-static/range {p0 .. p0}, Landroidx/profileinstaller/d;->a(Landroid/content/Context;)J

    move-result-wide v13
    :try_end_97
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_93 .. :try_end_97} :catch_101
    .catchall {:try_start_93 .. :try_end_97} :catchall_13

    :try_start_97
    new-instance v3, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    const-string v10, "profileInstalled"

    invoke-direct {v3, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v9
    :try_end_a6
    .catchall {:try_start_97 .. :try_end_a6} :catchall_13

    if-eqz v9, :cond_b2

    :try_start_a8
    invoke-static {v3}, Landroidx/profileinstaller/d$b;->a(Ljava/io/File;)Landroidx/profileinstaller/d$b;

    move-result-object v9
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_ac} :catch_ad
    .catchall {:try_start_a8 .. :try_end_ac} :catchall_13

    goto :goto_b3

    :catch_ad
    :try_start_ad
    invoke-static {}, Landroidx/profileinstaller/d;->b()Landroidx/profileinstaller/d$c;

    monitor-exit v1

    goto :goto_10a

    :cond_b2
    const/4 v9, 0x0

    :goto_b3
    const/4 v10, 0x2

    if-eqz v9, :cond_c3

    iget-wide v11, v9, Landroidx/profileinstaller/d$b;->c:J

    cmp-long v17, v11, v13

    if-nez v17, :cond_c3

    iget v11, v9, Landroidx/profileinstaller/d$b;->b:I

    if-ne v11, v10, :cond_c1

    goto :goto_c3

    :cond_c1
    move v5, v11

    goto :goto_cf

    :cond_c3
    :goto_c3
    if-nez v0, :cond_c8

    const/high16 v5, 0x50000

    goto :goto_cf

    :cond_c8
    if-eqz v6, :cond_cc

    const/4 v5, 0x1

    goto :goto_cf

    :cond_cc
    if-eqz v2, :cond_cf

    const/4 v5, 0x2

    :cond_cf
    :goto_cf
    if-eqz p1, :cond_d6

    if-eqz v2, :cond_d6

    if-eq v5, v4, :cond_d6

    const/4 v5, 0x2

    :cond_d6
    if-eqz v9, :cond_e8

    iget v0, v9, Landroidx/profileinstaller/d$b;->b:I

    if-ne v0, v10, :cond_e8

    if-ne v5, v4, :cond_e8

    iget-wide v10, v9, Landroidx/profileinstaller/d$b;->d:J

    cmp-long v0, v7, v10

    if-gez v0, :cond_e8

    const/4 v5, 0x3

    const/16 v18, 0x3

    goto :goto_ea

    :cond_e8
    move/from16 v18, v5

    :goto_ea
    new-instance v12, Landroidx/profileinstaller/d$b;

    const/16 v17, 0x1

    invoke-direct/range {v12 .. v18}, Landroidx/profileinstaller/d$b;-><init>(JJII)V

    if-eqz v9, :cond_f9

    invoke-virtual {v9, v12}, Landroidx/profileinstaller/d$b;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_f7
    .catchall {:try_start_ad .. :try_end_f7} :catchall_13

    if-nez v0, :cond_fc

    :cond_f9
    :try_start_f9
    invoke-virtual {v12, v3}, Landroidx/profileinstaller/d$b;->b(Ljava/io/File;)V
    :try_end_fc
    .catch Ljava/io/IOException; {:try_start_f9 .. :try_end_fc} :catch_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_13

    :catch_fc
    :cond_fc
    :try_start_fc
    invoke-static {}, Landroidx/profileinstaller/d;->b()Landroidx/profileinstaller/d$c;

    monitor-exit v1

    goto :goto_10a

    :catch_101
    invoke-static {}, Landroidx/profileinstaller/d;->b()Landroidx/profileinstaller/d$c;

    monitor-exit v1

    goto :goto_10a

    :cond_106
    :goto_106
    invoke-static {}, Landroidx/profileinstaller/d;->b()Landroidx/profileinstaller/d$c;

    monitor-exit v1

    :goto_10a
    return-void

    :goto_10b
    monitor-exit v1
    :try_end_10c
    .catchall {:try_start_fc .. :try_end_10c} :catchall_13

    throw v0
.end method

###### Class androidx.profileinstaller.d.a (androidx.profileinstaller.d$a)
.class public final Landroidx/profileinstaller/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/content/pm/PackageManager;Landroid/content/Context;)Landroid/content/pm/PackageInfo;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$PackageInfoFlags;)Landroid/content/pm/PackageInfo;

    move-result-object p0

    return-object p0
.end method

###### Class androidx.profileinstaller.d.b (androidx.profileinstaller.d$b)
.class public final Landroidx/profileinstaller/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:J

.field public final d:J


# direct methods
.method public constructor <init>(JJII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p5, p0, Landroidx/profileinstaller/d$b;->a:I

    iput p6, p0, Landroidx/profileinstaller/d$b;->b:I

    iput-wide p1, p0, Landroidx/profileinstaller/d$b;->c:J

    iput-wide p3, p0, Landroidx/profileinstaller/d$b;->d:J

    return-void
.end method

.method public static a(Ljava/io/File;)Landroidx/profileinstaller/d$b;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v1, Ljava/io/DataInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_a
    new-instance v2, Landroidx/profileinstaller/d$b;

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readInt()I

    move-result v8

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readLong()J

    move-result-wide v5

    invoke-direct/range {v2 .. v8}, Landroidx/profileinstaller/d$b;-><init>(JJII)V
    :try_end_1f
    .catchall {:try_start_a .. :try_end_1f} :catchall_23

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object v2

    :catchall_23
    move-exception v0

    move-object p0, v0

    :try_start_25
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_2d

    :catchall_29
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2d
    throw p0
.end method


# virtual methods
.method public final b(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/DataOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_d
    iget p1, p0, Landroidx/profileinstaller/d$b;->a:I

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget p1, p0, Landroidx/profileinstaller/d$b;->b:I

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget-wide v1, p0, Landroidx/profileinstaller/d$b;->c:J

    invoke-virtual {v0, v1, v2}, Ljava/io/DataOutputStream;->writeLong(J)V

    iget-wide v1, p0, Landroidx/profileinstaller/d$b;->d:J

    invoke-virtual {v0, v1, v2}, Ljava/io/DataOutputStream;->writeLong(J)V
    :try_end_21
    .catchall {:try_start_d .. :try_end_21} :catchall_25

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_25
    move-exception p1

    :try_start_26
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2e
    throw p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_2b

    instance-of v2, p1, Landroidx/profileinstaller/d$b;

    if-nez v2, :cond_c

    goto :goto_2b

    :cond_c
    check-cast p1, Landroidx/profileinstaller/d$b;

    iget v2, p0, Landroidx/profileinstaller/d$b;->b:I

    iget v3, p1, Landroidx/profileinstaller/d$b;->b:I

    if-ne v2, v3, :cond_2b

    iget-wide v2, p0, Landroidx/profileinstaller/d$b;->c:J

    iget-wide v4, p1, Landroidx/profileinstaller/d$b;->c:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_2b

    iget v2, p0, Landroidx/profileinstaller/d$b;->a:I

    iget v3, p1, Landroidx/profileinstaller/d$b;->a:I

    if-ne v2, v3, :cond_2b

    iget-wide v2, p0, Landroidx/profileinstaller/d$b;->d:J

    iget-wide v4, p1, Landroidx/profileinstaller/d$b;->d:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_2b

    return v0

    :cond_2b
    :goto_2b
    return v1
.end method

.method public final hashCode()I
    .registers 7

    iget v0, p0, Landroidx/profileinstaller/d$b;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-wide v1, p0, Landroidx/profileinstaller/d$b;->c:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget v2, p0, Landroidx/profileinstaller/d$b;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-wide v3, p0, Landroidx/profileinstaller/d$b;->d:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    invoke-static {v4}, Lj$/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

###### Class androidx.profileinstaller.d.c (androidx.profileinstaller.d$c)
.class public final Landroidx/profileinstaller/d$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation
