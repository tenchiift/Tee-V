###### Class t0.d (t0.d)
.class public final Lt0/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lt0/d$e;


# direct methods
.method public constructor <init>(Lt0/d$e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/d;->a:Lt0/d$e;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lt0/d;->a:Lt0/d$e;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class t0.d.a (t0.d$a)
.class public final Lt0/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/ContentInfo$Builder;


# direct methods
.method public constructor <init>(Landroid/content/ClipData;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1, p2}, Lt0/c;->a(Landroid/content/ClipData;I)Landroid/view/ContentInfo$Builder;

    move-result-object p1

    iput-object p1, p0, Lt0/d$a;->a:Landroid/view/ContentInfo$Builder;

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;)V
    .registers 3

    iget-object v0, p0, Lt0/d$a;->a:Landroid/view/ContentInfo$Builder;

    invoke-virtual {v0, p1}, Landroid/view/ContentInfo$Builder;->setLinkUri(Landroid/net/Uri;)Landroid/view/ContentInfo$Builder;

    return-void
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lt0/d$a;->a:Landroid/view/ContentInfo$Builder;

    invoke-virtual {v0, p1}, Landroid/view/ContentInfo$Builder;->setFlags(I)Landroid/view/ContentInfo$Builder;

    return-void
.end method

.method public final build()Lt0/d;
    .registers 4

    new-instance v0, Lt0/d;

    new-instance v1, Lt0/d$d;

    iget-object v2, p0, Lt0/d$a;->a:Landroid/view/ContentInfo$Builder;

    invoke-virtual {v2}, Landroid/view/ContentInfo$Builder;->build()Landroid/view/ContentInfo;

    move-result-object v2

    invoke-direct {v1, v2}, Lt0/d$d;-><init>(Landroid/view/ContentInfo;)V

    invoke-direct {v0, v1}, Lt0/d;-><init>(Lt0/d$e;)V

    return-object v0
.end method

.method public final setExtras(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lt0/d$a;->a:Landroid/view/ContentInfo$Builder;

    invoke-virtual {v0, p1}, Landroid/view/ContentInfo$Builder;->setExtras(Landroid/os/Bundle;)Landroid/view/ContentInfo$Builder;

    return-void
.end method

###### Class t0.d.b (t0.d$b)
.class public interface abstract Lt0/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Landroid/net/Uri;)V
.end method

.method public abstract b(I)V
.end method

.method public abstract build()Lt0/d;
.end method

.method public abstract setExtras(Landroid/os/Bundle;)V
.end method

###### Class t0.d.c (t0.d$c)
.class public final Lt0/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Landroid/content/ClipData;

.field public b:I

.field public c:I

.field public d:Landroid/net/Uri;

.field public e:Landroid/os/Bundle;


# virtual methods
.method public final a(Landroid/net/Uri;)V
    .registers 2

    iput-object p1, p0, Lt0/d$c;->d:Landroid/net/Uri;

    return-void
.end method

.method public final b(I)V
    .registers 2

    iput p1, p0, Lt0/d$c;->c:I

    return-void
.end method

.method public final build()Lt0/d;
    .registers 3

    new-instance v0, Lt0/d;

    new-instance v1, Lt0/d$f;

    invoke-direct {v1, p0}, Lt0/d$f;-><init>(Lt0/d$c;)V

    invoke-direct {v0, v1}, Lt0/d;-><init>(Lt0/d$e;)V

    return-object v0
.end method

.method public final setExtras(Landroid/os/Bundle;)V
    .registers 2

    iput-object p1, p0, Lt0/d$c;->e:Landroid/os/Bundle;

    return-void
.end method

###### Class t0.d.C0356d (t0.d$d)
.class public final Lt0/d$d;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/d$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/view/ContentInfo;


