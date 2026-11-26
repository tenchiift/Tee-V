###### Class k5.a (k5.a)
.class public final Lk5/a;
.super Lc7/e;


# static fields
.field public static final synthetic g:I


# instance fields
.field public e:Lnet/butterflytv/rtmp_client/RtmpClient;

.field public f:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "goog.exo.rtmp"

    invoke-static {v0}, Lc5/n0;->a(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lc7/e;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 3

    iget-object v0, p0, Lk5/a;->f:Landroid/net/Uri;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iput-object v1, p0, Lk5/a;->f:Landroid/net/Uri;

    invoke-virtual {p0}, Lc7/e;->r()V

    :cond_a
    iget-object v0, p0, Lk5/a;->e:Lnet/butterflytv/rtmp_client/RtmpClient;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lnet/butterflytv/rtmp_client/RtmpClient;->a()V

    iput-object v1, p0, Lk5/a;->e:Lnet/butterflytv/rtmp_client/RtmpClient;

    :cond_13
    return-void
.end method

.method public final getUri()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lk5/a;->f:Landroid/net/Uri;

    return-object v0
.end method

.method public final m(Lc7/l;)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/butterflytv/rtmp_client/RtmpClient$a;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lc7/e;->s(Lc7/l;)V

    new-instance v0, Lnet/butterflytv/rtmp_client/RtmpClient;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lnet/butterflytv/rtmp_client/RtmpClient;->a:J

    iput-object v0, p0, Lk5/a;->e:Lnet/butterflytv/rtmp_client/RtmpClient;

    iget-object v1, p1, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/butterflytv/rtmp_client/RtmpClient;->b(Ljava/lang/String;)V

    iget-object v0, p1, Lc7/l;->a:Landroid/net/Uri;

    iput-object v0, p0, Lk5/a;->f:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lc7/e;->t(Lc7/l;)V

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final read([BII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lk5/a;->e:Lnet/butterflytv/rtmp_client/RtmpClient;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v0, p1, p2, p3}, Lnet/butterflytv/rtmp_client/RtmpClient;->c([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_c

    return p2

    :cond_c
    invoke-virtual {p0, p1}, Lc7/e;->q(I)V

    return p1
.end method
