calculate_marks() {
    local usn="$1"
    local semester="$2"
    local cycle="$3"
    local total_marks=0
    local average=0
    local percentage=0
    local sgpa=0
    local mark
    local subject_count=0

    # Predefined subjects for each semester
    declare -a subjects

    if [[ "$semester" -eq 1 ]]; then
        # Subjects for Semester 1 - Physics Cycle
        subjects=("PHY" "MAT1" "ESC" "ETC" "KBK" "POP" "PWS" "SFH")
    elif [[ "$semester" -eq 2 ]]; then
        # Subjects for Semester 2 - Chemistry Cycle
        subjects=("CHE" "MAT2" "CED" "ESC" "ICO" "IDT" "PLC" "PWS")
    elif [[ "$semester" -eq 3 ]]; then
        # Subjects for Semester 3
        subjects=("M3" "DCO" "OS" "DSA" "JAVA" "UNIX")
    elif [[ "$semester" -eq 4 ]]; then
        # Subjects for Semester 4
        subjects=("BIO" "AI" "DBMS" "DAA" "AL" "ETC/ECS/PLC")
    elif [[ "$semester" -eq 5 ]]; then
        # Subjects for Semester 5
        subjects=("SPM" "CN" "ML" "ATCD" "ADA" "ENVS")
    elif [[ "$semester" -eq 6 ]]; then
        # Subjects for Semester 6
        subjects=("NLP" "ML-I" "PEC" "OEC" "PROJECT-PH1" "ML-LAB")
    elif [[ "$semester" -eq 7 ]]; then
        # Subjects for Semester 7
        subjects=("DL-RL" "ML-II" "DS-privacy" "PEC" "OEC" "project PH2")
    elif [[ "$semester" -eq 8 ]]; then
        # Subjects for Semester 8
        subjects=("PEC" "OEC" "INT")
    else
        echo "Invalid semester entered. Exiting."
        return
    fi

    subject_count=${#subjects[@]}

    echo "Enter marks for the following subjects for Semester $semester:"
    for subject in "${subjects[@]}"; do
        while true; do
            read -p "Enter marks for $subject (0-100): " mark
            if [[ "$mark" =~ ^[0-9]+$ && "$mark" -ge 0 && "$mark" -le 100 ]]; then
                total_marks=$((total_marks + mark))
                break
            else
                echo "Invalid input. Please enter a valid mark between 0 and 100."
            fi
        done
    done

    # Calculate average, percentage, and SGPA
    average=$((total_marks / subject_count))
    percentage=$((total_marks * 100 / (subject_count * 100))) 
    sgpa=$((percentage / 10)) 

    echo -e "\n--- Results ---"
    echo "USN: $usn"
    echo "Semester: $semester"
    echo "Total Marks: $total_marks"
    echo "Average Marks: $average"
    echo "Percentage: $percentage%"
    echo "SGPA: $sgpa"
    if (( percentage >= 90 )); then
        echo "Grade: A+"
    elif (( percentage >= 75 )); then
        echo "Grade: A"
    elif (( percentage >= 60 )); then
        echo "Grade: B"
    elif (( percentage >= 50 )); then
        echo "Grade: C"
    else
        echo "Grade: F"
    fi
}

main() {
    echo "Welcome to the Student Marks Calculator!"
    while true; do
        while true; do
            read -p "Enter the student's USN (pattern: YXXYYXXYYY, where X=uppercase letters, Y=digits): " usn
            if [[ "$usn" =~ ^[0-9][A-Z]{2}[0-9]{2}[A-Z]{2}[0-9]{3}$ ]]; then
                break
            else
                echo "Invalid USN. Please enter a USN following the pattern: YXXYYXXYYY."
            fi
        done

        while true; do
            read -p "Enter the semester (1 to 8): " semester
            if [[ "$semester" =~ ^[1-8]$ ]]; then
                break
            else
                echo "Please enter a valid semester number between 1 and 8."
            fi
        done

        # Ask for cycle only for Semester 1 and 2
        if [[ $semester -eq 1 ]]; then
            while true; do
                read -p "Choose cycle for Semester 1: Physics cycle (1) or Chemistry cycle (2): " cycle_choice
                if [[ "$cycle_choice" -eq 1 ]]; then
                    cycle="Physics"
                    break
                elif [[ "$cycle_choice" -eq 2 ]]; then
                    cycle="Chemistry"
                    break
                else
                    echo "Invalid choice. Please enter 1 for Physics cycle or 2 for Chemistry cycle."
                fi
            done
        elif [[ $semester -eq 2 ]]; then
            cycle="Chemistry"  # Fixed Chemistry cycle for Semester 2
        else
            cycle="AIML"  # Set "AIML" for Semester 3-8
        fi

        echo "Entering marks for Semester $semester ($cycle Cycle)..."
        calculate_marks "$usn" "$semester" "$cycle"

        while true; do
            read -p "Do you want to enter marks for another student? (yes/no): " repeat
            if [[ "$repeat" == "yes" || "$repeat" == "no" ]]; then
                break
            else
                echo "Please answer 'yes' or 'no'."
            fi
        done

        if [[ "$repeat" != "yes" ]]; then
            echo "Exiting the program. Goodbye!"
            break
        fi
    done
}

main
