var items = [
  'item1'
  'item2'
  'item3'
  'item4'
  'item5'
]

output outputItems string[] = [for i in range(0, length(items)): items[i]]
