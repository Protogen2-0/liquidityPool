start cmd /k "cd geth && DEL geth & geth --datadir "./" --http --http.addr 127.0.0.1 --http.port 8545 --http.api="eth,web3,net" --dev"
start cmd /k "cd front && npm run dev -- --open"
start cmd /k "cd hardhat && npx hardhat ignition deploy ignition/modules/deploy.ts --network geth"