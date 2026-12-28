public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsComment: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var created: Int64
        public var id: String
        public var timestamp: Int64
        public var user: String
        public var isIntro: Bool?
        public var isStarred: Bool?
        public var numStars: Int64?
        public var pinnedInfo: JSON?
        public var pinnedTo: [String]?
        public var reactions: [Slack.ObjsReaction]?

        public init(
            comment: String,
            created: Int64,
            id: String,
            timestamp: Int64,
            user: String,
            isIntro: Bool? = nil,
            isStarred: Bool? = nil,
            numStars: Int64? = nil,
            pinnedInfo: JSON? = nil,
            pinnedTo: [String]? = nil,
            reactions: [Slack.ObjsReaction]? = nil
        ) {
            self.comment = comment
            self.created = created
            self.id = id
            self.timestamp = timestamp
            self.user = user
            self.isIntro = isIntro
            self.isStarred = isStarred
            self.numStars = numStars
            self.pinnedInfo = pinnedInfo
            self.pinnedTo = pinnedTo
            self.reactions = reactions
        }
    }
}
