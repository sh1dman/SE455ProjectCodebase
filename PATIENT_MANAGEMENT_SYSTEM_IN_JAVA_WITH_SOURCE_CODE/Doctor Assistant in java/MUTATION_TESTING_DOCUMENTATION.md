# Mutation Testing Documentation

## Project: Doctor Assistant - Patient Management System

## Selected Class for Mutation Testing: `PatientBLL.java`

**Location:** `src/getway/bll/PatientBLL.java`

---

## Why PatientBLL is Ideal for Mutation Testing

The `PatientBLL` (Business Logic Layer) class is an excellent candidate for mutation testing because it contains complex validation logic with multiple decision points, value checks, and conditional statements.

---

## Mutation Testing Categories Covered

### 1. **Statement Mutations**

Statement mutations involve changing or removing executable statements to verify that tests detect these changes.

**Examples in PatientBLL.java:**

```java
// Line 29-30: Statement that can be removed/modified
showRequired();
return false;

// Line 48: Assignment statement
unique = false;

// Line 72: Database query execution
rs = pst.executeQuery();
```

**Mutation Operators:**
- Remove statement (e.g., remove `showRequired()` call)
- Remove return statements
- Remove method calls
- Modify assignment statements

---

### 2. **Value Mutations**

Value mutations change constant values, boolean literals, or numeric values to test if the test suite detects these changes.

**Examples in PatientBLL.java:**

```java
// Line 27: Null value checks
if (patient.getName() == null || patient.getPhone() == null || patient.getDateOrBirth() == null)

// Line 30: Boolean return value
return false;  // Can be mutated to: return true;

// Line 33: Boolean return value
return true;   // Can be mutated to: return false;

// Line 36: Boolean initialization
boolean unique = true;  // Can be mutated to: boolean unique = false;

// Line 38: Integer comparison
if (patient.getId() == 0)  // Can be mutated to: != 0, > 0, < 0

// Line 31: Length comparison
if (patient.getName().length() == 0)  // Can be mutated to: != 0, > 0, <= 0
```

**Mutation Operators:**
- Change `true` to `false` and vice versa
- Change comparison operators (==, !=, <, >, <=, >=)
- Change integer literals (0 to 1, -1, etc.)
- Change null checks

---

### 3. **Decision/Condition Mutations**

Decision mutations modify conditional expressions and logical operators to test branch coverage.

**Examples in PatientBLL.java:**

```java
// Line 27: Complex condition with OR operator
if (patient.getName() == null || patient.getPhone() == null || patient.getDateOrBirth() == null)

Mutations:
- Change || to && (logical operator mutation)
- Negate individual conditions
- Remove individual conditions

// Line 30-31: Nested if-else with multiple conditions
} else if (patient.getName().length() == 0 || patient.getPhone().length() == 0)

Mutations:
- Change || to &&
- Change == to !=
- Negate the entire condition
- Remove one of the conditions

// Line 38: Branch condition
if (patient.getId() == 0)

Mutations:
- Change == to !=
- Change to > 0, < 0, >= 0, <= 0
- Negate condition: if (!(patient.getId() == 0))

// Line 46-49: Conditional block with result set check
if (rs.next()) {
    unique = false;
    showUniqueMessage(patient);
}

Mutations:
- Negate condition: if (!rs.next())
- Remove if statement (always execute block)
- Change true branch to false branch
```

**Mutation Operators:**
- Change conditional boundary (==, !=, <, >, <=, >=)
- Negate conditionals (!condition)
- Change logical operators (&&, ||)
- Remove conditional expressions
- Change decision outcomes

---

## Key Methods for Testing

### `isValid(Patient patient)`
**Purpose:** Validates that required patient fields are not null and not empty

**Mutation Testing Focus:**
- Null check mutations
- Logical operator mutations (||)
- Boolean return value mutations
- Length comparison mutations

**Test Cases Should Cover:**
1. Valid patient (all fields filled)
2. Patient with null name
3. Patient with null phone
4. Patient with null date of birth
5. Patient with empty name
6. Patient with empty phone
7. Multiple null fields

---

### `isUnique(Patient patient)`
**Purpose:** Checks if patient phone number is unique in database

**Mutation Testing Focus:**
- Branch coverage (id == 0 vs id != 0)
- Database query result mutations
- Boolean return value mutations
- Integer comparison mutations

**Test Cases Should Cover:**
1. New patient (id = 0) with unique phone
2. New patient (id = 0) with duplicate phone
3. Existing patient (id > 0) with unchanged phone
4. Existing patient (id > 0) with changed phone (unique)
5. Existing patient (id > 0) with changed phone (duplicate)

---

## Mutation Testing Metrics to Measure

1. **Mutation Score:** (Killed Mutations / Total Mutations) × 100%
2. **Statement Coverage:** Percentage of statements executed by tests
3. **Branch Coverage:** Percentage of decision branches executed
4. **Condition Coverage:** Percentage of boolean sub-expressions tested

---

## Expected Mutation Testing Results

### Strong Test Suite Indicators:
- Mutation Score > 80%
- All value mutations detected (true/false, 0/1 changes)
- All boundary condition mutations detected (==, !=, <, >)
- All logical operator mutations detected (&&, ||)

### Weak Test Suite Indicators:
- Mutation Score < 60%
- Survived mutations in return statements
- Survived mutations in conditional operators
- Survived mutations in null checks

---

## Tools for Mutation Testing

Recommended tools for Java mutation testing:
1. **PIT (Pitest)** - Most popular Java mutation testing framework
2. **Jumble** - Alternative mutation testing tool
3. **Major** - Mutation framework for Java

---

## Sample PIT Configuration

Add to `pom.xml` (if using Maven):

```xml
<plugin>
    <groupId>org.pitest</groupId>
    <artifactId>pitest-maven</artifactId>
    <version>1.14.2</version>
    <configuration>
        <targetClasses>
            <param>getway.bll.PatientBLL</param>
        </targetClasses>
        <targetTests>
            <param>getway.bll.PatientBLLTest</param>
        </targetTests>
        <mutators>
            <mutator>CONDITIONALS_BOUNDARY</mutator>
            <mutator>INCREMENTS</mutator>
            <mutator>INVERT_NEGS</mutator>
            <mutator>MATH</mutator>
            <mutator>NEGATE_CONDITIONALS</mutator>
            <mutator>RETURN_VALS</mutator>
            <mutator>VOID_METHOD_CALLS</mutator>
        </mutators>
    </configuration>
</plugin>
```

---

## Conclusion

`PatientBLL.java` is an ideal class for demonstrating mutation testing because:

✅ Contains all three mutation categories (Statement, Value, Decision/Condition)  
✅ Has clear business logic that can be independently tested  
✅ Includes multiple conditional branches  
✅ Uses boolean values and comparisons extensively  
✅ Has measurable validation logic  
✅ Currently has **no compilation errors**  
✅ Small enough to be manageable for academic projects  
✅ Complex enough to demonstrate mutation testing value  

This class will provide comprehensive insights into mutation testing effectiveness and test suite quality.
