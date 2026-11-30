#include "rlr.h"

#include <algorithm>
#include <cassert>

rlr::rlr(CACHE* cache)
    : rlr(cache, cache->NUM_SET, cache->NUM_WAY)
{
}

rlr::rlr(CACHE* cache, long sets, long ways)
    : replacement(cache),
      NUM_WAY(ways),
      states(static_cast<std::size_t>(sets * ways))
{
}

long rlr::find_victim(
    uint32_t triggering_cpu,
    uint64_t instr_id,
    long set,
    const champsim::cache_block* current_set,
    champsim::address ip,
    champsim::address full_addr,
    access_type type)
{
    long best_way = 0;
    int best_score = -1;

    for (long way = 0; way < NUM_WAY; way++)
    {
	auto& entry =
	    states[static_cast<std::size_t>(
		set * NUM_WAY + way)];

	int score =
	    entry.page +
	    entry.ptype +
	    entry.phit;

	if (score > best_score)
	{
	    best_score = score;
	    best_way = way;
	}
    }

    return best_way;
}
void rlr::replacement_cache_fill(
    uint32_t triggering_cpu,
    long set,
    long way,
    champsim::address full_addr,
    champsim::address ip,
    champsim::address victim_addr,
    access_type type)
{
}

void rlr::update_replacement_state(
    uint32_t triggering_cpu,
    long set,
    long way,
    champsim::address full_addr,
    champsim::address ip,
    champsim::address victim_addr,
    access_type type,
    uint8_t hit)
{
    auto& entry =
	states[static_cast<std::size_t>(
	    set * NUM_WAY + way)];

    entry.age = 0;

    if (hit)
	entry.phit = 1;
    else
	entry.phit =0;

    if (type != access_type::PREFETCH)
	entry.ptype = 1;
    else
	entry.ptype =0;

    counter8++;

    if (counter8 >= 8)
    {
	counter8 = 0;

	long begin = set * NUM_WAY;
	long end = begin + NUM_WAY;

	for (long i = begin; i < end; i ++)
	    states[static_cast<std::size_t>(i)].age++;
    }

if (entry.age > RelativeDistance)
    entry.page = 0;
else
    entry.page = 8;

counter32++;

if (counter32 >= 32)
{
    counter32 = 0;

    AveragePreuseDistance = 0.0;

    for (const auto& line : states)
	AveragePreuseDistance += line.age;

    AveragePreuseDistance /=
	static_cast<double>(states.size());

    RelativeDistance =
	2.0 * AveragePreuseDistance;
}
}
