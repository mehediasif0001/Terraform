variable "files" {
    type    = list(string)
    default = [
        
        "dev.txt",
        "platform.txt",
        "devops.txt"
        ]  /* if we add more then 3 files in this list,
         we can't create more than 3 resources because of count limitation */
}

resource "local_file" "file" {
    filename = var.files[count.index] // 
    count    = 3        /*  content itaration just for 3 times,
                            so we can't create more,
                            even if we add more then 3 files in var  */
                                                        
  /* resolve this issue we can use length(var.files) instead of 3,
   Hint: see local_provider_count_V2.tf */
}
