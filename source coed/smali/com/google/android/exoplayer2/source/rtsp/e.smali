###### Class com.google.android.exoplayer2.source.rtsp.e (com.google.android.exoplayer2.source.rtsp.e)
.class public final Lcom/google/android/exoplayer2/source/rtsp/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lq9/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/s<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/e$a;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/source/rtsp/e$a;-><init>()V

    new-instance v1, Lcom/google/android/exoplayer2/source/rtsp/e;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/source/rtsp/e;-><init>(Lcom/google/android/exoplayer2/source/rtsp/e$a;)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/e$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a:Lq9/s$a;

    invoke-virtual {p1}, Lq9/s$a;->a()Lq9/s;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "Accept"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    return-object v0

    :cond_9
    const-string v0, "Allow"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-object v0

    :cond_12
    const-string v0, "Authorization"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    return-object v0

    :cond_1b
    const-string v0, "Bandwidth"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_24

    return-object v0

    :cond_24
    const-string v0, "Blocksize"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2d

    return-object v0

    :cond_2d
    const-string v0, "Cache-Control"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    return-object v0

    :cond_36
    const-string v0, "Connection"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3f

    return-object v0

    :cond_3f
    const-string v0, "Content-Base"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_48

    return-object v0

    :cond_48
    const-string v0, "Content-Encoding"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_51

    return-object v0

    :cond_51
    const-string v0, "Content-Language"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5a

    return-object v0

    :cond_5a
    const-string v0, "Content-Length"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_63

    return-object v0

    :cond_63
    const-string v0, "Content-Location"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6c

    return-object v0

    :cond_6c
    const-string v0, "Content-Type"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_75

    return-object v0

    :cond_75
    const-string v0, "CSeq"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7e

    return-object v0

    :cond_7e
    const-string v0, "Date"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_87

    return-object v0

    :cond_87
    const-string v0, "Expires"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_90

    return-object v0

    :cond_90
    const-string v0, "Proxy-Authenticate"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_99

    return-object v0

    :cond_99
    const-string v0, "Proxy-Require"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a2

    return-object v0

    :cond_a2
    const-string v0, "Public"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ab

    return-object v0

    :cond_ab
    const-string v0, "Range"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b4

    return-object v0

    :cond_b4
    const-string v0, "RTP-Info"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_bd

    return-object v0

    :cond_bd
    const-string v0, "RTCP-Interval"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c6

    return-object v0

    :cond_c6
    const-string v0, "Scale"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cf

    return-object v0

    :cond_cf
    const-string v0, "Session"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d8

    return-object v0

    :cond_d8
    const-string v0, "Speed"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e1

    return-object v0

    :cond_e1
    const-string v0, "Supported"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ea

    return-object v0

    :cond_ea
    const-string v0, "Timestamp"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f3

    return-object v0

    :cond_f3
    const-string v0, "Transport"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fc

    return-object v0

    :cond_fc
    const-string v0, "User-Agent"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_105

    return-object v0

    :cond_105
    const-string v0, "Via"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10e

    return-object v0

    :cond_10e
    const-string v0, "WWW-Authenticate"

    invoke-static {p0, v0}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_117

    return-object v0

    :cond_117
    return-object p0
.end method


# virtual methods
.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    invoke-static {p1}, Lcom/google/android/exoplayer2/source/rtsp/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lq9/s;->b(Ljava/lang/String;)Lq9/r;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 p1, 0x0

    return-object p1

    :cond_12
    invoke-static {p1}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lcom/google/android/exoplayer2/source/rtsp/e;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/e;

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    invoke-virtual {v0, p1}, Lq9/g;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/e;->a:Lq9/s;

    invoke-virtual {v0}, Lq9/g;->hashCode()I

    move-result v0

    return v0
.end method

###### Class com.google.android.exoplayer2.source.rtsp.e.a (com.google.android.exoplayer2.source.rtsp.e$a)
.class public final Lcom/google/android/exoplayer2/source/rtsp/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lq9/s$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/s$a<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lq9/s$a;

    invoke-direct {v0}, Lq9/s$a;-><init>()V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a:Lq9/s$a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/exoplayer2/source/rtsp/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/e$a;->a:Lq9/s$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, v0, Lq9/u$a;->a:Lq9/l;

    invoke-virtual {v0, p1}, Lq9/l;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    if-nez v1, :cond_26

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1, v1}, Lq9/l;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    invoke-interface {v1, p2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method
