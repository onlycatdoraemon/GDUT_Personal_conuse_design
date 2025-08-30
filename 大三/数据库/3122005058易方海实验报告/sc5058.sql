

-- Name: public; Type: Schema; Schema:  ;

CREATE SCHEMA public;



-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -

COMMENT ON SCHEMA public IS 'standard public schema' ;


SET search_path = public ;



-- Name: public; Type: ACL; Schema: public;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
 REVOKE ALL ON SCHEMA public FROM omm;
GRANT ALL ON SCHEMA public TO omm;
GRANT USAGE ON SCHEMA public TO PUBLIC;


-- Name: get_dept_students_func5058; Type: Function; Schema: public;

CREATE OR REPLACE FUNCTION public.get_dept_students_func5058(p_dept_name character)
 RETURNS TABLE(s_no character, sname character, sex character, sbirthday smalldatetime, spname character)
 LANGUAGE plpgsql
 NOT FENCED NOT SHIPPABLE
AS $$
BEGIN
    RETURN QUERY
    SELECT s.s_no,
           s.sname,
           s.sex,
           s.sbirthday,
           sp.spname
    FROM student5058 s
    JOIN speciality5058 sp ON s.spno = sp.spno
    JOIN department5058 d ON sp.dno = d.dno
    WHERE d.dept_name = p_dept_name;
END;
$$;
/

-- Name: insert_student_course5058; Type: Function; Schema: public;

CREATE OR REPLACE PROCEDURE public.insert_student_course5058(
    IN p_class_no CHAR(4),
    IN p_cno CHAR(10)
)
AS  DECLARE BEGIN
    -- 清空 student_course5058 表
    TRUNCATE TABLE student_course5058;

    -- 插入数据
    INSERT INTO student_course5058 (s_no, tcid)
    SELECT s.s_no, tc.tcid
    FROM student5058 s
    JOIN teacher_course5058 tc ON s.class_no = tc.class_no
    WHERE tc.cno = p_cno
      AND tc.class_no = p_class_no;
END

;
/
/

-- Name: list_average_dpt5058; Type: Function; Schema: public;

CREATE OR REPLACE PROCEDURE public.list_average_dpt5058(
    IN p_dno CHAR(6),
    IN p_tcid SMALLINT,
    OUT average_score NUMERIC
)
AS  DECLARE BEGIN
    SELECT AVG(sc.score) INTO average_score
    FROM student_course5058 sc
    JOIN student5058 s ON sc.s_no = s.s_no
    WHERE s.dno = p_dno
      AND sc.tcid = p_tcid;
END

;
/
/

-- Name: class5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE class5058 (
    spno character(8) NOT NULL,
    class_no character(4) NOT NULL,
    header character(8),
    CONSTRAINT class5058_spno_fkey FOREIGN KEY (spno) REFERENCES speciality5058(spno)
)
WITH (orientation=row, compression=no);
ALTER TABLE class5058 ADD CONSTRAINT class5058_pkey PRIMARY KEY (spno, class_no);

-- Name: course5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE course5058 (
    cno character(10) NOT NULL,
    cname character(20) NOT NULL,
    spno character(8),
    ctno integer,
    lecture integer,
    experiment integer,
    semester integer,
    credit integer,
    CONSTRAINT course5058_spno_fkey FOREIGN KEY (spno) REFERENCES speciality5058(spno)
)
WITH (orientation=row, compression=no);
ALTER TABLE course5058 ADD CONSTRAINT course5058_pkey PRIMARY KEY (cno);

-- Name: cp; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE cp (
    id character(6) NOT NULL,
    cno character(10) NOT NULL,
    cname character varying(50) NOT NULL,
    cpno character(10)
)
WITH (orientation=row, compression=no);
ALTER TABLE cp ADD CONSTRAINT cp_pkey PRIMARY KEY (id);

-- Name: department5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE department5058 (
    dno character(6) NOT NULL,
    dept_name character(20) NOT NULL,
    header character(8)
)
WITH (orientation=row, compression=no);
ALTER TABLE department5058 ADD CONSTRAINT department5058_pkey PRIMARY KEY (dno);

