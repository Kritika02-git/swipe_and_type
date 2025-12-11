const { db } = require("./utils/admin.js");
const { haversineDistance } = require("./utils/haversine.js")


const getAllUsers = async () => {
    const snapshot = await db.collection('users').get();
    const users = [];
    snapshot.forEach(doc => {
        users.push(doc.data());
    });
    return users;
}

const main = async (userId, latitude, longitude, preferredGender, idsLiked, idsSuperLiked) => {
    const users = await getAllUsers();
    const criteriaMet = new Map();
    //const completeValue = new Map();
    if (users.length > 0) {
        const coords1 = {
            latitude: latitude,
            longitude: longitude
        }

        users.forEach(e);
        function e(user) {
            const coord2 = {
                latitude: user.latitude,
                longitude: user.longitude
            };
            console.log(`User's gender: ${user.gender}`);
            // console.log(`Preferred genders: ${preferredGender.join(', ')}`);
            if (preferredGender.includes(user.gender)) {
                console.log(`${user.userId}, ${userId}`);
                if (!idsLiked.includes(user.userId)) {
                    if (!idsSuperLiked.includes(user.userId) && (user.userId != userId)) {
                        console.log(`${user.username}  's ${user.gender}`)
                        const distance = haversineDistance(coords1, coord2);
                        console.log(`Distance between User's Location and ${user.username} is ${distance.toFixed(2)} km`);
                        if (distance < 100) {
                            criteriaMet.set(`${user.userId}`, distance);
                            //criteriaMet.add(completeValue);
                        }
                    }
                }
            }

            console.log("hello world", criteriaMet);
        }
        const allUsers = Array.from(criteriaMet);
        return allUsers;
    } else {
        return [];
    }

}

module.exports = { main };