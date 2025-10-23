add_test( [==[hello returns expected greeting]==] /Users/runic/code/runic_dev/embedded/hello_world/build/hello_world_tests [==[--test-case=hello returns expected greeting]==])
set_tests_properties( [==[hello returns expected greeting]==] PROPERTIES WORKING_DIRECTORY /Users/runic/code/runic_dev/embedded/hello_world/build LABELS)
set( hello_world_tests_TESTS [==[hello returns expected greeting]==])
