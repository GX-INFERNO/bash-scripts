echo "======================================================================================================="
echo "               LOG ANALYSER"
echo "                              -BY: SKANDA.RAO   AND DEEPSEEK"
echo "======================================================================================================"
echo ""
tot=$(wc -l < server.log )
echo "total line in the log : $tot"
echo ""
ec=$( grep -c "ERROR" server.log )
echo "error count : $ec"
echo ""
wc=$( grep -c "WARNING" server.log )
echo " warning count : $wc"
echo ""
echo " top 3 errors:"
et=$( grep "ERROR" server.log | cut -d':' -f3 | sort | uniq -c | sort -rn | head -3)
echo "$et"
echo ""
echo "error with contexts:"
grep -A1 "ERROR" server.log

