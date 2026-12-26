# Security
Private NICs, subnet NSGs, stateful NVA FORWARD default DROP; Dev to Prod TCP 8080 allowed, 5432 denied. No NAT. Guest script replaces dedicated lab filter table and disables forwarding before restoration; review other firewall managers before execution. No TLS or application authentication. Verify boot ordering and policy after actual reboot.
