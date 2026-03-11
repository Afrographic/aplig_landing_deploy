
class Real_Time {

    static init(io) {

        io.on('connection', (socket) => {

            console.log("===============");
            console.log("New connection");
            console.log("===============");

            socket.on('disconnect', () => {
                console.log("===============");
                console.log("New Disconnection");
                console.log("==============="); 
            });

            socket.on('join_room', chat_id => {
                console.log("You joined room", chat_id);
                socket.join(chat_id);
            })

            socket.on('new_message', message => {
                socket.to(message.chat_id).emit('new_message', message);
            })

            socket.on('delete_message', message => {
                socket.to(message.chat_id).emit('delete_message', message);
            })


        });
    }
}



module.exports = Real_Time;