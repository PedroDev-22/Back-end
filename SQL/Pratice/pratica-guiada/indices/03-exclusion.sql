CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE room_reservations (
  reservation_id bigint GENERATED ALWAYS AS IDENTITY,
  room_id int,
  during tstzrange,
  CONSTRAINT reservation_id_key PRIMARY KEY (reservation_id),
  EXCLUDE USING gist (
    room_id
    WITH
      =,
    during WITH &&
  )
);

INSERT INTO room_reservations (room_id, during)
VALUES (1, '[2026-12-05 14:00, 2026-12-05 16:00)');

SELECT * FROM room_reservations;

INSERT INTO room_reservations (room_id, during)
VALUES (1, '[2026-12-05 15:00, 2026-12-05 17:00)');

