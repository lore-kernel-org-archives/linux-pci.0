Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088420;
	b=bX9I0+gMaGkC3Ak92eYnDgK1gBJe0kZ+tcZc5qNuvK/cLf+yVXfIrGDH+IwM7uD3gB7G
	 JU3eO+b43Syajg0y3eiVDXU72E2Qzi2+jJK4gQax685o1fiEAtSPLRGcMRUWCMHd0HYsS
	 CMT2804MJQf1T1GVm554h8dBhmi2c9QoFIzkShYGxWN4b98Cfu1pC7jPG0FJU/ksjEVYR
	 YVLwIN+MVaLCcstggR2YY0/ZCYIIPwXZrhZGkAX/f5MZJ5xZ/RrjrDj+QMeK1khwDXIv/
	 KuSkAlsu5QBWEnucbaoKMLLSJpMW/jK4+ausuTEGrH8dnMdUsQGszVwFGddIyfBQwXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088420;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y1BiQ1OQnJyBgGa/cAxwA4Or0YDQ+KPo+XzX7rUxsO0=;
	b=MwKjhdmfAGkcX8gyeGY1ihAwKPl0gjkKHdyjMP07+wlRUbezdgkA8KynIFtWGSHqzbfy
	 t+R2YxfdAhuMcawf6Rky3Ieg29NOuSQp/GUBayHZ/Ri7jW1ZgfIwOluMmyTPl0odmnslF
	 vUi521kXGxPYtHWz4s/0yZRhMA6p3+5JnMyXhCFV2dllCnlbpo/rxOw8i3kgIi+1IP2Qx
	 VgOrTvMVIZPRigncgfh5E5nbQu7l5Dtaynh2zQrBcnIuPBn83/c/y9Q5LLA9JIgjQkeGV
	 Gmn1qD7biiCKRz0LVQ3/wIsKAB/7pnzU4D+MrATw9IHpPhAkYf8vyK9J+T1gZdmj1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=belway.ca;
	spf=pass smtp.mailfrom=belway.ca;
	dkim=pass header.d=belway.ca header.i=@belway.ca header.a=rsa-sha256 header.s=protonmail2 header.b=XA2++9Xl;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286CA606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 01:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286CA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=belway.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=belway.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=belway.ca header.i=@belway.ca header.a=rsa-sha256 header.s=protonmail2 header.b=XA2++9Xl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=belway.ca;
	s=protonmail2; t=1796088416; x=1796347616;
	bh=y1BiQ1OQnJyBgGa/cAxwA4Or0YDQ+KPo+XzX7rUxsO0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XA2++9XlWz822RBEUa/+Adkdkt+BVX7z3LTAOlmqR2lBen5xMVGwznvSpOMquWUI7
	 A8EXM+A4Erevrz0PO/ibqDfDpuspeYJC/y1G/F2OuhHzNSfn4TTYl44oPS/7KlYRzh
	 t6qwKMHFlKdHOig8QE8vTe0upiSPJqKKhTx2p10hloG5ujpEHqMwHGQSyMR3+q7fRP
	 Foa05dv8v9Vc697xxvMppnCyWZ3RTKHImUjoI3RSOmpzK19/txIJDYcy2X16RdVK13
	 dgEqD0/itb17/6D6G2Y7FXw2zzPtzMjiwtgup8IaOi53j3a7FN3KwmrDhvsjCYbKP2
	 hgLReR9r2noeQ==
Date: Tue, 01 Dec 2026 01:26:50 +0000
To: linux-pci@vger.kernel.org
From: Thomas Belway <thomas@belway.ca>
Cc: Lukas Wunner <lukas@wunner.de>, Bjorn Helgaas <bhelgaas@google.com>, regressions@lists.linux.dev
Subject: [REGRESSION] v7.3: boot hang in PCI enumeration on AMD EPYC Rome, with pcie_ports=native (ANFE unmask on 1022:148a?)
Message-ID: <a138596b-9ff2-4484-abd1-9c4784f0a106@belway.ca>
Feedback-ID: 19518080:user:proton
X-Pm-Message-ID: 0d273f5d416a07409473fac77e6cf5205a02f209
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello there,

This is my first regression report so please let me know if it needs=20
improvement.

Since v7.3, an AMD EPYC Rome server hangs during the PCI bus scan when=20
booted with pcie_ports=3Dnative. v7.2 boots fine with the same command=20
line, and v7.3 boots fine without pcie_ports=3Dnative. I suspect commit=20
eddba19b8b5f ("PCI/AER: Support Advisory Non-Fatal Errors"), but I have=20
not bisected or reverted it to confirm.