# direct methods
.method public constructor <init>(Landroid/view/ContentInfo;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    return-void
.end method


# virtual methods
.method public final a()Landroid/view/ContentInfo;
    .registers 2

    iget-object v0, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    return-object v0
.end method

.method public final b()I
    .registers 2

    iget-object v0, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    invoke-virtual {v0}, Landroid/view/ContentInfo;->getSource()I

    move-result v0

    return v0
.end method

.method public final c()Landroid/content/ClipData;
    .registers 2

    iget-object v0, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    invoke-virtual {v0}, Landroid/view/ContentInfo;->getClip()Landroid/content/ClipData;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContentInfoCompat{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v()I
    .registers 2

    iget-object v0, p0, Lt0/d$d;->a:Landroid/view/ContentInfo;

    invoke-virtual {v0}, Landroid/view/ContentInfo;->getFlags()I

    move-result v0

    return v0
.end method

###### Class t0.d.e (t0.d$e)
.class public interface abstract Lt0/d$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a()Landroid/view/ContentInfo;
.end method

.method public abstract b()I
.end method

.method public abstract c()Landroid/content/ClipData;
.end method

.method public abstract v()I
.end method

###### Class t0.d.f (t0.d$f)
.class public final Lt0/d$f;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/d$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:Landroid/content/ClipData;

.field public final b:I

.field public final c:I

.field public final d:Landroid/net/Uri;

.field public final e:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lt0/d$c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lt0/d$c;->a:Landroid/content/ClipData;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, p0, Lt0/d$f;->a:Landroid/content/ClipData;

    iget v0, p1, Lt0/d$c;->b:I

    if-ltz v0, :cond_58

    const/4 v1, 0x5

    if-gt v0, v1, :cond_4e

    iput v0, p0, Lt0/d$f;->b:I

    iget v0, p1, Lt0/d$c;->c:I

    and-int/lit8 v1, v0, 0x1

    if-ne v1, v0, :cond_24

    iput v0, p0, Lt0/d$f;->c:I

    iget-object v0, p1, Lt0/d$c;->d:Landroid/net/Uri;

    iput-object v0, p0, Lt0/d$f;->d:Landroid/net/Uri;

    iget-object p1, p1, Lt0/d$c;->e:Landroid/os/Bundle;

    iput-object p1, p0, Lt0/d$f;->e:Landroid/os/Bundle;

    return-void

    :cond_24
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Requested flags 0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", but only 0x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " are allowed"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v0, "source is out of range of [0, 5] (too high)"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_58
    new-instance p1, Ljava/lang/IllegalArgumentException;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v0, "source is out of range of [0, 5] (too low)"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a()Landroid/view/ContentInfo;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Lt0/d$f;->b:I

    return v0
.end method

.method public final c()Landroid/content/ClipData;
    .registers 2

    iget-object v0, p0, Lt0/d$f;->a:Landroid/content/ClipData;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ContentInfoCompat{clip="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lt0/d$f;->a:Landroid/content/ClipData;

    invoke-virtual {v1}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lt0/d$f;->b:I

    if-eqz v1, :cond_3c

    const/4 v2, 0x1

    if-eq v1, v2, :cond_39

    const/4 v2, 0x2

    if-eq v1, v2, :cond_36

    const/4 v2, 0x3

    if-eq v1, v2, :cond_33

    const/4 v2, 0x4

    if-eq v1, v2, :cond_30

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2d

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3e

    :cond_2d
    const-string v1, "SOURCE_PROCESS_TEXT"

    goto :goto_3e

    :cond_30
    const-string v1, "SOURCE_AUTOFILL"

    goto :goto_3e

    :cond_33
    const-string v1, "SOURCE_DRAG_AND_DROP"

    goto :goto_3e

    :cond_36
    const-string v1, "SOURCE_INPUT_METHOD"

    goto :goto_3e

    :cond_39
    const-string v1, "SOURCE_CLIPBOARD"

    goto :goto_3e

    :cond_3c
    const-string v1, "SOURCE_APP"

    :goto_3e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lt0/d$f;->c:I

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_4f

    const-string v1, "FLAG_CONVERT_TO_PLAIN_TEXT"

    goto :goto_53

    :cond_4f
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    iget-object v2, p0, Lt0/d$f;->d:Landroid/net/Uri;

    if-nez v2, :cond_5e

    move-object v2, v1

    goto :goto_79

    :cond_5e
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ", hasLinkUri("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_79
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lt0/d$f;->e:Landroid/os/Bundle;

    if-nez v2, :cond_81

    goto :goto_83

    :cond_81
    const-string v1, ", hasExtras"

    :goto_83
    const-string v2, "}"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v()I
    .registers 2

    iget v0, p0, Lt0/d$f;->c:I

    return v0
.end method
