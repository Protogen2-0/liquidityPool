import {ContextProvider} from "./core/Context.jsx";
import {Router} from "./core/Router.jsx"
import {RouterProvider} from "react-router-dom";

function App() {
  return (
      <ContextProvider>
        <RouterProvider router={Router}></RouterProvider>
      </ContextProvider>
  )
}

export default App
