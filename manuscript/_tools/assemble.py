import re,sys,subprocess
S,clean,cur,out=sys.argv[1:5]
subprocess.run([sys.executable,S+'/critic_diff.py','manuscript-before-rewrite.qmd',clean,S+'/regen.qmd'],check=True)
r=open(S+'/regen.qmd').read(); c=open(cur).read()
iI=lambda s:s.index('\n# Introduction'); iM=lambda s:s.index('\n# Method')
tail=r[iM(r):]
tail=re.sub(r'\*\*\[(ANALYSIS PENDING:[^\]]*)\]\*\*',r'**\\[\1\\]**',tail)
new=r[:iI(r)]+c[iI(c):iM(c)]+tail
open(out,'w').write(new)
print('ins',new.count('{++'),'del',new.count('{--'),'| intro identical:',new[iI(new):iM(new)]==c[iI(c):iM(c)],'| front same as current:',r[:iI(r)]==c[:iI(c)])
