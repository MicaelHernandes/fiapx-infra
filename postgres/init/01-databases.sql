CREATE ROLE fiapx_web WITH LOGIN PASSWORD 'fiapx_web';
CREATE ROLE fiapx_frames WITH LOGIN PASSWORD 'fiapx_frames';
CREATE ROLE fiapx_notifications WITH LOGIN PASSWORD 'fiapx_notifications';

CREATE DATABASE fiapx_web OWNER fiapx_web;
CREATE DATABASE fiapx_web_test OWNER fiapx_web;
CREATE DATABASE fiapx_frames OWNER fiapx_frames;
CREATE DATABASE fiapx_notifications OWNER fiapx_notifications;

REVOKE ALL ON DATABASE fiapx_web FROM PUBLIC;
REVOKE ALL ON DATABASE fiapx_frames FROM PUBLIC;
REVOKE ALL ON DATABASE fiapx_notifications FROM PUBLIC;
