const { DB } = require("../db");

class CommuanuteController {
  static async owns(user_id, communaute_id) {
    let communautes = await DB.get_data(
      "select * from communaute where user_id=:user_id and communaute_id=:communaute_id",
      { user_id, communaute_id }
    );
    return communautes.length > 0;
  }

  static async get_communaute_item(communaute_id){
    let communautes = await DB.get_data("select * from communaute where communaute_id=:communaute_id",{communaute_id});
    let item = communautes[0];
    //get latest message
    let chat_id = item.chat_id;
    let messages = await DB.get_data("select * from chat_message where chat_id=:chat_id order by chat_message_id DESC limit 1 ",{chat_id})
    if(messages.length > 0){
        item.latest_message = messages[0].message;
    }else{
        item.latest_message = "Aucun message...";
    }
    item.total_members = await this.get_total_members(communaute_id);
    return item;
  }

  static async get_total_members(communaute_id){
    let res = await DB.get_data("select count(*) as total from communaute_user where communaute_id =:communaute_id",{communaute_id})
    return res[0].total;
  }
}

module.exports.CommuanuteController = CommuanuteController;
