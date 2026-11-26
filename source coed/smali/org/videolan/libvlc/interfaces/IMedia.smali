###### Class org.videolan.libvlc.interfaces.IMedia (org.videolan.libvlc.interfaces.IMedia)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IMedia;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/IVLCObject;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/IVLCObject<",
        "Lorg/videolan/libvlc/interfaces/IMedia$Event;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract addOption(Ljava/lang/String;)V
.end method

.method public abstract addSlave(Lorg/videolan/libvlc/interfaces/IMedia$Slave;)V
.end method

.method public abstract clearSlaves()V
.end method

.method public abstract getDuration()J
.end method

.method public abstract getMeta(I)Ljava/lang/String;
.end method

.method public abstract getMeta(IZ)Ljava/lang/String;
.end method

.method public abstract getSlaves()[Lorg/videolan/libvlc/interfaces/IMedia$Slave;
.end method

.method public abstract getState()I
.end method

.method public abstract getStats()Lorg/videolan/libvlc/interfaces/IMedia$Stats;
.end method

.method public abstract getTrack(I)Lorg/videolan/libvlc/interfaces/IMedia$Track;
.end method

.method public abstract getTrackCount()I
.end method

.method public abstract getType()I
.end method

.method public abstract getUri()Landroid/net/Uri;
.end method

.method public abstract isParsed()Z
.end method

.method public abstract parse()Z
.end method

.method public abstract parse(I)Z
.end method

.method public abstract parseAsync()Z
.end method

.method public abstract parseAsync(I)Z
.end method

.method public abstract parseAsync(II)Z
.end method

.method public abstract setDefaultMediaPlayerOptions()V
.end method

.method public abstract setEventListener(Lorg/videolan/libvlc/interfaces/IMedia$EventListener;)V
.end method

.method public abstract setHWDecoderEnabled(ZZ)V
.end method

.method public abstract subItems()Lorg/videolan/libvlc/interfaces/IMediaList;
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.AudioTrack (org.videolan.libvlc.interfaces.IMedia$AudioTrack)
.class public Lorg/videolan/libvlc/interfaces/IMedia$AudioTrack;
.super Lorg/videolan/libvlc/interfaces/IMedia$Track;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioTrack"
.end annotation


# instance fields
.field public final channels:I

.field public final rate:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;II)V
    .registers 23

    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$Track;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    move/from16 p1, p10

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$AudioTrack;->channels:I

    move/from16 p1, p11

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$AudioTrack;->rate:I

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Event (org.videolan.libvlc.interfaces.IMedia$Event)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Event;
.super Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Event"
.end annotation


# static fields
.field public static final DurationChanged:I = 0x2

.field public static final MetaChanged:I = 0x0

.field public static final ParsedChanged:I = 0x3

.field public static final StateChanged:I = 0x5

.field public static final SubItemAdded:I = 0x1

.field public static final SubItemTreeAdded:I = 0x6


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;-><init>(I)V

    return-void
.end method

.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;-><init>(IJ)V

    return-void
.end method


# virtual methods
.method public getMetaId()I
    .registers 3

    iget-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    long-to-int v1, v0

    return v1
.end method

.method public getParsedStatus()I
    .registers 3

    iget-wide v0, p0, Lorg/videolan/libvlc/interfaces/AbstractVLCEvent;->arg1:J

    long-to-int v1, v0

    return v1
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.EventListener (org.videolan.libvlc.interfaces.IMedia$EventListener)
.class public interface abstract Lorg/videolan/libvlc/interfaces/IMedia$EventListener;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "EventListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/videolan/libvlc/interfaces/AbstractVLCEvent$Listener<",
        "Lorg/videolan/libvlc/interfaces/IMedia$Event;",
        ">;"
    }
.end annotation

###### Class org.videolan.libvlc.interfaces.IMedia.Meta (org.videolan.libvlc.interfaces.IMedia$Meta)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Meta;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Meta"
.end annotation


# static fields
.field public static final Actors:I = 0x16

.field public static final Album:I = 0x4

.field public static final AlbumArtist:I = 0x17

.field public static final Artist:I = 0x1

.field public static final ArtworkURL:I = 0xf

.field public static final Copyright:I = 0x3

.field public static final Date:I = 0x8

.field public static final Description:I = 0x6

.field public static final Director:I = 0x12

.field public static final DiscNumber:I = 0x18

