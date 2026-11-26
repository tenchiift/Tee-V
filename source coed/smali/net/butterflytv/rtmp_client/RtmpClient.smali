###### Class net.butterflytv.rtmp_client.RtmpClient (net.butterflytv.rtmp_client.RtmpClient)
.class public Lnet/butterflytv/rtmp_client/RtmpClient;
.super Ljava/lang/Object;


# instance fields
.field public a:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "rtmp-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private native nativeAlloc()J
.end method

.method private native nativeClose(J)V
.end method

.method private native nativeOpen(Ljava/lang/String;ZJII)I
.end method

.method private native nativeRead([BIIJ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-wide v0, p0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    invoke-direct {p0, v0, v1}, Lnet/butterflytv/rtmp_client/RtmpClient;->nativeClose(J)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/butterflytv/rtmp_client/RtmpClient$a;
        }
    .end annotation

    invoke-direct {p0}, Lnet/butterflytv/rtmp_client/RtmpClient;->nativeAlloc()J

    move-result-wide v3

    iput-wide v3, p0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    const-wide/16 v7, 0x0

    cmp-long v0, v3, v7

    if-eqz v0, :cond_22

    const/16 v5, 0x2710

    const/16 v6, 0x2710

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lnet/butterflytv/rtmp_client/RtmpClient;->nativeOpen(Ljava/lang/String;ZJII)I

    move-result p1

    if-nez p1, :cond_1a

    return-void

    :cond_1a
    iput-wide v7, v0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    new-instance v1, Lnet/butterflytv/rtmp_client/RtmpClient$a;

    invoke-direct {v1, p1}, Lnet/butterflytv/rtmp_client/RtmpClient$a;-><init>(I)V

    throw v1

    :cond_22
    move-object v0, p0

    new-instance p1, Lnet/butterflytv/rtmp_client/RtmpClient$a;

    const/4 v1, -0x2

    invoke-direct {p1, v1}, Lnet/butterflytv/rtmp_client/RtmpClient$a;-><init>(I)V

    throw p1
.end method

.method public final c([BII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/butterflytv/rtmp_client/RtmpClient$a;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    iget-wide v4, p0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lnet/butterflytv/rtmp_client/RtmpClient;->nativeRead([BIIJ)I

    move-result p1

    if-gez p1, :cond_16

    const/4 p2, -0x1

    if-ne p1, p2, :cond_10

    goto :goto_16

    :cond_10
    new-instance p2, Lnet/butterflytv/rtmp_client/RtmpClient$a;

    invoke-direct {p2, p1}, Lnet/butterflytv/rtmp_client/RtmpClient$a;-><init>(I)V

    throw p2

    :cond_16
    :goto_16
    return p1
.end method

###### Class net.butterflytv.rtmp_client.RtmpClient.a (net.butterflytv.rtmp_client.RtmpClient$a)
.class public final Lnet/butterflytv/rtmp_client/RtmpClient$a;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>(I)V
    .registers 3

    const-string v0, "RTMP error: "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method
