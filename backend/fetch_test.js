async function getUser(){
    try{
        const response=await fetch ('https://jsonplaceholder.typicode.com/users/1');
        if(!response.ok){
            throw new Error('fetch to failed');
        }
        const data=await response.json();
        console.log(data);
    }
    catch(error){
        console.log('Something went wrong',error.message);
    }
}
getUser();