Hardware: ASRock Rack ROMED8-2T, AMD EPYC 7542 (Zen 2 / Rome), BIOS=20
P4.30, BMC 3.08. (I tested the previous version I was on and upgraded to=20
latest thinking it may be a firmware bug). Kernels: Fedora 44 builds of=20
7.3.4, 7.3.5 and 7.3.6 (7.3.6-200.fc44) hang. 7.2.9-200.fc44 boots with=20
no issue.

The firmware does not grant AER to the OS, so with pcie_ports=3Dnative the=
=20
kernel forces it:

- acpi PNP0A08:00: _OSC: platform does not support [AER LTR DPC]
- acpi PNP0A08:00: _OSC: OS forcing control ("pcie_ports=3Dnative") of=20
[AER DPC]
- acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotplug+ PME+=20
AER+ DPC+ LTR-

It freezes/locks after the grub boot selection, hanging indicating=20
booting the kernel. With earlycon on the serial port, 7.3.6 stops=20
partway through enumerating root bus c0. There is no panic, and the=20
machine has to be power-cycled:
- [=C2=A0 =C2=A012.234523] pci 0000:c0:03.4: PCI bridge to [bus c8]
- [=C2=A0 =C2=A012.245193] pci 0000:c9:00.0: [1022:148a] type 00 class 0x13=
0000=20
PCIe Endpoint
- [=C2=A0 =C2=A012.260117] pci 0000:c9:00.0: enabling Extended Tags

7.2.9 on the same machine, same command line, continues with:
- [=C2=A0 =C2=A0 4.636283] pci 0000:c9:00.0: enabling Extended Tags
- [=C2=A0 =C2=A0 4.641431] pci 0000:c9:00.2: [1022:1498] type 00 class 0x10=
8000=20
PCIe Endpoint
- [=C2=A0 =C2=A0 4.649277] pci 0000:c9:00.2: BAR 2 [mem 0xb3600000-0xb367ff=
ff]

7.3.6 without pcie_ports=3Dnative ("AER- DPC-") gets past c9:00.2 and=20
boots normally.

1022:148a is the Starship/Matisse "PCIe Dummy Function". It advertises RBER
and has AER with Advisory Non-Fatal masked (lspci under 7.2.9):
- c9:00.0 Non-Essential Instrumentation [1300]: Advanced Micro Devices,=20
Inc. [AMD] Starship/Matisse PCIe Dummy Function [1022:148a]
 =C2=A0 DevCap: ... ExtTag+ AttnBtn- AttnInd- PwrInd- RBE+ FLReset+=20
SlotPowerLimit 0W TEE-IO-
 =C2=A0 =C2=A0 Capabilities: [150 v2] Advanced Error Reporting
 =C2=A0 =C2=A0 =C2=A0 CEMsk:=C2=A0 RxErr- BadTLP- BadDLLP- Rollover- Timeou=
t-=20
AdvNonFatalErr+ CorrIntErr- HeaderOF-

I used Claude to assist me looking at a potential root cause and I am=20
copy-pasting directly from it for here:
"In v7.3, pci_aer_init() clears PCI_ERR_COR_ADV_NFAT when
pcie_aer_is_native(dev) and the device has PCI_EXP_DEVCAP_RBER, and
pcie_aer_is_native() is true here only because of pcie_ports=3Dnative. The
hang falls between the "enabling Extended Tags" line for c9:00.0 and the
header of c9:00.2, which is consistent with something in
pci_init_capabilities() for c9:00.0. It is also consistent with the earlier
report for the Apple T2 (106b:1802), which led to quirk_no_aer_anfe().
Serial output may lag slightly, and dropping pcie_ports=3Dnative also turns
off the other native AER/DPC paths, so this points at the ANFE unmask but
does not prove it.

Root bus c0 on this box also has an Intel Arc A770 (behind 8086:4fa0/4fa4)
and four Phison E18 NVMe on a bifurcated x16 slot. Both are scanned before
c9:00.0 without trouble.

I can test patches, for example an EARLY quirk setting no_aer_anfe for
1022:148a, or a revert of eddba19b8b5f on top of 7.3.y. Full serial
excerpts of the three boots and the lspci output are available on request.

#regzbot introduced: v7.2..v7.3"

Thank you for your time,

Thomas Belway


