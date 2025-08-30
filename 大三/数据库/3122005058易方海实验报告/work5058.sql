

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

--Data for  Name: class5058; Type: Table; Schema: public;

INSERT INTO public.class5058 (spno,class_no,header)
 VALUES ('SP001   ','0201','张三  ');
INSERT INTO public.class5058 (spno,class_no,header)
 VALUES ('SP001   ','0202','李四  ');
INSERT INTO public.class5058 (spno,class_no,header)
 VALUES ('SP002   ','0301','王五  ');
INSERT INTO public.class5058 (spno,class_no,header)
 VALUES ('SP003   ','0401','赵六  ');
INSERT INTO public.class5058 (spno,class_no,header)
 VALUES ('SP004   ','0501','钱七  ');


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

--Data for  Name: course5058; Type: Table; Schema: public;

INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C001      ','数据库原理     ','SP001   ',3,30,10,1,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C002      ','计算机网络     ','SP001   ',3,30,10,1,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C003      ','软件工程导论  ','SP002   ',3,30,10,1,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C004      ','信息系统管理  ','SP003   ',3,30,10,1,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C005      ','电子电路基础  ','SP004   ',3,30,10,1,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C006      ','操作系统        ','SP001   ',3,30,10,2,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C007      ','数据结构        ','SP001   ',3,30,10,2,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C008      ','算法设计        ','SP001   ',3,30,10,2,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C009      ','软件需求分析  ','SP002   ',3,30,10,2,4);
INSERT INTO public.course5058 (cno,cname,spno,ctno,lecture,experiment,semester,credit)
 VALUES ('C010      ','项目管理        ','SP003   ',3,30,10,2,4);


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

--Data for  Name: cp; Type: Table; Schema: public;

INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp009 ','006       ','db','005       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp011 ','006       ','db','007       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp010 ','007       ','architecture','001       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp008 ','005       ','os','004       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp007 ','005       ','os','003       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp006 ','005       ','os','002       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp005 ','005       ','os','001       ');
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp004 ','004       ',' Calculus ',null);
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp003 ','003       ',' Probability Theory ',null);
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp001 ','001       ',' c language ',null);
INSERT INTO public.cp (id,cno,cname,cpno)
 VALUES ('cp002 ','002       ',' Linear Algebra ',null);


-- Name: department5058; Type: Table; Schema: public;

SET search_path = public;
CREATE TABLE department5058 (
    dno character(6) NOT NULL,
    dept_name character(20) NOT NULL,
    header character(8)
)
WITH (orientation=row, compression=no);
ALTER TABLE department5058 ADD CONSTRAINT department5058_pkey PRIMARY KEY (dno);

--Data for  Name: department5058; Type: Table; Schema: public;

INSERT INTO public.department5058 (dno,dept_name,header)
 VALUES ('510000','计算机学院     ','T01     ');
INSERT INTO public.department5058 (dno,dept_name,header)
 VALUES ('520000','信息管理学院  ','T02     ');
INSERT INTO public.department5058 (dno,dept_name,header)
 VALUES ('530000','电子工程学院  ','T03     ');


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

--Data for  Name: speciality5058; Type: Table; Schema: public;

INSERT INTO public.speciality5058 (spno,dno,spname)
 VALUES ('SP001   ','510000','计算机科学与技术                          ');
INSERT INTO public.speciality5058 (spno,dno,spname)
 VALUES ('SP002   ','510000','软件工程                                      ');
INSERT INTO public.speciality5058 (spno,dno,spname)
 VALUES ('SP003   ','520000','信息管理与信息系统                       ');
INSERT INTO public.speciality5058 (spno,dno,spname)
 VALUES ('SP004   ','530000','电子信息工程                                ');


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

--Data for  Name: student5058; Type: Table; Schema: public;

INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0001   ','张三                                            ','m ','2000-01-10 00:00:00','510000','SP001   ','0201');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0002   ','李四                                            ','f ','2000-02-20 00:00:00','510000','SP001   ','0201');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0003   ','王五                                            ','m ','1999-03-15 00:00:00','510000','SP002   ','0301');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0004   ','赵六                                            ','f ','2001-04-25 00:00:00','520000','SP003   ','0401');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0005   ','钱七                                            ','m ','2000-05-30 00:00:00','530000','SP004   ','0501');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0006   ','孙八                                            ','f ','1998-06-18 00:00:00','510000','SP001   ','0202');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0007   ','周九                                            ','m ','1999-07-22 00:00:00','520000','SP003   ','0401');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0008   ','吴十                                            ','f ','2001-08-05 00:00:00','530000','SP004   ','0501');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0009   ','郑十一                                         ','m ','2000-09-12 00:00:00','510000','SP002   ','0301');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0010   ','冯十二                                         ','f ','1999-10-30 00:00:00','520000','SP003   ','0401');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0011   ','黑岩白泽                                      ','m ','2010-01-10 00:00:00','510000','SP001   ','0201');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0012   ','冯十三                                         ','f ','1999-10-30 00:00:00','520000','SP003   ','0401');
INSERT INTO public.student5058 (s_no,sname,sex,sbirthday,dno,spno,class_no)
 VALUES ('S0013   ','doraemon                                          ','m ','2010-01-10 00:00:00','510000','SP001   ','0201');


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

--Data for  Name: student_course5058; Type: Table; Schema: public;

INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0001   ',1,85);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0001   ',2,78);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0001   ',7,92);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0001   ',8,88);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0002   ',1,90);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0002   ',2,95);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0003   ',3,70);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0003   ',9,65);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0003   ',10,80);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0004   ',5,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0004   ',5,75);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0004   ',6,82);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0005   ',5,55);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0005   ',6,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0005   ',10,null);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0006   ',1,88);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0006   ',2,92);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0006   ',7,85);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0006   ',8,90);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0007   ',3,75);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0007   ',4,68);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0007   ',9,70);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0008   ',5,null);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0008   ',6,80);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0008   ',10,85);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0009   ',3,95);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0009   ',4,88);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0009   ',9,90);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0010   ',4,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0010   ',10,65);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',1,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',2,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',3,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',4,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',5,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',6,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',7,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',8,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',9,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',10,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',11,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0001   ',1,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0002   ',1,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0011   ',1,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0013   ',1,60);
INSERT INTO public.student_course5058 (s_no,tcid,score)
 VALUES ('S0002   ',7,60);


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

--Data for  Name: teacher5058; Type: Table; Schema: public;

INSERT INTO public.teacher5058 (t_no,t_name,t_sex,t_birthday,dno,tech_title)
 VALUES ('T01     ','赵强  ','m ','1970-05-15 00:00:00','510000','教授    ');
INSERT INTO public.teacher5058 (t_no,t_name,t_sex,t_birthday,dno,tech_title)
 VALUES ('T02     ','钱丽  ','f ','1980-08-22 00:00:00','520000','副教授 ');
INSERT INTO public.teacher5058 (t_no,t_name,t_sex,t_birthday,dno,tech_title)
 VALUES ('T03     ','孙伟  ','m ','1975-12-10 00:00:00','530000','讲师    ');
INSERT INTO public.teacher5058 (t_no,t_name,t_sex,t_birthday,dno,tech_title)
 VALUES ('T04     ','李娜  ','m ','1985-03-30 00:00:00','510000','助教    ');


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

--Data for  Name: teacher_course5058; Type: Table; Schema: public;

INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (1,'T01     ','SP001   ','0201','C001      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (2,'T01     ','SP001   ','0201','C002      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (3,'T02     ','SP002   ','0301','C003      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (4,'T02     ','SP002   ','0301','C009      ','春季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (5,'T03     ','SP003   ','0401','C004      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (6,'T03     ','SP003   ','0401','C010      ','春季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (7,'T04     ','SP001   ','0202','C006      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (8,'T04     ','SP001   ','0202','C007      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (9,'T04     ','SP001   ','0202','C008      ','春季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (10,'T02     ','SP002   ','0301','C003      ','秋季','2023-2024 ');
INSERT INTO public.teacher_course5058 (tcid,t_no,spno,class_no,cno,semester,schoolyear)
 VALUES (11,'T02     ','SP002   ','0301','C005      ','秋季','2023-2024 ');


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
