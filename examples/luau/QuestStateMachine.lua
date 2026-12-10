--!strict
-- Example quest state machine. Adapt the data model and persistence layer.

export type QuestState = "Locked" | "Available" | "Active" | "Completed" | "Claimed"

export type Quest = {
    state: QuestState,
    progress: number,
    target: number,
}

local QuestStateMachine = {}

function QuestStateMachine.Activate(quest: Quest): boolean
    if quest.state ~= "Available" then
        return false
    end

    quest.state = "Active"
    return true
end

function QuestStateMachine.AddProgress(quest: Quest, amount: number): boolean
    if quest.state ~= "Active" then
        return false
    end

    if amount <= 0 or amount ~= amount then
        return false
    end

    quest.progress = math.min(quest.progress + amount, quest.target)

    if quest.progress >= quest.target then
        quest.state = "Completed"
    end

    return true
end

function QuestStateMachine.Claim(quest: Quest): boolean
    if quest.state ~= "Completed" then
        return false
    end

    quest.state = "Claimed"
    return true
end

return QuestStateMachine
