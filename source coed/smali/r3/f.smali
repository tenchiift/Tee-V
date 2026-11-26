###### Class r3.f (r3.f)
.class public final Lr3/f;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/f;

.field public static final b:Lu9/c;

.field public static final c:Lu9/c;

.field public static final d:Lu9/c;

.field public static final e:Lu9/c;

.field public static final f:Lu9/c;

.field public static final g:Lu9/c;

.field public static final h:Lu9/c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr3/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/f;->a:Lr3/f;

    const-string v0, "requestTimeMs"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->b:Lu9/c;

    const-string v0, "requestUptimeMs"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->c:Lu9/c;

    const-string v0, "clientInfo"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->d:Lu9/c;

    const-string v0, "logSource"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->e:Lu9/c;

    const-string v0, "logSourceName"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->f:Lu9/c;

    const-string v0, "logEvent"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->g:Lu9/c;

    const-string v0, "qosTier"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/f;->h:Lu9/c;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Lv9/e;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p1, Lr3/r;

    sget-object v0, Lr3/f;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->f()J

    move-result-wide v1

    invoke-interface {p2, v0, v1, v2}, Lu9/e;->b(Lu9/c;J)Lv9/e;

    sget-object v0, Lr3/f;->c:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->g()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lv9/e;->b(Lu9/c;J)Lv9/e;

    sget-object v0, Lr3/f;->d:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->a()Lr3/p;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/f;->e:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->c()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/f;->f:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/f;->g:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->b()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/f;->h:Lu9/c;

    invoke-virtual {p1}, Lr3/r;->e()Lr3/t;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
