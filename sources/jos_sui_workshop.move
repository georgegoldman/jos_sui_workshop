module jos_sui_workshop::jos_sui_workshop {
    
    const NOT_ALLOWED: u64 = 0001;
    // const PREFIX:u64 = 1_000_000_000;

    public struct JosSui has store, key {
        id: UID,
        name: std::string::String,
        description: std::string::String,
        url: sui::url::Url,
        owner: address
    }

    entry fun create_nft(
        name: std::string::String, 
        description: std::string::String,
        url: std::ascii::String,
        ctx: &mut TxContext
        ){

            let new_nft = JosSui {
                id: object::new(ctx),
                name,
                description,
                url: sui::url::new_unsafe(url),
                owner: ctx.sender()
            };

            transfer::public_transfer(new_nft, ctx.sender())
    }

    entry fun transfer_to_recipient(
        // sender: address, 
        recipient: address,
        nft:  JosSui,
        ctx: &TxContext
        ){
            assert!(nft.owner == ctx.sender(), NOT_ALLOWED);
            transfer::public_transfer(nft, recipient);
    }


    entry fun burn_nft(nft: JosSui) {
        let JosSui { id: id, name: _, description: _, url: _, owner: _  } = nft;
        object::delete(id);
    }
}