#!/bin/bash
# Odoo Module Scaffold Helper
# Generates boilerplate for new Odoo modules faster than odoo-bin scaffold
# Usage: ./scripts/scaffold-module.sh my_module "My Module"

set -e

MODULE="${1:-}"
LABEL="${2:-$MODULE}"

if [ -z "$MODULE" ]; then
  echo "Usage: $0 <module_name> [\"Module Label\"]"
  exit 1
fi

ADDONS_DIR="addons"
TARGET="$ADDONS_DIR/$MODULE"

if [ -d "$TARGET" ]; then
  echo "❌ Module $MODULE already exists at $TARGET"
  exit 1
fi

echo "🔵 Scaffolding Odoo module: $MODULE..."
mkdir -p "$TARGET"/{models,views,security,data,static/{description,src/{css,js,scss}},tests,wizard}

# __manifest__.py
cat > "$TARGET/__manifest__.py" << MANIFEST
{
    'name': '$LABEL',
    'version': '1.0.0',
    'category': 'Uncategorized',
    'summary': 'TODO: module summary',
    'description': '''
$LABEL
================================================================================
TODO: full description
''',
    'author': 'Your Name',
    'website': 'https://yourwebsite.com',
    'depends': ['base'],
    'data': [
        'security/ir.model.access.csv',
        'views/menu_views.xml',
    ],
    'demo': [],
    'installable': True,
    'application': False,
    'auto_install': False,
    'license': 'LGPL-3',
}
MANIFEST

# __init__.py
cat > "$TARGET/models/__init__.py" << 'INIT'
from . import main_model
INIT

# models/main_model.py
cat > "$TARGET/models/main_model.py" << MODEL
from odoo import models, fields, api, _

class $MODULE(models.Model):
    _name = '$MODULE.main_model'
    _description = '$LABEL Main Model'
    _rec_name = 'name'
    _order = 'id DESC'

    name = fields.Char(string='Name', required=True, tracking=True)
    active = fields.Boolean(string='Active', default=True)
    description = fields.Text(string='Description')
    state = fields.Selection([
        ('draft', 'Draft'),
        ('confirmed', 'Confirmed'),
        ('done', 'Done'),
    ], string='Status', default='draft', tracking=True)
    company_id = fields.Many2one(
        'res.company',
        string='Company',
        default=lambda self: self.env.company,
    )
MODEL

# security/ir.model.access.csv
cat > "$TARGET/security/ir.model.access.csv" << CSV
id,name,model_id:id,group_id:id,perm_read,perm_write,perm_create,perm_unlink
access_${MODULE}_user,${MODULE}.user,model_${MODULE}_main_model,base.group_user,1,1,1,1
CSV

# views/menu_views.xml
cat > "$TARGET/views/menu_views.xml" << XML
<?xml version="1.0" encoding="utf-8"?>
<odoo>
    <menuitem id="menu_${MODULE}_root" name="$LABEL" sequence="10">
        <menuitem id="menu_${MODULE}_main" name="$LABEL">
            <menuitem
                id="menu_${MODULE}_action"
                action="action_${MODULE}_main"
                sequence="10"/>
        </menuitem>
    </menuitem>

    <record id="action_${MODULE}_main" model="ir.actions.act_window">
        <field name="name">$LABEL</field>
        <field name="res_model">$MODULE.main_model</field>
        <field name="view_mode">tree,form</field>
    </record>

    <record id="view_${MODULE}_tree" model="ir.ui.view">
        <field name="name">${MODULE}.main_model.tree</field>
        <field name="model">$MODULE.main_model</field>
        <field name="arch" type="xml">
            <tree>
                <field name="name"/>
                <field name="state" widget="badge"/>
                <field name="create_date"/>
            </tree>
        </field>
    </record>

    <record id="view_${MODULE}_form" model="ir.ui.view">
        <field name="name">${MODULE}.main_model.form</field>
        <field name="model">$MODULE.main_model</field>
        <field name="arch" type="xml">
            <form>
                <sheet>
                    <group>
                        <group>
                            <field name="name"/>
                            <field name="state"/>
                        </group>
                        <group>
                            <field name="company_id"/>
                            <field name="active"/>
                        </group>
                    </group>
                    <notebook>
                        <page name="description" string="Description">
                            <field name="description"/>
                        </page>
                    </notebook>
                </sheet>
            </form>
        </field>
    </record>
</odoo>
XML

# tests/__init__.py
cat > "$TARGET/tests/__init__.py" << 'TESTS_INIT'
from . import test_main_model
TESTS_INIT

# tests/test_main_model.py
cat > "$TARGET/tests/test_main_model.py" << 'TESTS'
from odoo.tests.common import TransactionCase

class TestMainModel(TransactionCase):
    def setUp(self, *args, **kwargs):
        super().setUp(*args, **kwargs)
        self.Model = self.env['$MODULE.main_model']

    def test_create_record(self):
        record = self.Model.create({'name': 'Test'})
        self.assertTrue(record)
        self.assertEqual(record.name, 'Test')
        self.assertEqual(record.state, 'draft')

    def test_active_default(self):
        record = self.Model.create({'name': 'Test'})
        self.assertTrue(record.active)
TESTS

# README
cat > "$TARGET/README.md" << README
# $LABEL

TODO: module description

## Features

- Feature 1
- Feature 2

## Dependencies

- base

## Configuration

TODO

## Usage

TODO

## Changelog

### 1.0.0

- Initial implementation
README

echo "✅ Module $MODULE scaffolded at $TARGET"
echo ""
echo "  Next:"
echo "  1. Add dependencies to __manifest__.py"
echo "  2. Define models in models/"
echo "  3. Add views in views/"
echo "  4. Add security rules in security/"
echo "  5. odoo-vibe update $MODULE"
