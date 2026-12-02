Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228069;
	b=nivb0a+RvIsnWf7evohVpnr7SdXnz8LwTA5pB8xECPT4ntA3PirEmDSPTe3q1yD/wP5y
	 pbQx6kgqpL1AAbf2hmWVYszMsAcvpLCrvr1uIvaTpjQkDcajhZzi1Iq1lSmTB5oGNVuKu
	 RrQEmkrp4NUtDSGsyiOtfLTLQg2ggsW0axsnP5gF+In3xmczYD2oTmCYg7f7VDyjKisTy
	 r+Q3tx2l8JdjBNaWBOcS1QB05d8mekfhoa2RpidUzC71jLr8Dzx4/X0t1lVESErN9UNH1
	 Fo5O4gNV1KvhBG6I6h/xhac29a3EZN2bdY/Xp9vysup1aRQr4w6IYNoaxBiTguUyB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228069;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=x6d2THGBi3NviTwt0onzKDqHp0AjG/lFkSwbEonu32Y=;
	b=q9/B7nXdl+qJ6vwnXotWkXMevJ/4IOU+NceSwZixtq7EMg7nt7/pcWaAEzghCpywY+2i
	 OKAz08gaUcFNiUYR/pMMp8zWtug05dzoAW6DUgQAuGm9rlB1IL7jNjrj5Mkk79LN/OIxq
	 WwPtYOQ+nfN759akpD2WEOcoXzLGoaBXF6a1pbk3woGriwhYG7gpotDwOQ36Pao4eqBey
	 0oxOURe426fL/SPETC180vGxsGTLsiJkg567eDdYEwRBEcBUq0t1lzHNYItIjeviRi1LZ
	 ZrNkm0JOksIRXFMeqwtyrVSNGz2jXcCvSTWrtXY3OJD43JoxDRV8X5D8tCdWILj48Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=prophecytech.org;
	spf=pass smtp.mailfrom=prophecytech.org;
	dkim=pass header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=JEEafwlh;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CB5606A322
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 16:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CB5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=JEEafwlh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prophecytech.org;
	s=protonmail2; t=1796228064; x=1796487264;
	bh=x6d2THGBi3NviTwt0onzKDqHp0AjG/lFkSwbEonu32Y=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=JEEafwlhO/e1dPC9elCzp6PENvepVkaiD70TiuXJqucTuWradr3e24ycRN5kM6j4y
	 AYZE1wy1GCSVzRvezopKMVJj3jsrqaXvI22RwxfBoQcSUCUbRfMXNsba+Th48P81SD
	 AbAEIpRMoJb3cCgVWNLJI9yYfd4HvpIqecKUIibwTIQmWcvKsESSzujoPSlsqvG9E6
	 Fpa/A/I/vAek72NQkYm8xCS4skx/S80M6BXozcMjJDCLIGAxqPSYyMrh0ecgGRpiFD
	 tQBZJvkc8DVhGV+oNMy2p7f5dC6YN2WvcmxxnwLbENbFsL/e6Scm3VrscTJmjEF5Pj
	 WRwSZElpXwKEg==
Date: Wed, 02 Dec 2026 16:14:19 +0000
To: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
From: Daniel Walker <daniel@prophecytech.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>
Subject: [REGRESSION] 7.3: NVIDIA dGPU BAR1 enumerates at 256 MiB instead of ReBAR size on Lenovo Legion 5 Pro Gen 7 (Alder Lake PEG 8086:460d); state persists across warm reboot
Message-ID: <EvauPvQ5lRqAnv_ed9teaugf8qroQ-vPVjVGmcBcpi4CPF0VG12I9cLcUghdkm-ZNbbVRtwrcsCz_78biIIcaIO9DxwWdklFvI1xtmb92mY=@prophecytech.org>
Feedback-ID: 123246021:user:proton
X-Pm-Message-ID: 4438102d4ad29b26314e3434ff98cbec7c18183c
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------2a912d4c86bd91fbfc9a793b5f0ef2cecef9fbe89cc8b1179f4201a18c589cc5"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------2a912d4c86bd91fbfc9a793b5f0ef2cecef9fbe89cc8b1179f4201a18c589cc5
Content-Type: multipart/mixed;boundary=---------------------2f5e573ac42b33ea1529d55035cc40a7

