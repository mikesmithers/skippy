-- Script to upgrade an existing installation of SKIPPY 1.0.0 to SKIPPY 1.1.0.
-- If you are performing a fresh installation of skippy then do not run this script.
-- Follow the standard install instructions instead.

alter table skippy_logs add message_clob clob;

comment on column skippy_logs.message_clob is 'Long messages may be held in this column. NOTE - if i_msg and i_extra values are included in the same call to SKIPPY.LOG then the i_extra contents will appear first, followed by i_msg';

@../packages/skippy.pks
@../packages/skippy.pkb