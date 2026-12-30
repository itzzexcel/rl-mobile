.class public final Lradiant/DiscordPresence;
.super Landroid/media/session/MediaController$Callback;
.source "DiscordPresence.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final APPLICATION_ID:J = 0x1605118409020050L

.field private static final DEBOUNCE_MS:J = 0x12cL

.field private static final LISTENING:I = 0x2

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_PLAYLISTS:I = 0xc8

.field private static final MAX_TEXT:I = 0x7f

.field private static final PAUSED_ICON:Ljava/lang/String; = "paused-icon"

.field private static final RECHECK_MS:J = 0x9c4L

.field private static final STATUS_NAME:I = 0x0

.field private static final TAG:Ljava/lang/String; = "RLDiscord"

.field private static final TOLERANCE_MS:J = 0x5dcL

.field private static instance:Lradiant/DiscordPresence;


# instance fields
.field private final controller:Landroid/media/session/MediaController;

.field private played:Z

.field private final queue:Lzh/e;

.field private recheck:Z

.field private final rpc:Lradiant/DiscordRpc;

.field private sentKey:Ljava/lang/String;

.field private sentStart:J

.field private final showArtist:Z

.field private final showPaused:Z

.field private final showPlaylist:Z

.field private final text:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$mschedule(Lradiant/DiscordPresence;)V
    .registers 1

    invoke-direct {p0}, Lradiant/DiscordPresence;->schedule()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetinstance()Lradiant/DiscordPresence;
    .registers 1

    sget-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;Lzh/e;Ljava/lang/String;ZZZ)V
    .registers 10

    .line 63
    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    .line 64
    new-instance v0, Landroid/media/session/MediaController;

    invoke-direct {v0, p1, p2}, Landroid/media/session/MediaController;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V

    iput-object v0, p0, Lradiant/DiscordPresence;->controller:Landroid/media/session/MediaController;

    .line 65
    iput-object p3, p0, Lradiant/DiscordPresence;->queue:Lzh/e;

    .line 66
    new-instance p2, Lradiant/DiscordRpc;

    const-wide v0, 0x1605118409020050L    # 1.343955576903517E-202

    invoke-direct {p2, p1, v0, v1}, Lradiant/DiscordRpc;-><init>(Landroid/content/Context;J)V

    iput-object p2, p0, Lradiant/DiscordPresence;->rpc:Lradiant/DiscordRpc;

    .line 67
    iput-object p4, p0, Lradiant/DiscordPresence;->text:Ljava/lang/String;

    .line 68
    iput-boolean p5, p0, Lradiant/DiscordPresence;->showPaused:Z

    .line 69
    iput-boolean p6, p0, Lradiant/DiscordPresence;->showArtist:Z

    .line 70
    iput-boolean p7, p0, Lradiant/DiscordPresence;->showPlaylist:Z

    .line 71
    return-void
.end method

.method private static button(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 288
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "label"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v0, "url"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private close()V
    .registers 2

    .line 156
    sget-object v0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    iget-object v0, p0, Lradiant/DiscordPresence;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p0}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 158
    iget-object v0, p0, Lradiant/DiscordPresence;->rpc:Lradiant/DiscordRpc;

    invoke-virtual {v0}, Lradiant/DiscordRpc;->stop()V

    .line 159
    return-void
.end method

