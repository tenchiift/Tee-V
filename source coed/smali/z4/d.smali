###### Class z4.d (z4.d)
.class public final Lz4/d;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/f;


# instance fields
.field public final a:Lz4/c;

.field public final b:Lb5/m;

.field public final c:Lz4/b$b;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lz4/c;

    invoke-direct {v0}, Lz4/c;-><init>()V

    iput-object v0, p0, Lz4/d;->a:Lz4/c;

    new-instance v0, Lb5/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lz4/d;->b:Lb5/m;

    new-instance v0, Lz4/b$b;

    invoke-direct {v0}, Lz4/b$b;-><init>()V

    iput-object v0, p0, Lz4/d;->c:Lz4/b$b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "text/vtt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final b(I[B)Lu4/e;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    iget-object v0, p0, Lz4/d;->b:Lb5/m;

    invoke-virtual {v0, p1, p2}, Lb5/m;->u(I[B)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lb5/m;->w(I)V

    iget-object p2, p0, Lz4/d;->c:Lz4/b$b;

    invoke-virtual {p2}, Lz4/b$b;->b()V

    invoke-static {v0}, Lz4/e;->c(Lb5/m;)V

    :goto_11
    invoke-virtual {v0}, Lb5/m;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_11

    :cond_1c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_21
    iget-object v2, p0, Lz4/d;->a:Lz4/c;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_26
    invoke-static {v0}, Lz4/c;->b(Lb5/m;)Ljava/util/regex/Matcher;

    move-result-object v3

    if-eqz v3, :cond_98

    iget-object v4, v2, Lz4/c;->a:Ljava/lang/StringBuilder;

    const/4 v5, 0x1

    :try_start_2f
    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lz4/e;->b(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p2, Lz4/b$b;->a:J

    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lz4/e;->b(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, p2, Lz4/b$b;->b:J
    :try_end_44
    .catch Ljava/lang/NumberFormatException; {:try_start_2f .. :try_end_44} :catch_80

    const/4 v2, 0x3

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p2}, Lz4/c;->c(Ljava/lang/String;Lz4/b$b;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    :goto_4f
    invoke-virtual {v0}, Lb5/m;->f()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6e

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6e

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_66

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_66
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    :cond_6e
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p2}, Lz4/c;->d(Ljava/lang/String;Lz4/b$b;)V

    invoke-virtual {p2}, Lz4/b$b;->a()Lz4/b;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2}, Lz4/b$b;->b()V

    goto :goto_21

    :catch_80
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Skipping cue with bad header: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WebvttCueParser"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    :cond_98
    new-instance p1, Lz4/f;

    invoke-direct {p1, v1}, Lz4/f;-><init>(Ljava/util/ArrayList;)V

    return-object p1
.end method
