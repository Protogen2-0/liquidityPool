import {Link} from "react-router-dom";
import {Context} from "../../core/Context.jsx";
import {useContext} from "react";

export const Header = () => {

    const {wallet, logout, login} = useContext(Context);

    return (
        <div style={{background: "#3745b3"}}>
            {wallet ?
                <Link to="/" style={{color: "white"}} className={"btn"} onClick={logout}>выйти</Link>
                :
                <Link to="/" style={{color: "white"}} className={"btn"} onClick={login}>войти</Link>
            }
        </div>
    )
}