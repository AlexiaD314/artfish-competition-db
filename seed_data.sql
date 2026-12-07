USE artfish_db;

-- 1. Schools
INSERT INTO schools (school_name, city, county) VALUES
('Colegiul National "Liviu Rebreanu"', 'Bistrita', 'Bistrita-Nasaud'),
('Colegiul National "Emil Racovita"', 'Cluj-Napoca', 'Cluj'),
('Colegiul National "Andrei Muresanu"', 'Bistrita', 'Bistrita-Nasaud'),
('Liceul Teoretic "Nicolae Balcescu"', 'Cluj-Napoca', 'Cluj'),
('Colegiul National "Gheorghe Sincai"', 'Baia Mare', 'Maramures'),
('Colegiul National "Dragos Voda"', 'Sighetu Marmatiei', 'Maramures');

-- 2. Categories
INSERT INTO categories (category_name, description) VALUES
('Digital Illustration', 'Posters created using digital painting, vector illustration, or graphic design tools'),
('Traditional Mixed Media', 'Hand-drawn, watercolor, collage, ink, or acrylic posters'),
('Minimalist Typography', 'Concept-driven posters focusing on typographic hierarchy and symbolic geometry');

-- 3. Participants
INSERT INTO participants (school_id, full_name, grade_level, email) VALUES
(1, 'Andrei Popescu', 11, 'andrei.popescu@example.ro'),
(2, 'Elena Ionescu', 10, 'elena.ionescu@example.ro'),
(3, 'Maria Moldovan', 12, 'maria.moldovan@example.ro'),
(4, 'Stefan Muresan', 11, 'stefan.muresan@example.ro'),
(1, 'Ioana Rusu', 9, 'ioana.rusu@example.ro'),
(5, 'Vlad Gheorghiu', 12, 'vlad.gheorghiu@example.ro'),
(6, 'Daria Trif', 10, 'daria.trif@example.ro'),
(2, 'Tudor Vasile', 11, 'tudor.vasile@example.ro');

-- 4. Posters
INSERT INTO posters (participant_id, category_id, title, book_inspired, author_name, submission_date, status) VALUES
(1, 1, 'Shadows of the Forest', 'Padurea Spanzuratilor', 'Liviu Rebreanu', '2026-04-08', 'Approved'),
(2, 2, 'The Celestial Enigma', 'Enigma Otiliei', 'George Calinescu', '2026-04-09', 'Approved'),
(3, 3, 'Silent Voices of the Land', 'Ion', 'Liviu Rebreanu', '2026-04-10', 'Approved'),
(4, 1, 'Mirrors of the Mind', 'Maitreyi', 'Mircea Eliade', '2026-04-11', 'Approved'),
(5, 2, 'Fragments of Winter', 'Morometii', 'Marin Preda', '2026-04-12', 'Approved'),
(6, 3, 'Clockwork Labyrinth', 'Nostalgia', 'Mircea Cartarescu', '2026-04-13', 'Approved'),
(7, 1, 'Echoes Beneath the Mountain', 'Baltagul', 'Mihail Sadoveanu', '2026-04-14', 'Under Review'),
(8, 2, 'Letters Never Sent', 'Ultima noapte de dragoste, intaia noapte de razboi', 'Camil Petrescu', '2026-04-15', 'Approved');

-- 5. Jury Members
INSERT INTO jury_members (full_name, specialization, email) VALUES
('Prof. Ioana Radu', 'Visual Arts & Graphic Design', 'ioana.radu@example.ro'),
('Dr. Mihai Moldovan', 'Romanian & Comparative Literature', 'mihai.moldovan@example.ro'),
('Conf. Dr. Laura Stan', 'Editorial Illustration & Typography', 'laura.stan@example.ro'),
('Radu Barbu', 'Contemporary Art Curator', 'radu.barbu@example.ro');

-- 6. Jury Evaluations via Stored Procedure
CALL sp_submit_jury_score(1, 1, 9.50, 9.00, 9.25, 'Strong composition, lighting, and atmospheric depth.');
CALL sp_submit_jury_score(1, 2, 9.00, 9.75, 8.90, 'Captures the psychological tension of the novel effectively.');
CALL sp_submit_jury_score(1, 3, 9.20, 9.10, 9.40, 'Clean visual hierarchy and expressive color palette.');

CALL sp_submit_jury_score(2, 1, 8.80, 9.20, 9.00, 'Delicate watercolor texture and period-accurate details.');
CALL sp_submit_jury_score(2, 2, 9.10, 9.50, 8.85, 'Thoughtful symbolism around Otilia and the family house.');
CALL sp_submit_jury_score(2, 4, 8.95, 9.00, 9.15, 'Balanced framing and expressive brushwork.');

CALL sp_submit_jury_score(3, 2, 8.70, 9.40, 8.60, 'Minimalist typography reinforces the core conflict.');
CALL sp_submit_jury_score(3, 3, 9.30, 9.00, 9.50, 'Crisp grid alignment and bold contrast.');

CALL sp_submit_jury_score(4, 1, 9.10, 8.80, 9.30, 'Rich digital rendering and warm tonal transitions.');
CALL sp_submit_jury_score(4, 4, 8.90, 9.00, 9.10, 'Evocative atmosphere and strong focal point.');

CALL sp_submit_jury_score(5, 2, 8.50, 9.10, 8.40, 'Authentic rustic motifs and narrative clarity.');
CALL sp_submit_jury_score(5, 3, 8.60, 8.75, 8.70, 'Good balance between negative space and hand-drawn elements.');

CALL sp_submit_jury_score(6, 1, 9.60, 9.30, 9.70, 'Highly original conceptual interpretation.');
CALL sp_submit_jury_score(6, 3, 9.40, 9.20, 9.55, 'Exceptional typographic execution.');
CALL sp_submit_jury_score(6, 4, 9.25, 9.45, 9.35, 'Memorable visual metaphor.');

CALL sp_submit_jury_score(8, 2, 8.85, 9.30, 8.75, 'Strong emotional resonance tied to the novel.');
CALL sp_submit_jury_score(8, 4, 8.70, 8.90, 8.80, 'Cohesive mixed-media layering.');

-- Update an existing score to verify ON DUPLICATE KEY UPDATE behavior
CALL sp_submit_jury_score(1, 2, 9.15, 9.80, 9.00, 'Revised score after second review round.');
