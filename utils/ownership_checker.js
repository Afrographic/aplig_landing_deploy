const { DB } = require("../db");


class OwnerShipChecker {
    static async check(table_name, field_id, user_id) {
        let res = await DB.get_data(`SELECT * FROM ${table_name} WHERE  ${table_name}_id = :field_id AND user_id=:user_id `, { field_id, user_id });
        return res.length > 0;
    }
}

module.exports.OwnerShipChecker = OwnerShipChecker;