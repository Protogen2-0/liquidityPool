import {Contract, ethers} from "ethers";

export class MyContract {
    abi;
    address;
    provider;
    signer;
    contract;
    constructor(abi, address) {
        this.abi = abi;
        this.address = address;
    }

    async deploy() {
        if(!this.provider){
            this.provider = new ethers.BrowserProvider(window.ethereum)
        }
        if(!this.signer){
            this.signer = await this.provider.getSigner();
        }
        if(!this.contract){
            this.contract = new Contract(this.address, this.abi, this.signer)
        }
    }
    async createPool(){
        await this.deploy();
        return await this.contract.createPool();
    }
    async getPools(){
        await this.deploy();
        return await this.contract.getPools();
    }
    async getFactory(){
        await this.deploy();
        return await this.contract.getFactory();
    }
    async swapToken(token, amount){
        await this.deploy();
        return await this.contract.swapToken(token, amount);
    }
    async liquidate(token, amount){
        await this.deploy();
        return await this.contract.liquidate(token, amount);
    }
    async getPool(){
        await this.deploy();
        return await this.contract.getPool();
    }
    async deposit(amount){
        await this.deploy();
        return await this.contract.deposit(amount)
    }
    async withdraw(){
        await this.deploy();
        return await this.contract.withdraw()
    }
    async getStacking(){
        await this.deploy();
        return await this.contract.getStacking()
    }
}