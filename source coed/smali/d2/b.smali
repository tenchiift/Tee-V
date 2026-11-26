###### Class d2.b (d2.b)
.class public abstract Ld2/b;
.super Ljava/lang/Object;


# static fields
.field public static final b:[Ljava/lang/String;


# instance fields
.field public a:Landroid/content/ContentValues;


# direct methods
.method static constructor <clinit>()V
    .registers 20

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_a

    const-string v2, "season_display_number"

    :goto_8
    move-object v7, v2

    goto :goto_d

    :cond_a
    const-string v2, "season_number"

    goto :goto_8

    :goto_d
    if-lt v0, v1, :cond_13

    const-string v2, "episode_display_number"

    :goto_11
    move-object v8, v2

    goto :goto_16

    :cond_13
    const-string v2, "episode_number"

    goto :goto_11

    :goto_16
    const-string v18, "internal_provider_data"

    const-string v19, "series_id"

    const-string v3, "_id"

    const-string v4, "package_name"

    const-string v5, "title"

    const-string v6, "episode_title"

    const-string v9, "short_description"

    const-string v10, "long_description"

    const-string v11, "poster_art_uri"

    const-string v12, "thumbnail_uri"

    const-string v13, "audio_language"

    const-string v14, "canonical_genre"

    const-string v15, "content_rating"

    const-string v16, "video_width"

    const-string v17, "video_height"

    filled-new-array/range {v3 .. v19}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "internal_provider_flag3"

    const-string v4, "internal_provider_flag4"

    const-string v5, "searchable"

    const-string v6, "internal_provider_flag1"

    const-string v7, "internal_provider_flag2"

    filled-new-array {v5, v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "season_title"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1a

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lt v0, v5, :cond_6c

    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/String;

    aput-object v3, v0, v8

    aput-object v4, v0, v7

    const-string v1, "review_rating"

    const-string v3, "review_rating_style"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v2, v0}, La1/h;->g([Ljava/lang/Object;[[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [Ljava/lang/String;

    goto :goto_8b

    :cond_6c
    if-lt v0, v1, :cond_7c

    new-array v0, v6, [[Ljava/lang/String;

    aput-object v3, v0, v8

    aput-object v4, v0, v7

    invoke-static {v2, v0}, La1/h;->g([Ljava/lang/Object;[[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [Ljava/lang/String;

    goto :goto_8b

    :cond_7c
    const/16 v1, 0x17

    if-lt v0, v1, :cond_8b

    new-array v0, v7, [[Ljava/lang/String;

    aput-object v3, v0, v8

    invoke-static {v2, v0}, La1/h;->g([Ljava/lang/Object;[[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, [Ljava/lang/String;

    :cond_8b
    :goto_8b
    sput-object v2, Ld2/b;->b:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v0}, Landroid/content/ContentValues;->hashCode()I

    move-result v0

    return v0
.end method

###### Class d2.b.a (d2.b$a)
.class public abstract Ld2/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ld2/b$a;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public a:Landroid/content/ContentValues;
