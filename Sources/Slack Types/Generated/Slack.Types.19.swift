import Coder_Macros
public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsIcon: Hashable, Sendable, JSON.Coded {
        @Named("image_102")
        public var image102: String?
        @Named("image_132")
        public var image132: String?
        @Named("image_230")
        public var image230: String?
        @Named("image_34")
        public var image34: String?
        @Named("image_44")
        public var image44: String?
        @Named("image_68")
        public var image68: String?
        @Named("image_88")
        public var image88: String?
        public var imageDefault: Bool?

        public init(
            image102: String? = nil,
            image132: String? = nil,
            image230: String? = nil,
            image34: String? = nil,
            image44: String? = nil,
            image68: String? = nil,
            image88: String? = nil,
            imageDefault: Bool? = nil
        ) {
            self.image102 = image102
            self.image132 = image132
            self.image230 = image230
            self.image34 = image34
            self.image44 = image44
            self.image68 = image68
            self.image88 = image88
            self.imageDefault = imageDefault
        }
    }
}
