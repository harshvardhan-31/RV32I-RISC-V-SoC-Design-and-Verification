# ==============================================================================
# OpenSTA Common Reporting Procedures
# ==============================================================================

proc generate_sta_reports {report_dir prefix} {
    file mkdir $report_dir

    # 1. Worst Setup Timing Paths
    report_checks -path_delay max -fields {input_pin slew cap delay} -digits 3 > "$report_dir/${prefix}_setup_worst.rpt"

    # 2. Worst Hold Timing Paths
    report_checks -path_delay min -fields {input_pin slew cap delay} -digits 3 > "$report_dir/${prefix}_hold_worst.rpt"

    # 3. Summary Slack (WNS, TNS)
    report_worst_slack -max > "$report_dir/${prefix}_wns_setup.rpt"
    report_worst_slack -min > "$report_dir/${prefix}_wns_hold.rpt"
    report_tns > "$report_dir/${prefix}_tns.rpt"

    # 4. Clock Skew and Arrival
    report_clock_skew > "$report_dir/${prefix}_clock_skew.rpt"
    report_clocks > "$report_dir/${prefix}_clocks.rpt"

    # 5. Check Timing / Unconstrained Endpoints
    check_setup -verbose > "$report_dir/${prefix}_unconstrained.rpt"

    # 6. Slew / Capacitance / Fanout Violations
    report_check_types -max_slew -max_capacitance -max_fanout -violators > "$report_dir/${prefix}_drc_violations.rpt"

    puts "\[OpenSTA\] Reports saved to $report_dir with prefix $prefix"
}
