---@meta

-- Action context and callback types.
---@class RexActionContext
---@field session_id? string
---@field block_id? string
---@field client_id? string
---@field origin string
---@field server? string

---@class RexKeyEvent
---@field keybinding string
---@field prefix? string[]

---@class RexActionDefinition
---@field name string
---@field title string
---@field run fun(ctx: RexActionContext, args: table): any
---@field description? string
---@field category? string
---@field keywords? string
---@field args? table
---@field repeats? boolean

---@alias RexBindingTarget string|fun(ctx: RexActionContext, ev: RexKeyEvent): boolean

-- Bindings and modes declared by the config.
---@class RexBinding
---@field key string
---@field mode? string
---@field action? string
---@field fn? fun(ctx: RexActionContext, ev: RexKeyEvent): boolean|nil
---@field args? table
---@field source string

---@class RexMode
---@field name string
---@field exclusive boolean
---@field source string

-- Client actions and pane layouts.
---@class RexClientAPI
---@field queue fun(name: string, args: table|nil)

---@class RexLayoutAPI
---@field block fun(args: table): table
---@field horizontal fun(ratio: number, before: table, after: table): table
---@field vertical fun(ratio: number, before: table, after: table): table

---@class RexSessionAPI
---@field view fun(args: table|nil): table|nil, string|nil
---@field list_blocks fun(args: table|nil): table|nil, string|nil
---@field list_clients fun(args: table|nil): table|nil, string|nil
---@field describe_block fun(args: table): table|nil, string|nil
---@field new_window fun(args: table): table|nil, string|nil
---@field new_split fun(args: table): table|nil, string|nil
---@field new_block fun(args: table): table|nil, string|nil
---@field new_layer fun(args: table): table|nil, string|nil
---@field close_window fun(args: table): table|nil, string|nil
---@field close_layer fun(args: table): table|nil, string|nil
---@field move_block fun(args: table): table|nil, string|nil
---@field swap_blocks fun(args: table): table|nil, string|nil
---@field detach_block fun(args: table): table|nil, string|nil
---@field float_block fun(args: table): table|nil, string|nil
---@field zoom_block fun(args: table): table|nil, string|nil
---@field resize_pane fun(args: table): table|nil, string|nil
---@field resize_layer fun(args: table): table|nil, string|nil
---@field raise_layer fun(args: table): table|nil, string|nil
---@field lower_layer fun(args: table): table|nil, string|nil
---@field move_window fun(args: table): table|nil, string|nil
---@field focus_block fun(args: table): table|nil, string|nil
---@field focus_window fun(args: table): table|nil, string|nil
---@field focus_direction fun(args: table): table|nil, string|nil
---@field focus_next_pane fun(args: table|nil): table|nil, string|nil
---@field focus_previous_pane fun(args: table|nil): table|nil, string|nil
---@field focus_next_window fun(args: table|nil): table|nil, string|nil
---@field focus_previous_window fun(args: table|nil): table|nil, string|nil
---@field set_label fun(args: table): table|nil, string|nil
---@field set_window_label fun(args: table): table|nil, string|nil
---@field set_block_label fun(args: table): table|nil, string|nil
---@field attach fun(args: table): table|nil, string|nil
---@field detach fun(args: table): table|nil, string|nil
---@field help fun(args: table|nil): table|nil, string|nil

---@class RexBlockAPI
---@field call fun(creator: string, method: string, args: table|nil): table|nil, string|nil

-- Other configuration-time APIs.
---@class RexMatchAPI
---@field uuid table
---@field id table
---@field under fun(directory: string): table

---@class RexJSONAPI
---@field encode fun(value: any, options: table|nil): string|nil, string|nil
---@field decode fun(text: string): any, string|nil

---@class RexExecResult
---@field code integer
---@field signal? string
---@field stdout string
---@field stderr string
---@field timed_out boolean
---@field ok boolean

---@class RexUIAPI
---@field input fun(options: table): string|nil, string|nil
---@field pick fun(options: table): any, string|nil

---@class RexHostDefinition
---@field label string
---@field endpoint? string
---@field endpoints? string[]
---@field id? string
---@field icon? string

---@class RexRemoteAPI
---@field session RexSessionAPI
---@field block RexBlockAPI
---@field call fun(method: string, args: table|nil): table|nil, string|nil

-- The global config API. Script-only functions and values are omitted.
---@class Rex
---@field bind fun(key: string, target: RexBindingTarget, args: table|nil)
---@field unbind fun(key: string|RexBinding, target: string|nil): integer
---@field mode fun(name: string, options: table|nil)
---@field bindings fun(filter: table|nil): RexBinding[]
---@field modes fun(): RexMode[]
---@field action fun(definition: RexActionDefinition)
---@field invoke fun(name: string, args: table|nil): any, string|nil
---@field client RexClientAPI
---@field layout RexLayoutAPI
---@field session RexSessionAPI
---@field block RexBlockAPI
---@field call fun(method: string, args: table|nil): table|nil, string|nil
---@field host fun(definition: RexHostDefinition)
---@field servers fun(): string[]
---@field server fun(label: string): RexRemoteAPI
---@field set fun(key: string, value: boolean|number|string|table)
---@field match RexMatchAPI
---@field exec fun(argv: string[], options: table|nil): RexExecResult|nil, string|nil
---@field json RexJSONAPI
---@field ui RexUIAPI
---@field log fun(level: string, message: string)

---@type Rex
rex = {}
