import {createBrowserRouter} from "react-router-dom";
import {UserPage} from "../ui/pages/UserPage.jsx";

export const Router = createBrowserRouter([
    {
        path: "/",
        element: <UserPage/>
    }
])