-----------------------2f5e573ac42b33ea1529d55035cc40a7
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

#regzbot introduced: v7.2..v7.3

Hi,

Since 7.3, the discrete NVIDIA GPU on Lenovo Legion 5 Pro Gen 7 Intel
laptops frequently enumerates with BAR1 at its 256 MiB power-on default
instead of the Resizable BAR size the firmware programs (4 GiB / 8 GiB).
The GPU then can't be initialized by any driver. 7.2.x and 6.18.y LTS
are fine on the same machines. I haven't been able to bisect (each
failure needs a full power-off with AC unplugged to recover), so this is
a characterization in the hope it points someone at the cause.

Affected (three independent reports, same platform family, three
different GPUs):
- Legion 5 Pro 16IAH7 (82S0), BIOS J2CN61WW, GA107 RTX 3050 Ti
=C2=A0 [10de:25e0] (this report, Arch)
- Legion 5 Pro 16IAH7H (82RF), BIOS J2CN61WW, GA104 RTX 3070 Ti
=C2=A0 [10de:24e0] (Fedora 44,
=C2=A0 https://bugzilla.redhat.com/show_bug.cgi?id=3D2577519)
- Legion 5 Pro 82RF, BIOS J2CN40WW, GA106 RTX 3060 [10de:2560] (Arch,
=C2=A0 https://github.com/zen-kernel/zen-kernel/issues/427; also reproduce=
d
=C2=A0 on stock 7.3.4-arch)
All have the GPU at 01:00.0 behind the Alder Lake CPU root port 00:01.0
[8086:460d]. Reports of the same card in other vendors' laptops on 7.3
don't show this.

Symptom (bad boot, before any GPU driver loads):
=C2=A0 pci 0000:00:01.0: broken device, retraining non-functional downstre=
am link at 2.5GT/s
=C2=A0 pci 0000:00:01.0: removing 2.5GT/s downstream link speed restrictio=
n
=C2=A0 pci 0000:01:00.0: [10de:25e0] type 00 class 0x030000 PCIe Legacy En=
dpoint
=C2=A0 pci 0000:01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref] =C2=A0=
 =C2=A0 =C2=A0<- 256 MiB
Good boot (7.2.15, same sequence, same retrain messages):
=C2=A0 pci 0000:01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref] =C2=A0=
 =C2=A0 =C2=A0<- 4 GiB
On the 82RF the ReBAR capability still reports "current size: 8GB" while
Linux sized BAR1 at 256M, and the upstream bridge window is still the
full 8 GiB.

The driver then fails (NVRM kbusVerifyBar2 "returned garbage",
RmInitAdapter failed 0x24:0x72), which looks like the GPU lost its
firmware-time initialization. On 2 of 3 machines, failed boots were also
followed by early memory corruption (Bad page map / Bad rss-counter /
swap_put_entries_direct WARNING in udev-worker). That may be a
consequence of the driver's error path rather than the PCI issue itself.

Results on the 82S0 (journal-verified):
- 7.3.4 (arch and zen): 5 of 6 boots bad; the first-ever 7.3 boot was
=C2=A0 good.
- 7.2.15: 0 of 10+ bad. 6.18.63: 0 of 3 bad from a clean state.
- After a bad 7.3 boot, a warm reboot into 6.18.63 is ALSO bad (256
=C2=A0 MiB). Only a full power-off with AC unplugged clears it, after whic=
h
=C2=A0 6.18/7.2 are fine again.
- 7.3 also went bad on a warm reboot straight from a clean 6.18 or 7.2
=C2=A0 boot, so it doesn't need prior bad state.
- One 7.3 boot also lost the root NVMe (initramfs emergency shell).

