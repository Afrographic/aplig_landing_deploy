
class Consts {
    // static HOST = "http://localhost";
    // static HOST_NAME = "localhost";
    // static PORT = process.env.PORT || 3000;

    static HOST = "http://0.0.0.0";
    static HOST_NAME = "0.0.0.0";
    static PORT = process.env.PORT || 3000;

    static front_host = "http://localhost:4200/#"
    static backend_host = "http://localhost:3000"

    static user_avatar = "15cYPGeNvFlWv7BGWqcF2CdCwgAzWrXU7";

    static ACCESS_TOKEN_SECRET = "bestdeal7840dccdc0f331a40cb417a13f36f7e800Lidav3b13bd4391f5689de581933efde5efbestdeal2b43fd2e54ae54ba137cdc640f66d4a785a94cc45fbdecYoba5fe3b9f1c58cbbf89634";

    static PASSWORD_HASHING_KEY = "3dabestdeal7840dccdc0f331a40cb417a13f36f7bestdeale800Lidav3b13bd4391f5689de581933efde5ef2b43fd2e54ae54ba137cdc640f66d4a785a94cc45fbdecYoba5fe3b9f1c58cbbf89634f19";

    //static stream_url = "https://lidav.onrender.com/api/stream_file_secure/token/token/file_id/"
    static stream_url = "https://yoba-backend.onrender.com/api/stream_file_secure/token/token/file_id/"

    static password_reset_link = "https://yoba-front.onrender.com/#/reset_password"

    static TOTAL_PARTICULIER = 5;
    static TOTAL_PROFESSIONNEL = 15;
    static TOTAL_COMMERCIAL = 20;
    static TOTAL_ENTREPRISE = 25;

    static CHECK_PAYMENT_API = "https://api-checkout.cinetpay.com/v2/payment/check";
    static site_id ="5872622";
    static apikey="953553910665331f6439221.01405994";

    static months = [
        {
            id:1,
            name:"Janvier"
        },
        {
            id:2,
            name:"Fevrier"
        },
        {
            id:3,
            name:"Mars"
        },
        {
            id:4,
            name:"Avril"
        },
        {
            id:5,
            name:"Mai"
        },
        {
            id:6,
            name:"Juin"
        },
        {
            id:7,
            name:'Juillet'
        },
        {
            id:8,
            name:'Aout'
        },
        {
            id:9,
            name:'Septembre'
        },
        {
            id:10,
            name:'Octobre'
        },
        {
            id:11,
            name:'Novembre'
        },
        {
            id:12,
            name:'Decembre'
        }
    ]
    static days = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31];
}

module.exports.Consts = Consts;