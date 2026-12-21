--
-- PostgreSQL database dump
--

\restrict OIQtvZwJZ2QUJgUbLk2SsYZav3PhVptNEVpoJdRKcpfH3dX58tFhrqxZ0qvYrKB

-- Dumped from database version 16.15 (Debian 16.15-1.pgdg12+2)
-- Dumped by pg_dump version 16.15 (Debian 16.15-1.pgdg12+2)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ausgabe; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ausgabe (
    titel text NOT NULL,
    herausgeber text NOT NULL,
    anschrift text NOT NULL,
    kontakt text NOT NULL,
    web text NOT NULL,
    texte text NOT NULL,
    lizenz text NOT NULL,
    schluessel text NOT NULL,
    stand date NOT NULL,
    programm text NOT NULL
);


--
-- Name: TABLE ausgabe; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.ausgabe IS 'Angaben zu dieser Ausgabe: Herausgeber, Anschrift, Kontakt, Lizenz, Regeln für Volltexte (eine Zeile)';


--
-- Name: behoerde_dokument; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.behoerde_dokument (
    behoerde text NOT NULL,
    titel text NOT NULL,
    nummer text NOT NULL,
    datum_angabe text NOT NULL,
    datum_art text NOT NULL,
    art text,
    veroeffentlicht_von text,
    land text,
    titel_erste_zeile text,
    publikation_dosl text,
    gueltig_ab_dosl text,
    thema text,
    periode text,
    verfahren text,
    url text,
    gilt_ab date,
    gilt_bis date,
    anwendung_ab date,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT behoerde_dokument_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT behoerde_dokument_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT behoerde_dokument_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT behoerde_dokument_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT behoerde_dokument_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT behoerde_dokument_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT behoerde_dokument_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT behoerde_dokument_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE behoerde_dokument; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.behoerde_dokument IS 'Veröffentlichte Dokumente von Behörden';


--
-- Name: COLUMN behoerde_dokument.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN behoerde_dokument.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN behoerde_dokument.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN behoerde_dokument.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN behoerde_dokument.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN behoerde_dokument.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN behoerde_dokument.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN behoerde_dokument.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN behoerde_dokument.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN behoerde_dokument.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN behoerde_dokument.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.behoerde_dokument.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: bfh_anhaengig; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bfh_anhaengig (
    aktenzeichen text NOT NULL,
    streitfrage text,
    normen text,
    vorinstanz text,
    eingang text,
    erledigt_dosl text,
    entscheidung_ref text,
    aufnahme_dosl text,
    spruchkoerper text,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT bfh_anhaengig_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT bfh_anhaengig_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT bfh_anhaengig_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT bfh_anhaengig_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT bfh_anhaengig_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT bfh_anhaengig_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT bfh_anhaengig_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT bfh_anhaengig_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE bfh_anhaengig; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.bfh_anhaengig IS 'Beim BFH anhängige Verfahren';


--
-- Name: COLUMN bfh_anhaengig.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN bfh_anhaengig.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN bfh_anhaengig.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN bfh_anhaengig.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN bfh_anhaengig.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN bfh_anhaengig.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN bfh_anhaengig.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN bfh_anhaengig.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN bfh_anhaengig.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN bfh_anhaengig.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN bfh_anhaengig.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bfh_anhaengig.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: bmf_schreiben; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bmf_schreiben (
    datum date NOT NULL,
    gz text NOT NULL,
    gz_weitere text[],
    dok_nr text,
    betreff text,
    bstbl_dosl text,
    bstbl_ref text,
    briefkopf_dosl text,
    aufgehoben_dosl text,
    gilt_ab date,
    gilt_bis date,
    anwendung_ab date,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT bmf_schreiben_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT bmf_schreiben_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT bmf_schreiben_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT bmf_schreiben_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT bmf_schreiben_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT bmf_schreiben_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT bmf_schreiben_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT bmf_schreiben_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE bmf_schreiben; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.bmf_schreiben IS 'BMF-Schreiben';


--
-- Name: COLUMN bmf_schreiben.gz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.gz IS 'Geschäftszeichen';


--
-- Name: COLUMN bmf_schreiben.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN bmf_schreiben.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN bmf_schreiben.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN bmf_schreiben.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN bmf_schreiben.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN bmf_schreiben.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN bmf_schreiben.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN bmf_schreiben.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN bmf_schreiben.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN bmf_schreiben.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN bmf_schreiben.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bmf_schreiben.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: bstbl_ausgabe; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bstbl_ausgabe (
    teil text NOT NULL,
    jahr smallint NOT NULL,
    nummer text NOT NULL,
    seite_von integer,
    seite_bis integer,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT bstbl_ausgabe_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT bstbl_ausgabe_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT bstbl_ausgabe_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT bstbl_ausgabe_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT bstbl_ausgabe_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT bstbl_ausgabe_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT bstbl_ausgabe_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT bstbl_ausgabe_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE bstbl_ausgabe; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.bstbl_ausgabe IS 'Ausgaben des Bundessteuerblatts';


--
-- Name: COLUMN bstbl_ausgabe.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN bstbl_ausgabe.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN bstbl_ausgabe.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN bstbl_ausgabe.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN bstbl_ausgabe.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN bstbl_ausgabe.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN bstbl_ausgabe.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN bstbl_ausgabe.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN bstbl_ausgabe.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN bstbl_ausgabe.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN bstbl_ausgabe.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.bstbl_ausgabe.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: drucksache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.drucksache (
    herausgeber text NOT NULL,
    periode smallint NOT NULL,
    nummer integer NOT NULL,
    zusatz text NOT NULL,
    datum date,
    typ text,
    titel text,
    dip_id text,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT drucksache_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT drucksache_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT drucksache_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT drucksache_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT drucksache_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT drucksache_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT drucksache_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT drucksache_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE drucksache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.drucksache IS 'Drucksachen des Bundestages und des Bundesrates (DIP)';


--
-- Name: COLUMN drucksache.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN drucksache.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN drucksache.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN drucksache.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN drucksache.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN drucksache.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN drucksache.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN drucksache.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN drucksache.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN drucksache.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN drucksache.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.drucksache.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: eu_entscheidung; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eu_entscheidung (
    celex text NOT NULL,
    ecli text,
    datum date,
    dokumentart text,
    gericht text,
    titel text,
    rechtssache jsonb,
    gilt_ab date,
    gilt_bis date,
    anwendung_ab date,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT eu_entscheidung_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT eu_entscheidung_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT eu_entscheidung_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT eu_entscheidung_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT eu_entscheidung_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT eu_entscheidung_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT eu_entscheidung_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT eu_entscheidung_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE eu_entscheidung; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.eu_entscheidung IS 'Entscheidungen des EuGH und des EuG';


--
-- Name: COLUMN eu_entscheidung.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN eu_entscheidung.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN eu_entscheidung.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN eu_entscheidung.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN eu_entscheidung.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN eu_entscheidung.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN eu_entscheidung.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN eu_entscheidung.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN eu_entscheidung.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN eu_entscheidung.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN eu_entscheidung.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_entscheidung.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: eu_rechtsakt; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eu_rechtsakt (
    celex text NOT NULL,
    akt_typ text,
    datum_dokument date,
    titel text,
    kurzname text,
    eli text,
    abl_fundstelle text,
    basis_celex text,
    konsolidiert_zum date,
    gilt_ab date,
    gilt_bis date,
    anwendung_ab date,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT eu_rechtsakt_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT eu_rechtsakt_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT eu_rechtsakt_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT eu_rechtsakt_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT eu_rechtsakt_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT eu_rechtsakt_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT eu_rechtsakt_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT eu_rechtsakt_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE eu_rechtsakt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.eu_rechtsakt IS 'Rechtsakte der EU';


--
-- Name: COLUMN eu_rechtsakt.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN eu_rechtsakt.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN eu_rechtsakt.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN eu_rechtsakt.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN eu_rechtsakt.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN eu_rechtsakt.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN eu_rechtsakt.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN eu_rechtsakt.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN eu_rechtsakt.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN eu_rechtsakt.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN eu_rechtsakt.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.eu_rechtsakt.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: gericht; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gericht (
    ecli_code text NOT NULL,
    ecli_code_einheit text,
    name_voll text,
    einheit text,
    gerichtsart text,
    ebene text,
    land character(2),
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL
);


--
-- Name: TABLE gericht; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.gericht IS 'Gerichte nach dem ECLI-Verzeichnis';


--
-- Name: COLUMN gericht.ecli_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht.ecli_code IS 'ECLI-Gerichtscode';


--
-- Name: COLUMN gericht.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN gericht.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN gericht.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN gericht.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: gericht_bund; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gericht_bund (
    gericht text NOT NULL,
    entsch_datum date NOT NULL,
    aktenzeichen text NOT NULL,
    doknr text NOT NULL,
    ecli text,
    doktyp text,
    spruchkoerper text,
    titelzeile text,
    normen_rii jsonb,
    vorinstanz jsonb,
    fundstelle text,
    anhaengig_az text,
    link text,
    modified timestamp with time zone,
    gilt_ab date,
    gilt_bis date,
    anwendung_ab date,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT gericht_bund_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT gericht_bund_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT gericht_bund_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT gericht_bund_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT gericht_bund_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT gericht_bund_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT gericht_bund_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT gericht_bund_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE gericht_bund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.gericht_bund IS 'Entscheidungen der Bundesgerichte';


--
-- Name: COLUMN gericht_bund.doknr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.doknr IS 'Dokumentnummer rechtsprechung-im-internet.de';


--
-- Name: COLUMN gericht_bund.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN gericht_bund.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN gericht_bund.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN gericht_bund.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN gericht_bund.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN gericht_bund.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN gericht_bund.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN gericht_bund.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN gericht_bund.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN gericht_bund.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN gericht_bund.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_bund.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: gericht_land; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gericht_land (
    ecli_code text NOT NULL,
    aktenzeichen text NOT NULL,
    datum date NOT NULL,
    dokumentart text NOT NULL,
    portal text NOT NULL,
    portal_id text NOT NULL,
    ecli text,
    ecli_dosl text,
    gericht_dosl text,
    portal_url text,
    spruchkoerper text,
    vorinstanz jsonb,
    normen_gericht jsonb,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT gericht_land_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT gericht_land_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT gericht_land_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT gericht_land_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT gericht_land_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT gericht_land_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT gericht_land_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT gericht_land_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE gericht_land; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.gericht_land IS 'Entscheidungen der Gerichte der Länder';


--
-- Name: COLUMN gericht_land.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN gericht_land.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN gericht_land.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN gericht_land.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN gericht_land.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN gericht_land.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN gericht_land.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN gericht_land.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN gericht_land.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN gericht_land.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN gericht_land.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gericht_land.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: gesetz; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gesetz (
    fna_nr text NOT NULL,
    ausfertigung date NOT NULL,
    titel text,
    abk text,
    jurabk text,
    amtabk text,
    kurzue text,
    langue text,
    fundstelle_dosl text,
    gii_doknr text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL
);


--
-- Name: TABLE gesetz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.gesetz IS 'Bundesgesetze und -verordnungen (Schlüssel nach FNA bzw. gesetze-im-internet.de)';


--
-- Name: COLUMN gesetz.fna_nr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.fna_nr IS 'Schlüssel des Gesetzes: FNA-Nummer; bei Gesetzen ohne FNA-Nummer «gii:<Abkürzung>» nach gesetze-im-internet.de';


--
-- Name: COLUMN gesetz.ausfertigung; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.ausfertigung IS 'Ausfertigungsdatum';


--
-- Name: COLUMN gesetz.titel; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.titel IS 'Titel; leer, wenn das Verzeichnis keinen Titel angibt';


--
-- Name: COLUMN gesetz.fundstelle_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.fundstelle_dosl IS 'Fundstelle wörtlich';


--
-- Name: COLUMN gesetz.gii_doknr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.gii_doknr IS 'Dokumentnummer bei gesetze-im-internet.de';


--
-- Name: COLUMN gesetz.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN gesetz.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN gesetz.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN gesetz.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: gesetz_fassung; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gesetz_fassung (
    fna_nr text NOT NULL,
    ausfertigung date NOT NULL,
    gilt_ab date NOT NULL,
    gilt_bis date,
    stand_dosl text,
    gii_builddate text,
    teil_inkraft jsonb,
    quelle_art text,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    lizenz text NOT NULL,
    CONSTRAINT gesetz_fassung_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT gesetz_fassung_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT gesetz_fassung_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT gesetz_fassung_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT gesetz_fassung_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT gesetz_fassung_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT gesetz_fassung_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT gesetz_fassung_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE gesetz_fassung; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.gesetz_fassung IS 'Fassungen der Bundesgesetze mit Text';


--
-- Name: COLUMN gesetz_fassung.gilt_ab; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.gilt_ab IS 'Fassung gilt ab';


--
-- Name: COLUMN gesetz_fassung.gilt_bis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.gilt_bis IS 'Fassung gilt bis (leer: gilt)';


--
-- Name: COLUMN gesetz_fassung.stand_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.stand_dosl IS 'Stand-Angabe wörtlich';


--
-- Name: COLUMN gesetz_fassung.gii_builddate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.gii_builddate IS 'Erstellungsdatum der Datei bei gesetze-im-internet.de';


--
-- Name: COLUMN gesetz_fassung.teil_inkraft; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.teil_inkraft IS 'noch nicht in Kraft getretene Teile: akt, artikel, ausgegeben, zitat, tag, gilt_ab, spaetester_tag, was';


--
-- Name: COLUMN gesetz_fassung.quelle_art; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.quelle_art IS 'Art der Textquelle';


--
-- Name: COLUMN gesetz_fassung.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN gesetz_fassung.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN gesetz_fassung.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN gesetz_fassung.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN gesetz_fassung.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN gesetz_fassung.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN gesetz_fassung.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN gesetz_fassung.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.gesetz_fassung.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: landesgesetz; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.landesgesetz (
    land character(2) NOT NULL,
    datum date NOT NULL,
    blatt text NOT NULL,
    blatt_jahr smallint NOT NULL,
    blatt_seite text NOT NULL,
    titel text NOT NULL,
    abk text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL
);


--
-- Name: TABLE landesgesetz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.landesgesetz IS 'Landesgesetze';


--
-- Name: COLUMN landesgesetz.blatt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz.blatt IS 'Verkündungsblatt';


--
-- Name: COLUMN landesgesetz.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN landesgesetz.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN landesgesetz.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN landesgesetz.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: landesgesetz_fassung; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.landesgesetz_fassung (
    land character(2) NOT NULL,
    datum date NOT NULL,
    blatt text NOT NULL,
    blatt_jahr smallint NOT NULL,
    blatt_seite text NOT NULL,
    gilt_ab date NOT NULL,
    stand_dosl text,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    lizenz text NOT NULL,
    CONSTRAINT landesgesetz_fassung_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT landesgesetz_fassung_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT landesgesetz_fassung_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT landesgesetz_fassung_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT landesgesetz_fassung_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT landesgesetz_fassung_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT landesgesetz_fassung_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT landesgesetz_fassung_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE landesgesetz_fassung; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.landesgesetz_fassung IS 'Fassungen der Landesgesetze';


--
-- Name: COLUMN landesgesetz_fassung.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN landesgesetz_fassung.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN landesgesetz_fassung.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN landesgesetz_fassung.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN landesgesetz_fassung.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN landesgesetz_fassung.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN landesgesetz_fassung.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN landesgesetz_fassung.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.landesgesetz_fassung.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: lizenz_teil; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lizenz_teil (
    lizenz text NOT NULL,
    bezeichnung text NOT NULL,
    uri text NOT NULL,
    gilt_fuer text NOT NULL,
    CONSTRAINT lizenz_teil_uri_check CHECK ((uri ~ '^https?://\S+$'::text))
);


--
-- Name: TABLE lizenz_teil; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lizenz_teil IS 'Lizenzen der Teile dieser Ausgabe; jede Zeile jeder Tabelle verweist in der Spalte lizenz hierauf';


--
-- Name: perechen; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.perechen (
    perechen_md5 character(32) NOT NULL,
    liste text NOT NULL,
    bezeichnung text NOT NULL,
    herausgeber text,
    url text,
    stand_dosl text,
    stand date,
    ausgegeben date,
    datum date,
    bytes bigint NOT NULL,
    datei_art text NOT NULL,
    lizenz text NOT NULL,
    CONSTRAINT perechen_datei_art_check CHECK ((datei_art = ANY (ARRAY['amtliche_datei'::text, 'auszug'::text, 'dokument_selbst'::text, 'altbestand'::text]))),
    CONSTRAINT perechen_url_check CHECK (((url IS NULL) OR (url ~ '^https?://\S+$'::text)))
);


--
-- Name: TABLE perechen; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.perechen IS 'Amtliche Verzeichnisse, aus denen die Schlüssel der Dokumente stammen';


--
-- Name: COLUMN perechen.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.perechen_md5 IS 'md5 der Verzeichnisdatei, wie heruntergeladen';


--
-- Name: COLUMN perechen.liste; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.liste IS 'Art des Verzeichnisses';


--
-- Name: COLUMN perechen.bezeichnung; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.bezeichnung IS 'Bezeichnung des Verzeichnisses';


--
-- Name: COLUMN perechen.herausgeber; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.herausgeber IS 'Herausgeber bzw. Server';


--
-- Name: COLUMN perechen.url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.url IS 'Abrufadresse (http/https)';


--
-- Name: COLUMN perechen.stand_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.stand_dosl IS 'Stand-Angabe wörtlich';


--
-- Name: COLUMN perechen.stand; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.stand IS 'Stand des Verzeichnisses';


--
-- Name: COLUMN perechen.ausgegeben; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.ausgegeben IS 'Ausgabetag (BGBl, BStBl)';


--
-- Name: COLUMN perechen.datum; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.datum IS 'Datum des Verzeichnisdokuments';


--
-- Name: COLUMN perechen.bytes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.bytes IS 'Größe der Datei';


--
-- Name: COLUMN perechen.datei_art; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.datei_art IS 'amtliche_datei: Datei wie beim Herausgeber; auszug: Auszug aus einer Portalseite; dokument_selbst: Schlüssel aus dem Dokument selbst; altbestand: Schlüssel aus einer früheren eigenen Sammlung, nach dem gedruckten Text';


--
-- Name: COLUMN perechen.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.perechen.lizenz IS 'Lizenz der Zeile: ODbL-1.0 bei Verzeichnissen von Open Legal Data, sonst CC-BY-4.0 (Tabelle lizenz_teil)';


--
-- Name: vertrag; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vertrag (
    fnb_teil text NOT NULL,
    staat text NOT NULL,
    vertrag_art text NOT NULL,
    vertrag_datum date NOT NULL,
    fs_jahr text NOT NULL,
    fs_fundstelle text NOT NULL,
    gegenstand text,
    gesetz_dosl text,
    inkraft_dosl text,
    abkommen_inkraft date,
    vertragsgesetz_inkraft date,
    text_datum_dosl text,
    text_datum_ort text,
    text_status text NOT NULL,
    text_status_grund text,
    text_hinweis text,
    text_herkunft_url text,
    text_sprache text,
    text_md5 character(32),
    volltext text,
    perechen_md5 character(32) NOT NULL,
    grund_stelle text,
    grund_dosl text,
    lizenz text NOT NULL,
    CONSTRAINT vertrag_check CHECK (((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text])) = (volltext IS NOT NULL))),
    CONSTRAINT vertrag_check1 CHECK (((text_status = 'kein_text'::text) = (text_md5 IS NULL))),
    CONSTRAINT vertrag_check2 CHECK (((volltext IS NULL) OR ((btrim(volltext) <> ''::text) AND (md5(volltext) = (text_md5)::text)))),
    CONSTRAINT vertrag_check3 CHECK (((text_status = 'nicht_veroeffentlicht_rechte_quelle'::text) = (text_status_grund IS NOT NULL))),
    CONSTRAINT vertrag_text_herkunft_url_check CHECK (((text_herkunft_url IS NULL) OR (text_herkunft_url ~ '^https?://\S+$'::text))),
    CONSTRAINT vertrag_text_hinweis_check CHECK (((text_hinweis IS NULL) OR (btrim(text_hinweis) <> ''::text))),
    CONSTRAINT vertrag_text_status_check CHECK ((text_status = ANY (ARRAY['veroeffentlicht'::text, 'nur_ueberschrift'::text, 'nicht_veroeffentlicht_rechte_quelle'::text, 'kein_text'::text]))),
    CONSTRAINT vertrag_text_status_grund_check CHECK (((text_status_grund IS NULL) OR (btrim(text_status_grund) <> ''::text)))
);


--
-- Name: TABLE vertrag; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.vertrag IS 'Völkerrechtliche Verträge (Schlüssel nach FNB)';


--
-- Name: COLUMN vertrag.text_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_status IS 'veroeffentlicht | nur_ueberschrift (Text besteht nur aus der Überschrift) | nicht_veroeffentlicht_rechte_quelle | kein_text';


--
-- Name: COLUMN vertrag.text_status_grund; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_status_grund IS 'Grund, wenn der Text nicht veröffentlicht wird (nur bei nicht_veroeffentlicht)';


--
-- Name: COLUMN vertrag.text_hinweis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_hinweis IS 'Hinweis zu Quelle und Nutzungsbedingungen des Textes';


--
-- Name: COLUMN vertrag.text_herkunft_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_herkunft_url IS 'Adresse der Textquelle bzw. Fundstelle beim Herausgeber (nur http/https)';


--
-- Name: COLUMN vertrag.text_sprache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_sprache IS 'Sprache des Textes';


--
-- Name: COLUMN vertrag.text_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.text_md5 IS 'md5 des Textes (UTF-8)';


--
-- Name: COLUMN vertrag.volltext; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.volltext IS 'Volltext des Dokuments; NULL bei nicht_veroeffentlicht_rechte_quelle und kein_text';


--
-- Name: COLUMN vertrag.perechen_md5; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.perechen_md5 IS 'amtliches Verzeichnis, aus dem der Schlüssel stammt (perechen)';


--
-- Name: COLUMN vertrag.grund_stelle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.grund_stelle IS 'Fundstelle im Verzeichnis (Seite, Spalte, Zeile, Eintrag)';


--
-- Name: COLUMN vertrag.grund_dosl; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.grund_dosl IS 'Eintrag im Verzeichnis wörtlich';


--
-- Name: COLUMN vertrag.lizenz; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.vertrag.lizenz IS 'Lizenz des Teils, zu dem die Zeile gehört (Tabelle lizenz_teil)';


--
-- Name: behoerde_dokument behoerde_dokument_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.behoerde_dokument
    ADD CONSTRAINT behoerde_dokument_pkey PRIMARY KEY (behoerde, titel, nummer, datum_angabe, datum_art);


--
-- Name: bfh_anhaengig bfh_anhaengig_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bfh_anhaengig
    ADD CONSTRAINT bfh_anhaengig_pkey PRIMARY KEY (aktenzeichen);


--
-- Name: bmf_schreiben bmf_schreiben_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bmf_schreiben
    ADD CONSTRAINT bmf_schreiben_pkey PRIMARY KEY (datum, gz);


--
-- Name: bstbl_ausgabe bstbl_ausgabe_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bstbl_ausgabe
    ADD CONSTRAINT bstbl_ausgabe_pkey PRIMARY KEY (teil, jahr, nummer);


--
-- Name: drucksache drucksache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drucksache
    ADD CONSTRAINT drucksache_pkey PRIMARY KEY (herausgeber, periode, nummer, zusatz);


--
-- Name: eu_entscheidung eu_entscheidung_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_entscheidung
    ADD CONSTRAINT eu_entscheidung_pkey PRIMARY KEY (celex);


--
-- Name: eu_rechtsakt eu_rechtsakt_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_rechtsakt
    ADD CONSTRAINT eu_rechtsakt_pkey PRIMARY KEY (celex);


--
-- Name: gericht_bund gericht_bund_doknr_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_bund
    ADD CONSTRAINT gericht_bund_doknr_key UNIQUE (doknr);


--
-- Name: gericht_bund gericht_bund_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_bund
    ADD CONSTRAINT gericht_bund_pkey PRIMARY KEY (gericht, entsch_datum, aktenzeichen, doknr);


--
-- Name: gericht_land gericht_land_ecli_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_ecli_key UNIQUE (ecli);


--
-- Name: gericht_land gericht_land_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_pkey PRIMARY KEY (ecli_code, aktenzeichen, datum, dokumentart, portal, portal_id);


--
-- Name: gericht_land gericht_land_portal_portal_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_portal_portal_id_key UNIQUE (portal, portal_id);


--
-- Name: gericht gericht_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht
    ADD CONSTRAINT gericht_pkey PRIMARY KEY (ecli_code);


--
-- Name: gesetz_fassung gesetz_fassung_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz_fassung
    ADD CONSTRAINT gesetz_fassung_pkey PRIMARY KEY (fna_nr, ausfertigung, gilt_ab);


--
-- Name: gesetz gesetz_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz
    ADD CONSTRAINT gesetz_pkey PRIMARY KEY (fna_nr, ausfertigung);


--
-- Name: landesgesetz_fassung landesgesetz_fassung_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz_fassung
    ADD CONSTRAINT landesgesetz_fassung_pkey PRIMARY KEY (land, datum, blatt, blatt_jahr, blatt_seite, gilt_ab);


--
-- Name: landesgesetz landesgesetz_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz
    ADD CONSTRAINT landesgesetz_pkey PRIMARY KEY (land, datum, blatt, blatt_jahr, blatt_seite);


--
-- Name: lizenz_teil lizenz_teil_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lizenz_teil
    ADD CONSTRAINT lizenz_teil_pkey PRIMARY KEY (lizenz);


--
-- Name: perechen perechen_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.perechen
    ADD CONSTRAINT perechen_pkey PRIMARY KEY (perechen_md5);


--
-- Name: vertrag vertrag_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vertrag
    ADD CONSTRAINT vertrag_pkey PRIMARY KEY (fnb_teil, staat, vertrag_art, vertrag_datum, fs_jahr, fs_fundstelle);


--
-- Name: behoerde_dokument behoerde_dokument_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.behoerde_dokument
    ADD CONSTRAINT behoerde_dokument_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: behoerde_dokument behoerde_dokument_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.behoerde_dokument
    ADD CONSTRAINT behoerde_dokument_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: bfh_anhaengig bfh_anhaengig_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bfh_anhaengig
    ADD CONSTRAINT bfh_anhaengig_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: bfh_anhaengig bfh_anhaengig_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bfh_anhaengig
    ADD CONSTRAINT bfh_anhaengig_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: bmf_schreiben bmf_schreiben_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bmf_schreiben
    ADD CONSTRAINT bmf_schreiben_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: bmf_schreiben bmf_schreiben_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bmf_schreiben
    ADD CONSTRAINT bmf_schreiben_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: bstbl_ausgabe bstbl_ausgabe_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bstbl_ausgabe
    ADD CONSTRAINT bstbl_ausgabe_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: bstbl_ausgabe bstbl_ausgabe_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bstbl_ausgabe
    ADD CONSTRAINT bstbl_ausgabe_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: drucksache drucksache_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drucksache
    ADD CONSTRAINT drucksache_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: drucksache drucksache_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drucksache
    ADD CONSTRAINT drucksache_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: eu_entscheidung eu_entscheidung_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_entscheidung
    ADD CONSTRAINT eu_entscheidung_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: eu_entscheidung eu_entscheidung_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_entscheidung
    ADD CONSTRAINT eu_entscheidung_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: eu_rechtsakt eu_rechtsakt_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_rechtsakt
    ADD CONSTRAINT eu_rechtsakt_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: eu_rechtsakt eu_rechtsakt_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eu_rechtsakt
    ADD CONSTRAINT eu_rechtsakt_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: gericht_bund gericht_bund_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_bund
    ADD CONSTRAINT gericht_bund_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: gericht_bund gericht_bund_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_bund
    ADD CONSTRAINT gericht_bund_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: gericht_land gericht_land_ecli_code_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_ecli_code_fkey FOREIGN KEY (ecli_code) REFERENCES public.gericht(ecli_code);


--
-- Name: gericht_land gericht_land_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: gericht_land gericht_land_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht_land
    ADD CONSTRAINT gericht_land_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: gericht gericht_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht
    ADD CONSTRAINT gericht_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: gericht gericht_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gericht
    ADD CONSTRAINT gericht_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: gesetz_fassung gesetz_fassung_fna_nr_ausfertigung_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz_fassung
    ADD CONSTRAINT gesetz_fassung_fna_nr_ausfertigung_fkey FOREIGN KEY (fna_nr, ausfertigung) REFERENCES public.gesetz(fna_nr, ausfertigung);


--
-- Name: gesetz_fassung gesetz_fassung_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz_fassung
    ADD CONSTRAINT gesetz_fassung_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: gesetz gesetz_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz
    ADD CONSTRAINT gesetz_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: gesetz gesetz_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gesetz
    ADD CONSTRAINT gesetz_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: landesgesetz_fassung landesgesetz_fassung_land_datum_blatt_blatt_jahr_blatt_sei_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz_fassung
    ADD CONSTRAINT landesgesetz_fassung_land_datum_blatt_blatt_jahr_blatt_sei_fkey FOREIGN KEY (land, datum, blatt, blatt_jahr, blatt_seite) REFERENCES public.landesgesetz(land, datum, blatt, blatt_jahr, blatt_seite);


--
-- Name: landesgesetz_fassung landesgesetz_fassung_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz_fassung
    ADD CONSTRAINT landesgesetz_fassung_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: landesgesetz landesgesetz_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz
    ADD CONSTRAINT landesgesetz_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: landesgesetz landesgesetz_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.landesgesetz
    ADD CONSTRAINT landesgesetz_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- Name: perechen perechen_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.perechen
    ADD CONSTRAINT perechen_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: vertrag vertrag_lizenz_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vertrag
    ADD CONSTRAINT vertrag_lizenz_fkey FOREIGN KEY (lizenz) REFERENCES public.lizenz_teil(lizenz);


--
-- Name: vertrag vertrag_perechen_md5_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vertrag
    ADD CONSTRAINT vertrag_perechen_md5_fkey FOREIGN KEY (perechen_md5) REFERENCES public.perechen(perechen_md5);


--
-- PostgreSQL database dump complete
--

\unrestrict OIQtvZwJZ2QUJgUbLk2SsYZav3PhVptNEVpoJdRKcpfH3dX58tFhrqxZ0qvYrKB

