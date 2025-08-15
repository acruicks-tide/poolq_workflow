#!/bin/bash

DIR="./"
REFERENCE=()
CONDITIONS=()
CAT_LANES=()
PREFIX="CACCG"

CAT=false

current_flag=""
for arg in "$@"; do
    case "$arg" in
    --fastq_dir | --reference | --conditions | --cat_lanes | --prefix)
        current_flag="$arg"
        ;;
    *)
        case "$current_flag" in
        --fastq_dir)
            DIR="$arg"
            ;;
        --reference)
            REFERENCE+=("$arg")
            ;;
        --conditions)
            CONDITIONS+=("$arg")
            ;;
        --cat_lanes)
            CAT_LANES+=("$arg")
            ;;
        --prefix)
            PREFIX="$arg"
            ;;
        *)
            exit 1
            ;;
        esac
        ;;
    esac
done

# This debugging block can be useful for when cat_lanes is empty in the WDL.
# if [ "${#CAT_LANES[@]}" -gt 0 ] && [ -n "${CAT_LANES[0]}" ]; then
# echo "[DEBUG] \${#CAT_LANES[@]}: ${#CAT_LANES[@]}"
# echo "[DEBUG] \${CAT_LANES[0]}: '${CAT_LANES[0]}'"
# CAT=true
# fi

