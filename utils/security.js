const jwt = require("jsonwebtoken");
const crypto = require("crypto");
const { Consts } = require("../consts");
const { DB } = require("../db");


class Security {

    static authenticateToken(req, res, next) {
        const authHeader = req.headers['authorization'];
        const token = authHeader && authHeader.split(' ')[1];

        if (token == null) return res.sendStatus(403);
       
        jwt.verify(token, Consts.ACCESS_TOKEN_SECRET, async (err, user_data) => {
            if (err) return res.sendStatus(403);
            req.body.user_data = user_data
            req.body.token = token;
            next();
        })
    }

    static async is_verified(req, res, next) {
        try {
            let user_id = req.body.user_data.user_id;
            let users = await DB.get_data("select * from user where user_id = :user_id and (phone_verified=1 or email_verified = 1)",{user_id});
            if (users.length > 0) {
                next();
            } else {
                return res.sendStatus(403);
            }
        } catch (error) {
            return res.sendStatus(403);
        }

    }

    static async is_banned(user_id) {
        try{
            let users = await DB.get_data("select * from user_ban where user_id=:user_id",{user_id});
            return users.length > 0;
        } catch (error) {
            return true
        }
      
    }

    static async is_admin(req, res, next) {
        try {
            let user_id = req.body.user_data.user_id;
            let admins = await DB.get_data("select * from admin where user_id=:user_id",{user_id})

            if (admins.length > 0) {
                next();
            } else {
                return res.sendStatus(403);
            }
        } catch (error) {
            return res.sendStatus(403);
        }

    }

    static async is_top_admin(req, res, next) {
        // try {
        //     let user_id = req.body.user_data.user_id;
        //     let admins = await DB.get_data("select * from top_admin where user_id=:user_id",{user_id})

        //     if (admins.length > 0) {
        //         next();
        //     } else {
        //         return res.sendStatus(403);
        //     }
        // } catch (error) {
        //     return res.sendStatus(403);
        // }

    }

    static async is_super_admin(req, res, next) {
        // try {
        //     let user_id = req.body.user_data.user_id;
        //     let admins = await DB.get_data("select * from super_admin where user_id=:user_id",{user_id})

        //     if (admins.length > 0) {
        //         next();
        //     } else {
        //         return res.sendStatus(403);
        //     }
        // } catch (error) {
        //     return res.sendStatus(403);
        // }

    }

    static async user_exist(user_id) {
        try {
            let users =await DB.get_data("select * from user where user_id=:user_id",{user_id});
            return users.length > 0;
        } catch (error) {
            return false
        }
       
    }

    static encryptPassword(password) {
        return crypto
            .createHmac("sha256", Consts.PASSWORD_HASHING_KEY)
            .update(password)
            .digest("hex");
    }

    static generateToken(user_data) {
        //Expire in 1 year
        return jwt.sign({ user_id: user_data.user_id }, Consts.ACCESS_TOKEN_SECRET, { expiresIn: '1y' });
    }

    static generate_password_token(userData) {
        // 10 min lasting token
        return jwt.sign(userData, Consts.ACCESS_TOKEN_SECRET, { expiresIn: '10m' });
    }

}


module.exports.Security = Security;