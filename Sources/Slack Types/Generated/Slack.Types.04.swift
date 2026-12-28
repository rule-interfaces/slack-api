public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsBotProfile: Hashable, Sendable, JSON.Coded {
        public var appId: String
        public var deleted: Bool
        public var icons: Slack.ObjsBotProfile.Icons
        public var id: String
        public var name: String
        public var teamId: String
        public var updated: Int64

        public init(appId: String, deleted: Bool, icons: Slack.ObjsBotProfile.Icons, id: String, name: String, teamId: String, updated: Int64) {
            self.appId = appId
            self.deleted = deleted
            self.icons = icons
            self.id = id
            self.name = name
            self.teamId = teamId
            self.updated = updated
        }
    }
}

extension Slack.ObjsBotProfile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icons: Hashable, Sendable, JSON.Coded {
        @Named("image_36")
        public var image36: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_48")
        public var image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("image_72")
        public var image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(image36: Coder::Coder.Text<IETF.RFC.`3986`.URI>, image48: Coder::Coder.Text<IETF.RFC.`3986`.URI>, image72: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.image36 = image36
            self.image48 = image48
            self.image72 = image72
        }
    }
}
