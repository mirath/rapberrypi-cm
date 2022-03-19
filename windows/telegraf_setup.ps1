param([Parameter(Mandatory=$true)][String]$name)

$ErrorActionPreference = "Stop"

function Join-Paths {
   param([parameter(Mandatory=$true)]
   [string[]]$PathElements) 
   if ($PathElements.Length -eq "0")
   {
     $CombinedPath = ""
   }
   else
   {
     $CombinedPath = $PathElements[0]
     for($i=1; $i -lt $PathElements.Length; $i++)
     {
       $CombinedPath = Join-Path $CombinedPath $PathElements[$i]
     }
  }
  return $CombinedPath
}

# General variable definitions
$drive_letter          = 'C:\'
$program_files         = join-paths $drive_letter,'Program Files'

# Telegraf variables
$telegraf_config       =@'
# Telegraf Configuration
#
# Telegraf is entirely plugin driven. All metrics are gathered from the
# declared inputs, and sent to the declared outputs.
#
# Plugins must be declared in here to be active.
# To deactivate a plugin, comment out the name and any variables.
#
# Use 'telegraf -config telegraf.conf -test' to see what metrics a config
# file would generate.
#
# Environment variables can be used anywhere in this config file, simply surround
# them with ${}. For strings the variable must be within quotes (ie, "${STR_VAR}"),
# for numbers and booleans they should be plain (ie, ${INT_VAR}, ${BOOL_VAR})


# Global tags can be specified here in key="value" format.
[global_tags]
  system="<name>"

# Configuration for telegraf agent
[agent]
  ## Default data collection interval for all inputs
  interval = "10s"
  ## Rounds collection interval to 'interval'
  ## ie, if interval="10s" then always collect on :00, :10, :20, etc.
  round_interval = true

  ## Telegraf will send metrics to outputs in batches of at most
  ## metric_batch_size metrics.
  ## This controls the size of writes that Telegraf sends to output plugins.
  metric_batch_size = 1000

  ## Maximum number of unwritten metrics per output.  Increasing this value
  ## allows for longer periods of output downtime without dropping metrics at the
  ## cost of higher maximum memory usage.
  metric_buffer_limit = 10000

  ## Collection jitter is used to jitter the collection by a random amount.
  ## Each plugin will sleep for a random time within jitter before collecting.
  ## This can be used to avoid many plugins querying things like sysfs at the
  ## same time, which can have a measurable effect on the system.
  collection_jitter = "0s"

  ## Default flushing interval for all outputs. Maximum flush_interval will be
  ## flush_interval + flush_jitter
  flush_interval = "10s"
  ## Jitter the flush interval by a random amount. This is primarily to avoid
  ## large write spikes for users running a large number of telegraf instances.
  ## ie, a jitter of 5s and interval 10s means flushes will happen every 10-15s
  flush_jitter = "0s"

  ## By default or when set to "0s", precision will be set to the same
  ## timestamp order as the collection interval, with the maximum being 1s.
  ##   ie, when interval = "10s", precision will be "1s"
  ##       when interval = "250ms", precision will be "1ms"
  ## Precision will NOT be used for service inputs. It is up to each individual
  ## service input to set the timestamp at the appropriate precision.
  ## Valid time units are "ns", "us" (or "Âµs"), "ms", "s".
  precision = ""

  ## Log at debug level.
  # debug = false
  ## Log only error level messages.
  # quiet = false

  ## Log target controls the destination for logs and can be one of "file",
  ## "stderr" or, on Windows, "eventlog".  When set to "file", the output file
  ## is determined by the "logfile" setting.
  # logtarget = "file"

  ## Name of the file to be logged to when using the "file" logtarget.  If set to
  ## the empty string then logs are written to stderr.
  # logfile = ""

  ## The logfile will be rotated after the time interval specified.  When set
  ## to 0 no time based rotation is performed.  Logs are rotated only when
  ## written to, if there is no log activity rotation may be delayed.
  # logfile_rotation_interval = "0d"

  ## The logfile will be rotated when it becomes larger than the specified
  ## size.  When set to 0 no size based rotation is performed.
  # logfile_rotation_max_size = "0MB"

  ## Maximum number of rotated archives to keep, any older logs are deleted.
  ## If set to -1, no archives are removed.
  # logfile_rotation_max_archives = 5

  ## Pick a timezone to use when logging or type 'local' for local time.
  ## Example: America/Chicago
  # log_with_timezone = ""

  ## Override default hostname, if empty use os.Hostname()
  hostname = ""
  ## If set to true, do no set the "host" tag in the telegraf agent.
  omit_hostname = false

