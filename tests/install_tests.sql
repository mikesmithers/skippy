--
-- Create all of the test packages in the current schema
--
alter session set plscope_settings = 'IDENTIFIERS:ALL';

prompt SKIPPY_ADD_PARAMS_UT

@skippy_add_params_ut.pks;
@skippy_add_params_ut.pkb;

prompt SKIPPY_CURRENT_SETTINGS_UT

@skippy_current_settings_ut.pks;
@skippy_current_settings_ut.pkb;

prompt SKIPPY_ENV_UT

@skippy_env_ut.pks;
@skippy_env_ut.pkb;

prompt SKIPPY_ERR_UT

@skippy_err_ut.pks;
@skippy_err_ut.pkb;

prompt SKIPPY_GROUP_UT

@skippy_group_ut.pks;
@skippy_group_ut.pkb;

prompt SKIPPY_LOG_UT

@skippy_log_ut.pks;
@skippy_log_ut.pkb;