const { DB } = require("../db");
const { User_Controller } = require("./user_controller");

class Offre_Controller{
    static async get_offre_item(offre_id){
        let offres = await DB.get_data('select * from offre where offre_id=:offre_id',{offre_id});
        if(offres.length == 0) return;
        let offre = offres[0];
        offre.monnaie = await User_Controller.get_user_monnaie(offre.user_id);
        offre.images = await this.get_offre_images(offre_id);
        return offre;
    }
    static async get_offre_images(offre_id){
        let offres = await DB.get_data("select * from offre_image where offre_id=:offre_id",{offre_id});
        return offres;
    }
    static async get_single_offre_image(id){
        let offre_images = await DB.get_data("select * from offre_image where offre_image_id=:id",{id});
        return offre_images[0];
    }
}


module.exports.Offre_Controller = Offre_Controller;