###############################################################################
#                            OUTPUT PLUGINS                                   #
###############################################################################

# Configuration for sending metrics to InfluxDB
[[outputs.influxdb_v2]]
   ## The URLs of the InfluxDB cluster nodes.
   ##
   ## Multiple URLs can be specified for a single cluster, only ONE of the
   ## urls will be written to each interval.
   ##   ex: urls = ["https://us-west-2-1.aws.cloud2.influxdata.com"]
   urls = ["http://influxdb.home:8086"]

  ## Token for authentication.
  token = "TYhWZmWjSC3skTo4v4GftGg-fFfwreZidhnT-vi1xcnFyB1V-hlgV9jO5QmtNmudV06AWRjjj2_hWF0wAt3EFw=="

  ## Organization is the name of the organization you wish to write to; must exist.
  organization = "house"

  ## Destination bucket to write into.
  bucket = "default"


###############################################################################
#                            INPUT PLUGINS                                    #
###############################################################################


# Read metrics about cpu usage
[[inputs.cpu]]
  ## Whether to report per-cpu stats or not
  percpu = true
  ## Whether to report total system cpu stats or not
  totalcpu = true
  ## If true, collect raw CPU time metrics
  collect_cpu_time = false
  ## If true, compute and report the sum of all non-idle CPU states
  report_active = false


# Read metrics about disk usage by mount point
[[inputs.disk]]
  ## By default stats will be gathered for all mount points.
  ## Set mount_points will restrict the stats to only the specified mount points.
  # mount_points = ["/"]

  ## Ignore mount points by filesystem type.
  ignore_fs = ["tmpfs", "devtmpfs", "devfs", "iso9660", "overlay", "aufs", "squashfs"]


# Read metrics about disk IO by device
[[inputs.diskio]]
  ## By default, telegraf will gather stats for all devices including
  ## disk partitions.
  ## Setting devices will restrict the stats to the specified devices.
  # devices = ["sda", "sdb", "vd*"]
  ## Uncomment the following line if you need disk serial numbers.
  # skip_serial_number = false
  #
  ## On systems which support it, device metadata can be added in the form of
  ## tags.
  ## Currently only Linux is supported via udev properties. You can view
  ## available properties for a device by running:
  ## 'udevadm info -q property -n /dev/sda'
  ## Note: Most, but not all, udev properties can be accessed this way. Properties
  ## that are currently inaccessible include DEVTYPE, DEVNAME, and DEVPATH.
  # device_tags = ["ID_FS_TYPE", "ID_FS_USAGE"]
  #
  ## Using the same metadata source as device_tags, you can also customize the
  ## name of the device via templates.
  ## The 'name_templates' parameter is a list of templates to try and apply to
  ## the device. The template may contain variables in the form of '$PROPERTY' or
  ## '${PROPERTY}'. The first template which does not contain any variables not
  ## present for the device is used as the device name tag.
  ## The typical use case is for LVM volumes, to get the VG/LV name instead of
  ## the near-meaningless DM-0 name.
  # name_templates = ["$ID_FS_LABEL","$DM_VG_NAME/$DM_LV_NAME"]


# Get kernel statistics from /proc/stat
[[inputs.kernel]]
  # no configuration


# Read metrics about memory usage
[[inputs.mem]]
  # no configuration


# Read metrics about swap memory usage
[[inputs.swap]]
  # no configuration


# Read metrics about system load & uptime
[[inputs.system]]
  ## Uncomment to remove deprecated metrics.
  # fielddrop = ["uptime_format"]


# Pulls statistics from nvidia GPUs attached to the host
[[inputs.nvidia_smi]]
  
