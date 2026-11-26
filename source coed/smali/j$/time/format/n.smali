###### Class j$.time.format.n (j$.time.format.n)
.class public final Lj$/time/format/n;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/time/format/g;


# instance fields
.field public final a:Lj$/time/temporal/q;

.field public final b:Lj$/time/format/w;

.field public final c:Lj$/time/format/c;

.field public volatile d:Lj$/time/format/j;


# direct methods
.method public constructor <init>(Lj$/time/temporal/q;Lj$/time/format/w;Lj$/time/format/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/time/format/n;->a:Lj$/time/temporal/q;

    iput-object p2, p0, Lj$/time/format/n;->b:Lj$/time/format/w;

    iput-object p3, p0, Lj$/time/format/n;->c:Lj$/time/format/c;

    return-void
.end method


# virtual methods
.method public final i(Lj$/time/format/q;Ljava/lang/StringBuilder;)Z
    .registers 8

    iget-object v0, p0, Lj$/time/format/n;->a:Lj$/time/temporal/q;

    invoke-virtual {p1, v0}, Lj$/time/format/q;->a(Lj$/time/temporal/q;)Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    iget-object v1, p1, Lj$/time/format/q;->a:Lj$/time/temporal/n;

    sget-object v2, Lj$/time/temporal/r;->b:Lj$/time/format/b;

    invoke-interface {v1, v2}, Lj$/time/temporal/n;->l(Lj$/time/format/b;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj$/time/chrono/m;

    if-eqz v1, :cond_2e

    sget-object v2, Lj$/time/chrono/t;->c:Lj$/time/chrono/t;

    if-ne v1, v2, :cond_1b

    goto :goto_2e

    :cond_1b
    iget-object v1, p0, Lj$/time/format/n;->c:Lj$/time/format/c;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v0, p0, Lj$/time/format/n;->b:Lj$/time/format/w;

    iget-object v4, p1, Lj$/time/format/q;->b:Lj$/time/format/a;

    iget-object v4, v4, Lj$/time/format/a;->b:Ljava/util/Locale;

    iget-object v1, v1, Lj$/time/format/c;->a:Lj$/time/format/s;

    invoke-virtual {v1, v2, v3, v0}, Lj$/time/format/s;->a(JLj$/time/format/w;)Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    :cond_2e
    :goto_2e
    iget-object v1, p0, Lj$/time/format/n;->c:Lj$/time/format/c;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v0, p0, Lj$/time/format/n;->b:Lj$/time/format/w;

    iget-object v4, p1, Lj$/time/format/q;->b:Lj$/time/format/a;

    iget-object v4, v4, Lj$/time/format/a;->b:Ljava/util/Locale;

    iget-object v1, v1, Lj$/time/format/c;->a:Lj$/time/format/s;

    invoke-virtual {v1, v2, v3, v0}, Lj$/time/format/s;->a(JLj$/time/format/w;)Ljava/lang/String;

    move-result-object v0

    :goto_40
    const/4 v1, 0x1

    if-nez v0, :cond_5b

    iget-object v0, p0, Lj$/time/format/n;->d:Lj$/time/format/j;

    if-nez v0, :cond_54

    new-instance v0, Lj$/time/format/j;

    iget-object v2, p0, Lj$/time/format/n;->a:Lj$/time/temporal/q;

    const/16 v3, 0x13

    sget-object v4, Lj$/time/format/v;->NORMAL:Lj$/time/format/v;

    invoke-direct {v0, v2, v1, v3, v4}, Lj$/time/format/j;-><init>(Lj$/time/temporal/q;IILj$/time/format/v;)V

    iput-object v0, p0, Lj$/time/format/n;->d:Lj$/time/format/j;

    :cond_54
    iget-object v0, p0, Lj$/time/format/n;->d:Lj$/time/format/j;

    invoke-virtual {v0, p1, p2}, Lj$/time/format/j;->i(Lj$/time/format/q;Ljava/lang/StringBuilder;)Z

    move-result p1

    return p1

    :cond_5b
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    sget-object v0, Lj$/time/format/w;->FULL:Lj$/time/format/w;

    const-string v1, ")"

    const-string v2, "Text("

    iget-object v3, p0, Lj$/time/format/n;->a:Lj$/time/temporal/q;

    iget-object v4, p0, Lj$/time/format/n;->b:Lj$/time/format/w;

    if-ne v4, v0, :cond_1c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
