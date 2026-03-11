const express = require("express");
const app = express();
const http = require("http").createServer(app);
const io = require('socket.io')(http, {
    cors: {
        origin: "*",
        methods: ["GET", "POST"],
        credentials: true
    }
});
const path = require("path");
const cookieParser = require("cookie-parser");
const fileUpload = require("express-fileupload");
const { Consts } = require("./consts.js");
const { EmailService } = require("./services/email_service.js");
const { Drive_Service } = require("./services/drive/drive.js");
const { DB } = require("./db.js");
const { SMS_Service } = require("./services/sms_service.js");
const { HelperFunction } = require("./utils/helper_function.js");
const { Cron_Job } = require("./services/cron_job.js");
const Real_Time = require("./services/real_time.js");


// init upload dependencies
app.use(express.json());
app.use(fileUpload());
app.use(express.urlencoded()); 
app.use(cookieParser());

app.use((req, res, next) => {
    res.header('Access-Control-Allow-Origin', '*'); // Allow requests from any origin (you can restrict this to specific origins)
    res.header('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS,PATCH '); // Include OPTIONS method
    res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept, Authorization'); // Include Authorization header
    next();
});

// init the static folder
app.use(express.static(path.join(__dirname, "public")));


// adding routes
app.use("/api", require("./app/user.js"));
app.use("/api", require("./app/country.js"));
app.use("/api", require("./app/region.js"));
app.use("/api", require("./app/city.js"));
app.use("/api", require("./app/faq.js"));
app.use("/api", require("./app/condition_about.js"));
app.use("/api", require("./app/notification.js"));
app.use("/api", require("./app/offre.js"));
app.use("/api", require("./app/wallet.js"));
app.use("/api", require("./app/comptes_best_deal.js"));
app.use("/api", require("./app/public.js"));
app.use("/api", require("./app/vue.js"));
app.use("/api", require("./app/nextbridge.js"));
app.use("/api", require("./app/chat.js"));
app.use("/api", require("./app/depot.js"));
app.use("/api", require("./app/pub.js"));
app.use("/api", require("./app/signal_offre.js"));
app.use("/api", require("./app/signal_user_chat.js"));
app.use("/api", require("./app/favoris.js"));
app.use("/api", require("./app/communaute.js"));
app.use("/api", require("./app/categorie.js"));

 
//DB.init();
//EmailService.init();
Real_Time.init(io); 
//Cron_Job.check_pub_expiration();
 


http.listen(Consts.PORT, Consts.HOST_NAME, () => console.log(`App is listening on port ${Consts.PORT}.`));


// (async () => {
//     let own = await HelperFunction.delete_table_image("question",2);
//     console.log("Own it",own);
// })();
 
// test account email: bruneltesse@gmail.com
// test account password: !qQQsa445sdasfffd%%49
// test annonce : http://localhost:4200/#/annonce/Tesse_Brunel/2/Vente_de_voiture
// Ranel affiliation : 5vvmlllln

// transaction_id : i80weeeer
// transaction_token: 1c6337fe4d687201a1c5c01bd8fa49f37920e8a3666f7d38cafa8b03d054110f0e6437d3b8e941cb82f03c32fe900af90d09d0d9db2e95

/*  
de realiser un certain nombre de choses, donc soyez donc pret pour ca, merci beaucoup
{
  transaction_id: '5tzmi2cku',
  token: '6232b9b720b7ec12cb1e282e477b23a5dad039bbf444cf4db6624dbe4a0186983387fdb58bd68ab705ff49f5045065ee741e2b9307ff2d'
} 
 
cinetpay-email : fabricefotue@gmail.com 
cp -password: pA787F-U$BVr
*/




