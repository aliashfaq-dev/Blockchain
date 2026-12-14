# Assignment 1: Blockchain Fundamentals

**Made by Ali Ashfaq**

**Course:** Blockchain & Smart Contract Development  
**Student:** Ali Ashfaq

Task

Trace a Bitcoin payment from a wallet to a confirmed block. Explain what nodes check, what
miners do, and how Ethereum extends this model by letting users run smart contracts.


Overview

Is assignment mein ek Bitcoin payment ka poora safar samjhaya gaya hai: wallet se transaction
banna, nodes ka usay check karna, miners ka usay block mein shamil karna, aur block ka confirm
hona. Akhir mein ye bataya gaya hai ke Ethereum isi model ko smart contracts ke zariye kaisay
aagay barhata hai.




1. Bitcoin Payment ka Safar: Wallet se Confirmed Block tak

Misaal ke tor par Ali apnay dost Bob ko 0.01 BTC bhejna chahta hai.


Step 1: Wallet transaction banata hai

Wallet asal mein coins apnay andar nahi rakhta. Wallet ke paas private key hoti hai, jo ownership
ka saboot hai. Blockchain par Ali ke address ke saath kuch pehle se mili hui raqmain record
hoti hain, jinhein UTXOs (Unspent Transaction Outputs) kehte hain.

Wallet ye kaam karta hai:

 1. Ali ke UTXOs mein se munasib raqam select karta hai.
 2. Bob ke address par 0.01 BTC bhejnay ka output banata hai.
 3. Agar select ki gayi raqam zyada ho, to baaqi raqam Ali ke apnay address par change ke
    tor par wapas bheji jati hai.
 4. Transaction fee rakhi jati hai, jo miner ko milegi.
 5. Ali ki private key se transaction par digital signature lagta hai. Private key kabhi share
    nahi hoti, sirf signature banta hai.


Step 2: Transaction network par broadcast hoti hai

Signed transaction Bitcoin network ke nodes ko bheji jati hai. Har node usay aagay dusray nodes
tak pohanchata hai, taake poora network us transaction ko dekh sakay.


Step 3: Nodes transaction check karte hain

Har node apnay rules ke mutabiq transaction verify karta hai. Tafseel aglay section mein hai. Agar
transaction sahi ho, node usay apni mempool mein rakh leta hai. Mempool un transactions ki
waiting list hai jo abhi block mein shamil nahi hui.


Step 4: Miner transaction ko block mein shamil karta hai

Miner mempool se transactions select karta hai. Aam tor par zyada fee wali transactions pehle
select hoti hain, kyunkay miner ko fee milti hai.

Miner in transactions ko ek naye block mein rakhta hai, jis mein ye bhi hota hai:

    Pichlay block ka hash, jo naye block ko chain se jorta hai
    Transactions ka Merkle root, jo tamam transactions ka combined fingerprint hai
    Timestamp
    Ek number jisay nonce kehte hain


Step 5: Miner Proof of Work karta hai

Miner nonce ko bar bar badal kar block ka hash nikalta hai. Usay aisa hash chahiye jo network ki
di gayi mushkil shart, yani target, se chhota ho. Yehi mushkil kaam Proof of Work hai.

Jo miner pehle sahi hash dhoondh le, wo apna block poore network ko broadcast kar deta hai.


Step 6: Nodes block verify karte hain

Baaki nodes check karte hain ke block ke tamam rules poore hain: hash target se chhota hai,
transactions valid hain, aur miner ne inaam se zyada naye Bitcoin nahi banaye.

Agar sab sahi ho, nodes block ko apni blockchain mein add kar lete hain. Ali ki transaction ab
confirmed hai, kyunkay wo ek block mein shamil ho chuki hai.


Step 7: Confirmations barhti jati hain

Jab is block ke oopar aur blocks bante hain, har naya block ek aur confirmation hota hai. Zyada
confirmations ka matlab hai transaction ko palatna aur bhi mushkil ho gaya. Isi liye bari payments
ke liye aam tor par 6 confirmations ka intezaar kiya jata hai.


Poora flow ek nazar mein

  Wallet transaction banata aur sign karta hai
          ↓
  Transaction network par broadcast hoti hai
          ↓
  Nodes check kar ke mempool mein rakhte hain
          ↓
  Miner transactions select kar ke block banata hai
          ↓
  Miner Proof of Work se sahi hash dhoondhta hai
          ↓
  Nodes block verify kar ke chain mein add karte hain
          ↓
  Transaction confirmed ho jati hai




2. Nodes Kya Check Karte Hain?

Node wo computer hai jo Bitcoin ke rules follow karta hai aur blockchain ki copy rakhta hai. Node
kisi ek company ke control mein nahi hota; hazaron nodes mil kar network chalate hain.

