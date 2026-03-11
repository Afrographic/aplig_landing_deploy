const fs = require("fs");
const { google } = require("googleapis");
const apikeys = require("./api_key.json");
const { Readable } = require('stream');
const { HelperFunction } = require("../../utils/helper_function");

const SCOPE = ["https://www.googleapis.com/auth/drive"];

class Drive_Service {

    static jwt_client;
    static drive;

    static async init() {
        await this.authorize();
        this.drive = google.drive({
            version: 'v3',
            auth: this.jwt_client
        });
        console.log("Google drive service inited!");
    }

    static async authorize() {
        this.jwt_client = new google.auth.JWT(
            apikeys.client_email,
            null,
            apikeys.private_key,
            SCOPE
        );

        await this.jwt_client.authorize();
    }



    static async upload_file(file_name, buffer) {
        try {
            let file_name_fd = HelperFunction.get_file_name(file_name);
            let file_id = HelperFunction.generate_unique_id_from_time();
            let extension = HelperFunction.get_extension(file_name);

            var file_meta_data = {
                name: `${file_name_fd}_${file_id}.${extension}`,
                parents: ["1mfgghKxI97UWXyGi2xQujGRb3kldCBjn"]
            };

            // Parents:[1C818nQidK_RMKEJZXx2qfrHl_X7bKHiS] is the id of the folder in Google Drive

            const response = await this.drive.files.create({
                resource: file_meta_data,
                media: {
                    body: Readable.from(buffer)
                },
                fields: "id"
            });

            return response.data.id;

        } catch (error) {
            console.log(error.message);
        }

    }


    static async delete_file(file_id) {
        try {
            await this.drive.files.delete({
                fileId: file_id
            })

        } catch (error) {
            console.log(error.message);
        }
    }

    static async stream_file(file_id) {
        try {
            let response = await this.drive.files.get(
                { fileId: file_id, alt: 'media' },
                { responseType: 'stream' }
            )
            return response.data;
        } catch (error) {
            console.log(error.message);
        }
    }

    static async get_file_details(file_id) {
        try {
            let response = await this.drive.files.get(
                {
                    fileId: file_id,
                    fields: 'id, name, size'
                },
            )
            return response.data;
        } catch (error) {
            console.log(error.message);
        }
    }


}

module.exports.Drive_Service = Drive_Service;