
const nodemailer = require('nodemailer');

const AFRO_LOGO = "/../public/yoba.png";

class EmailService {
    static transporter;
    static init() {
        this.transporter = nodemailer.createTransport({
            host: 'smtp.gmail.com',
            port: 587,
            auth: {
                user: "monraa.tech@gmail.com",
                pass: "rpbhkteviabchret",
            },
        });

        this.transporter.verify(function(error, success) {
            if (error) {
              console.log('Connection error:', error);
            } else { 
              console.log('Server is ready to take our messages');
            }
          });
        // this.transporter = nodemailer.createTransport({
        //     host: 'smtp.1blu.de',
        //     port: 465,
        //     secure:true,
        //     auth: {
        //         user: "support@yoba.app",
        //         pass: '7s5@mOy3TC)GTiMO',
        //     },
        // });

        // this.transporter.verify(function(error, success) {
        //     if (error) {
        //       console.log('Connection error:', error);
        //     } else {
        //       console.log('Server is ready to take our messages');
        //     }
        //   });

    }

    static async send_welcome_message(username,email){
        let body = `
        <p>Cher ${username}</p>
        <p>Bienvenue sur YOBA! 🌍🎉</p>
        <p>La super  plateforme conçue pour  faire du business .Nous sommes ravis de vous accueillir dans votre nouvelle plateforme d'annonces.
        Que vous soyez à la recherche d'un bien immobilier, d'un emploi, d'une voiture, ou que vous souhaitiez simplement vendre un article ou proposer un Service, YOBA est là pour vous aider à réaliser vos objectifs. Naviguez facilement, trouvez ce dont vous avez besoin en toute simplicité et en toute sécurité.
        </p>
        <div style="height:8px"></div>
        <p>Explorez les offres, publiez vos annonces, et connectez-vous avec une communauté dynamique à travers tout les continents. Chez YOBA, nous mettons le monde  à votre portée.</p>
        <div style="height:8px"></div>
        <p>Pensez á vous vérifier votre compte et vous authentifier pour mieux utiliser Yoba.
        profiter pleinement de la plateforme en passant sur un compte Premium </p>
        <div style="height:8px"></div>
        <p>Merci de faire partie de notre  grande communauté !</p>
        <div style="height:8px"></div>
        <p>YOBA - Votre passerelle vers de meilleures opportunités!
        </p>

        `
        this.send_email(email,"Bienvenue sur Yoba",body);
    }

    static async send_account_activation_code(username, email, code) {
        try {
            let body = `
                <div style="padding:18px;border:1px solid rgba(170, 170, 170, 0.616);border-radius:12px;">
                  <p>Hi ${username},</p>
                  <p>Merci de faire partie de la grande communauté YOBA,</p>
                  <h1>${code}</h1>
                  <p>est le code de verification de votre compte sur Yoba</p>
                </div>
               
                `;

            this.send_email(email,"Verification de compte",body);

        } catch (error) {
            console.log(error)
        }

    }


    static async send_account_unlock_code(username, email, code) {
        try {
            let body = `
                <div style="padding:18px;border:1px solid rgba(170, 170, 170, 0.616);border-radius:12px;">
                  <p>Hi ${username},</p>
                  <h1>${code}</h1>
                  <p>est le code de deverouillage de la zone de modification de mot de passe  de votre compte sur Yoba</p>
                </div>
               
                `;

            this.send_email(email,"Code de deverouillage",body);

          

        } catch (error) {
            console.log(error)
        }

    }


    static async send_password_reset_link(username, email, reset_password_link) {
        try {
            let body = `
                <div style="padding:18px;border:1px solid rgba(170, 170, 170, 0.616);border-radius:12px;">
                  <p>Hi ${username},</p>
                  <p>Cliquez sur le lien ci dessous pour reinitialiser votre mot de passe</p>

                  <a href="${reset_password_link}" style='text-decoration:none;' >
                    <div style="box-sizing:border-box;background-color:#795548;color:white;padding:16px;border-radius:8px;margin:8px 0px;width:100%;text-align:center;">
                        Reinitialiser mon mot de passe
                    </div>
                
                  </a>
                  <div style="margin-top:16px;border:1px solid red;color:red;padding:16px;border-radius:8px;text-align:center;margin:8px 0px;">Ce lien expire dans 10 minutes</div>
                </div>
                
                `;

            this.send_email(email,"Yoba Reinitialisation de mot de passe",body);


        } catch (error) {
            console.log(error)
        }

    }

    

    static send_email(email,subject,body){
        body = body.trim();
        
        this.transporter.sendMail({
            from: 'Afrographix', // sender address
            to: email, // list of receivers
            subject: subject,
            attachments: [
                // {
                //     filename: 'yoba.png',
                //     path: __dirname + AFRO_LOGO,
                //     cid: 'yoba'
                // },
                // {
                //     filename: 'linkedin.png',
                //     path: __dirname + "/../public/linkedin.png",
                //     cid: 'linkedin'
                // },
                // {
                //     filename: 'facebook.png',
                //     path: __dirname + "/../public/facebook.png",
                //     cid: 'facebook'
                // },
                // {
                //     filename: 'playstore.png',
                //     path: __dirname + "/../public/playstore.png",
                //     cid: 'playstore'
                // },
                // {
                //     filename: 'appstore.png',
                //     path: __dirname + "/../public/appstore.png",
                //     cid: 'appstore'
                // },
            ], // Subject line
            html: `
            <center>
               <div style="max-width:600px;width:100%">
                    <div style="padding:16px;background-color:#FFEFF4;text-align:center;">
                    <div style="color:#3C67AF">BestDeal</div>
                    </div>
                    <h1>${subject}</h1>
                    <div style="padding:32px;text-align:left !important;">
                       
                          ${body}
                       
                    </div> 
                </div>
            </center>
            
            `, // html body
        }).then(info => {
            console.log({ info });
        }).catch(console.error);
    }
}


module.exports.EmailService = EmailService;