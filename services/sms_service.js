
const client = require('twilio')(accountSid, authToken);

class SMS_Service{

    static send_message(message, to_number) { 
        let message_2 = `${message}`;
        client.messages
            .create({
                body: message_2.trim(),
                from: '+15627356474',
                to: to_number
            }) 
            .then(message => console.log(`Message SID: ${message.sid}`))
            .catch(error => console.error(error));
    } 
} 


module.exports.SMS_Service = SMS_Service;
