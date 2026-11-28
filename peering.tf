resource "aws_vpc_peering_connection" "default" {
    count = var.is_peering_required ? 1 : 0
    vpc_id        = aws_vpc.main.id # requestor vpc id
    peer_vpc_id   = data.aws_vpc.default.id # accepter vpc id

    accepter {
        allow_remote_vpc_dns_resolution = true
    }

    requester {
        allow_remote_vpc_dns_resolution = true
    }

    auto_accept = true

}

resource "aws_route" "public_peering_route" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = aws_route_table.public.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

resource "aws_route" "private_peering_route" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = aws_route_table.private.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

resource "aws_route" "database_peering_route" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = aws_route_table.database.id
    destination_cidr_block = data.aws_vpc.default.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

resource "aws_route" "default_peering_route" {
    count = var.is_peering_required ? 1 : 0
    route_table_id         = data.aws_route_table.main.id
    destination_cidr_block = aws_vpc.main.cidr_block
    vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}