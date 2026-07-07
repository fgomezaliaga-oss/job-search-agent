output "vm_name" {
  description = "Nombre de la VM"
  value       = google_compute_instance.agent_vm.name
}

output "vm_external_ip" {
  description = "IP externa estática de la VM"
  value       = google_compute_address.agent_ip.address
}

output "n8n_url" {
  description = "URL para acceder a n8n"
  value       = "http://${google_compute_address.agent_ip.address}:5678"
}

output "ssh_command" {
  description = "Comando para conectarte por SSH"
  value       = "gcloud compute ssh ${google_compute_instance.agent_vm.name} --zone=${var.gcp_zone}"
}

output "docker_logs_command" {
  description = "Comando para ver logs del startup"
  value       = "gcloud compute ssh ${google_compute_instance.agent_vm.name} --zone=${var.gcp_zone} --command='sudo journalctl -u google-startup-scripts -f'"
}

output "restart_n8n_command" {
  description = "Comando para reiniciar n8n"
  value       = "gcloud compute ssh ${google_compute_instance.agent_vm.name} --zone=${var.gcp_zone} --command='cd /opt/recruiter-agent && sudo docker-compose restart n8n'"
}