.field public static final EncodedBy:I = 0xe

.field public static final Episode:I = 0x14

.field public static final Genre:I = 0x2

.field public static final Language:I = 0xb

.field public static final MAX:I = 0x19

.field public static final NowPlaying:I = 0xc

.field public static final Publisher:I = 0xd

.field public static final Rating:I = 0x7

.field public static final Season:I = 0x13

.field public static final Setting:I = 0x9

.field public static final ShowName:I = 0x15

.field public static final Title:I = 0x0

.field public static final TrackID:I = 0x10

.field public static final TrackNumber:I = 0x5

.field public static final TrackTotal:I = 0x11

.field public static final URL:I = 0xa


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Parse (org.videolan.libvlc.interfaces.IMedia$Parse)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Parse;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Parse"
.end annotation


# static fields
.field public static final DoInteract:I = 0x8

.field public static final FetchLocal:I = 0x2

.field public static final FetchNetwork:I = 0x4

.field public static final ParseLocal:I = 0x0

.field public static final ParseNetwork:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.ParsedStatus (org.videolan.libvlc.interfaces.IMedia$ParsedStatus)
.class public Lorg/videolan/libvlc/interfaces/IMedia$ParsedStatus;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ParsedStatus"
.end annotation


# static fields
.field public static final Done:I = 0x4

.field public static final Failed:I = 0x2

.field public static final Skipped:I = 0x1

.field public static final Timeout:I = 0x3


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Slave (org.videolan.libvlc.interfaces.IMedia$Slave)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Slave;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Slave"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/interfaces/IMedia$Slave$Type;
    }
.end annotation


# instance fields
.field public final priority:I

.field public final type:I

.field public final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->type:I

    iput p2, p0, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->priority:I

    iput-object p3, p0, Lorg/videolan/libvlc/interfaces/IMedia$Slave;->uri:Ljava/lang/String;

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Slave.Type (org.videolan.libvlc.interfaces.IMedia$Slave$Type)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Slave$Type;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final Audio:I = 0x1

.field public static final Subtitle:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.State (org.videolan.libvlc.interfaces.IMedia$State)
.class public Lorg/videolan/libvlc/interfaces/IMedia$State;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "State"
.end annotation


# static fields
.field public static final Ended:I = 0x6

.field public static final Error:I = 0x7

.field public static final MAX:I = 0x8

.field public static final NothingSpecial:I = 0x0

.field public static final Opening:I = 0x1

.field public static final Paused:I = 0x4

.field public static final Playing:I = 0x3

.field public static final Stopped:I = 0x5


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Stats (org.videolan.libvlc.interfaces.IMedia$Stats)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Stats;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Stats"
.end annotation


# instance fields
.field public final decodedAudio:I

.field public final decodedVideo:I

.field public final demuxBitrate:F

.field public final demuxCorrupted:I

.field public final demuxDiscontinuity:I

.field public final demuxReadBytes:I

.field public final displayedPictures:I

.field public final inputBitrate:F

.field public final lostAbuffers:I

.field public final lostPictures:I

.field public final playedAbuffers:I

.field public final readBytes:I

.field public final sendBitrate:F

.field public final sentBytes:I

.field public final sentPackets:I


# direct methods
.method public constructor <init>(IFIFIIIIIIIIIIF)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->readBytes:I

    iput p2, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->inputBitrate:F

    iput p3, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxReadBytes:I

    iput p4, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxBitrate:F

    iput p5, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxCorrupted:I

    iput p6, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->demuxDiscontinuity:I

    iput p7, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->decodedVideo:I

    iput p8, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->decodedAudio:I

    iput p9, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->displayedPictures:I

    iput p10, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->lostPictures:I

    iput p11, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->playedAbuffers:I

    iput p12, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->lostAbuffers:I

    iput p13, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sentPackets:I

    iput p14, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sentBytes:I

    iput p15, p0, Lorg/videolan/libvlc/interfaces/IMedia$Stats;->sendBitrate:F

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.SubtitleTrack (org.videolan.libvlc.interfaces.IMedia$SubtitleTrack)
.class public Lorg/videolan/libvlc/interfaces/IMedia$SubtitleTrack;
.super Lorg/videolan/libvlc/interfaces/IMedia$Track;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SubtitleTrack"
.end annotation


