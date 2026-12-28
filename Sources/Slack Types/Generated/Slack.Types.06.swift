public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsUserProfileShort: Hashable, Sendable, JSON.Coded {
        public var avatarHash: String
        public var displayName: String
        @Named("image_72")
        public var image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var isRestricted: Bool
        public var isUltraRestricted: Bool
        public var name: String
        public var realName: String
        public var team: String
        public var displayNameNormalized: String?
        public var firstName: String?
        public var realNameNormalized: String?

        public init(
            avatarHash: String,
            displayName: String,
            image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            isRestricted: Bool,
            isUltraRestricted: Bool,
            name: String,
            realName: String,
            team: String,
            displayNameNormalized: String? = nil,
            firstName: String? = nil,
            realNameNormalized: String? = nil
        ) {
            self.avatarHash = avatarHash
            self.displayName = displayName
            self.image72 = image72
            self.isRestricted = isRestricted
            self.isUltraRestricted = isUltraRestricted
            self.name = name
            self.realName = realName
            self.team = team
            self.displayNameNormalized = displayNameNormalized
            self.firstName = firstName
            self.realNameNormalized = realNameNormalized
        }
    }
}
