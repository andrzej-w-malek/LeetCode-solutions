WITH non_zero AS (
    SELECT
        student_id,
        subject_name,
        COUNT(*) AS attended_exams
    FROM Examinations
    GROUP BY
        student_id,
        subject_name
)
SELECT
    st.student_id,
    st.student_name,
    su.subject_name,
    COALESCE(nz.attended_exams, 0) as attended_exams
FROM Students st
    CROSS JOIN Subjects su
    LEFT JOIN non_zero nz
    ON st.student_id = nz.student_id AND su.subject_name = nz.subject_name
ORDER BY
    student_id, subject_name