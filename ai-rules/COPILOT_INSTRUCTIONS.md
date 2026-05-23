# 🔵 Vibe Coding — Odoo AI Rules
# These instructions guide AI assistants (Copilot, Codex, Claude, etc.)
# to generate Odoo code that follows Odoo conventions.

## Odoo Model Conventions
- Model names: lowercase dotted notation (`my_module.main_model`)
- Class names: PascalCase, camelcase module name (`class MyModule(models.Model)`)
- All models inherit from `models.Model` (or `models.TransientModel`, `models.AbstractModel`)
- Use `_name`, `_description`, `_rec_name`, `_order`, `_inherit`, `_sql_constraints`

## Odoo Field Conventions
```python
name = fields.Char(string='Name', required=True, tracking=True)
active = fields.Boolean(string='Active', default=True)
state = fields.Selection([], string='Status', default='draft')
company_id = fields.Many2one('res.company', string='Company', default=lambda self: self.env.company)
```

## Odoo View Conventions (XML)
- Tree views: simple, show key fields + state badge
- Form views: sheet layout, groups for layout, notebook for tabs
- Use `widget="badge"` for status fields
- Use `tracking=True` on fields that need chatter history
- Always provide `security/ir.model.access.csv` for model access

## Odoo Manifest Conventions
```python
{
    'name': 'Module Name',
    'version': '1.0.0',
    'depends': ['base'],
    'data': ['security/ir.model.access.csv', 'views/menu_views.xml'],
    'installable': True,
    'license': 'LGPL-3',
}
```

## Commit Style for Odoo
```
[MODULE] type: description

Examples:
  [sale] feat: add discount approval workflow
  [stock] fix: correct inventory valuation on returns
  [hr] refactor: extract payroll computation to service class
  [account] docs: update reconciliation guide
```

## Odoo Security Rules
- Always create `security/ir.model.access.csv` for new models
- Use record rules for multi-company isolation
- Group-based access: `base.group_user` for internal, `base.group_system` for admin
- Never give `perm_unlink` to base.group_user unless required

## Development Flow
1. Scaffold module (`odoo-vibe scaffold module_name`)
2. Define models in `models/`
3. Add views in `views/`
4. Add security in `security/`
5. Update module (`odoo-vibe update module_name`)
6. Test with `odoo-bin --test-enable`

## Odoo Quality Checklist
- [ ] `__manifest__.py` has all required keys
- [ ] Model names follow dotted convention
- [ ] All models have `ir.model.access.csv` entries
- [ ] No `print()` statements (use `_logger`)
- [ ] Views have unique XML IDs with module prefix
- [ ] Fields that need tracking have `tracking=True`
- [ ] Translations: use `_()` for user-facing strings