-- Name: speciality5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE speciality5058 (
    spno character(8) NOT NULL,
    dno character(6) NOT NULL,
    spname character(50) NOT NULL,
    CONSTRAINT speciality5058_dno_fkey FOREIGN KEY (dno) REFERENCES department5058(dno)
)
WITH (orientation=row, compression=no);
ALTER TABLE speciality5058 ADD CONSTRAINT unique_spname UNIQUE (spname);
ALTER TABLE speciality5058 ADD CONSTRAINT speciality5058_pkey PRIMARY KEY (spno);

-- Name: student5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE student5058 (
    s_no character(8) NOT NULL,
    sname character(50) NOT NULL,
    sex character(2),
    sbirthday smalldatetime,
    dno character(6),
    spno character(8),
    class_no character(4),
    CONSTRAINT student5058_spno_fkey FOREIGN KEY (spno, class_no) REFERENCES class5058(spno, class_no),
    CONSTRAINT student5058_dno_fkey FOREIGN KEY (dno) REFERENCES department5058(dno)
)
WITH (orientation=row, compression=no);
ALTER TABLE student5058 ADD CONSTRAINT student5058_pkey PRIMARY KEY (s_no);

-- Name: student_course5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE student_course5058 (
    s_no character(8),
    tcid smallint,
    score tinyint,
    CONSTRAINT check_score CHECK ((((score)::bigint >= 0) AND ((score)::bigint <= 100))),
    CONSTRAINT student_course5058_tcid_fkey FOREIGN KEY (tcid) REFERENCES teacher_course5058(tcid),
    CONSTRAINT student_course5058_s_no_fkey FOREIGN KEY (s_no) REFERENCES student5058(s_no)
)
WITH (orientation=row, compression=no);

-- Name: teacher5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE teacher5058 (
    t_no character(8) NOT NULL,
    t_name character(8) NOT NULL,
    t_sex character(2),
    t_birthday smalldatetime,
    dno character(6),
    tech_title character(10),
    CONSTRAINT teacher5058_dno_fkey FOREIGN KEY (dno) REFERENCES department5058(dno)
)
WITH (orientation=row, compression=no);
ALTER TABLE teacher5058 ADD CONSTRAINT teacher5058_pkey PRIMARY KEY (t_no);

-- Name: teacher_course5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE teacher_course5058 (
    tcid smallint NOT NULL,
    t_no character(8),
    spno character(8),
    class_no character(4),
    cno character(10) NOT NULL,
    semester character(6),
    schoolyear character(10),
    CONSTRAINT teacher_course5058_cno_fkey FOREIGN KEY (cno) REFERENCES course5058(cno),
    CONSTRAINT teacher_course5058_spno_fkey1 FOREIGN KEY (spno, class_no) REFERENCES class5058(spno, class_no),
    CONSTRAINT teacher_course5058_t_no_fkey1 FOREIGN KEY (t_no) REFERENCES teacher5058(t_no),
    CONSTRAINT teacher_course5058_spno_fkey FOREIGN KEY (spno, class_no) REFERENCES class5058(spno, class_no),
    CONSTRAINT teacher_course5058_t_no_fkey FOREIGN KEY (t_no) REFERENCES teacher5058(t_no)
)
WITH (orientation=row, compression=no);
ALTER TABLE teacher_course5058 ADD CONSTRAINT teacher_course5058_pkey PRIMARY KEY (tcid);

-- Name: ies_student_view5058; Type: View; Schema: public;


SET search_path = public ;
CREATE OR REPLACE VIEW public.ies_student_view5058
	AS 
SELECT s.s_no, s.sname, s.sex, s.sbirthday, sp.spname FROM ((student5058 s JOIN speciality5058 sp ON ((s.spno = sp.spno))) JOIN department5058 d ON ((sp.dno = d.dno))) WHERE (d.dept_name = '计算机学院'::bpchar);

-- Name: no_pass_view5058; Type: View; Schema: public;


SET search_path = public ;
CREATE MATERIALIZED VIEW public.no_pass_view5058
	AS 
SELECT d.dept_name, sp.spname, c.cname, count(sc.s_no) AS fail_count FROM (((((student_course5058 sc JOIN student5058 s ON ((sc.s_no = s.s_no))) JOIN speciality5058 sp ON ((s.spno = sp.spno))) JOIN department5058 d ON ((sp.dno = d.dno))) JOIN teacher_course5058 tc ON ((sc.tcid = tc.tcid))) JOIN course5058 c ON ((tc.cno = c.cno))) WHERE ((sc.score)::bigint < 60) GROUP BY d.dept_name, sp.spname, c.cname;