if [ "$CAT" = true ]; then
    echo "Running Poolq on concatenated files..."
    NAME="merged"
    java -jar /usr/local/bin/poolq3.jar \
        --row-reads "CGGTTCAA:${DIR}A01_ME_L001_R1_001.fastq.gz,GCTGGATT:${DIR}A02_ME_L001_R1_001.fastq.gz,TAACTCGG:${DIR}A03_ME_L001_R1_001.fastq.gz,TAACAGTT:${DIR}A04_ME_L001_R1_001.fastq.gz,ATACTCAA:${DIR}A05_ME_L001_R1_001.fastq.gz,GCTGAGAA:${DIR}A06_ME_L001_R1_001.fastq.gz,ATTGGAGG:${DIR}A07_ME_L001_R1_001.fastq.gz,TAGTCTAA:${DIR}A08_ME_L001_R1_001.fastq.gz,CGGTGACC:${DIR}A09_ME_L001_R1_001.fastq.gz,TACAGAGG:${DIR}A10_ME_L001_R1_001.fastq.gz,ATTGTCAA:${DIR}A11_ME_L001_R1_001.fastq.gz,TATGTCTT:${DIR}A12_ME_L001_R1_001.fastq.gz,ATTGGATT:${DIR}B01_ME_L001_R1_001.fastq.gz,ATACTCGG:${DIR}B02_ME_L001_R1_001.fastq.gz,TATGAGAA:${DIR}B03_ME_L001_R1_001.fastq.gz,GCACAGTT:${DIR}B04_ME_L001_R1_001.fastq.gz,CGTGGATT:${DIR}B05_ME_L001_R1_001.fastq.gz,TAGTAGAA:${DIR}B06_ME_L001_R1_001.fastq.gz,GCACGATT:${DIR}B07_ME_L001_R1_001.fastq.gz,CGGTAGCC:${DIR}B08_ME_L001_R1_001.fastq.gz,TAGTTCTT:${DIR}B09_ME_L001_R1_001.fastq.gz,TACAAGTT:${DIR}B10_ME_L001_R1_001.fastq.gz,ATCACTGG:${DIR}B11_ME_L001_R1_001.fastq.gz,CGCATCAA:${DIR}B12_ME_L001_R1_001.fastq.gz,GCACGACC:${DIR}C01_ME_L001_R1_001.fastq.gz,TACACTCC:${DIR}C02_ME_L001_R1_001.fastq.gz,CGGTCTAA:${DIR}C03_ME_L001_R1_001.fastq.gz,ATGTTCGG:${DIR}C04_ME_L001_R1_001.fastq.gz,CGTGGACC:${DIR}C05_ME_L001_R1_001.fastq.gz,ATTGAGCC:${DIR}C06_ME_L001_R1_001.fastq.gz,TAGTTCGG:${DIR}C07_ME_L001_R1_001.fastq.gz,CGGTGAGG:${DIR}C08_ME_L001_R1_001.fastq.gz,CGTGAGTT:${DIR}C09_ME_L001_R1_001.fastq.gz,ATCAGATT:${DIR}C10_ME_L001_R1_001.fastq.gz,TAGTGATT:${DIR}C11_ME_L001_R1_001.fastq.gz,CGGTTCGG:${DIR}C12_ME_L001_R1_001.fastq.gz,TATGGACC:${DIR}D01_ME_L001_R1_001.fastq.gz,GCCAAGTT:${DIR}D02_ME_L001_R1_001.fastq.gz,CGCAGACC:${DIR}D03_ME_L001_R1_001.fastq.gz,CGACCTCC:${DIR}D04_ME_L001_R1_001.fastq.gz,GCCACTGG:${DIR}D05_ME_L001_R1_001.fastq.gz,GCGTAGTT:${DIR}D06_ME_L001_R1_001.fastq.gz,CGCAAGTT:${DIR}D07_ME_L001_R1_001.fastq.gz,CGACAGTT:${DIR}D08_ME_L001_R1_001.fastq.gz,CGCATCTT:${DIR}D09_ME_L001_R1_001.fastq.gz,ATGTTCAA:${DIR}D10_ME_L001_R1_001.fastq.gz,GCGTAGAA:${DIR}D11_ME_L001_R1_001.fastq.gz,ATGTAGCC:${DIR}D12_ME_L001_R1_001.fastq.gz,TAACTCAA:${DIR}E01_ME_L001_R1_001.fastq.gz,CGTGAGCC:${DIR}E02_ME_L001_R1_001.fastq.gz,ATCAGAGG:${DIR}E03_ME_L001_R1_001.fastq.gz,TATGGAGG:${DIR}E04_ME_L001_R1_001.fastq.gz,GCGTTCAA:${DIR}E05_ME_L001_R1_001.fastq.gz,CGCAAGAA:${DIR}E06_ME_L001_R1_001.fastq.gz,CGACAGCC:${DIR}E07_ME_L001_R1_001.fastq.gz,CGACTCGG:${DIR}E08_ME_L001_R1_001.fastq.gz,TACAAGAA:${DIR}E09_ME_L001_R1_001.fastq.gz,CGCAGATT:${DIR}E10_ME_L001_R1_001.fastq.gz,ATTGCTCC:${DIR}E11_ME_L001_R1_001.fastq.gz,GCACTCGG:${DIR}E12_ME_L001_R1_001.fastq.gz,ATGTTCTT:${DIR}F01_ME_L001_R1_001.fastq.gz,ATGTCTCC:${DIR}F02_ME_L001_R1_001.fastq.gz,GCACTCAA:${DIR}F03_ME_L001_R1_001.fastq.gz,TAGTAGCC:${DIR}F04_ME_L001_R1_001.fastq.gz,CGTGTCAA:${DIR}F05_ME_L001_R1_001.fastq.gz,GCGTTCTT:${DIR}F06_ME_L001_R1_001.fastq.gz,GCCAAGCC:${DIR}F07_ME_L001_R1_001.fastq.gz,GCACCTCC:${DIR}F08_ME_L001_R1_001.fastq.gz,GCACCTGG:${DIR}F09_ME_L001_R1_001.fastq.gz,GCCAGACC:${DIR}F10_ME_L001_R1_001.fastq.gz,CGCAAGCC:${DIR}F11_ME_L001_R1_001.fastq.gz,TACATCAA:${DIR}F12_ME_L001_R1_001.fastq.gz,GCGTAGCC:${DIR}G01_ME_L001_R1_001.fastq.gz,CGACAGAA:${DIR}G02_ME_L001_R1_001.fastq.gz,TAGTCTGG:${DIR}G03_ME_L001_R1_001.fastq.gz,ATCAAGTT:${DIR}G04_ME_L001_R1_001.fastq.gz,TAGTAGTT:${DIR}G05_ME_L001_R1_001.fastq.gz,ATACTCTT:${DIR}G06_ME_L001_R1_001.fastq.gz,CGGTAGTT:${DIR}G07_ME_L001_R1_001.fastq.gz,ATACGAGG:${DIR}G08_ME_L001_R1_001.fastq.gz,CGCACTGG:${DIR}G09_ME_L001_R1_001.fastq.gz,TACAGACC:${DIR}G10_ME_L001_R1_001.fastq.gz,GCGTGACC:${DIR}G11_ME_L001_R1_001.fastq.gz,TATGTCGG:${DIR}G12_ME_L001_R1_001.fastq.gz,CGACTCTT:${DIR}H01_ME_L001_R1_001.fastq.gz,GCGTTCGG:${DIR}H02_ME_L001_R1_001.fastq.gz,ATACCTAA:${DIR}H03_ME_L001_R1_001.fastq.gz,CGGTGATT:${DIR}H04_ME_L001_R1_001.fastq.gz,TAACGACC:${DIR}H05_ME_L001_R1_001.fastq.gz,ATACAGCC:${DIR}H06_ME_L001_R1_001.fastq.gz,CGACGACC:${DIR}H07_ME_L001_R1_001.fastq.gz,ATCACTAA:${DIR}H08_ME_L001_R1_001.fastq.gz,CGACCTGG:${DIR}H09_ME_L001_R1_001.fastq.gz,TATGTCAA:${DIR}H10_ME_L001_R1_001.fastq.gz,TAACCTAA:${DIR}H11_ME_L001_R1_001.fastq.gz,GCCATCTT:${DIR}H12_ME_L001_R1_001.fastq.gz" \
        --col-reference "${CONDITIONS[0]}" \
        --row-reference "${REFERENCE[0]}" \
        --barcode-scores barcode-scores-"$NAME".txt \
        --scores scores-"$NAME".txt \
        --quality quality-"$NAME".txt \
        --correlation correlation-"$NAME".txt \
        --normalized-counts lognormalized-counts-"$NAME".txt \
        --unexpected-sequences unexpected-sequences-"$NAME".txt \
        --row-barcode-policy PREFIX:"$PREFIX" \
        --demultiplexed
