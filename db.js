const Sequelize = require("sequelize");


class DB {
    static db;
    static init() {

        // this.db = new Sequelize("u683284021_yoba", "u683284021_tesse", "yoba_Tesse123", {
        //     host: "193.203.168.137",
        //     dialect: "mysql",
        //     define: {
        //         freezeTableName: true,
        //     },
        // });

        this.db = new Sequelize("bestdeal", "root", "", {
            host: "localhost",
            dialect: "mysql",
            define: {
                freezeTableName: true,
            },
        }); 

        // nodejs
        this.connect_db();
    }  

    static async connect_db() {
        try {
            await DB.db.authenticate();
            console.log(
                "Connection with the  database OK"
            );

        } catch (error) {
            console.error("Unable to connect to the  database:", error);
        }
    }

    static async get_data(query, replacements) {
        return await this.db.query(query, {
            replacements: replacements,
            type: "SELECT"
        })
    }

    static async post_data(query, replacements) {
        return await this.db.query(query, {
            replacements: replacements
        })
    }

    static async update_data(query, replacements) {
        return await this.db.query(query, {
            replacements: replacements
        })
    }

    static async delete_data(query, replacements) {
        return await this.db.query(query, {
            replacements: replacements
        })
    }
}


module.exports.DB = DB;