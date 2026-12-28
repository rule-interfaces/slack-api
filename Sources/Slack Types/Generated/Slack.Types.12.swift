public import JSON
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsTeamProfileField: Hashable, Sendable, JSON.Coded {
        public var hint: String
        public var id: String
        public var label: String
        public var ordering: Double
        public var type: Slack.ObjsTeamProfileField.TypeValue
        public var fieldName: String?
        public var isHidden: JSON?
        public var options: JSON?
        public var possibleValues: [String]?

        public init(
            hint: String,
            id: String,
            label: String,
            ordering: Double,
            type: Slack.ObjsTeamProfileField.TypeValue,
            fieldName: String? = nil,
            isHidden: JSON? = nil,
            options: JSON? = nil,
            possibleValues: [String]? = nil
        ) {
            self.hint = hint
            self.id = id
            self.label = label
            self.ordering = ordering
            self.type = type
            self.fieldName = fieldName
            self.isHidden = isHidden
            self.options = options
            self.possibleValues = possibleValues
        }
    }
}

extension Slack.ObjsTeamProfileField.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "date": .date
            case "link": .link
            case "mailto": .mailto
            case "options_list": .optionsList
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .date: "date"
        case .link: "link"
        case .mailto: "mailto"
        case .optionsList: "options_list"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension Slack.ObjsTeamProfileField {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case date
        case link
        case mailto
        case optionsList
        case user
        case other(String)
    }
}