else
    echo "Running Poolq on non-concatenated lanes..."
    for i in 1 2 3 4; do
        IDX=$((i - 1))
        NAME="lane$i"
        java -jar /usr/local/bin/poolq3.jar \
            --row-reads "CGGTTCAA:${DIR}A01_ME${i}_L001_R1_001.fastq.gz,GCTGGATT:${DIR}A02_ME${i}_L001_R1_001.fastq.gz,TAACTCGG:${DIR}A03_ME${i}_L001_R1_001.fastq.gz,TAACAGTT:${DIR}A04_ME${i}_L001_R1_001.fastq.gz,ATACTCAA:${DIR}A05_ME${i}_L001_R1_001.fastq.gz,GCTGAGAA:${DIR}A06_ME${i}_L001_R1_001.fastq.gz,ATTGGAGG:${DIR}A07_ME${i}_L001_R1_001.fastq.gz,TAGTCTAA:${DIR}A08_ME${i}_L001_R1_001.fastq.gz,CGGTGACC:${DIR}A09_ME${i}_L001_R1_001.fastq.gz,TACAGAGG:${DIR}A10_ME${i}_L001_R1_001.fastq.gz,ATTGTCAA:${DIR}A11_ME${i}_L001_R1_001.fastq.gz,TATGTCTT:${DIR}A12_ME${i}_L001_R1_001.fastq.gz,ATTGGATT:${DIR}B01_ME${i}_L001_R1_001.fastq.gz,ATACTCGG:${DIR}B02_ME${i}_L001_R1_001.fastq.gz,TATGAGAA:${DIR}B03_ME${i}_L001_R1_001.fastq.gz,GCACAGTT:${DIR}B04_ME${i}_L001_R1_001.fastq.gz,CGTGGATT:${DIR}B05_ME${i}_L001_R1_001.fastq.gz,TAGTAGAA:${DIR}B06_ME${i}_L001_R1_001.fastq.gz,GCACGATT:${DIR}B07_ME${i}_L001_R1_001.fastq.gz,CGGTAGCC:${DIR}B08_ME${i}_L001_R1_001.fastq.gz,TAGTTCTT:${DIR}B09_ME${i}_L001_R1_001.fastq.gz,TACAAGTT:${DIR}B10_ME${i}_L001_R1_001.fastq.gz,ATCACTGG:${DIR}B11_ME${i}_L001_R1_001.fastq.gz,CGCATCAA:${DIR}B12_ME${i}_L001_R1_001.fastq.gz,GCACGACC:${DIR}C01_ME${i}_L001_R1_001.fastq.gz,TACACTCC:${DIR}C02_ME${i}_L001_R1_001.fastq.gz,CGGTCTAA:${DIR}C03_ME${i}_L001_R1_001.fastq.gz,ATGTTCGG:${DIR}C04_ME${i}_L001_R1_001.fastq.gz,CGTGGACC:${DIR}C05_ME${i}_L001_R1_001.fastq.gz,ATTGAGCC:${DIR}C06_ME${i}_L001_R1_001.fastq.gz,TAGTTCGG:${DIR}C07_ME${i}_L001_R1_001.fastq.gz,CGGTGAGG:${DIR}C08_ME${i}_L001_R1_001.fastq.gz,CGTGAGTT:${DIR}C09_ME${i}_L001_R1_001.fastq.gz,ATCAGATT:${DIR}C10_ME${i}_L001_R1_001.fastq.gz,TAGTGATT:${DIR}C11_ME${i}_L001_R1_001.fastq.gz,CGGTTCGG:${DIR}C12_ME${i}_L001_R1_001.fastq.gz,TATGGACC:${DIR}D01_ME${i}_L001_R1_001.fastq.gz,GCCAAGTT:${DIR}D02_ME${i}_L001_R1_001.fastq.gz,CGCAGACC:${DIR}D03_ME${i}_L001_R1_001.fastq.gz,CGACCTCC:${DIR}D04_ME${i}_L001_R1_001.fastq.gz,GCCACTGG:${DIR}D05_ME${i}_L001_R1_001.fastq.gz,GCGTAGTT:${DIR}D06_ME${i}_L001_R1_001.fastq.gz,CGCAAGTT:${DIR}D07_ME${i}_L001_R1_001.fastq.gz,CGACAGTT:${DIR}D08_ME${i}_L001_R1_001.fastq.gz,CGCATCTT:${DIR}D09_ME${i}_L001_R1_001.fastq.gz,ATGTTCAA:${DIR}D10_ME${i}_L001_R1_001.fastq.gz,GCGTAGAA:${DIR}D11_ME${i}_L001_R1_001.fastq.gz,ATGTAGCC:${DIR}D12_ME${i}_L001_R1_001.fastq.gz,TAACTCAA:${DIR}E01_ME${i}_L001_R1_001.fastq.gz,CGTGAGCC:${DIR}E02_ME${i}_L001_R1_001.fastq.gz,ATCAGAGG:${DIR}E03_ME${i}_L001_R1_001.fastq.gz,TATGGAGG:${DIR}E04_ME${i}_L001_R1_001.fastq.gz,GCGTTCAA:${DIR}E05_ME${i}_L001_R1_001.fastq.gz,CGCAAGAA:${DIR}E06_ME${i}_L001_R1_001.fastq.gz,CGACAGCC:${DIR}E07_ME${i}_L001_R1_001.fastq.gz,CGACTCGG:${DIR}E08_ME${i}_L001_R1_001.fastq.gz,TACAAGAA:${DIR}E09_ME${i}_L001_R1_001.fastq.gz,CGCAGATT:${DIR}E10_ME${i}_L001_R1_001.fastq.gz,ATTGCTCC:${DIR}E11_ME${i}_L001_R1_001.fastq.gz,GCACTCGG:${DIR}E12_ME${i}_L001_R1_001.fastq.gz,ATGTTCTT:${DIR}F01_ME${i}_L001_R1_001.fastq.gz,ATGTCTCC:${DIR}F02_ME${i}_L001_R1_001.fastq.gz,GCACTCAA:${DIR}F03_ME${i}_L001_R1_001.fastq.gz,TAGTAGCC:${DIR}F04_ME${i}_L001_R1_001.fastq.gz,CGTGTCAA:${DIR}F05_ME${i}_L001_R1_001.fastq.gz,GCGTTCTT:${DIR}F06_ME${i}_L001_R1_001.fastq.gz,GCCAAGCC:${DIR}F07_ME${i}_L001_R1_001.fastq.gz,GCACCTCC:${DIR}F08_ME${i}_L001_R1_001.fastq.gz,GCACCTGG:${DIR}F09_ME${i}_L001_R1_001.fastq.gz,GCCAGACC:${DIR}F10_ME${i}_L001_R1_001.fastq.gz,CGCAAGCC:${DIR}F11_ME${i}_L001_R1_001.fastq.gz,TACATCAA:${DIR}F12_ME${i}_L001_R1_001.fastq.gz,GCGTAGCC:${DIR}G01_ME${i}_L001_R1_001.fastq.gz,CGACAGAA:${DIR}G02_ME${i}_L001_R1_001.fastq.gz,TAGTCTGG:${DIR}G03_ME${i}_L001_R1_001.fastq.gz,ATCAAGTT:${DIR}G04_ME${i}_L001_R1_001.fastq.gz,TAGTAGTT:${DIR}G05_ME${i}_L001_R1_001.fastq.gz,ATACTCTT:${DIR}G06_ME${i}_L001_R1_001.fastq.gz,CGGTAGTT:${DIR}G07_ME${i}_L001_R1_001.fastq.gz,ATACGAGG:${DIR}G08_ME${i}_L001_R1_001.fastq.gz,CGCACTGG:${DIR}G09_ME${i}_L001_R1_001.fastq.gz,TACAGACC:${DIR}G10_ME${i}_L001_R1_001.fastq.gz,GCGTGACC:${DIR}G11_ME${i}_L001_R1_001.fastq.gz,TATGTCGG:${DIR}G12_ME${i}_L001_R1_001.fastq.gz,CGACTCTT:${DIR}H01_ME${i}_L001_R1_001.fastq.gz,GCGTTCGG:${DIR}H02_ME${i}_L001_R1_001.fastq.gz,ATACCTAA:${DIR}H03_ME${i}_L001_R1_001.fastq.gz,CGGTGATT:${DIR}H04_ME${i}_L001_R1_001.fastq.gz,TAACGACC:${DIR}H05_ME${i}_L001_R1_001.fastq.gz,ATACAGCC:${DIR}H06_ME${i}_L001_R1_001.fastq.gz,CGACGACC:${DIR}H07_ME${i}_L001_R1_001.fastq.gz,ATCACTAA:${DIR}H08_ME${i}_L001_R1_001.fastq.gz,CGACCTGG:${DIR}H09_ME${i}_L001_R1_001.fastq.gz,TATGTCAA:${DIR}H10_ME${i}_L001_R1_001.fastq.gz,TAACCTAA:${DIR}H11_ME${i}_L001_R1_001.fastq.gz,GCCATCTT:${DIR}H12_ME${i}_L001_R1_001.fastq.gz" \
            --col-reference "${CONDITIONS[$IDX]}" \
            --row-reference "${REFERENCE[$IDX]}" \
            --barcode-scores barcode-scores-"$NAME".txt \
            --scores scores-"$NAME".txt \
            --quality quality-"$NAME".txt \
            --correlation correlation-"$NAME".txt \
            --normalized-counts lognormalized-counts-"$NAME".txt \
            --unexpected-sequences unexpected-sequences-"$NAME".txt \
            --row-barcode-policy PREFIX:"$PREFIX" \
            --demultiplexed
    done
fi
