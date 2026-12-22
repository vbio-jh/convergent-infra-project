output "haproxy_public_ip" {
  value = yandex_compute_instance.haproxy.network_interface[0].nat_ip_address
}

output "backend_ips" {
  value = [
    yandex_compute_instance.app1.network_interface[0].ip_address,
    yandex_compute_instance.app2.network_interface[0].ip_address
  ]
}

output "mysql_fqdn" {
  value = yandex_mdb_mysql_cluster.prod_db.host[0].fqdn
}
