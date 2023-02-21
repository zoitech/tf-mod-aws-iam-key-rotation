## Documentation Creation

This documentation is created with the tool `terraform-docs`. By default all files with the .tf-suffix are used in the given directory.
To include additional documentation add them to the terrafrom-docs configuration file `.terraform-docs.yml`, which is located in the root directory of the module. Valid formats are markdown and hcl. Each additional documentation file has to be included as shown in the example below.

    {{ include "docs/remarks.md" }}

To generate the complete documentation use the option -c

    terraform-docs -c .terraform-docs.yml --output-file README.md .