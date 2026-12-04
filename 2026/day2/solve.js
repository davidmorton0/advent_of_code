#!/usr/bin/env node

FILENAME = 'input.txt'
// FILENAME = 'example.txt'
WAYPOINTS = 'roygbv'

const fs = require('fs');
const text = fs.readFileSync(FILENAME, 'utf8');
const lines = text.trim().split('\n');


for (const line of lines) {
    total_distance = calculate_distance(line)
    console.log(
        "program:", line,
        "total_distance:", total_distance
    )
    rearranged_program = rearrange_program(line)
    total_distance = calculate_distance(rearranged_program)
    console.log(
        "program:", rearranged_program,
        "total_distance:", total_distance
    )
    console.log()
}

function calculate_distance(program) {
    current_waypoint = 0
    total_distance = 0
    for (const ch of program) {
        next_waypoint = WAYPOINTS.indexOf(ch)
        distance = next_waypoint - current_waypoint
        if (distance < 1) {
            distance = distance + WAYPOINTS.length
        }
        total_distance += distance
        // console.log(
        //     "current_waypoint:", current_waypoint,
        //     "next_waypoint:", ch, next_waypoint,
        //     "distance:", distance,
        //     "total_distance:", total_distance
        // )
        current_waypoint = next_waypoint
    }
    return total_distance;
}

function rearrange_program(program) {
    waypoints_count = {}
    for (const ch of program) {
        waypoints_count[ch] = (waypoints_count[ch] || 0) + 1
    }
    console.log(waypoints_count)
    new_program = ""
    for (let i = 6; i > 0; i--) {
        waypoint = WAYPOINTS[i % 6]
        new_program += waypoint.repeat(waypoints_count[waypoint])
    }
    console.log("new_program:", new_program)
    return new_program
}