[[inputs.http]]
  #URL for ESXi for ARM data in JSON format
  urls = ["http://localhost:55555/"]
  method = "GET"

  insecure_skip_verify = true

  #Data from HTTP in JSON format
  data_format = "json_v2"

  [[inputs.http.json_v2]]
    measurement_name = "hwinfo_stats"

    [[inputs.http.json_v2.object]]
      path = "@this"
      excluded_keys = ["SensorUpdateTime", "SensorApp"]
      tags = ["SensorClass", "SensorName", "SensorUnit"]

      [inputs.http.json_v2.object.fields]
        SensorValue = "float"
'@.Replace('<name>', $name)
$telegraf_path         = join-paths $program_files,'telegraf'
$telegraf_conf_path    = join-paths $telegraf_path,'conf\'
$telegraf_conf_file    = join-paths $telegraf_conf_path,'telegraf.conf'
$telegraf_zip_download = join-paths $drive_letter,'\Windows\Temp\telegraf.zip'
$telegraf_version      = '1.21.4'
$telegraf_download_url = 'https://dl.influxdata.com/telegraf/releases/telegraf-'+$telegraf_version+'_windows_amd64.zip'

# HWiNFO variables
$hwinfo_config       = '[Settings]
OpenSystemSummary=0
MinimalizeMainWnd=1
MinimalizeSensors=1
SensorsSM=1
ShowWelcomeAndProgress=0
Autorun=0
SensorsOnly=1
ServerRole=1
MinimalizeSensorsClose=1'
$hwinfo_version      = '720'
$hwinfo_download_url = 'https://www.hwinfo.com/files/hwi_'+$hwinfo_version+'.zip'
$hwinfo_zip_download = join-paths $drive_letter,'\Windows\Temp\hwinfo.zip'
$hwinfo_path         = join-paths $program_files,'hwinfo'
$hwinfo_conf_file    = join-paths $hwinfo_path, 'HWiNFO64.ini'
$hwinfo_bin          = join-paths $hwinfo_path, 'HWiNFO64.exe'
$hwinfo_license_path = join-paths $hwinfo_path, 'HWiNFO64_KEY.txt'
$hwinfo_plugins_path = join-paths $hwinfo_path, 'plugins'
$hwinfo_license      = 'lAuPWTlEfw44mr2qGEA87DxjmQ31JZrOApRbPtpdb6NVi9f03BBU3OPKUOkoR585a6qSeGQ9eQWhUrXjeMC9Em/kBcRMc2XJxWmZXbcIBJ5pee8u+HK8WRoZorEVDCqzvXz94AmVblHwV20WlG1eOGMESNSEagwLfQpcJBKfFk+5nV7nQrMe5+7gAZdTdSaVq6sl/xkyEJcFvV9IOpvih9pycTNkn+TJj6g7zEBZdPz93vmypeLWK3HWoUayyYnObP8RNauXeRn7BoPJwmBJldA4kwqIOxjgMfGbBFIhzSd/jG4HXhkuBJSNFKsdWyTUs5z/Yh8eJEAHx62A4Y+0rvr5vRQMc9P+3iKxtpmeMYEbXPfUNmObodRWVwa44+u2DZIWiA+/Lve8Z9HMeyWvGeQTJSno1eaRfUOVVwTZnf88NTeadtnxm7EKRzS7yaQZDqKZMKsNW88elRQEU9MTmRbS4vlEI4fZIHmQBIwG82lcbYagdjEqqQLP+Q0hlGjY/NGX2V/gvkT+eGKtJrbgKyiLEW8lKIKxeG+ATGF058pBGBGDdL8b42NLiS+dF66YXX7xMrlDNlIgVuqCI23KCtKbbJuVBUsXP9Dx+frhOGkucKzDFEh/C/KElG0ulHL/XkoeNxNSsC8BAmaHbePlXbexYERbnFyx6QFCQ0L04x0='


