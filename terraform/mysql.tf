resource "yandex_mdb_mysql_cluster" "prod_db" {
  name               = "prod-mysql-cluster"
  environment        = "PRODUCTION"
  network_id         = yandex_vpc_network.prod_net.id
  version            = "8.0"
  security_group_ids = [yandex_vpc_security_group.sg_mysql.id]

  resources {
    resource_preset_id = "s2.micro"
    disk_type_id       = "network-ssd"
    disk_size          = 20
  }

  host {
    zone      = "ru-central1-a"
    subnet_id = yandex_vpc_subnet.subnet_a.id
  }
}

resource "yandex_mdb_mysql_database" "app_db" {
  cluster_id = yandex_mdb_mysql_cluster.prod_db.id
  name       = "webapp_db"
}

resource "yandex_mdb_mysql_user" "app_user" {
  cluster_id = yandex_mdb_mysql_cluster.prod_db.id
  name       = "webapp_user"
  password   = var.db_password

  permission {
    database_name = yandex_mdb_mysql_database.app_db.name
    roles         = ["ALL"]
  }
}
