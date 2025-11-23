# Example workflow

./scripts/recon.sh example.com
./scripts/crawl.sh example.com
./scripts/scan.sh example.com
./scripts/fuzz.sh example.com
./scripts/vuln_scan.sh example.com /root/recon-output/example.com/crawl/all-urls.txt
./scripts/sql_test.sh "https://example.com/page.php?id=1"