# Remote Sensor Monitor plugin variables
$rsm_version      = '2.1.0'
$rsm_download_url = 'https://www.hwinfo.com/files/RemoteSensorMonitor/Remote.Sensor.Monitor.v.'+$rsm_version+'.zip'
$rsm_zip_download = join-paths $drive_letter,'\Windows\Temp\rsm.zip'
$rsm_path         = join-paths $hwinfo_plugins_path, 'rsm'
$rsm_bin          = join-paths $rsm_path, 'Remote Sensor Monitor.exe'
$rsm_script_file  = Join-Paths $rsm_path, 'rsm_wait_script.ps1'
$rsm_script       = 'while ($true) {
    $task = Get-ScheduledTask "HWiNFO"
    if ($task.State -eq "Running") {
        break
    }
    Start-Sleep 1
}
Start-Sleep 5
& "<rsm_bin>" --gpuz=0 --aida64=0 --ohm=0
'.Replace('<rsm_bin>', $rsm_bin)


###############################
##### Installing Telegraf #####
###############################
write-host Processing Telegraf

# Download telegraf if the binary is not present
if (-not (test-path -Path $telegraf_path) ) {
    write-host Downloading Telegraf from $telegraf_download_url and installing it at $telegraf_path
    remove-item $telegraf_zip_download -ErrorAction SilentlyContinue
    Invoke-WebRequest $telegraf_download_url -OutFile $telegraf_zip_download
    Expand-Archive $telegraf_zip_download $program_files
    Rename-Item $telegraf_path-$telegraf_version $telegraf_path
} else {
    write-host Telegraf found at $telegraf_path
}

# Create empty conf file, only if the conf file doesn't exists
if (-not(test-path -Path $telegraf_conf_file)) {
    write-host Creating conf file at $telegraf_conf_file

    # Save the default conf as a sample
    if (test-path -Path $telegraf_path"\sample.conf") { rename-item $telegraf_path"\telegraf.conf" $telegraf_path"\sample.conf" }

    # Create a conf directory
    if (-not(test-path -Path $telegraf_conf_path)) {mkdir $telegraf_conf_path}

    # Create conf file
     new-item $telegraf_conf_file | Out-Null
} else {
    write-host Config file found at $telegraf_conf_file
}

# Temporarily create a new file in temp with the config content, and get its hash
remove-item C:\Windows\Temp\telegraf_conf_temp.conf -ErrorAction SilentlyContinue
new-item C:\Windows\Temp\telegraf_conf_temp.conf | Out-Null
set-content C:\Windows\Temp\telegraf_conf_temp.conf $telegraf_config -NoNewline
$hashTemp = get-filehash -Path C:\Windows\Temp\telegraf_conf_temp.conf

# Get the current config hash
$hashConf = get-filehash -Path $telegraf_conf_file

# Set the conf file contents if they differ from what we expect
if ($hashTemp.Hash -ne $hashConf.Hash) {
    write-host Setting Telegraf config file contents
    set-content $telegraf_conf_file $telegraf_config -NoNewline
}
remove-item C:\Windows\Temp\telegraf_conf_temp.conf

# Test conf
#cd $telegraf_path
#write-host Testing Telegraf config
#.\telegraf --config $telegraf_conf_file --test

# Install service if it is not installed yet
$svc = get-service -Name telegraf -ErrorAction SilentlyContinue
if ($svc -eq $null) {
    write-host Installing Telegraf service
    cd $telegraf_path
    .\telegraf --service install --config $telegraf_conf_file
    start-service -Name telegraf
} else {
    write-host Telegraf service already installed
}

# Start Telegraf service
$svc = get-service telegraf
if ($svc.Status -ne 'Running') {
    write-host Starting Telegraf servicesc
    start-service telegraf
}



#############################
##### Installing HWiNFO #####
#############################
write-host Processing HWiNFO

# Download HWiNFO if the binary is not present
if (-not (test-path -Path $hwinfo_bin) ) {
    write-host Downloading HWiNFO from $hwinfo_download_url and installing it at $hwinfo_path
    remove-item $hwinfo_zip_download -ErrorAction SilentlyContinue
    Invoke-WebRequest $hwinfo_download_url -OutFile $hwinfo_zip_download
    Expand-Archive $hwinfo_zip_download $hwinfo_path
} else {
    write-host HWiNFO found at $hwinfo_bin
}

