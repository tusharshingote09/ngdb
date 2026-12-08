# Practical 7: HBase Namespace, Table & DML (run inside: hbase shell)
create_namespace 'org_ns'
create 'org_ns:employee', 'personal', 'job'
put 'org_ns:employee', 'E01', 'personal:name', 'Asha'
put 'org_ns:employee', 'E01', 'job:salary', '50000'
get 'org_ns:employee', 'E01'
scan 'org_ns:employee'
put 'org_ns:employee', 'E01', 'job:salary', '55000'
deleteall 'org_ns:employee', 'E01'
