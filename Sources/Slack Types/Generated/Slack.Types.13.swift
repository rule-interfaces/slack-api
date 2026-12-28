public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjsTeam: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var emailDomain: String
        public var icon: Slack.ObjsIcon
        public var id: String
        public var name: String
        public var archived: Bool?
        public var avatarBaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var created: Int64?
        public var dateCreate: Int64?
        public var deleted: Bool?
        public var description: String?
        public var discoverable: JSON?
        public var enterpriseId: String?
        public var enterpriseName: String?
        public var externalOrgMigrations: Slack.ObjsExternalOrgMigrations?
        public var hasComplianceExport: Bool?
        public var isAssigned: Bool?
        public var isEnterprise: Int64?
        public var isOverStorageLimit: Bool?
        public var limitTs: Int64?
        public var locale: String?
        public var messagesCount: Int64?
        public var msgEditWindowMins: Int64?
        public var overIntegrationsLimit: Bool?
        public var overStorageLimit: Bool?
        public var payProdCur: String?
        public var plan: Slack.ObjsTeam.Plan?
        public var primaryOwner: Slack.ObjsPrimaryOwner?
        public var ssoProvider: Slack.ObjsTeam.SsoProvider?

        public init(
            domain: String,
            emailDomain: String,
            icon: Slack.ObjsIcon,
            id: String,
            name: String,
            archived: Bool? = nil,
            avatarBaseUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            created: Int64? = nil,
            dateCreate: Int64? = nil,
            deleted: Bool? = nil,
            description: String? = nil,
            discoverable: JSON? = nil,
            enterpriseId: String? = nil,
            enterpriseName: String? = nil,
            externalOrgMigrations: Slack.ObjsExternalOrgMigrations? = nil,
            hasComplianceExport: Bool? = nil,
            isAssigned: Bool? = nil,
            isEnterprise: Int64? = nil,
            isOverStorageLimit: Bool? = nil,
            limitTs: Int64? = nil,
            locale: String? = nil,
            messagesCount: Int64? = nil,
            msgEditWindowMins: Int64? = nil,
            overIntegrationsLimit: Bool? = nil,
            overStorageLimit: Bool? = nil,
            payProdCur: String? = nil,
            plan: Slack.ObjsTeam.Plan? = nil,
            primaryOwner: Slack.ObjsPrimaryOwner? = nil,
            ssoProvider: Slack.ObjsTeam.SsoProvider? = nil
        ) {
            self.domain = domain
            self.emailDomain = emailDomain
            self.icon = icon
            self.id = id
            self.name = name
            self.archived = archived
            self.avatarBaseUrl = avatarBaseUrl
            self.created = created
            self.dateCreate = dateCreate
            self.deleted = deleted
            self.description = description
            self.discoverable = discoverable
            self.enterpriseId = enterpriseId
            self.enterpriseName = enterpriseName
            self.externalOrgMigrations = externalOrgMigrations
            self.hasComplianceExport = hasComplianceExport
            self.isAssigned = isAssigned
            self.isEnterprise = isEnterprise
            self.isOverStorageLimit = isOverStorageLimit
            self.limitTs = limitTs
            self.locale = locale
            self.messagesCount = messagesCount
            self.msgEditWindowMins = msgEditWindowMins
            self.overIntegrationsLimit = overIntegrationsLimit
            self.overStorageLimit = overStorageLimit
            self.payProdCur = payProdCur
            self.plan = plan
            self.primaryOwner = primaryOwner
            self.ssoProvider = ssoProvider
        }
    }
}

extension Slack.ObjsTeam.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "std": .std
            case "plus": .plus
            case "compliance": .compliance
            case "enterprise": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .std: "std"
        case .plus: "plus"
        case .compliance: "compliance"
        case .enterprise: "enterprise"
        case .other(let value): value
        }
    }
}

extension Slack.ObjsTeam {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case std
        case plus
        case compliance
        case enterprise
        case other(String)
    }
}

extension Slack.ObjsTeam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoProvider: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var name: String?
        public var type: String?

        public init(label: String? = nil, name: String? = nil, type: String? = nil) {
            self.label = label
            self.name = name
            self.type = type
        }
    }
}
