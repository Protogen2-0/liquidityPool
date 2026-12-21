import {createContext, useState} from "react";

const Context = createContext({});

const ContextProvider = ({ children }) => {

    const [wallet, setWallet] = useState(localStorage.getItem("wallet") || '');

    const login = async() => {
        const wallets = await window.ethereum.request({method: "eth_requestAccounts"})
        setWallet(wallets[0])
        localStorage.setItem("wallet", wallets[0])
    }

    const logout = () => {
        setWallet("");
        localStorage.removeItem("wallet");
    }

    const values = {
        wallet, login, logout,
    }
    return <Context.Provider value={values}>{children}</Context.Provider>;
}

export {ContextProvider, Context};