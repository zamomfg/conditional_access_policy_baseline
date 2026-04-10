
output "id" {
  value = reverse(split("/", tostring(msgraph_resource_action.authentication_context.id)))[0]
}
