# Opportunity Smart Assignment Engine

The **Opportunity Smart Assignment Feature** is an intelligent opportunity distribution solution built in Salesforce Sales Cloud using a decoupled architecture based on clean and performatic solutions.
The goal of this project is to demonstrate a robust architectural approach for orchestrating complex business rules while maintaining separation of concerns, scalability, and high testability.


---
## 🎯 Business Objective

Organizations with segmented sales teams often face challenges such as:
- Manual opportunity assignment;
- Uneven workload distribution;
- Lack of standardized assignment rules;
- Difficulty evolving business logic over time.

This project introduces an intelligent assignment engine that:
- Automatically distributes opportunities;
- Considers multiple business criteria;
- Allows rule evolution without modifying the Flow;
- Maintains a clean and extensible architecture.


---
## Functional Description 

### 🧠 Implemented Business Rules

Assignment decisions for this project will consider:
- Opportunity Amount;
- Geographic region;
- Current rep workload;
- Active pipeline volume;
- Seniority level;
- Assignment strategy logic.

The selected sales representative is determined through a weighted scoring mechanism.

### 🔬 Scoring Strategy 

Weighted scoring formula:

Score = (AvailableCapacity × Weight1) + (SegmentExperience × Weight2) − (CurrentLoad × Weight3)

Weights can evolve without requiring architectural changes.


---
## 📈 Architectural Benefits

- Safe evolution of business rules;
- Maintainable and scalable structure;
- High testability;
- Reusable components;
- Clear responsibility boundaries;
- Reduced Flow complexity.

### 🛠 Technologies Used

- Salesforce Sales Cloud;
- Apex;
- Record-Triggered Flow;
- Salesforce DX;
- Git.

### 🧪 Testability Approach

The architecture enables:
- Isolated unit tests per component;
- Strategy mocking;
- Simulation of complex business scenarios;
- High coverage with low coupling.

## 🚀 Future Enhancements

- Custom Metadata for configurable weights;
- Structured audit logging;
- Fallback queue assignment;
- Assignment monitoring dashboard;
- Additional strategies without modifying core orchestration.


---
## Technical Description 

### 🏗 Architecture Solution

#### 📂 Layers

- Flow Layer: 
    - Record-Triggered Flow;
    - Declarative orchestration only;
    - No complex business logic.

- Invocable Layer
    - Exposed to Flow;
    - Receives structured input;
    - Returns standardized Object;
    - No business logic implemented here.

- Service Layer
    - Core of the application;
    - Orchestrates execution steps;
    - Centralizes decision logic;
    - Controls assignment lifecycle.

#### 🔁 Flow Execution

1. An Opportunity is created;
2. A Record-Triggered Flow is executed;
3. A structured result is returned to the Flow;
4. The Opportunity Owner is updated.


#### 4️⃣ Apex Execution

- Invocable: Apex class called by the flow. Your main function is to connect user interface and Apex Classes;
- Service: Called by the Invocable, this class contains only the logic for this application;
- Filter: Filters eligible sales reps based on region;
- Transformer: Calculates metrics such as open opportunities count, active revenue volume and current workload;
- Enricher: Computes weighted score for each candidate and defines the strategy used. For this case we have HighValueStrategy, StandardStrategy or BalancedLoadStrategy;
- Wrapper: Structured return object containing important informations about the code logic;
- Engine: The place were all the org-wide default logic of oopportunity distribution is placed.

#### 🧩 Patterns Applied

- Separation of Concerns;
- Communication Layer;
- Service Layer;
- Specialized Layer;
- DTO/Wrapper Pattern;
- Single Responsibility Principle;
- Low Coupling;
- High Cohesion.

---
## 📌 Conclusion

This project demonstrates the application of solid architectural principles in Salesforce Sales Cloud, using Flow as a declarative orchestrator and Apex as a structured domain layer.
The solution prioritizes scalability, maintainability, and clean separation of responsibilities, aligning Salesforce development with enterprise-grade architectural standards.
