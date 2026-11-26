###### Class p0.a (p0.a)
.class public final Lp0/a;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_9

    invoke-static {v1}, Lp0/a$a;->a(I)V

    :cond_9
    if-lt v0, v1, :cond_10

    const/16 v2, 0x1f

    invoke-static {v2}, Lp0/a$a;->a(I)V

    :cond_10
    if-lt v0, v1, :cond_17

    const/16 v2, 0x21

    invoke-static {v2}, Lp0/a$a;->a(I)V

    :cond_17
    if-lt v0, v1, :cond_1f

    const v0, 0xf4240

    invoke-static {v0}, Lp0/a$a;->a(I)V

    :cond_1f
    return-void
.end method

.method public static final a()Z
    .registers 9

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-ge v2, v3, :cond_60

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_5f

    sget-object v2, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    const-string v3, "REL"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    goto :goto_5f

    :cond_1a
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "BAKLAVA"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_2b

    move-object v4, v1

    goto :goto_2c

    :cond_2b
    move-object v4, v6

    :goto_2c
    const-string v7, "S"

    invoke-virtual {v7, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_39

    goto :goto_3a

    :cond_39
    move-object v1, v6

    :goto_3a
    if-eqz v4, :cond_49

    if-eqz v1, :cond_49

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lt v2, v1, :cond_5f

    goto :goto_60

    :cond_49
    if-nez v4, :cond_5c

    if-nez v1, :cond_5c

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_5f

    goto :goto_60

    :cond_5c
    if-eqz v4, :cond_5f

    goto :goto_60

    :cond_5f
    :goto_5f
    return v0

    :cond_60
    :goto_60
    const/4 v0, 0x1

    return v0
.end method

###### Class p0.a.C0301a (p0.a$a)
.class public final Lp0/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(I)V
    .registers 1

    invoke-static {p0}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    return-void
.end method
