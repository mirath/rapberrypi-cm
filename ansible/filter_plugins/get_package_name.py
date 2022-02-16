#!python3

from jinja2.filters import pass_environment

from ansible.errors import AnsibleFilterError

def get_package_info(package_info, distribution, key='name'):
  '''
  Get the package information base on the Linux distribution
  '''

  dist_keys = package_info.get(distribution, None)
  if dist_keys == None:
    dist_keys = package_info['default']
  return dist_keys[key]

class FilterModule(object):
  def filters(self):
    return {
      'get_package_info': get_package_info,
      'get_package_name': lambda pi, dist: get_package_info(pi, dist, key='name'),
      'get_package_service': lambda pi, dist: get_package_info(pi, dist, key='service'),
    }
