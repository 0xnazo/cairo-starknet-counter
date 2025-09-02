//! Minimal StarkNet counter contract in Cairo 1.
//! Build with: `scarb build`
//!
//! Deploy & interact (example with starkli):
//!   starkli declare ./target/dev/starknet_counter_counter.sierra.json
//!   starkli deploy <class_hash> <owner_address> 0_u128

use starknet::ContractAddress;
use starknet::get_caller_address;

#[starknet::contract]
mod counter {
    use starknet::ContractAddress;
    use starknet::get_caller_address;

    #[storage]
    struct Storage {
        value: u128,
        owner: ContractAddress,
    }

    #[event]
    #[derive(Drop, Serde)]
    enum Event {
        ValueSet: ValueSet,
        Incremented: Incremented,
    }

    #[derive(Copy, Drop, Serde)]
    struct ValueSet {
        new_value: u128,
    }

    #[derive(Copy, Drop, Serde)]
    struct Incremented {
        by: u128,
    }

    #[constructor]
    fn constructor(ref self: ContractState, owner: ContractAddress, initial: u128) {
        self.owner.write(owner);
        self.value.write(initial);
    }

    /// Read current value.
    #[view]
    fn get(self: @ContractState) -> u128 {
        self.value.read()
    }

    /// Increment by an arbitrary amount.
    #[external]
    fn inc(ref self: ContractState, by: u128) {
        let new = self.value.read() + by;
        self.value.write(new);
        self.emit(Event::Incremented(Incremented { by }));
    }

    /// Owner-only setter.
    #[external]
    fn set(ref self: ContractState, new_value: u128) {
        let caller: ContractAddress = get_caller_address();
        assert(caller == self.owner.read(), 'NOT_OWNER');
        self.value.write(new_value);
        self.emit(Event::ValueSet(ValueSet { new_value }));
    }
}
