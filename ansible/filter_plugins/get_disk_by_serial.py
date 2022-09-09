#!python3

from ansible.errors import AnsibleFilterError
from blkinfo import BlkDiskInfo

disks=BlkDiskInfo().get_disks()

def get_disk_by_serial(serial):
  '''
  Get a disk name by its serial
  '''
  disk = [d for d in disks if d['serial']==serial]

  if len(disk) > 1:
    raise AnsibleFilterError(f"more than one disk with serial '{serial}'")

  if len(disk) == 0:
    raise AnsibleFilterError(f"disk with serial '{serial}' not found")

  return disk[0]['name']

class FilterModule(object):
  def filters(self):
    return {
      'get_disk_by_serial': get_disk_by_serial,
    }
