###### Class fe.i (fe.i)
.class public final Lfe/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lge/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lge/a;->e:Lge/a;

    sput-object v0, Lfe/i;->a:Lge/a;

    return-void
.end method

.method public static a(Lde/a;Lde/a;Lde/a;)Z
    .registers 9

    invoke-virtual {p1}, Lde/a;->k()I

    move-result v0

    invoke-virtual {p2}, Lde/a;->k()I

    move-result v1

    invoke-virtual {p0}, Lde/a;->k()I

    move-result v2

    iget-object v3, p0, Lde/a;->a:Ljava/lang/String;

    if-le v2, v0, :cond_25

    invoke-virtual {p0, p1}, Lde/a;->m(Lde/a;)Z

    move-result v4

    if-nez v4, :cond_25

    invoke-virtual {p0, v0}, Lde/a;->y(I)Lde/a;

    move-result-object v4

    iget-object v4, v4, Lde/a;->a:Ljava/lang/String;

    iget-object v5, p1, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_25

    goto :goto_59

    :cond_25
    if-gt v2, v0, :cond_34

    invoke-virtual {p1, v2}, Lde/a;->y(I)Lde/a;

    move-result-object p1

    iget-object p1, p1, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_34

    goto :goto_59

    :cond_34
    if-le v2, v1, :cond_4b

    invoke-virtual {p0, p2}, Lde/a;->m(Lde/a;)Z

    move-result p1

    if-nez p1, :cond_4b

    invoke-virtual {p0, v1}, Lde/a;->y(I)Lde/a;

    move-result-object p0

    iget-object p0, p0, Lde/a;->a:Ljava/lang/String;

    iget-object p1, p2, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_4b

    goto :goto_59

    :cond_4b
    if-gt v2, v1, :cond_5b

    invoke-virtual {p2, v2}, Lde/a;->y(I)Lde/a;

    move-result-object p0

    iget-object p0, p0, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_5b

    :goto_59
    const/4 p0, 0x0

    return p0

    :cond_5b
    const/4 p0, 0x1

    return p0
.end method
