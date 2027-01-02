-- Script to upgrade an existing installation of SKIPPY 1.0.0 to SKIPPY 1.1.0.
-- If you are performing a fresh installation of skippy then do not run this script.
-- Follow the standard install instructions instead.

alter table skippy_logs add message_clob clob;
alter table skippy_logs modify message null;

comment on column skippy_logs.message_clob is 'Long messages may be held in this column. NOTE - if i_msg and i_extra values are included in the same call to SKIPPY.LOG then the i_extra contents will appear first, followed by i_msg';

@../packages/skippy.pks
@../packages/skippy.pkb

-- DRAIN_STATUS is listed as a valid userenv parameter in the 19c documentation but is not present at least up to 19.32.
-- Updating the version to 23, which is the earliest one that I've found it in to date.

update skippy_userenv_parameters
set db_version = 23
where parameter_name = 'DRAIN_STATUS';

commit;