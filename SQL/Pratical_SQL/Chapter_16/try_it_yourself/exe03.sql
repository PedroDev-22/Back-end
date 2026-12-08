SELECT
  to_json(teachers_labs)
FROM
  (
    SELECT
      id,
      first_name AS fn,
      last_name AS ln,
      (
        SELECT
          json_agg(to_json(la))
        FROM
          (
            SELECT
              lab_name,
              access_time
            FROM
              teachers_lab_access
            WHERE
              teacher_id = teachers.id
            ORDER BY
              access_time DESC
          ) AS la
      ) AS lab_access
    FROM
      teachers
    WHERE
      id = 6
  ) AS teachers_labs;
