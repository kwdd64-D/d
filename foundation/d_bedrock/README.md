
<summary><h1>Bedrock</h1></summary>

<table width="100%">
  <thead>
    <tr>
      <th align="center" colspan="4"><i>Details</i></th>
    </tr>
    <tr>
      <th align="left" width="10%">Date</th>
      <th align="left" width="20%">Version</th>
      <th align="left" width="20%">Author</th>
      <th align="left" width="50%">Project & File Location</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>12/14/26</td>
      <td>0.1.0</td>
      <td>( )</td>
      <td>d\foundation\d_bedrock\README.md</td>
    </tr>
  </tbody>
</table>

# Power

— Physical power sources, regulation, distribution, and availability.

<a class="internal-link" data-href="../d_bedrock/power/README.md">Power</a>

# Reset

— Physical reset mechanisms, sequencing, and initial hardware state.

<a class="internal-link" data-href="../d_bedrock/reset/README.md">Reset</a>

# Clock Source

— Physical clock sources, timing references, and clock distribution.

<a class="internal-link" data-href="../d_bedrock/clock_source/README.md">Clock Source</a>

A CPU cannot execute an instruction to turn on its own Vcore rail or start its own crystal oscillator—those are pre-execution physical preconditions (alongside the hardware RESET line).

Even when ACPI manages sleep states (S0–S5) or DVFS (frequency scaling), software is merely sending requests to a Board Management Controller, PMIC (Power Management IC), or PLL register—it never is the power or the clock.

