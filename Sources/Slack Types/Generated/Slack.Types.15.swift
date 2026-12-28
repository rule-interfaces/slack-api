public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
import Form_IETF_RFC_3986
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsUserProfile: Hashable, Sendable, JSON.Coded {
        public var avatarHash: String
        public var displayName: String
        public var displayNameNormalized: String
        public var realName: String
        public var realNameNormalized: String
        public var alwaysActive: Bool?
        public var apiAppId: String?
        public var botId: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var fields: JSON?
        public var firstName: String?
        public var guestExpirationTs: Int64?
        public var guestInvitedBy: String?
        @Named("image_1024")
        public var image1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_192")
        public var image192: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_24")
        public var image24: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_32")
        public var image32: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_48")
        public var image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_512")
        public var image512: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("image_72")
        public var image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var imageOriginal: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var isAppUser: Bool?
        public var isCustomImage: Bool?
        public var isRestricted: Bool?
        public var isUltraRestricted: Bool?
        public var lastAvatarImageHash: String?
        public var lastName: String?
        public var membershipsCount: Int64?
        public var name: String?
        public var phone: String?
        public var pronouns: String?
        public var skype: String?
        public var statusDefaultEmoji: String?
        public var statusDefaultText: String?
        public var statusDefaultTextCanonical: String?
        public var statusEmoji: String?
        public var statusExpiration: Int64?
        public var statusText: String?
        public var statusTextCanonical: String?
        public var team: String?
        public var title: String?
        public var updated: Int64?
        public var userId: String?
        public var username: String?

        @inline(never)
        public init(
            avatarHash: String,
            displayName: String,
            displayNameNormalized: String,
            realName: String,
            realNameNormalized: String,
            alwaysActive: Bool? = nil,
            apiAppId: String? = nil,
            botId: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            fields: JSON? = nil,
            firstName: String? = nil,
            guestExpirationTs: Int64? = nil,
            guestInvitedBy: String? = nil,
            image1024: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image192: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image24: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image32: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image512: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            imageOriginal: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            isAppUser: Bool? = nil,
            isCustomImage: Bool? = nil,
            isRestricted: Bool? = nil,
            isUltraRestricted: Bool? = nil,
            lastAvatarImageHash: String? = nil,
            lastName: String? = nil,
            membershipsCount: Int64? = nil,
            name: String? = nil,
            phone: String? = nil,
            pronouns: String? = nil,
            skype: String? = nil,
            statusDefaultEmoji: String? = nil,
            statusDefaultText: String? = nil,
            statusDefaultTextCanonical: String? = nil,
            statusEmoji: String? = nil,
            statusExpiration: Int64? = nil,
            statusText: String? = nil,
            statusTextCanonical: String? = nil,
            team: String? = nil,
            title: String? = nil,
            updated: Int64? = nil,
            userId: String? = nil,
            username: String? = nil
        ) {
            self.avatarHash = avatarHash
            self.displayName = displayName
            self.displayNameNormalized = displayNameNormalized
            self.realName = realName
            self.realNameNormalized = realNameNormalized
            self.alwaysActive = alwaysActive
            self.apiAppId = apiAppId
            self.botId = botId
            self.email = email
            self.fields = fields
            self.firstName = firstName
            self.guestExpirationTs = guestExpirationTs
            self.guestInvitedBy = guestInvitedBy
            self.image1024 = image1024
            self.image192 = image192
            self.image24 = image24
            self.image32 = image32
            self.image48 = image48
            self.image512 = image512
            self.image72 = image72
            self.imageOriginal = imageOriginal
            self.isAppUser = isAppUser
            self.isCustomImage = isCustomImage
            self.isRestricted = isRestricted
            self.isUltraRestricted = isUltraRestricted
            self.lastAvatarImageHash = lastAvatarImageHash
            self.lastName = lastName
            self.membershipsCount = membershipsCount
            self.name = name
            self.phone = phone
            self.pronouns = pronouns
            self.skype = skype
            self.statusDefaultEmoji = statusDefaultEmoji
            self.statusDefaultText = statusDefaultText
            self.statusDefaultTextCanonical = statusDefaultTextCanonical
            self.statusEmoji = statusEmoji
            self.statusExpiration = statusExpiration
            self.statusText = statusText
            self.statusTextCanonical = statusTextCanonical
            self.team = team
            self.title = title
            self.updated = updated
            self.userId = userId
            self.username = username
        }
    }
}
