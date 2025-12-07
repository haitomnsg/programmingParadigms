class Problem:
    def __init__(self, initial_state, goal_state, operators):
        self.initial_state = initial_state
        self.goal_state = goal_state
        self.operators = operators

    def is_goal_reached(self, state):
        return state == self.goal_state

    def get_applicable_operators(self, state):
        return [op for op in self.operators if op['precondition'](state)]

    def apply_operator(self, state, operator):
        return operator['effect'](state)

def gps(problem):
    from collections import deque
    visited = set()
    queue = deque([(problem.initial_state, [])])

    while queue:
        current_state, path = queue.popleft()
        
        if problem.is_goal_reached(current_state):
            return path
        
        if str(current_state) in visited:
            continue
        visited.add(str(current_state))
        
        for operator in problem.get_applicable_operators(current_state):
            new_state = problem.apply_operator(current_state, operator)
            queue.append((new_state, path + [operator['name']]))
    
    return None