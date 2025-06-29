// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IERC20 {
    function totalSupply() external view returns (uint256);
    function balanceOf(address account) external view returns (uint256);
    function transfer(address recipient, uint256 amount) external returns (bool);
    function allowance(address owner, address spender) external view returns (uint256);
    function approve(address spender, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
}

contract StakingContract {
    IERC20 public stakingToken;
    address public owner;

    uint256 public rewardRate = 100; // tokens per second
    uint256 public totalStaked;

    struct Staker {
        uint256 staked;
        uint256 rewardDebt;
        uint256 lastUpdate;
    }

    mapping(address => Staker) public stakers;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(address _stakingToken) {
        stakingToken = IERC20(_stakingToken);
        owner = msg.sender;
    }

    function stake(uint256 _amount) external {
        require(_amount > 0, "Cannot stake zero");

        Staker storage user = stakers[msg.sender];
        _updateRewards(msg.sender);

        stakingToken.transferFrom(msg.sender, address(this), _amount);
        user.staked += _amount;
        totalStaked += _amount;
    }

    function withdraw(uint256 _amount) external {
        Staker storage user = stakers[msg.sender];
        require(_amount <= user.staked, "Not enough staked");

        _updateRewards(msg.sender);

        user.staked -= _amount;
        totalStaked -= _amount;
        stakingToken.transfer(msg.sender, _amount);
    }

    function claimRewards() external {
        _updateRewards(msg.sender);

        Staker storage user = stakers[msg.sender];
        uint256 reward = user.rewardDebt;
        require(reward > 0, "No rewards");

        user.rewardDebt = 0;
        stakingToken.transfer(msg.sender, reward);
    }

    function _updateRewards(address _user) internal {
        Staker storage user = stakers[_user];

        if (user.staked > 0) {
            uint256 timeDiff = block.timestamp - user.lastUpdate;
            uint256 newReward = timeDiff * rewardRate * user.staked / 1e18;
            user.rewardDebt += newReward;
        }

        user.lastUpdate = block.timestamp;
    }

    function setRewardRate(uint256 _rate) external onlyOwner {
        rewardRate = _rate;
    }

    function emergencyWithdraw() external onlyOwner {
        uint256 balance = stakingToken.balanceOf(address(this));
        stakingToken.transfer(owner, balance);
    }
}