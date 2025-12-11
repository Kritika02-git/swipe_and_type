const express = require("express");
const http = require("http");

const app = express();
const Port = 5050
var ngrok = require('ngrok');
const socketIo = require('socket.io');

app.use(express.json());   // converts data to json otherwise we get it in unreadable object format
const { users } = require("./collections/users.js")
const { main } = require('./haversine_function.js');
const { onUserLike } = require('./fcm.js');
const { matched } = require('./matchedUsers');
const server = http.createServer(app);
const io = socketIo(server);
app.get('/users', users);

app.post('/users/sending_locations', async (req, res) => {
    console.log("Result", req.body);

    const userId= {
        "idsLiked":req.body.idsLiked,
        "idsSuperLiked": req.body.idsSuperLiked,
        "userId": req.body.userId,
        "preferredGender": req.body.preferredGender,
        "latitude": req.body.latitude,
        "longitude": req.body.longitude
    }

    const allUsers = await main(req.body.userId, req.body.latitude, req.body.longitude, req.body.preferredGender, req.body.idsLiked, req.body.idsSuperLiked);
    console.log(allUsers);

    // const array = await main(req.body.lat, req.body.long);
    // console.log(array);

    res.status(200).send({
        "status-code": '200',
        "message": "Location send successfully and got the list of vectorIds within 100km of range",
        "userId": userId,
        "allUsers": allUsers

        // "listOfRestaurants" : array
    })
});


app.post('/users/sending_notifications', async (req, res) => {
    console.log("Result_Notifications", req.body);

    const userId= {
        "userId": req.body.userId,
        "likedUserId": req.body.likedUserId
    }

    const success = await onUserLike(req.body.userId, req.body.likedUserId);
    console.log(success);

    // const array = await main(req.body.lat, req.body.long);
    // console.log(array);

    res.status(200).send({
        "status-code": '200',
        "message": "Notification Successful",
        "userId": userId,
        "allUsers": success

        // "listOfRestaurants" : array
    })
});


app.post('/users/chat_data', async (req, res) => {
    console.log("Result_Users", req.body);

    const userId= {
        "userId": req.body.userId,
    }

    const success = await matched(req.body.userId);
    console.log("Working", success);

    // const array = await main(req.body.lat, req.body.long);
    // console.log(array);

    res.status(200).send({
        "status-code": '200',
        "message": "Notification Successful",
        "userId": userId,
        "allUsers": success

        // "listOfRestaurants" : array
    })
});


io.on('connection', (socket) => {
    console.log('a user connected');
    
    socket.on('message', (msg) => {
      console.log('message: ' + msg);
      io.emit('message', msg);
    });
  
    socket.on('disconnect', () => {
      console.log('user disconnected');
    });
  });


server.listen(Port, () => {
    console.log(`Localhost running on : https://localhost:${Port}`);
    ngrok.connect(Port).then(ngrokUrl => {
        console.log(`Ngrok tunnel in: ${ngrokUrl}`);
    }).catch(error => {
        console.log(`Couldnt tunnel ngrok: ${error}`);
    })
})