# instance fields
.field public final encoding:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 22

    const/4 v1, 0x2

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$Track;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    move-object/from16 p1, p10

    iput-object p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$SubtitleTrack;->encoding:Ljava/lang/String;

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Track (org.videolan.libvlc.interfaces.IMedia$Track)
.class public abstract Lorg/videolan/libvlc/interfaces/IMedia$Track;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Track"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/interfaces/IMedia$Track$Type;
    }
.end annotation


# instance fields
.field public final bitrate:I

.field public final codec:Ljava/lang/String;

.field public final description:Ljava/lang/String;

.field public final fourcc:I

.field public final id:I

.field public final language:Ljava/lang/String;

.field public final level:I

.field public final originalCodec:Ljava/lang/String;

.field public final profile:I

.field public final type:I


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->type:I

    iput-object p2, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->codec:Ljava/lang/String;

    iput-object p3, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->originalCodec:Ljava/lang/String;

    iput p4, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->fourcc:I

    iput p5, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->id:I

    iput p6, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->profile:I

    iput p7, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->level:I

    iput p8, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->bitrate:I

    iput-object p9, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->language:Ljava/lang/String;

    iput-object p10, p0, Lorg/videolan/libvlc/interfaces/IMedia$Track;->description:Ljava/lang/String;

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Track.Type (org.videolan.libvlc.interfaces.IMedia$Track$Type)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Track$Type;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final Audio:I = 0x0

.field public static final Text:I = 0x2

.field public static final Unknown:I = -0x1

.field public static final Video:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.Type (org.videolan.libvlc.interfaces.IMedia$Type)
.class public Lorg/videolan/libvlc/interfaces/IMedia$Type;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Type"
.end annotation


# static fields
.field public static final Directory:I = 0x2

.field public static final Disc:I = 0x3

.field public static final File:I = 0x1

.field public static final Playlist:I = 0x5

.field public static final Stream:I = 0x4

.field public static final Unknown:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.UnknownTrack (org.videolan.libvlc.interfaces.IMedia$UnknownTrack)
.class public Lorg/videolan/libvlc/interfaces/IMedia$UnknownTrack;
.super Lorg/videolan/libvlc/interfaces/IMedia$Track;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnknownTrack"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V
    .registers 21

    const/4 v1, -0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$Track;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.VideoTrack (org.videolan.libvlc.interfaces.IMedia$VideoTrack)
.class public Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;
.super Lorg/videolan/libvlc/interfaces/IMedia$Track;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "VideoTrack"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Projection;,
        Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Orientation;
    }
.end annotation


# instance fields
.field public final frameRateDen:I

.field public final frameRateNum:I

.field public final height:I

.field public final orientation:I

.field public final projection:I

.field public final sarDen:I

.field public final sarNum:I

.field public final width:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;IIIIIIII)V
    .registers 29

    const/4 v1, 0x1

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lorg/videolan/libvlc/interfaces/IMedia$Track;-><init>(ILjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    move/from16 p1, p10

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->height:I

    move/from16 p1, p11

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->width:I

    move/from16 p1, p12

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarNum:I

    move/from16 p1, p13

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->sarDen:I

    move/from16 p1, p14

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateNum:I

    move/from16 p1, p15

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->frameRateDen:I

    move/from16 p1, p16

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->orientation:I

    move/from16 p1, p17

    iput p1, p0, Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack;->projection:I

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.VideoTrack.Orientation (org.videolan.libvlc.interfaces.IMedia$VideoTrack$Orientation)
.class public final Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Orientation;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Orientation"
.end annotation


# static fields
.field public static final BottomLeft:I = 0x2

.field public static final BottomRight:I = 0x3

.field public static final LeftBottom:I = 0x5

.field public static final LeftTop:I = 0x4

.field public static final RightBottom:I = 0x7

.field public static final RightTop:I = 0x6

.field public static final TopLeft:I = 0x0

.field public static final TopRight:I = 0x1


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class org.videolan.libvlc.interfaces.IMedia.VideoTrack.Projection (org.videolan.libvlc.interfaces.IMedia$VideoTrack$Projection)
.class public final Lorg/videolan/libvlc/interfaces/IMedia$VideoTrack$Projection;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Projection"
.end annotation


# static fields
.field public static final CubemapLayoutStandard:I = 0x100

.field public static final EquiRectangular:I = 0x1

.field public static final Rectangular:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
