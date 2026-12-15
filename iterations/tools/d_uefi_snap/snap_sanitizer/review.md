1. The UEFI side: does the snapshot script behave on other firmware?

TianoCore (the EDK2 project). Its site says anyone can join the mailing lists to discuss UEFI topics. There are several ways to participate in the community, and anyone can join the mailing lists to discuss UEFI related topics. The community's own guidelines point to edk2-discuss, edk2-rfc and edk2-devel for asking questions, and the group lives at edk2.groups.io/g/devel. For a shell-script question, edk2-discuss is probably the friendliest start, since edk2-devel is mostly about patches. 
tianocore.github.io
 +2
The shell you point users to. Your README links the pbatard UEFI-Shell releases. Its GitHub repository is a natural place to ask whether your command usage (dh, dmpstore, acpiview, smbiosview) is sensible on other builds. I haven't checked how active it is, so look at its recent activity before relying on it.
Your README says you aren't affiliated with them. Keep that line, and be clear that you're asking for review, not an endorsement.

2. The privacy side: does the sanitizer miss anything?
This is the part I'd weight most, since a leaked value is the real harm. Security and privacy communities are better readers for this than firmware developers are. Hardware-help forums and subreddits have people who post snapshots and would notice what a regex pass misses. I won't name one I can't confirm is active.

3. Real-world coverage
What the tool has now is three machines. The best help is people willing to run it on different hardware. Laptops are the biggest gap, and so are other firmware vendors (Dell, Insyde, Phoenix) and machines with Linux installed.

How to ask for a review

Never send a real snapshot. Send a sanitized one, and say it was sanitized. Reviewers will find a leak faster in a sanitized zip than you will.
Be specific: "Does the script run on your firmware?" and "What identifiers would you still not want in this file?" get answers. "Can you look at this?" usually doesn't.
State the known limits. Your README already lists them: three machines tested, laptops untested, volume labels not covered. Saying so up front makes people more willing to help.
Say plainly it's a beta. You already call it a public beta.