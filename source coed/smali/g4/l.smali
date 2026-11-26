###### Class g4.l (g4.l)
.class public final Lg4/l;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$a;


# instance fields
.field public final a:Lrg/c$a;

.field public b:La5/p;

.field public c:La5/s;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La5/s<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La5/l;Lg4/k;JLrg/c$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p5, p0, Lg4/l;->a:Lrg/c$a;

    return-void
.end method


# virtual methods
.method public final i(La5/p$c;)V
    .registers 5

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/util/concurrent/CancellationException;

    invoke-direct {v1}, Ljava/util/concurrent/CancellationException;-><init>()V

    const-string v2, "Load cancelled"

    invoke-direct {v0, v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1, v0}, Lg4/l;->l(La5/p$c;Ljava/io/IOException;)V

    return-void
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 3

    iget-object p1, p0, Lg4/l;->b:La5/p;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, La5/p;->b(Li4/g$a;)V

    iget-object p1, p0, Lg4/l;->a:Lrg/c$a;

    invoke-virtual {p1}, Lrg/c$a;->d()V

    return-void
.end method

.method public final r(La5/p$c;)V
    .registers 6

    iget-object p1, p0, Lg4/l;->b:La5/p;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, La5/p;->b(Li4/g$a;)V

    iget-object p1, p0, Lg4/l;->c:La5/s;

    iget-object p1, p1, La5/s;->d:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object p1, p0, Lg4/l;->a:Lrg/c$a;

    invoke-virtual {p1, v0, v1}, Lrg/c$a;->e(J)V

    return-void
.end method

###### Class g4.l.a (g4.l$a)
.class public final Lg4/l$a;
.super Ljava/lang/Object;

# interfaces
.implements La5/s$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "La5/s$a<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    :try_start_e
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v0, "UTC"

    invoke-static {v0}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    invoke-virtual {p2, p1}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_2c
    .catch Ljava/text/ParseException; {:try_start_e .. :try_end_2c} :catch_2d

    return-object p1

    :catch_2d
    move-exception p1

    new-instance p2, Lc4/b0;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class g4.l.b (g4.l$b)
.class public final Lg4/l$b;
.super Ljava/lang/Object;

# interfaces
.implements La5/s$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "La5/s$a<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance p1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    :try_start_e
    invoke-static {p1}, Lb5/r;->l(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1
    :try_end_16
    .catch Ljava/text/ParseException; {:try_start_e .. :try_end_16} :catch_17

    return-object p1

    :catch_17
    move-exception p1

    new-instance p2, Lc4/b0;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
