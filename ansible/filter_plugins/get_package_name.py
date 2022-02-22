#!python3

from jinja2.filters import pass_environment

from ansible.errors import AnsibleFilterError
from ansible.module_utils.facts.system.distribution import Distribution, os

distribution = Distribution(os).get_distribution_facts()['distribution']

def get_package_info(package_info, key='name'):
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
      'pkg_info': get_package_info,
      'pkg_name': lambda pi: get_package_info(pi, key='name'),
      'pkg_svc': lambda pi: get_package_info(pi, key='service'),
    }
