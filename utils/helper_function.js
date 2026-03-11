
const uuid = require("uuid");
const { addDays } = require("date-fns");
const { EmailService } = require("../services/email_service");
const moment = require('moment');


 
class HelperFunction {

    // static add_days_to_current_date(days) {
    //     const currentDate = new Date(); 
    //     console.log(currentDate);
    //     const newDate = addDays(currentDate,  days );
    //     return newDate;
    // }

    static add_days_to_current_date( daysToAdd) {
        const currentDate = new Date();
        const newDate = moment(currentDate).add(daysToAdd, 'days').toDate();
        return newDate;
    }

    static add_days_to_date(inputDate, daysToAdd) {
        const newDate = moment(inputDate).add(daysToAdd, 'days').toDate();
        return newDate;
    }

    // static add_days_to_date(currentDate,days) {
    //     const newDate = addDays(currentDate,  days );
    //     return newDate;
    // }

    static generate_unique_id_from_time() {
        let date = new Date();
        let year = date.getFullYear();
        let month = date.getMonth() + 1;
        let day = date.getDay();
        let hours = date.getHours();
        let minutes = date.getMinutes();
        let seconds = date.getSeconds();
        let milliseconds = date.getMilliseconds();
        return `${year}${month}${day}${hours}${minutes}${seconds}${milliseconds}`;
    }


    static Ucase(str) {
        return (str.charAt(0).toUpperCase() + str.slice(1));
    }

    static removeUselessWhiteSpace(str) {
        return str.trim().replaceAll(/\s+/g, " ");
    }

    rand(min, max) {
        return Math.floor(Math.random() * (max - min)) + min;
    }

    static rand(min, max) {
        return Math.floor(Math.random() * (max - min)) + min;
    }

    static generate_activation_code() {
        return uuid.v1().toString().substring(0, 5).toUpperCase();
    }



    static add_days(date, days) {
        var result = new Date(date);
        result.setDate(result.getDate() + days);
        return result;
    }

    static add_hours(date, hours) {
        date.setHours(date.getHours() + hours);

        return date;
    }

  

    static validEmail(email) {
        return (/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/.test(email));
    }



    static get_extension(file_name) {
        let file = file_name.split(".");
        return file[file.length - 1];
    }

    static get_file_name(file_name) {
        let file = file_name.split(".");
        return file[0];
    }

    static secure_password(password) {
        // let regex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/;
        // return regex.test(password);
        return password.length >= 8;
    }

    static valid_phone(phone) {
        let regex = /^(\+\d{1,3}\s?)?((\(\d{3}\)\s?)|\d{3}(\s|-?))(\d{3}(\s|-?))(\d{4})(\s?(([E|e]xt[:|.|]?)|x|X)(\s?\d+))?$/;
        return regex.test(phone);
    }


    static toRadians(degrees) {
        return degrees * Math.PI / 180;
    }
    
    static haversineDistance(lat1, lon1, lat2, lon2) {
        const R = 6371; // Rayon de la Terre en km
        const dLat = this.toRadians(lat2 - lat1);
        const dLon = this.toRadians(lon2 - lon1);
        const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
                  Math.cos(this.toRadians(lat1)) * Math.cos(this.toRadians(lat2)) *
                  Math.sin(dLon / 2) * Math.sin(dLon / 2);
        const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        return R * c;
    }
    
    static isPointInRadius(centerLat, centerLon, pointLat, pointLon, radius) {
        const distance = this.haversineDistance(centerLat, centerLon, pointLat, pointLon);
        return distance <= radius;
    }
    
    // Exemple d'utilisation
    // const centerLat = 48.8566; // Latitude de Paris
    // const centerLon = 2.3522;  // Longitude de Paris
    // const pointLat = 48.8584;  // Latitude de la Tour Eiffel
    // const pointLon = 2.2945;   // Longitude de la Tour Eiffel
    // const radius = 5;          // Rayon en km
    
    // console.log(isPointInRadius(centerLat, centerLon, pointLat, pointLon, radius)); // true ou false

    static generate4DigitsCode(){
        let numbers = [0,1,2,3,4,5,6,7,8,9];
        let code="";
        for(let i = 0 ; i<=3;i++){
            let index = this.rand(0,numbers.length-1);
            let digit = numbers[index];
            code+=`${digit}`;
        }
        return code;
    }

    static replace_space_with_underscore(str) {
        str = str.trim().replaceAll(/\s+/g, "_");
        return str.trim().replaceAll(/\/+/g, "_");
    }
    
}



module.exports.HelperFunction = HelperFunction;