.method private describe(Lcom/aspiro/wamp/model/MediaItem;Z)Lorg/json/JSONObject;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 233
    invoke-virtual {p1}, Lcom/aspiro/wamp/model/MediaItem;->getDisplayTitle()Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-virtual {p1}, Lcom/aspiro/wamp/model/MediaItem;->getArtistNames()Ljava/lang/String;

    move-result-object v1

    .line 235
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    :cond_10
    const-string v1, "Unknown Artist"

    .line 236
    :cond_12
    invoke-virtual {p1}, Lcom/aspiro/wamp/model/MediaItem;->getAlbum()Lcom/aspiro/wamp/model/Album;

    move-result-object v2

    .line 237
    const-string v3, ""

    if-eqz v2, :cond_26

    invoke-virtual {v2}, Lcom/aspiro/wamp/model/Album;->getTitle()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_21

    goto :goto_26

    :cond_21
    invoke-virtual {v2}, Lcom/aspiro/wamp/model/Album;->getTitle()Ljava/lang/String;

    move-result-object v4

    goto :goto_27

    :cond_26
    :goto_26
    move-object v4, v3

    .line 238
    :goto_27
    invoke-virtual {p1}, Lcom/aspiro/wamp/model/MediaItem;->getMainArtist()Lcom/aspiro/wamp/model/Artist;

    move-result-object v5

    .line 239
    const/4 v6, 0x0

    const-string v7, "/u"

    if-nez v5, :cond_32

    move-object v8, v6

    goto :goto_4d

    :cond_32
    invoke-virtual {v5}, Lcom/aspiro/wamp/model/Artist;->getId()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://tidal.com/artist/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 240
    :goto_4d
    instance-of v9, p1, Lcom/aspiro/wamp/model/Video;

    if-eqz v9, :cond_54

    const-string v9, "video"

    goto :goto_56

    :cond_54
    const-string v9, "track"

    :goto_56
    invoke-virtual {p1}, Lcom/aspiro/wamp/model/MediaItem;->getId()I

    move-result p1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "https://tidal.com/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 242
    iget-object v9, p0, Lradiant/DiscordPresence;->text:Ljava/lang/String;

    const-string v10, "{artist}"

    invoke-virtual {v9, v10, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    if-nez v0, :cond_86

    goto :goto_87

    :cond_86
    move-object v3, v0

    :goto_87
    const-string v10, "{track}"

    invoke-virtual {v9, v10, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 243
    const-string v9, "{album}"

    invoke-virtual {v3, v9, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 245
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 246
    const-string v10, "small_text"

    const-string v11, "small_image"

    if-nez p2, :cond_aa

    .line 247
    const-string p2, "paused-icon"

    invoke-virtual {v9, v11, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v5, "Paused"

    invoke-virtual {p2, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d9

    .line 248
    :cond_aa
    iget-boolean p2, p0, Lradiant/DiscordPresence;->showArtist:Z

    if-eqz p2, :cond_d9

    if-eqz v5, :cond_d9

    invoke-virtual {v5}, Lcom/aspiro/wamp/model/Artist;->getPicture()Ljava/lang/String;

    move-result-object p2

    const/16 v12, 0x140

    invoke-static {p2, v12}, Lradiant/DiscordPresence;->image(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_d9

    .line 249
    invoke-virtual {v5}, Lcom/aspiro/wamp/model/Artist;->getPicture()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v12}, Lradiant/DiscordPresence;->image(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v9, v11, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 250
    invoke-virtual {v5}, Lcom/aspiro/wamp/model/Artist;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lradiant/DiscordPresence;->fit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v10, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 251
    const-string v5, "small_url"

    invoke-virtual {p2, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 253
    :cond_d9
    :goto_d9
    if-eqz v2, :cond_115

    .line 254
    invoke-virtual {v2}, Lcom/aspiro/wamp/model/Album;->getCover()Ljava/lang/String;

    move-result-object p2

    const/16 v5, 0x500

    invoke-static {p2, v5}, Lradiant/DiscordPresence;->image(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    const-string v5, "large_image"

    invoke-virtual {v9, v5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 255
    invoke-static {v4}, Lradiant/DiscordPresence;->fit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "large_text"

    invoke-virtual {p2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 256
    invoke-virtual {v2}, Lcom/aspiro/wamp/model/Album;->getId()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://tidal.com/album/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "large_url"

    invoke-virtual {p2, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    :cond_115
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    const-string v2, "Play Song"

    invoke-static {v2, p1}, Lradiant/DiscordPresence;->button(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p2

    .line 260
    iget-boolean v2, p0, Lradiant/DiscordPresence;->showPlaylist:Z

    if-eqz v2, :cond_12c

    invoke-direct {p0}, Lradiant/DiscordPresence;->publicPlaylist()Ljava/lang/String;

    move-result-object v6

    .line 261
    :cond_12c
    if-eqz v6, :cond_14a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://tidal.com/browse/playlist/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "Playlist"

    invoke-static {v4, v2}, Lradiant/DiscordPresence;->button(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 263
    :cond_14a
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 264
    const-string v4, "type"

    const/4 v5, 0x2

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    .line 265
    const-string v4, "status_display_type"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    .line 266
    invoke-static {v3}, Lradiant/DiscordPresence;->fit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "name"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 267
    invoke-static {v0}, Lradiant/DiscordPresence;->fit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "details"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 268
    const-string v2, "details_url"

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 269
    invoke-static {v1}, Lradiant/DiscordPresence;->fit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "state"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 270
    const-string v0, "state_url"

    invoke-virtual {p1, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 271
    const-string v0, "assets"

    invoke-virtual {p1, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 272
    const-string v0, "buttons"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 263
    return-object p1
.end method

.method static fit(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 298
    if-eqz p0, :cond_56

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_56

    .line 299
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_24

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 300
    :cond_24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x7f

    if-ge v0, v1, :cond_2d

    return-object p0

    .line 301
    :cond_2d
    nop

    .line 302
    const/16 v0, 0x7b

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v1

    if-eqz v1, :cond_3b

    goto :goto_3d

    :cond_3b
    const/16 v0, 0x7c

    .line 303
    :goto_3d
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 298
    :cond_56
    :goto_56
    const/4 p0, 0x0

    return-object p0
.end method

.method private static image(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 292
    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3f

    .line 293
    :cond_9
    const/16 v0, 0x2d

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://resources.tidal.com/images/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "x"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".jpg"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 292
    :cond_3f
    :goto_3f
    const/4 p0, 0x0

    return-object p0
.end method

.method static isEnabled()Z
    .registers 3

    .line 119
    const/4 v0, 0x1

    :try_start_1
    const-string v1, "rl_discord"

    invoke-static {v1}, Lradiant/DiscordPresence;->prefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    return v0

    .line 120
    :catchall_e
    move-exception v1

    .line 121
    return v0
.end method

.method private isPlaying()Z
    .registers 3

    .line 216
    iget-object v0, p0, Lradiant/DiscordPresence;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    .line 217
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 218
    :cond_a
    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    packed-switch v0, :pswitch_data_14

    .line 227
    :pswitch_11
    return v1

    .line 225
    :pswitch_12
    const/4 v0, 0x1

    return v0

    :pswitch_data_14
    .packed-switch 0x3
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_12
        :pswitch_12
    .end packed-switch
.end method

.method public static playlist(Lcom/aspiro/wamp/model/Playlist;)V
    .registers 6

    .line 93
    :try_start_0
    invoke-virtual {p0}, Lcom/aspiro/wamp/model/Playlist;->getUuid()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {}, Lradiant/DiscordPresence;->publicPlaylists()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 95
    invoke-virtual {p0}, Lcom/aspiro/wamp/model/Playlist;->getPublicPlaylist()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1e

    const-string v2, "PUBLIC"

    invoke-virtual {p0}, Lcom/aspiro/wamp/model/Playlist;->getSharingLevel()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_1e

    :cond_1c
    const/4 p0, 0x0

    goto :goto_1f

    :cond_1e
    :goto_1e
    move p0, v3

    .line 96
    :goto_1f
    if-eqz v0, :cond_48

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-ne v2, p0, :cond_28

    goto :goto_48

    .line 97
    :cond_28
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 98
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v4, 0xc8

    if-lt v1, v4, :cond_3b

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 99
    :cond_3b
    if-eqz p0, :cond_41

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_44

    .line 100
    :cond_41
    invoke-interface {v2, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 101
    :goto_44
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_47
    .catchall {:try_start_0 .. :try_end_47} :catchall_49

    .line 104
    goto :goto_51

    .line 96
    :cond_48
    :goto_48
    return-void

    .line 102
    :catchall_49
    move-exception p0

    .line 103
    const-string v0, "RLDiscord"

    const-string v1, "playlist failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    :goto_51
    return-void
.end method

.method private static prefs(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "currentApplication"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 113
    invoke-virtual {v0, p0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private publicPlaylist()Ljava/lang/String;
    .registers 4

    .line 278
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lradiant/DiscordPresence;->queue:Lzh/e;

    invoke-interface {v1}, Lzh/e;->a()Lcom/aspiro/wamp/playqueue/source/model/Source;

    move-result-object v1

    .line 279
    instance-of v2, v1, Lcom/aspiro/wamp/playqueue/source/model/PlaylistSource;

    if-nez v2, :cond_c

    return-object v0

    .line 280
    :cond_c
    invoke-virtual {v1}, Lcom/aspiro/wamp/playqueue/source/model/Source;->getItemId()Ljava/lang/String;

    move-result-object v1

    .line 281
    invoke-static {}, Lradiant/DiscordPresence;->publicPlaylists()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1c

    if-eqz v2, :cond_1b

    move-object v0, v1

    :cond_1b
    return-object v0

    .line 282
    :catchall_1c
    move-exception v1

    .line 283
    return-object v0
.end method

.method private static publicPlaylists()Landroid/content/SharedPreferences;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    const-string v0, "rl_discord_playlists"

    invoke-static {v0}, Lradiant/DiscordPresence;->prefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private schedule()V
    .registers 4

    .line 162
    const/4 v0, 0x1

    iput-boolean v0, p0, Lradiant/DiscordPresence;->recheck:Z

    .line 163
    sget-object v0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 164
    sget-object v0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 165
    return-void
.end method

.method static setEnabled(Z)V
    .registers 3

    .line 127
    :try_start_0
    const-string v0, "rl_discord"

    invoke-static {v0}, Lradiant/DiscordPresence;->prefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 130
    goto :goto_1c

    .line 128
    :catchall_14
    move-exception p0

    .line 129
    const-string v0, "RLDiscord"

    const-string v1, "switch failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    :goto_1c
    sget-object p0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    new-instance v0, Lradiant/DiscordPresence$1;

    invoke-direct {v0}, Lradiant/DiscordPresence$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 137
    return-void
.end method

.method public static start(Landroid/content/Context;Landroid/support/v4/media/session/MediaSessionCompat;Ljava/lang/Object;Ljava/lang/String;ZZZ)V
    .registers 15

    .line 78
    :try_start_0
    sget-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    if-eqz v0, :cond_9

    sget-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    invoke-direct {v0}, Lradiant/DiscordPresence;->close()V

    .line 79
    :cond_9
    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/media/session/MediaSessionCompat$Token;->getToken()Ljava/lang/Object;

    move-result-object p1

    .line 80
    new-instance v0, Lradiant/DiscordPresence;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    move-object v2, p1

    check-cast v2, Landroid/media/session/MediaSession$Token;

    move-object v3, p2

    check-cast v3, Lzh/e;

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lradiant/DiscordPresence;-><init>(Landroid/content/Context;Landroid/media/session/MediaSession$Token;Lzh/e;Ljava/lang/String;ZZZ)V

    sput-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    .line 82
    sget-object p0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    iget-object p0, p0, Lradiant/DiscordPresence;->controller:Landroid/media/session/MediaController;

    sget-object p1, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    sget-object p2, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 83
    sget-object p0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    invoke-direct {p0}, Lradiant/DiscordPresence;->schedule()V
    :try_end_36
    .catchall {:try_start_0 .. :try_end_36} :catchall_37

    .line 86
    goto :goto_40

    .line 84
    :catchall_37
    move-exception v0

    move-object p0, v0

    .line 85
    const-string p1, "RLDiscord"

    const-string p2, "start failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    :goto_40
    return-void
.end method

.method private update()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    invoke-direct {p0}, Lradiant/DiscordPresence;->isPlaying()Z

    move-result v0

    .line 182
    iget-boolean v1, p0, Lradiant/DiscordPresence;->played:Z

    or-int/2addr v1, v0

    iput-boolean v1, p0, Lradiant/DiscordPresence;->played:Z

    .line 183
    invoke-static {}, Lradiant/DiscordPresence;->isEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_18

    .line 184
    iget-object v0, p0, Lradiant/DiscordPresence;->rpc:Lradiant/DiscordRpc;

    invoke-virtual {v0}, Lradiant/DiscordRpc;->disconnect()V

    .line 185
    iput-object v2, p0, Lradiant/DiscordPresence;->sentKey:Ljava/lang/String;

    .line 186
    return-void

    .line 188
    :cond_18
    iget-boolean v1, p0, Lradiant/DiscordPresence;->played:Z

    if-nez v1, :cond_1d

    return-void

    .line 189
    :cond_1d
    if-nez v0, :cond_2f

    iget-boolean v1, p0, Lradiant/DiscordPresence;->showPaused:Z

    if-nez v1, :cond_2f

    .line 190
    iget-object v0, p0, Lradiant/DiscordPresence;->sentKey:Ljava/lang/String;

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lradiant/DiscordPresence;->rpc:Lradiant/DiscordRpc;

    invoke-virtual {v0, v2}, Lradiant/DiscordRpc;->show(Lorg/json/JSONObject;)V

    .line 191
    :cond_2c
    iput-object v2, p0, Lradiant/DiscordPresence;->sentKey:Ljava/lang/String;

    .line 192
    return-void

    .line 194
    :cond_2f
    iget-object v1, p0, Lradiant/DiscordPresence;->queue:Lzh/e;

    invoke-interface {v1}, Lzh/e;->getCurrentItem()Lcom/aspiro/wamp/playqueue/q0;

    move-result-object v1

    .line 195
    if-nez v1, :cond_38

    goto :goto_3c

    :cond_38
    invoke-interface {v1}, Lcom/aspiro/wamp/playqueue/q0;->getMediaItem()Lcom/aspiro/wamp/model/MediaItem;

    move-result-object v2

    .line 196
    :goto_3c
    if-nez v2, :cond_3f

    return-void

    .line 198
    :cond_3f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 199
    iget-object v1, p0, Lradiant/DiscordPresence;->queue:Lzh/e;

    invoke-interface {v1}, Lzh/e;->getCurrentMediaPosition()I

    move-result v1

    int-to-long v5, v1

    sub-long v5, v3, v5

    .line 200
    invoke-direct {p0, v2, v0}, Lradiant/DiscordPresence;->describe(Lcom/aspiro/wamp/model/MediaItem;Z)Lorg/json/JSONObject;

    move-result-object v1

    .line 201
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    .line 202
    iget-object v8, p0, Lradiant/DiscordPresence;->sentKey:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6d

    if-eqz v0, :cond_6c

    iget-wide v8, p0, Lradiant/DiscordPresence;->sentStart:J

    sub-long v8, v5, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8

    const-wide/16 v10, 0x5dc

    cmp-long v8, v8, v10

    if-gez v8, :cond_6d

    :cond_6c
    return-void

    .line 203
    :cond_6d
    iput-object v7, p0, Lradiant/DiscordPresence;->sentKey:Ljava/lang/String;

    .line 204
    iput-wide v5, p0, Lradiant/DiscordPresence;->sentStart:J

    .line 206
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 207
    const-string v8, "end"

    const-string v9, "timestamps"

    if-nez v0, :cond_84

    .line 208
    invoke-virtual {v7, v8, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_a0

    .line 209
    :cond_84
    invoke-virtual {v2}, Lcom/aspiro/wamp/model/MediaItem;->getDuration()I

    move-result v0

    if-lez v0, :cond_a0

    .line 210
    const-string v0, "start"

    invoke-virtual {v7, v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2}, Lcom/aspiro/wamp/model/MediaItem;->getDuration()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v10, 0x3e8

    mul-long/2addr v2, v10

    add-long/2addr v5, v2

    invoke-virtual {v0, v8, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 212
    :cond_a0
    :goto_a0
    iget-object v0, p0, Lradiant/DiscordPresence;->rpc:Lradiant/DiscordRpc;

    invoke-virtual {v0, v1}, Lradiant/DiscordRpc;->show(Lorg/json/JSONObject;)V

    .line 213
    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 2

    .line 146
    invoke-direct {p0}, Lradiant/DiscordPresence;->schedule()V

    .line 147
    return-void
.end method

.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 2

    .line 141
    invoke-direct {p0}, Lradiant/DiscordPresence;->schedule()V

    .line 142
    return-void
.end method

.method public onSessionDestroyed()V
    .registers 2

    .line 151
    invoke-direct {p0}, Lradiant/DiscordPresence;->close()V

    .line 152
    sget-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    if-ne v0, p0, :cond_a

    const/4 v0, 0x0

    sput-object v0, Lradiant/DiscordPresence;->instance:Lradiant/DiscordPresence;

    .line 153
    :cond_a
    return-void
.end method

.method public run()V
    .registers 4

    .line 170
    :try_start_0
    invoke-direct {p0}, Lradiant/DiscordPresence;->update()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 173
    goto :goto_c

    .line 171
    :catchall_4
    move-exception v0

    .line 172
    const-string v1, "RLDiscord"

    const-string v2, "update failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    :goto_c
    iget-boolean v0, p0, Lradiant/DiscordPresence;->recheck:Z

    if-eqz v0, :cond_1a

    .line 175
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/DiscordPresence;->recheck:Z

    .line 176
    sget-object v0, Lradiant/DiscordPresence;->MAIN:Landroid/os/Handler;

    const-wide/16 v1, 0x9c4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 178
    :cond_1a
    return-void
.end method
