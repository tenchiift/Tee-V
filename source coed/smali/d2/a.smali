###### Class d2.a (d2.a)
.class public abstract Ld2/a;
.super Ld2/b;


# static fields
.field public static final c:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 28

    const/4 v0, 0x1

    new-array v0, v0, [[Ljava/lang/String;

    const-string v26, "preview_audio_uri"

    const-string v27, "tv_series_item_type"

    const-string v1, "internal_provider_id"

    const-string v2, "preview_video_uri"

    const-string v3, "last_playback_position_millis"

    const-string v4, "duration_millis"

    const-string v5, "intent_uri"

    const-string v6, "transient"

    const-string v7, "type"

    const-string v8, "poster_art_aspect_ratio"

    const-string v9, "poster_thumbnail_aspect_ratio"

    const-string v10, "logo_uri"

    const-string v11, "availability"

    const-string v12, "starting_price"

    const-string v13, "offer_price"

    const-string v14, "release_date"

    const-string v15, "item_count"

    const-string v16, "live"

    const-string v17, "interaction_type"

    const-string v18, "interaction_count"

    const-string v19, "author"

    const-string v20, "browsable"

    const-string v21, "content_id"

    const-string v22, "logo_content_description"

    const-string v23, "genre"

    const-string v24, "start_time_utc_millis"

    const-string v25, "end_time_utc_millis"

    filled-new-array/range {v1 .. v27}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Ld2/b;->b:[Ljava/lang/String;

    invoke-static {v1, v0}, La1/h;->g([Ljava/lang/Object;[[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Ld2/a;->c:[Ljava/lang/String;

    return-void
.end method

###### Class d2.a.AbstractC0209a (d2.a$a)
.class public abstract Ld2/a$a;
.super Ld2/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ld2/a$a;",
        ">",
        "Ld2/b$a<",
        "TT;>;"
    }
.end annotation


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-string v1, "GMT-0"

    invoke-static {v1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    return-void
.end method
