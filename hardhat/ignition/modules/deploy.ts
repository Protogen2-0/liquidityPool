import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("CounterModule", (m) => {
  const user = m.getAccount(1)      

  const gerda = m.contract("Token", [BigInt(10 ** 18), 100000, "GerdaCoin", "GERDA"], {id:"GerdaCoin"})
  const krendel = m.contract("Token", [BigInt(1.5 * 10 ** 18), 100000, "KrendelCoin", "KRENDEL"], {id:"KrendelCoin"})
  const rtk = m.contract("Token", [BigInt(3 * 10 ** 18), 100000, "RTKCoin", "RTK"], {id:"RTKCoin"})
  const lp = m.contract("Token", [BigInt(6 * 10 ** 18), 100000, "Professional", "PROFI"], {id:"Professional"})

  const pool1 = m.contract("Pool", [gerda, krendel, lp, user, 1500, 1000], {id:"pool1"})
  const pool2 = m.contract("Pool", [krendel, rtk, lp, user, 2000, 1000], {id:"pool2"})

  const factory = m.contract("Factory", [gerda, krendel, rtk, lp, pool1, pool2]);

  const staking = m.contract("Staking", [krendel]);

  return{
    gerda,
    krendel,
    rtk,
    lp,
    pool1,
    pool2,
    factory,
    staking
  }

});

