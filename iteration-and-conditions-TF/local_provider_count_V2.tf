variable "filename" {
    type    = list(string)
    default = [
        
        "cat.txt",
        "dog.txt",
        "pet.txt"
    ]
}

resource "local_file" "file" {
    filename = var.filename[count.index] // order by index each file name 
    count    = length(var.filename)      /* how many items in the list,
                                         so we can create that many resources  */
                                                           

  
}
