###### Class a3.a (a3.a)
.class public interface abstract La3/a;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(Ljava/lang/String;)La3/g$a;
.end method

.method public abstract b(Ljava/lang/String;)La3/g$b;
.end method

.method public abstract clear()V
.end method

.method public abstract getFileSystem()Lvd/l;
.end method

###### Class a3.a.C0003a (a3.a$a)
.class public final La3/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Lvd/z;

.field public final b:Lvd/t;

.field public c:D

.field public final d:J

.field public final e:J

.field public final f:Lgd/b;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lvd/l;->a:Lvd/t;

    iput-object v0, p0, La3/a$a;->b:Lvd/t;

    const-wide v0, 0x3f947ae147ae147bL    # 0.02

    iput-wide v0, p0, La3/a$a;->c:D

    const-wide/32 v0, 0xa00000

    iput-wide v0, p0, La3/a$a;->d:J

    const-wide/32 v0, 0xfa00000

    iput-wide v0, p0, La3/a$a;->e:J

    sget-object v0, Lzc/r0;->b:Lgd/b;

    iput-object v0, p0, La3/a$a;->f:Lgd/b;

    return-void
.end method


# virtual methods
.method public final a()La3/g;
    .registers 12

    iget-object v4, p0, La3/a$a;->a:Lvd/z;

    if-eqz v4, :cond_47

    iget-wide v0, p0, La3/a$a;->c:D

    const-wide/16 v2, 0x0

    cmpl-double v5, v0, v2

    if-lez v5, :cond_3a

    :try_start_c
    invoke-virtual {v4}, Lvd/z;->toFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/os/StatFs;

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, La3/a$a;->c:D

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v5

    long-to-double v5, v5

    mul-double v2, v2, v5

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v0

    long-to-double v0, v0

    mul-double v2, v2, v0

    double-to-long v5, v2

    iget-wide v7, p0, La3/a$a;->d:J

    iget-wide v9, p0, La3/a$a;->e:J

    invoke-static/range {v5 .. v10}, Luc/j;->r(JJJ)J

    move-result-wide v0
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_35} :catch_36

    goto :goto_38

    :catch_36
    iget-wide v0, p0, La3/a$a;->d:J

    :goto_38
    move-wide v1, v0

    goto :goto_3d

    :cond_3a
    const-wide/16 v0, 0x0

    goto :goto_38

    :goto_3d
    new-instance v0, La3/g;

    iget-object v3, p0, La3/a$a;->b:Lvd/t;

    iget-object v5, p0, La3/a$a;->f:Lgd/b;

    invoke-direct/range {v0 .. v5}, La3/g;-><init>(JLvd/l;Lvd/z;Lzc/y;)V

    return-object v0

    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "directory == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class a3.a.b (a3.a$b)
.class public interface abstract La3/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract H()La3/g$a;
.end method

.method public abstract getData()Lvd/z;
.end method

.method public abstract n()Lvd/z;
.end method
