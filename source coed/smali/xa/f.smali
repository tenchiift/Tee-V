###### Class xa.f (xa.f)
.class public final Lxa/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lxa/f;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\ntransports\u0002on\u0007apiCall\u0007onError\u0004onOK\u0003API\tTransport\tTransport\tTransport\tTransport\tTransport\u0007apiCall\u0007onError\u0004onOK\u0010ott-nav.com:8080\u0003api\u0003url\u0007apiCall\u0007onError\u0004onOK\u0006_group\u0000\u0007_method\u0005_post\u00011\u00010\u0007<set-?>\u0003dir\u0003cmp%https://companion.ott-nav.com/api.php\u0003gvn\u001chttps://gavanapp.net/api.php\u0003nvt#https://app.appnovatica.com/api.php\u0003://"

    aput-object v2, v0, v1

    return-void
.end method

.method public static a(J)V
    .registers 3

    sget-object v0, Lxa/f;->a:[Ljava/lang/String;

    invoke-static {p0, p1, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
