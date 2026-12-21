import {Header} from "../elements/Header.jsx";
import {useContext, useEffect, useState} from "react";
import {Context} from "../../core/Context.jsx";
import {MyContract} from "../../core/Contract.js";
import abi from "../../core/abi.json"
import {Button, FormControl} from "react-bootstrap";

export const UserPage = () => {

    const {wallet} = useContext(Context)

    const [contract, setContract] = useState(null);
    const [address, setAddress] = useState("");
    const [funcName, setFuncName] = useState("");
    const [params, setParams] = useState([]);

    useEffect(() => {
        if(!contract && address){
            setContract(new MyContract(abi.factory, address));
        }
    },[])

    const call = async () => {
        setContract(new MyContract(abi.factory, address));
        await contract[funcName](params);
    }

    return (
        <>
            <Header />
            {wallet ?
                <>
                    wallet: {wallet}
                </>
                :
                "no wallet"
            }
            <FormControl onChange={(e) => setAddress(e.target.value)} placeholder="give addr of contract"/>
            <FormControl onChange={(e) => setFuncName(e.target.value)} placeholder="give func name"/>
            <FormControl onChange={(e) => setParams(e.target.value.split(","))} placeholder="params"/>
            <Button onClick={call}>call func</Button>
        </>
    )
}