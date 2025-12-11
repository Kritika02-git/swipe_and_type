const { db } = require("./utils/admin.js");


const getAllUsers = async (userId) => {
    const snapshot = await db.collection('users').where('userId', '==', userId).get();
    const users = [];
    snapshot.forEach(doc => {
        users.push(doc.data());
    });
    return users;
}

const matched = async (userId) => {
    const users = await getAllUsers(userId);
    console.log("Hellllooooooo", users);
    const criteriaMet = new Map();
    count = 0;
    users.forEach(e);
        function e(user){
            user.matched.forEach(f);
            function f(matched){
                count++;
                console.log("in count check", count);
            }
            criteriaMet.set(`${count}`, user.matched);
        }
    // user.matched.forEach(e);
    //         function e(user){
    //             count++;
    //         }
    const allUsers = Array.from(criteriaMet);
    console.log("in count check", allUsers);
    return allUsers;
    //const completeValue = new Map();
    // if (users.length > 0) {
    //     users.forEach(e);
    //     function e(user) {
                
    //         console.log("hello world", criteriaMet);
    //     }
    //     const allUsers = Array.from(criteriaMet);
    //     return allUsers;
    // } else {
    //     return [];
    // }

}

module.exports = { matched };