# Create HWiNFO plugins folder
if (-not (test-path -Path $hwinfo_plugins_path) ) { mkdir $hwinfo_plugins_path }
else { write-host HWiNFO plugins path found at $hwinfo_plugins_path }

# Install HWiNFO license
write-host Installing HWiNFO license
set-content $hwinfo_license_path $hwinfo_license -NoNewline

# Create empty conf file, only if the conf file doesn't exists
if (-not(test-path -Path $hwinfo_conf_file)) {
    write-host Creating conf file at $hwinfo_conf_file
     # Create conf file
     new-item $hwinfo_conf_file | Out-Null
} else {
    write-host HWiNFO config file found at $hwinfo_conf_file
}

# Temporarily create a new file in temp with the config content, and get its hash
remove-item C:\Windows\Temp\hwinfo_conf_temp.conf -ErrorAction SilentlyContinue
new-item C:\Windows\Temp\hwinfo_conf_temp.conf | Out-Null
set-content C:\Windows\Temp\hwinfo_conf_temp.conf $hwinfo_config -NoNewline
$hashTemp = get-filehash -Path C:\Windows\Temp\hwinfo_conf_temp.conf

# Get the current config hash
$hashConf = get-filehash -Path $hwinfo_conf_file

# Set the conf file contents if they differ from what we expect
if ($hashTemp.Hash -ne $hashConf.Hash) {
    write-host Setting HWiNFO config file contents
    set-content $hwinfo_conf_file $hwinfo_config -NoNewline
}
remove-item C:\Windows\Temp\hwinfo_conf_temp.conf

# Setup HWiNFO task
$task = Get-ScheduledTask -TaskName HWiNFO -ErrorAction SilentlyContinue
if ($task -eq $null) {
    write-host Registering HWiNFO task
    $action = New-ScheduledTaskAction -Execute "`"$hwinfo_bin`""
    $trigger = New-ScheduledTaskTrigger -AtStartup
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -RestartCount 3 -ExecutionTimeLimit '00:00:00'
    Register-ScheduledTask -TaskName HWiNFO -Description "Gather system metrics via HWiNFO" -Action $action -Trigger $trigger -Settings $settings -RunLevel Highest | Out-Null
} else {
    write-host HWiNFO task already registered
}



#################################################################
##### Installing HWiNFO Remote Sensor Monitor (RSM) pluging #####
#################################################################
write-host Install Remote Sensor Monitor HWiNFO plugin

# Download RSM if the binary is not present
if (-not (test-path -Path $rsm_bin) ) {
    write-host Downloading Remote Sensor Monitor from $rsm_download_url and installing it at $rsm_path
    remove-item $rsm_zip_download -ErrorAction SilentlyContinue
    Invoke-WebRequest $rsm_download_url -OutFile $rsm_zip_download
    Expand-Archive $rsm_zip_download $hwinfo_plugins_path
    Rename-Item $hwinfo_plugins_path'\Remote.Sensor.Monitor.v.'$rsm_version $rsm_path
} else {
    write-host Remote Sensor Monitor found at $rsm_bin
}

# Setup RSM wait script
write-host Setting up RSM script
Set-Content $rsm_script_file $rsm_script -NoNewline | Out-Null

# Setup RSM task
$task = Get-ScheduledTask -TaskName "Resource Sensor Monitor" -ErrorAction SilentlyContinue
if ($task -eq $null) {
    write-host Registering RSM task
    $action = New-ScheduledTaskAction -Execute powershell -Argument "-WindowStyle Hidden -File `"$rsm_script_file`""
    $trigger = New-ScheduledTaskTrigger -AtStartup
    $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -RestartCount 3 -ExecutionTimeLimit '00:00:00'
    Register-ScheduledTask -TaskName "Resource Sensor Monitor" -Description "HWiNFO plugin that exposes metrics via HTTP" -Action $action -Trigger $trigger -Settings $settings -RunLevel Highest | Out-Null
} else {
    write-host RSM task already registered
}
