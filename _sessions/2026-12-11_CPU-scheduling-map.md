Operating System Concepts - 10th edition, Chapter 5: CPU Scheduling (pp. 266-317)
Book key: 85ECLAG4, Authors: Silberschatz, Galvin, Gagne

CHAPTER MAP (5-8 lines, [SRC] tagged):

[SRC] 5.1 Basic Concepts (p. 267) — Core ideas: CPU–I/O burst cycle (5.1.1), CPU scheduler (5.1.2), preemptive vs nonpreemptive scheduling (5.1.3), dispatcher (5.1.4). The burst cycle is the fundamental pattern: CPU burst → I/O burst → CPU burst. Scheduling decisions occur when a process switches from running to waiting/ready/terminated state.

[SRC] 5.2 Scheduling Criteria (p. 271) — Performance metrics: CPU utilization, throughput, turnaround time, waiting time, response time. These criteria trade off against each other (e.g., high utilization vs. good response time).

[SRC] 5.3 Scheduling Algorithms (pp. 272-283) — Main algorithms in sequence:
  • FCFS (5.3.1, p. 273) — Nonpreemptive; simple but can cause long wait times (convoy effect).
  • SJF (5.3.2, p. 274) — Optimal waiting time but requires known burst times; can be preemptive (SRTF).
  • Round-Robin (5.3.3, p. 276) — Time quantum q; preemptive; good for time-sharing.
  • Priority Scheduling (5.3.4, p. 278) — Can be preemptive or nonpreemptive; starvation possible.
  • Multilevel Queue (5.3.5, p. 281) — Multiple queues with different algorithms.
  • Multilevel Feedback Queue (5.3.6, p. 283) — Processes move between queues; most general approach.

[SRC] 5.4 Thread Scheduling (p. 284) — Contention scope (local vs. global) and Pthread scheduling policies.

[SRC] 5.5 Multi-Processor Scheduling (p. 287) — Approaches: asymmetric multiprocessing, symmetric multiprocessing (SMP); load balancing, processor affinity (cache affinity), heterogeneous multiprocessing.

[SRC] 5.6 Real-Time CPU Scheduling (p. 294) — Rate-monotonic (RMS), earliest-deadline-first (EDF), proportional share; schedulability tests.

[SRC] 5.7 Operating-System Examples (pp. 301-309) — Linux (O(1) / CFS), Windows (priority-based), Solaris (multilevel feedback queue).

[SRC] 5.8 Algorithm Evaluation (pp. 311-316) — Deterministic modeling, queueing models, simulations, implementation trade-offs.

[SRC] 5.9 Summary (p. 317) — Key recap of all algorithms and criteria.

PREREQUISITES: Process concept (Ch. 3, pp. 143-191), especially process state transitions and context switch (3.2, pp. 148-152). Memory management basics helpful for understanding address spaces during scheduling.

What would you like to read first? I can assign a specific section range, or you can tell me your preference.