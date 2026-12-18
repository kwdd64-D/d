
![SEBANNER](shared/resources/D_1280x384.png)

# Welcome to D

| Date | Version | Author | Folder & File Location |
| :--- | :---: | :---: | ---: |
| 12/14/26 | 0.1.0 | ( ) | d\README.md |

# Purpose and Goals

- The purpose of D is to create a single abstraction layer between the machine and human intent, while giving AI a deterministic view of that intent.

- The goal of D is to allow a single person to understand the machine and software that enables it to compute regardless of the substrate D is implemented upon.

# Navigation

- Start with the area most relevant to your task.
- Each area's README introduces its responsibilities and links to its contents.
- Follow links down for detail.
- Use the root README as the return point when moving between major areas.

- # TIP

- Switching to Offline / Local View:
- To make the local repository open by default, move the `open` attribute from the Web Repository Navigation `<details>` tag to the Local Repository Navigation tag:
- Online (Default): `<details name="nav" open>` (Web) / `<details name="nav">` (Local)
- Offline: `<details name="nav">` (Web) / `<details name="nav" open>` (Local)

<details name="nav" open>
<!-- Web Links -->
<summary ><h1>Web Repository Navigation</h1></summary>

<table width="100%">
  <thead>
    <tr>
      <th align="center" colspan="4"><i>Web links open Repository files only</i></th> 
    </tr>
    <tr>
      <th align="center" colspan="4"><i>Please refer to <a href="https://github.com/kwdd64-D/d/blob/main/shared/status/status.md">Status.md</a> for the current status of D.</i></th>
    </tr>	
    <tr>
      <th align="left" width="10%">GitHub</th>
      <th align="left" width="30%">Responsibility</th>
      <th align="left" width="30%">Authority and change rule</th>
      <th align="left" width="30%">Further Details</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/foundation/README.md">Foundation</a></td>
      <td>Intent, architecture, governance, registers and standards for D</td>
      <td>Authoritative. Changes are deliberate and recorded</td>
      <td>Authority doesn't mean immune to challenge</td>
    </tr>
	<tr>
	  <td><a href="https://github.com/kwdd64-D/d/blob/main/docs/README.md">Docs</a></td>
      <td>Documentation about the repo and its apps  </td>
      <td>Reference only</td>
      <td>General Documentation</td>
	</tr>	
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/docs/rebuild_plan.md">Rebuild Plan</a></td>
      <td>Basic Rebuild Outline</td>
      <td></td>
      <td></td>
    </tr>		
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/experiments/README.md">Experiments</a></td>
      <td>Pre-D exploration across languages  </td>
      <td>Not authoritative. Nothing depends on it </td>
      <td>Lab -> Iterations - Origin of exploratory work and new development </td>
    </tr>
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/iterations/README.md">Iterations</a></td>
      <td>D on particular substrates, plus D tools </td>
      <td>What exists. Verify behavior before relying on it </td>
      <td>Iterations -> Observable - Builds and integrates working representations</td>
    </tr>
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/observable/README.md">Observable</a></td>
      <td>Evidence gathered from available hardware  </td>
      <td>Read-only. Scoped to the machine and tool version </td>
      <td>Records demonstrated results, where warranted   </td>
    </tr>
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/blob/main/shared/README.md">Shared</a></td>
      <td>Shared code, audit and data used by both implementations and observable</td>
      <td>One definition each. Coordinate changes </td>
      <td>Supplies reusable resources to implementations and observable</td>
    </tr>
    <tr>
      <td><a href="https://github.com/kwdd64-D/d/tree/main/utilities#readme">Utilities</a></td>
      <td>Supporting utilities</td>
      <td>Helper only  </td>
      <td>External Dependencies D relies upon right now </td>
    </tr>	
  </tbody>
</table>

</details>

<details name="nav">
<!-- Local Links -->
<summary><h1>Local Repository Navigation</h1></summary>

<table width="100%">
  <thead>
    <tr>
      <th align="center" colspan="4"><i>Local links open in Obsidian only</i></th>
    </tr>
    <tr>
      <th align="center" colspan="4"><i>Please refer to <a class="internal-link" data-href="../shared/status/status.md">Status.md</a> for the current status of D.</i></th>
    </tr>	
    <tr>
      <th align="left" width="10%">Local</th>
      <th align="left" width="30%">Responsibility</th>
      <th align="left" width="30%">Authority and change rule</th>
      <th align="left" width="30%">Further Details</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><a class="internal-link" data-href="../foundation/README.md">Foundation</a></td>
      <td>Intent, architecture, governance, registers and standards for D</td>
      <td>Authoritative. Changes are deliberate and recorded</td>
      <td>Authority doesn't mean immune to challenge</td>
    </tr>  
    <tr>
      <td><a class="internal-link" data-href="../docs/README.md">Docs</a></td>
      <td>Documentation about the repo and its apps  </td>
      <td>Reference only</td>
      <td>General Documentation</td>
    </tr>	
    <tr>
      <td><a class="internal-link" data-href="../docs/rebuild_plan.md">Rebuild Plan</a></td>
      <td>Basic Rebuild Outline</td>
      <td></td>
      <td></td>
    </tr>		
    <tr>
      <td><a class="internal-link" data-href="../experiments/README.md">Experiments</a></td>
      <td>Pre-D exploration across languages  </td>
      <td>Not authoritative. Nothing depends on it </td>
      <td>Lab -> Iterations - Origin of exploratory work and new development </td>
    </tr>
    <tr>
      <td><a class="internal-link" data-href="../iterations/README.md">Iterations</a></td>
      <td>D on particular substrates, plus D tools </td>
      <td>What exists. Verify behavior before relying on it </td>
      <td>Iterations -> Observable - Builds and integrates working representations</td>
    </tr>
    <tr>
      <td><a class="internal-link" data-href="../observable/README.md">Observable</a></td>
      <td>Evidence gathered from available hardware  </td>
      <td>Read-only. Scoped to the machine and tool version </td>
      <td>Records demonstrated results, where warranted   </td>
    </tr>
    <tr>
      <td><a class="internal-link" data-href="../shared/README.md">Shared</a></td>
      <td>Shared code, audit and data used by both implementations and observable</td>
      <td>One definition each. Coordinate changes </td>
      <td>Supplies reusable resources to implementations and observable</td>
    </tr>
    <tr>
      <td><a class="internal-link" data-href="../utilities/README.md">Utilities</a></td>
      <td>Supporting utilities</td>
      <td>Helper only  </td>
      <td>External Dependencies D relies upon right now </td>
    </tr>
  </tbody>
</table>

</details>

