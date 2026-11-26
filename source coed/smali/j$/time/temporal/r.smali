###### Class j$.time.temporal.r (j$.time.temporal.r)
.class public abstract Lj$/time/temporal/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lj$/time/format/b;

.field public static final b:Lj$/time/format/b;

.field public static final c:Lj$/time/format/b;

.field public static final d:Lj$/time/format/b;

.field public static final e:Lj$/time/format/b;

.field public static final f:Lj$/time/format/b;

.field public static final g:Lj$/time/format/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->d:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->e:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->f:Lj$/time/format/b;

    new-instance v0, Lj$/time/format/b;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    sput-object v0, Lj$/time/temporal/r;->g:Lj$/time/format/b;

    return-void
.end method

.method public static a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I
    .registers 8

    invoke-interface {p0, p1}, Lj$/time/temporal/n;->k(Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object v0

    iget-wide v1, v0, Lj$/time/temporal/u;->a:J

    const-wide/32 v3, -0x80000000

    cmp-long v5, v1, v3

    if-ltz v5, :cond_46

    iget-wide v1, v0, Lj$/time/temporal/u;->d:J

    const-wide/32 v3, 0x7fffffff

    cmp-long v5, v1, v3

    if-gtz v5, :cond_46

    invoke-interface {p0, p1}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lj$/time/temporal/u;->d(J)Z

    move-result p0

    if-eqz p0, :cond_22

    long-to-int p0, v1

    return p0

    :cond_22
    new-instance p0, Lj$/time/a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid value for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " (valid values "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_46
    new-instance p0, Lj$/time/temporal/t;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid field "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " for get() method, use getLong() instead"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static b(Lj$/time/temporal/m;JLj$/time/temporal/s;)Lj$/time/temporal/m;
    .registers 7

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    if-nez v2, :cond_16

    const-wide p1, 0x7fffffffffffffffL

    invoke-interface {p0, p1, p2, p3}, Lj$/time/temporal/m;->d(JLj$/time/temporal/s;)Lj$/time/temporal/m;

    move-result-object p0

    const-wide/16 p1, 0x1

    :goto_11
    invoke-interface {p0, p1, p2, p3}, Lj$/time/temporal/m;->d(JLj$/time/temporal/s;)Lj$/time/temporal/m;

    move-result-object p0

    return-object p0

    :cond_16
    neg-long p1, p1

    goto :goto_11
.end method

.method public static c(Lj$/time/temporal/n;Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    if-eq p1, v0, :cond_12

    sget-object v0, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    if-eq p1, v0, :cond_12

    sget-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    if-ne p1, v0, :cond_d

    goto :goto_12

    :cond_d
    invoke-virtual {p1, p0}, Lj$/time/format/b;->a(Lj$/time/temporal/n;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Lj$/time/temporal/n;Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 3

    instance-of v0, p1, Lj$/time/temporal/a;

    if-eqz v0, :cond_1b

    invoke-interface {p0, p1}, Lj$/time/temporal/n;->e(Lj$/time/temporal/q;)Z

    move-result p0

    if-eqz p0, :cond_f

    check-cast p1, Lj$/time/temporal/a;

    iget-object p0, p1, Lj$/time/temporal/a;->b:Lj$/time/temporal/u;

    return-object p0

    :cond_f
    new-instance p0, Lj$/time/temporal/t;

    const-string v0, "Unsupported field: "

    invoke-static {v0, p1}, Lj$/time/b;->a(Ljava/lang/String;Lj$/time/temporal/q;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    const-string v0, "field"

    invoke-static {p1, v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-interface {p1, p0}, Lj$/time/temporal/q;->j(Lj$/time/temporal/n;)Lj$/time/temporal/u;

    move-result-object p0

    return-object p0
.end method