Transaction milnay par node ye check karta hai:

    Signature sahi hai? Transaction par wahi private key ka signature hai jo coins ke malik ke
    paas hai.
    Coins pehle kharch to nahi ho chukay? Select kiye gaye UTXOs abhi tak unspent hon. Ek hi
    coin do jagah kharch karna double spending kehlata hai, aur node isay reject kar deta hai.
    Raqam sahi hai? Bheji janay wali raqam aur fee, select kiye gaye UTXOs se zyada na ho.
    Format aur rules sahi hain? Transaction ka size, script aur baaki protocol rules poore hon.

Block milnay par node ye bhi check karta hai:

    Block ka hash target se chhota hai, yani Proof of Work sahi hai.
    Block pichlay sahi block se juda hai.
    Block ki tamam transactions valid hain.
    Miner ne sirf allowed inaam aur fees li hain, zyada naye Bitcoin nahi banaye.

Agar koi cheez ghalat ho, node us transaction ya block ko reject kar deta hai. Isi checking ki wajah
se koi bhi shakhs nakli coins nahi bana sakta aur purana record chupke se change nahi kar sakta.


3. Miners Kya Karte Hain?

Miner ka kaam naye blocks banana aur network ko mehfooz rakhna hai.

Miner ye kaam karta hai:

 1. Mempool se transactions select karta hai, aam tor par zyada fee wali pehle.

  2. Un transactions ko ek block mein rakhta hai.
  3. Nonce badal badal kar Proof of Work karta hai, yani target se chhota hash dhoondhta hai.
  4. Sahi hash milnay par block network ko broadcast karta hai.
  5. Inaam ke tor par usay naye Bitcoin aur block ki transaction fees milti hain.

Mining mein bohat computing power aur bijli lagti hai. Yehi mehnat blockchain ko mehfooz
banati hai, kyunkay purana block change karnay ke liye attacker ko wo saara kaam dobara karna
parega, aur wo bhi baaki network se tez.

Bitcoin ki total supply 21 million BTC tak mehdood hai. Waqt ke saath miner ka inaam kam hota
jata hai, is process ko halving kehte hain.


4. Ethereum Is Model Ko Kaisay Aagay Barhata Hai?

Bitcoin ka main kaam digital paisa bhejna hai. Ethereum ne isi blockchain model mein ek bari
cheez add ki: smart contracts.

Smart contract ek program hai jo blockchain par store hota hai. Jab user usay call karta hai,
program ki shartein check hoti hain aur kaam khud bakhud ho jata hai. Middleman ki zaroorat
nahi hoti.

Asaan example: Vending machine mein sahi paisay daalo to cheez khud bahir aa jati hai. Smart
contract bhi isi tarah shartein poori honay par khud kaam kar deta hai.

Ethereum mein payment aur program dono ek hi tarah chalte hain:

  1. User apnay wallet se transaction sign karta hai.
  2. Transaction ya to kisi address ko ETH bhejti hai, ya kisi smart contract ka function call karti
    hai.
  3. Network ke computers Ethereum Virtual Machine (EVM) mein contract ka code chalate
    hain.
  4. Code chalanay ki fee ko gas kehte hain. Gas spam rokti hai aur network chalanay walon ko
    inaam deti hai.
  5. Contract ki state, maslan kis ne kitna paisa jama karwaya, blockchain par update ho jati hai.

Ethereum ab Proof of Work ki jagah Proof of Stake use karta hai. Is mein miners ki jagah
validators hotay hain, jo apna ETH stake kar ke blocks propose aur verify karte hain.

Smart contracts ki wajah se Ethereum par ye sab ban sakta hai:

    ERC-20 tokens
    ERC-721 NFTs
    Decentralized applications (dApps)
    Decentralized Finance (DeFi)

    Lottery, multisignature wallet aur marketplace jaisay programs

Isi liye aagay ki assignments mein hum Solidity mein smart contracts likhenge aur unhein
Foundry mein build, test aur deploy karenge.


References

 1. Satoshi Nakamoto, "Bitcoin: A Peer-to-Peer Electronic Cash System," 2008.
 2. Bitcoin.org — How Bitcoin Works.
 3. Ethereum.org — Introduction to Ethereum and Smart Contracts.

## How to Run / Parhne Ka Tareeqa

**Made by Ali Ashfaq**

Ye ek theory assignment hai, is mein code ya test nahi hai. Clone karke sirf ye README parhna hai:

```bash
git clone https://github.com/aliashfaq-dev/Blockchain.git
cd Blockchain
cd "Assignment 1 Blockchain fundamentals"
```

Phir is folder ki `README.md` kholo — Bitcoin payment ka safar, nodes ki checking, miners ka kaam, aur Ethereum ke smart contracts samjhaye gaye hain.
