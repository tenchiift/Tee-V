###### Class j$.time.format.p (j$.time.format.p)
.class public final Lj$/time/format/p;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/temporal/n;


# instance fields
.field public final synthetic a:Lj$/time/chrono/b;

.field public final synthetic b:Lj$/time/Instant;

.field public final synthetic c:Lj$/time/chrono/m;

.field public final synthetic d:Lj$/time/ZoneId;


# direct methods
.method public constructor <init>(Lj$/time/chrono/b;Lj$/time/Instant;Lj$/time/chrono/m;Lj$/time/ZoneId;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/format/p;->a:Lj$/time/chrono/b;

    iput-object p2, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    iput-object p3, p0, Lj$/time/format/p;->c:Lj$/time/chrono/m;

    iput-object p4, p0, Lj$/time/format/p;->d:Lj$/time/ZoneId;

    return-void
.end method


# virtual methods
.method public final e(Lj$/time/temporal/q;)Z
    .registers 4

    iget-object v0, p0, Lj$/time/format/p;->a:Lj$/time/chrono/b;

    if-eqz v0, :cond_f

    invoke-interface {p1}, Lj$/time/temporal/q;->isDateBased()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0, p1}, Lj$/time/chrono/b;->e(Lj$/time/temporal/q;)Z

    move-result p1

    return p1

    :cond_f
    iget-object v0, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    invoke-virtual {v0, p1}, Lj$/time/Instant;->e(Lj$/time/temporal/q;)Z

    move-result p1

    return p1
.end method

.method public final synthetic i(Lj$/time/temporal/q;)I
    .registers 2

    invoke-static {p0, p1}, Lj$/time/temporal/r;->a(Lj$/time/temporal/n;Lj$/time/temporal/q;)I

    move-result p1

    return p1
.end method

.method public final k(Lj$/time/temporal/q;)Lj$/time/temporal/u;
    .registers 4

    iget-object v0, p0, Lj$/time/format/p;->a:Lj$/time/chrono/b;

    if-eqz v0, :cond_f

    invoke-interface {p1}, Lj$/time/temporal/q;->isDateBased()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0, p1}, Lj$/time/temporal/n;->k(Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1

    :cond_f
    iget-object v0, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    invoke-static {v0, p1}, Lj$/time/temporal/r;->d(Lj$/time/temporal/n;Lj$/time/temporal/q;)Lj$/time/temporal/u;

    move-result-object p1

    return-object p1
.end method

.method public final l(Lj$/time/format/b;)Ljava/lang/Object;
    .registers 3

    sget-object v0, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    if-ne p1, v0, :cond_7

    iget-object p1, p0, Lj$/time/format/p;->c:Lj$/time/chrono/m;

    return-object p1

    :cond_7
    sget-object v0, Lj$/time/temporal/r;->a:Lj$/time/format/b;

    if-ne p1, v0, :cond_e

    iget-object p1, p0, Lj$/time/format/p;->d:Lj$/time/ZoneId;

    return-object p1

    :cond_e
    sget-object v0, Lj$/time/temporal/r;->c:Lj$/time/format/b;

    if-ne p1, v0, :cond_19

    iget-object v0, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    invoke-virtual {v0, p1}, Lj$/time/Instant;->l(Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_19
    invoke-virtual {p1, p0}, Lj$/time/format/b;->a(Lj$/time/temporal/n;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    const-string v0, ""

    iget-object v1, p0, Lj$/time/format/p;->c:Lj$/time/chrono/m;

    if-eqz v1, :cond_15

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " with chronology "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_15
    move-object v1, v0

    :goto_16
    iget-object v2, p0, Lj$/time/format/p;->d:Lj$/time/ZoneId;

    if-eqz v2, :cond_28

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, " with zone "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w(Lj$/time/temporal/q;)J
    .registers 4

    iget-object v0, p0, Lj$/time/format/p;->a:Lj$/time/chrono/b;

    if-eqz v0, :cond_f

    invoke-interface {p1}, Lj$/time/temporal/q;->isDateBased()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0, p1}, Lj$/time/temporal/n;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0

    :cond_f
    iget-object v0, p0, Lj$/time/format/p;->b:Lj$/time/Instant;

    invoke-virtual {v0, p1}, Lj$/time/Instant;->w(Lj$/time/temporal/q;)J

    move-result-wide v0

    return-wide v0
.end method
