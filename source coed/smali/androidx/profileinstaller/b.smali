###### Class androidx.profileinstaller.b (androidx.profileinstaller.b)
.class public final Landroidx/profileinstaller/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/concurrent/Executor;

.field public final b:Landroidx/profileinstaller/c$c;

.field public final c:[B

.field public final d:Ljava/io/File;

.field public final e:Ljava/lang/String;

.field public f:Z

.field public g:[Lt1/b;

.field public h:[B


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;Ljava/util/concurrent/Executor;Landroidx/profileinstaller/c$c;Ljava/lang/String;Ljava/io/File;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/profileinstaller/b;->f:Z

    iput-object p2, p0, Landroidx/profileinstaller/b;->a:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Landroidx/profileinstaller/b;->b:Landroidx/profileinstaller/c$c;

    iput-object p4, p0, Landroidx/profileinstaller/b;->e:Ljava/lang/String;

    iput-object p5, p0, Landroidx/profileinstaller/b;->d:Ljava/io/File;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x18

    const/4 p3, 0x0

    if-ge p1, p2, :cond_16

    goto :goto_2c

    :cond_16
    const/16 p2, 0x1f

    if-lt p1, p2, :cond_1d

    sget-object p3, Lt1/h;->a:[B

    goto :goto_2c

    :cond_1d
    packed-switch p1, :pswitch_data_30

    goto :goto_2c

    :pswitch_21
    sget-object p3, Lt1/h;->b:[B

    goto :goto_2c

    :pswitch_24
    sget-object p3, Lt1/h;->c:[B

    goto :goto_2c

    :pswitch_27
    sget-object p3, Lt1/h;->d:[B

    goto :goto_2c

    :pswitch_2a
    sget-object p3, Lt1/h;->e:[B

    :goto_2c
    iput-object p3, p0, Landroidx/profileinstaller/b;->c:[B

    return-void

    nop

    :pswitch_data_30
    .packed-switch 0x18
        :pswitch_2a
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_21
        :pswitch_21
    .end packed-switch
.end method


# virtual methods
.method public final a(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    move-result-object p1
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_15

    const-string p2, "compressed"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    :cond_15
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(ILjava/io/Serializable;)V
    .registers 4

    new-instance v0, Lt1/a;

    invoke-direct {v0, p0, p1, p2}, Lt1/a;-><init>(Landroidx/profileinstaller/b;ILjava/lang/Object;)V

    iget-object p1, p0, Landroidx/profileinstaller/b;->a:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class t1.a (t1.a)
.class public final synthetic Lt1/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/profileinstaller/b;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/profileinstaller/b;ILjava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt1/a;->a:Landroidx/profileinstaller/b;

    iput p2, p0, Lt1/a;->b:I

    iput-object p3, p0, Lt1/a;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lt1/a;->c:Ljava/lang/Object;

    iget-object v1, p0, Lt1/a;->a:Landroidx/profileinstaller/b;

    iget-object v1, v1, Landroidx/profileinstaller/b;->b:Landroidx/profileinstaller/c$c;

    iget v2, p0, Lt1/a;->b:I

    invoke-interface {v1, v2, v0}, Landroidx/profileinstaller/c$c;->a(ILjava/lang/Object;)V

    return-void
.end method
