public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsFile: Hashable, Sendable, JSON.Coded {
        public var channels: [String]?
        public var commentsCount: Int64?
        public var created: Int64?
        public var dateDelete: Int64?
        public var displayAsBot: Bool?
        public var editable: Bool?
        public var editor: String?
        public var externalId: String?
        public var externalType: String?
        public var externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var filetype: String?
        public var groups: [String]?
        public var hasRichPreview: Bool?
        public var id: String?
        public var imageExifRotation: Int64?
        public var ims: [String]?
        public var isExternal: Bool?
        public var isPublic: Bool?
        public var isStarred: Bool?
        public var isTombstoned: Bool?
        public var lastEditor: String?
        public var mimetype: String?
        public var mode: String?
        public var name: String?
        public var nonOwnerEditable: Bool?
        public var numStars: Int64?
        public var originalH: Int64?
        public var originalW: Int64?
        public var permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var permalinkPublic: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pinnedInfo: JSON?
        public var pinnedTo: [String]?
        public var prettyType: String?
        public var preview: String?
        public var publicUrlShared: Bool?
        public var reactions: [Slack.ObjsReaction]?
        public var shares: Slack.ObjsFile.Shares?
        public var size: Int64?
        public var sourceTeam: String?
        public var state: String?
        @Named("thumb_1024")
        public var thumb1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_1024_h")
        public var thumb1024H: Int64?
        @Named("thumb_1024_w")
        public var thumb1024W: Int64?
        @Named("thumb_160")
        public var thumb160: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_360")
        public var thumb360: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_360_h")
        public var thumb360H: Int64?
        @Named("thumb_360_w")
        public var thumb360W: Int64?
        @Named("thumb_480")
        public var thumb480: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_480_h")
        public var thumb480H: Int64?
        @Named("thumb_480_w")
        public var thumb480W: Int64?
        @Named("thumb_64")
        public var thumb64: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_720")
        public var thumb720: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_720_h")
        public var thumb720H: Int64?
        @Named("thumb_720_w")
        public var thumb720W: Int64?
        @Named("thumb_80")
        public var thumb80: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_800")
        public var thumb800: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_800_h")
        public var thumb800H: Int64?
        @Named("thumb_800_w")
        public var thumb800W: Int64?
        @Named("thumb_960")
        public var thumb960: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("thumb_960_h")
        public var thumb960H: Int64?
        @Named("thumb_960_w")
        public var thumb960W: Int64?
        public var thumbTiny: String?
        public var timestamp: Int64?
        public var title: String?
        public var updated: Int64?
        public var urlPrivate: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var urlPrivateDownload: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var user: String?
        public var userTeam: String?
        public var username: String?

        @inline(never)
        public init(
            channels: [String]? = nil,
            commentsCount: Int64? = nil,
            created: Int64? = nil,
            dateDelete: Int64? = nil,
            displayAsBot: Bool? = nil,
            editable: Bool? = nil,
            editor: String? = nil,
            externalId: String? = nil,
            externalType: String? = nil,
            externalUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            filetype: String? = nil,
            groups: [String]? = nil,
            hasRichPreview: Bool? = nil,
            id: String? = nil,
            imageExifRotation: Int64? = nil,
            ims: [String]? = nil,
            isExternal: Bool? = nil,
            isPublic: Bool? = nil,
            isStarred: Bool? = nil,
            isTombstoned: Bool? = nil,
            lastEditor: String? = nil,
            mimetype: String? = nil,
            mode: String? = nil,
            name: String? = nil,
            nonOwnerEditable: Bool? = nil,
            numStars: Int64? = nil,
            originalH: Int64? = nil,
            originalW: Int64? = nil,
            permalink: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            permalinkPublic: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pinnedInfo: JSON? = nil,
            pinnedTo: [String]? = nil,
            prettyType: String? = nil,
            preview: String? = nil,
            publicUrlShared: Bool? = nil,
            reactions: [Slack.ObjsReaction]? = nil,
            shares: Slack.ObjsFile.Shares? = nil,
            size: Int64? = nil,
            sourceTeam: String? = nil,
            state: String? = nil,
            thumb1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb1024H: Int64? = nil,
            thumb1024W: Int64? = nil,
            thumb160: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb360: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb360H: Int64? = nil,
            thumb360W: Int64? = nil,
            thumb480: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb480H: Int64? = nil,
            thumb480W: Int64? = nil,
            thumb64: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb720: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb720H: Int64? = nil,
            thumb720W: Int64? = nil,
            thumb80: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb800: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb800H: Int64? = nil,
            thumb800W: Int64? = nil,
            thumb960: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            thumb960H: Int64? = nil,
            thumb960W: Int64? = nil,
            thumbTiny: String? = nil,
            timestamp: Int64? = nil,
            title: String? = nil,
            updated: Int64? = nil,
            urlPrivate: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            urlPrivateDownload: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            user: String? = nil,
            userTeam: String? = nil,
            username: String? = nil
        ) {
            self.channels = channels
            self.commentsCount = commentsCount
            self.created = created
            self.dateDelete = dateDelete
            self.displayAsBot = displayAsBot
            self.editable = editable
            self.editor = editor
            self.externalId = externalId
            self.externalType = externalType
            self.externalUrl = externalUrl
            self.filetype = filetype
            self.groups = groups
            self.hasRichPreview = hasRichPreview
            self.id = id
            self.imageExifRotation = imageExifRotation
            self.ims = ims
            self.isExternal = isExternal
            self.isPublic = isPublic
            self.isStarred = isStarred
            self.isTombstoned = isTombstoned
            self.lastEditor = lastEditor
            self.mimetype = mimetype
            self.mode = mode
            self.name = name
            self.nonOwnerEditable = nonOwnerEditable
            self.numStars = numStars
            self.originalH = originalH
            self.originalW = originalW
            self.permalink = permalink
            self.permalinkPublic = permalinkPublic
            self.pinnedInfo = pinnedInfo
            self.pinnedTo = pinnedTo
            self.prettyType = prettyType
            self.preview = preview
            self.publicUrlShared = publicUrlShared
            self.reactions = reactions
            self.shares = shares
            self.size = size
            self.sourceTeam = sourceTeam
            self.state = state
            self.thumb1024 = thumb1024
            self.thumb1024H = thumb1024H
            self.thumb1024W = thumb1024W
            self.thumb160 = thumb160
            self.thumb360 = thumb360
            self.thumb360H = thumb360H
            self.thumb360W = thumb360W
            self.thumb480 = thumb480
            self.thumb480H = thumb480H
            self.thumb480W = thumb480W
            self.thumb64 = thumb64
            self.thumb720 = thumb720
            self.thumb720H = thumb720H
            self.thumb720W = thumb720W
            self.thumb80 = thumb80
            self.thumb800 = thumb800
            self.thumb800H = thumb800H
            self.thumb800W = thumb800W
            self.thumb960 = thumb960
            self.thumb960H = thumb960H
            self.thumb960W = thumb960W
            self.thumbTiny = thumbTiny
            self.timestamp = timestamp
            self.title = title
            self.updated = updated
            self.urlPrivate = urlPrivate
            self.urlPrivateDownload = urlPrivateDownload
            self.user = user
            self.userTeam = userTeam
            self.username = username
        }
    }
}

extension Slack.ObjsFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shares: Hashable, Sendable, JSON.Coded {
        public var `private`: JSON?
        public var `public`: JSON?

        public init(private: JSON? = nil, public: JSON? = nil) {
            self.`private` = `private`
            self.`public` = `public`
        }
    }
}
