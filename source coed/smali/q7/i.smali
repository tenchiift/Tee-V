###### Class q7.i (q7.i)
.class public final Lq7/i;
.super Ljava/lang/Object;


# static fields
.field public static a:Lq7/i;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method public static a(Landroid/content/Context;)V
    .registers 3

    invoke-static {p0}, Lt7/g;->f(Ljava/lang/Object;)V

    const-class v0, Lq7/i;

    monitor-enter v0

    :try_start_6
    sget-object v1, Lq7/i;->a:Lq7/i;

    if-nez v1, :cond_1a

    invoke-static {p0}, Lq7/v;->a(Landroid/content/Context;)V

    new-instance v1, Lq7/i;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    sput-object v1, Lq7/i;->a:Lq7/i;

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_1c

    :cond_1a
    :goto_1a
    monitor-exit v0

    return-void

    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_18

    throw p0
.end method

.method public static final b(Landroid/content/pm/PackageInfo;)Z
    .registers 5

    if-eqz p0, :cond_3d

    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v0, :cond_3d

    sget-object v0, Lq7/u;->a:[Lq7/r;

    iget-object v1, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v2, 0x0

    if-nez v1, :cond_e

    goto :goto_39

    :cond_e
    array-length v1, v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1a

    const-string p0, "GoogleSignatureVerifier"

    const-string v0, "Package has more than one signature."

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    :cond_1a
    new-instance v1, Lq7/s;

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    const/4 v3, 0x0

    aget-object p0, p0, v3

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-direct {v1, p0}, Lq7/s;-><init>([B)V

    :goto_28
    array-length p0, v0

    if-ge v3, p0, :cond_39

    aget-object p0, v0, v3

    invoke-virtual {p0, v1}, Lq7/r;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_36

    aget-object v2, v0, v3

    goto :goto_39

    :cond_36
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_39
    :goto_39
    if-eqz v2, :cond_3d

    const/4 p0, 0x1

    return p0

    :cond_3d
    const/4 p0, 0x0

    return p0
.end method
