const { DB } = require("../db");

class Notification_Controller{
    static new_notif(user_id,notif_content){
        let created_at = new Date();
        DB.post_data("insert into notification(user_id,notif_content,created_at) values(:user_id,:notif_content,:created_at)",{user_id,notif_content,created_at})
    }
}

module.exports.Notification_Controller = Notification_Controller;