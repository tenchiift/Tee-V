###### Class r3.e (r3.e)
.class public final Lr3/e;
.super Ljava/lang/Object;

# interfaces
.implements Lu9/d;


# static fields
.field public static final a:Lr3/e;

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

    new-instance v0, Lr3/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr3/e;->a:Lr3/e;

    const-string v0, "eventTimeMs"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->b:Lu9/c;

    const-string v0, "eventCode"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->c:Lu9/c;

    const-string v0, "eventUptimeMs"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->d:Lu9/c;

    const-string v0, "sourceExtension"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->e:Lu9/c;

    const-string v0, "sourceExtensionJsonProto3"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->f:Lu9/c;

    const-string v0, "timezoneOffsetSeconds"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->g:Lu9/c;

    const-string v0, "networkConnectionInfo"

    invoke-static {v0}, Lu9/c;->a(Ljava/lang/String;)Lu9/c;

    move-result-object v0

    sput-object v0, Lr3/e;->h:Lu9/c;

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

    check-cast p1, Lr3/q;

    sget-object v0, Lr3/e;->b:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->b()J

    move-result-wide v1

    invoke-interface {p2, v0, v1, v2}, Lu9/e;->b(Lu9/c;J)Lv9/e;

    sget-object v0, Lr3/e;->c:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->a()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/e;->d:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->c()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lv9/e;->b(Lu9/c;J)Lv9/e;

    sget-object v0, Lr3/e;->e:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->e()[B

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/e;->f:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    sget-object v0, Lr3/e;->g:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->g()J

    move-result-wide v1

    invoke-virtual {p2, v0, v1, v2}, Lv9/e;->b(Lu9/c;J)Lv9/e;

    sget-object v0, Lr3/e;->h:Lu9/c;

    invoke-virtual {p1}, Lr3/q;->d()Lr3/s;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lv9/e;->c(Lu9/c;Ljava/lang/Object;)Lv9/e;

    return-void
.end method
