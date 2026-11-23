# SSH Host Selector

A lightweight Bash script that parses your local SSH config to create an interactive menu for server connections. It allows you to select servers by nickname instead of typing IPs.

## Prerequisites: SSH Config

Define your servers in `~/.ssh/config` using the `Host` directive. The script reads these nicknames to populate the menu.

**Example Configuration:**

```text
Host production
    HostName 192.168.1.50
    User admin

Host staging
    HostName staging.example.com
    User dev
```


Save it as ~/ssh_connect.sh
Make it executable and if desired, add an alias:
```bash
echo "alias goto='~/ssh_connect.sh'" >> ~/.bashrc
source ~/.bashrc
```
```bash
echo "alias goto='~/ssh_connect.sh'" >> ~/.zshrc
source ~/.zshrc
```
