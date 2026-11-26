###### Class p0.f (p0.f)
.class public final Lp0/f;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lp0/f;


# instance fields
.field public final a:Lp0/h;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/util/Locale;

    invoke-static {v0}, Lp0/f;->a([Ljava/util/Locale;)Lp0/f;

    move-result-object v0

    sput-object v0, Lp0/f;->b:Lp0/f;

    return-void
.end method

.method public constructor <init>(Lp0/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp0/f;->a:Lp0/h;

    return-void
.end method

.method public static varargs a([Ljava/util/Locale;)Lp0/f;
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_15

    invoke-static {p0}, Lp0/f$b;->a([Ljava/util/Locale;)Landroid/os/LocaleList;

    move-result-object p0

    new-instance v0, Lp0/f;

    new-instance v1, Lp0/i;

    invoke-direct {v1, p0}, Lp0/i;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, v1}, Lp0/f;-><init>(Lp0/h;)V

    return-object v0

    :cond_15
    new-instance v0, Lp0/f;

    new-instance v1, Lp0/g;

    invoke-direct {v1, p0}, Lp0/g;-><init>([Ljava/util/Locale;)V

    invoke-direct {v0, v1}, Lp0/f;-><init>(Lp0/h;)V

    return-object v0
.end method

.method public static b(Ljava/lang/String;)Lp0/f;
    .registers 6

    if-eqz p0, :cond_28

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_28

    :cond_9
    const-string v0, ","

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    new-array v1, v0, [Ljava/util/Locale;

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v0, :cond_23

    aget-object v3, p0, v2

    sget v4, Lp0/f$a;->a:I

    invoke-static {v3}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_23
    invoke-static {v1}, Lp0/f;->a([Ljava/util/Locale;)Lp0/f;

    move-result-object p0

    return-object p0

    :cond_28
    :goto_28
    sget-object p0, Lp0/f;->b:Lp0/f;

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lp0/f;

    if-eqz v0, :cond_12

    check-cast p1, Lp0/f;

    iget-object p1, p1, Lp0/f;->a:Lp0/h;

    iget-object v0, p0, Lp0/f;->a:Lp0/h;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lp0/f;->a:Lp0/h;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lp0/f;->a:Lp0/h;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class p0.f.a (p0.f$a)
.class public final Lp0/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/Locale;

    const-string v1, "en"

    const-string v2, "XA"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/Locale;

    const-string v1, "ar"

    const-string v2, "XB"

    invoke-direct {v0, v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class p0.f.b (p0.f$b)
.class public final Lp0/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static varargs a([Ljava/util/Locale;)Landroid/os/LocaleList;
    .registers 2

    new-instance v0, Landroid/os/LocaleList;

    invoke-direct {v0, p0}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    return-object v0
.end method