What I checked, in case it saves someone time:
- Kernel log up to 01:00.0 enumeration is identical between good 7.2.15
=C2=A0 and bad 7.3.4 boots, apart from noise and the 00:1d.0 empty-slot
=C2=A0 change from "PCI: Skip Target Speed quirk on clamped ports with no
=C2=A0 link" (also in 6.18.63, which works). The platform _OSC masks are
=C2=A0 identical.
- The cmdline has pcie_aspm=3Doff pcie_port_pm=3Doff, so _OSC does not gra=
nt
=C2=A0 native PCIe control ("not requesting OS control; OS requires
=C2=A0 [ExtendedConfig ASPM ClockPM MSI]"). AER/DPC/pciehp changes therefo=
re
=C2=A0 shouldn't apply. pcieport was already bound to 00:01.0 on 7.2.
- I read the v7.2..v7.3 diffs of drivers/pci core, drivers/pci/pcie,
=C2=A0 arch/x86/pci, drivers/acpi/{scan,bus,pci_root,power,ec}.c and
=C2=A0 drivers/iommu/intel/dmar.c. I could not find anything that acts on
=C2=A0 this device or port before 01:00.0's BARs are read on this platform=
.
=C2=A0 WAKE# configuration is OF-only, the new x86 fixups are AMD-only, th=
e
=C2=A0 MPC IRBNCE quirk matches only old PCH root ports, and the EC change=
 is
=C2=A0 GPIO-IRQ only. I also checked the 7.3.1=E2=80=937.3.4 stable patche=
s not
=C2=A0 present in 6.18.55=E2=80=9363 and found nothing relevant to x86 PCI=
.
- On every boot (7.2 and 7.3) the link to the GPU is down at handoff
=C2=A0 (the failed-link quirk fires). The quirk does two back-to-back
=C2=A0 target-speed changes within ~60 =C2=B5s, and 01:00.0's config space=
 is read
=C2=A0 ~4 ms later. If the link drops during those retrains, the GPU sees =
a
=C2=A0 reset after firmware set it up, which would match the 256 MiB defau=
lt
=C2=A0 BAR and lost init. However, that sequence and its timing look the s=
ame
=C2=A0 on 7.2 and 7.3, so I can't explain why only 7.3 is affected.

Questions:
- Is there anything in 7.3 that could make the endpoint behind an Intel
=C2=A0 PEG root port go through a reset (link down / hot reset) during ear=
ly
=C2=A0 boot, not visible in dmesg?
- Would booting 7.3 with the failed-link quirk bypassed, or with a delay
=C2=A0 after it, be a useful experiment? I can test patches, a few boots a=
t a
=C2=A0 time, and can provide full dmesg and lspci -vvv for good and bad bo=
ots
=C2=A0 on 7.2.15 / 7.3.x.

Thanks,
Daniel Walker
-----------------------2f5e573ac42b33ea1529d55035cc40a7--

--------2a912d4c86bd91fbfc9a793b5f0ef2cecef9fbe89cc8b1179f4201a18c589cc5
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsQQ8wJEIxG5w4adFS3RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmcgvL41XsRbzWKqUK2Ci2oWsJ68ubh5KXL6zu3L
ENjCJhYhBKmw+ejqL4ahTyV+vYxG5w4adFS3AACqgQEArEh4BsNY4O2bKO5u
YNCwc1jCTaMWptz8HKC+h85c3KkA/20qnMrv1Hc/Tan8y+dWWPPacesuvTMF
IbWAacb1rb0G
=3BrW
-----END PGP SIGNATURE-----


--------2a912d4c86bd91fbfc9a793b5f0ef2cecef9fbe89cc8b1179f4201a18c589cc5--

