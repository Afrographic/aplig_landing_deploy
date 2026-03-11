const cron = require('node-cron');
const { DB } = require('../db');
const { compareAsc } = require("date-fns");
const { HelperFunction } = require('../utils/helper_function');
const { Drive_Service } = require('./drive/drive');
const { EmailService } = require('./email_service');
const { Consts } = require('../consts');
const moment = require('moment');
const { SMS_Service } = require('./sms_service');
const { HelperFile } = require('../utils/helper_file');

class Cron_Job {

      // remove expired pubs
      static check_pub_expiration() {
        // Schedule a task to run every two hours
        cron.schedule('*/30 * * * *', async function () {
            let pubs = await DB.get_data("select * from pub");
            if (pubs.length == 0) return;
            for (const pub of pubs) {
                let current_date = new Date();
                let compare_state = compareAsc(pub.expired_at, current_date);
                // ceci signifie que le sponsoring a deja expire
                if (compare_state == -1) {
                    HelperFile.deleteFileFromServer(pub.url)
                    let pub_id = pub.pub_id;
                    await DB.delete_data("delete from pub where pub_id=:pub_id", { pub_id });
                }
            }
        });
    }


}

module.exports.Cron_Job = Cron_Job;


