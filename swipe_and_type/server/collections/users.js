const { db } = require("../utils/admin.js");

exports.users = async(req,res) => {
    const userRef = db.collection('users');
    try {
        console.log("inside try block for users get");
       await userRef.get().then((snapshot) => {
        const data = snapshot.docs.map((doc)=> ({
            id: doc.id,
            ...doc.data(),
        }));
        console.log(data);
        return res.status(201).json(data);
       })
       } catch(error){
        return res.status(500).json({general: 'Something went wrong in users module, please try again later'});
       }
    };