Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345377;
	b=h0r3X6MkZTayDpgmKGKpixMrmba1mHXReDEF6VEC4oPMOzvlTrk51ViYes88iKAMrjwl
	 w3zX8n1LckiFzYykL1j8jXT0hdh2D30whHy7NiHFUc1F4xYTO4tgCNR9bo+nmQKY7c2Fo
	 s4Vc++DACm0WwTJ7n37KHaO0UkVGJ5T3Sy/LpD2UXLvTKtLQgccuqCfStlYoxsOYso297
	 qKz864RCAs+rHk2p/LH7H6j9gUWZ7sdXQtSEmDyDYVoKaFq7/uFrhHDNXzmVyR28k8LUJ
	 BGgdO+zyhcmRZgBS6N7Knw+YmTVvo4dRSGXHOXWX+nrlcATup/cGjAOt+C50MWJ2Bag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345377;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=U4D/cIytEkTRVxiR+D9G1aAu/hdZcWI1EU/3FiT9Bu8=;
	b=VC0kx22DggiW1XmYFJTwQvqhjm+kGRvYIOvhRpCUwO6CyNNa4e5I0BTW1XYtf8Fe40L5
	 IWO3gOsHFHgNBNQiyXGcK0PvMkoKLSnDkMQREPmD7jRivUGUTED/mTSM1quFt4QhA6BxO
	 SBT0bny8AeO79WEbEgXz6zxaEA57s0EMZ4ufLXLWnXlKcoYd6WVNIazOFQlaSZqNcvZTb
	 WeKtWqeo992rWJBA1QlP89U36efqkKe1uVycGheGIq1yjJ9HY+eSMyFf6/19962sCebCh
	 knH+tCGTZm3NFG/XUSe2vvgXL5xV5R5RS/ejGVx/C3eVGDI7uCBDozOeUqvW8Iu7Phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=prophecytech.org;
	spf=pass smtp.mailfrom=prophecytech.org;
	dkim=pass header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=nsnnfmWF;
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54125606A32C;
	Fri,  4 Dec 2026 00:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54125606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=prophecytech.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=prophecytech.org header.i=@prophecytech.org header.a=rsa-sha256 header.s=protonmail2 header.b=nsnnfmWF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=prophecytech.org;
	s=protonmail2; t=1796345373; x=1796604573;
	bh=U4D/cIytEkTRVxiR+D9G1aAu/hdZcWI1EU/3FiT9Bu8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nsnnfmWFSZ/2RRqdqa5ofdXsUkXYUAyw1AUfAttyVLzwgwO1xdM7k63rb0k5M5oaY
	 ougfXxf7xnoIShCTgwu6cwMBsK8NGeR95u32EDM18Lz4oMlEnbo66J4eHBHtSLI7m3
	 n5I7pcu0LoJ5m2mGUMQwGCTZS3TCYW2pPqfVkwc2OYbMcNAUob6WdMldqcIJ7pSAyl
	 ARJ3p2NOwAlBdioPBd9pZ95L2DRNGjgUY7Y2gr1kJ01TjdO7k0KzA/XxWnm9Ufzgcy
	 fSLh7n6IIPoU5RNr6T/+hhcpWtt5sDjWF1FemITaoyoM2Vq7CmpuMaRHY0X8xjq6Jk
	 sNACj7SBWLBjQ==
Date: Fri, 04 Dec 2026 00:49:28 +0000
To: "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "regressions@lists.linux.dev" <regressions@lists.linux.dev>
From: Daniel Walker <daniel@prophecytech.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>, "Maciej W. Rozycki" <macro@orcam.me.uk>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [REGRESSION] 7.3: NVIDIA dGPU BAR1 enumerates at 256 MiB instead of ReBAR size on Lenovo Legion 5 Pro Gen 7 (Alder Lake PEG 8086:460d); state persists across warm reboot
Message-ID: <GcK5J3j20zqWaa19DT8Z5Zkzz39LQgOs3IpQ5IzvPGYiFSZplxYM1mb4kUZFwDw83zjScW8SztBcgQB7pMTXjUfZPdvHpoXighO-SQQ6uqI=@prophecytech.org>
In-Reply-To: <EvauPvQ5lRqAnv_ed9teaugf8qroQ-vPVjVGmcBcpi4CPF0VG12I9cLcUghdkm-ZNbbVRtwrcsCz_78biIIcaIO9DxwWdklFvI1xtmb92mY=@prophecytech.org>
References: <EvauPvQ5lRqAnv_ed9teaugf8qroQ-vPVjVGmcBcpi4CPF0VG12I9cLcUghdkm-ZNbbVRtwrcsCz_78biIIcaIO9DxwWdklFvI1xtmb92mY=@prophecytech.org>
Feedback-ID: 123246021:user:proton
X-Pm-Message-ID: a14f0ea6834391a9a2a804d068cc5ab1ce0babc0
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------85dec6b0d2b40b912ba952e9bc01837209215164edb870b7c251ba4de3ce8091"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------85dec6b0d2b40b912ba952e9bc01837209215164edb870b7c251ba4de3ce8091
Content-Type: multipart/mixed;boundary=---------------------dc718447c734d406a607e95a0e83dc6e

-----------------------dc718447c734d406a607e95a0e83dc6e
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

#regzbot introduced: ff8a969f7dc8
#regzbot title: PCI: Legion 5 Pro Gen 7 dGPU BAR1 sized at 256 MiB since e=
mpty-port Target Speed quirk skip removed an incidental 2 s delay

Hi,

Follow-up with a cause and a tested workaround. Two corrections to my
report first:

- The range "v7.2..v7.3" was wrong. Mainline v7.3 is not affected as
  far as I can tell; the failing kernels are the stable releases that
  carry this backport:

    ff8a969f7dc8 ("PCI: Skip Target Speed quirk on clamped ports
    with no link")
    linux-7.3.y:  6ef8cc5c3441, first in 7.3.4
    linux-6.18.y: a3048a0145db, first in 6.18.63

- I said the timing around the GPU port looked the same on good and
  bad kernels. That came from journald receive timestamps, which
  compress early boot. The real kernel timestamps differ by ~2 s.

The commit itself looks correct. What it changed on this machine is
how long the kernel waits before it first reads the GPU. With the
real timestamps (7.2.15 vs 7.3.4, representative boots):

  7.2.15:
    0.5518  00:01.0: removing 2.5GT/s downstream link speed restriction
    0.5788  00:1d.0: removing 2.5GT/s downstream link speed restriction
    1.5788  00:1d.0: retraining failed
    2.5828  01:00.0: [10de:25e0] ...
    2.5828  01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref]

  7.3.4:
    0.5341  00:01.0: removing 2.5GT/s downstream link speed restriction
    0.5641  01:00.0: [10de:25e0] ...
    0.5642  01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref]

00:1d.0 is an empty PCH root port that happens to be scanned between
the GPU's root port 00:01.0 and the GPU at 01:00.0. Its two 1 s
retrain timeouts gave the GPU about 2 s after its own link retrain
before the first config read. With the commit, the read comes ~30 ms
after the retrain. Across my journal, every kernel without the commit
(7.2.9..7.2.15, ~30 boots) was good; 7.3.4 was bad on 5 of 6 boots,
and 6.18.63 was bad once.

The GPU changes its own ReBAR size during that window. With an
instrumented 7.3.4 (diagnostic reads only, no writes to the GPU's
ReBAR control):

- The first readable ReBAR control for BAR 1 after the 2.5 GT/s
  retrain was 0x00000801 (256 MiB). On a failing boot it was still
  0x00000801 at BAR sizing, and the sizing mask agreed (low
  0xf000000c, high 0xffffffff).
- With only 6ef8cc5c3441 reverted, the first readable value was
  again 0x00000801, but it read 0x00000c01 (4 GiB) just before
  sizing, after the 00:1d.0 timeouts. Linux did not write it.

So the endpoint (or its firmware) moves from the 256 MiB default to
the 4 GiB size some time after the link comes up, and 7.3.4 sizes
BAR 1 before that happens.

Workaround test results on 7.3.4, everything else unchanged
(native _OSC control, no pcie_aspm=3Doff / pcie_port_pm=3Doff, RAM-only
initramfs, no disks mounted):

- Wait 2000 ms before the first scan of bus 01: 6 of 6 boots good
  (BAR 1 =3D 4 GiB). With the NVIDIA open driver 620.73.04 loaded,
  the GPU initialized and nvidia-smi worked.
- Wait for DLLLA set / LT clear on 00:01.0, then 100 ms, before the
  first scan of bus 01: 10 of 10 boots good (BAR 1 =3D 4 GiB). The
  GPU driver was not loaded in this test.

The test patch is below. It is scoped by DMI and device ID to this
one machine, so it isn't meant for merging. I'd expect the real fix
to be a link-active plus 100 ms wait in pcie_failed_link_retrain()
after it retrains a link above 5 GT/s, before the downstream device
is accessed. I'm happy to test a patch along those lines, or
anything else you'd like checked. I haven't measured the minimum
delay; 100 ms is the spec value and was enough here.

The other affected machines (82RF with GA104 and GA106, linked in my
first mail) have the same topology and log the same 00:01.0 retrain
lines, so I expect they match.

Thanks,
Daniel Walker

---
Test patch against v7.3.4 (not for merging):

diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 52a79b033..b246d7682 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -6,6 +6,8 @@
 #include <linux/array_size.h>
 #include <linux/kernel.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
+#include <linux/iopoll.h>
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/msi.h>
@@ -3068,6 +3070,39 @@ void __weak pcibios_fixup_bus(struct pci_bus *bus)
        /* nothing to do, expected to be removed in the future */
 }
 =


+static void pci_wait_for_legion_peg(struct pci_bus *bus)
+{
+	struct pci_dev *port =3D bus->self;
+	u16 mask =3D PCI_EXP_LNKSTA_LT | PCI_EXP_LNKSTA_DLLLA;
+	u16 lnksta =3D 0;
+	int ret, status;
+
+	if (bus->is_added || bus->number !=3D 1 || pci_domain_nr(bus) || !port |=
|
+	    port->vendor !=3D PCI_VENDOR_ID_INTEL || port->device !=3D 0x460d ||
+	    port->bus->number || port->devfn !=3D PCI_DEVFN(1, 0) ||
+	    !dmi_match(DMI_PRODUCT_NAME, "82S0"))
+		return;
+
+	/*
+	 * On this system the GPU can still expose its small reset aperture
+	 * after link retraining. Previously, timeouts on an unrelated port
+	 * allowed BAR 1 to settle before the initial PEG bus scan.
+	 */
+	ret =3D read_poll_timeout(pcie_capability_read_word, status,
+				status || (lnksta & mask) =3D=3D PCI_EXP_LNKSTA_DLLLA,
+				1000, PCIE_LINK_RETRAIN_TIMEOUT_MS * USEC_PER_MSEC,
+				false, port, PCI_EXP_LNKSTA, &lnksta);
+	if (ret || status) {
+		pci_warn(port, "Legion PEG link not ready for 100 ms test: LnkSta=3D%#0=
6x, status=3D%d\n",
+			 lnksta, ret ? ret : status);
+		return;
+	}
+
+	pci_info(port, "Legion PEG link ready (LnkSta=3D%#06x), waiting 100 ms b=
efore scanning\n",
+		 lnksta);
+	msleep(100);
+}
+
 /**
  * pci_scan_child_bus_extend() - Scan devices below a bus
  * @bus: Bus to scan for devices
@@ -3090,6 +3125,8 @@ static unsigned int pci_scan_child_bus_extend(struct=
 pci_bus *bus,
 =


 	dev_dbg(&bus->dev, "scanning bus\n");
 =


+	pci_wait_for_legion_peg(bus);
+
 	/* Go find them, Rover! */
 	for (devnr =3D 0; devnr < PCI_MAX_NR_DEVS; devnr++)
 		pci_scan_slot(bus, PCI_DEVFN(devnr, 0));




On Wednesday, December 2nd, 2026 at 8:14 AM, Daniel Walker <daniel@prophec=
ytech.org> wrote:

> #regzbot introduced: v7.2..v7.3
> =


> Hi,
> =


> Since 7.3, the discrete NVIDIA GPU on Lenovo Legion 5 Pro Gen 7 Intel
> laptops frequently enumerates with BAR1 at its 256 MiB power-on default
> instead of the Resizable BAR size the firmware programs (4 GiB / 8 GiB).
> The GPU then can't be initialized by any driver. 7.2.x and 6.18.y LTS
> are fine on the same machines. I haven't been able to bisect (each
> failure needs a full power-off with AC unplugged to recover), so this is
> a characterization in the hope it points someone at the cause.
> =


> Affected (three independent reports, same platform family, three
> different GPUs):
> - Legion 5 Pro 16IAH7 (82S0), BIOS J2CN61WW, GA107 RTX 3050 Ti
>   [10de:25e0] (this report, Arch)
> - Legion 5 Pro 16IAH7H (82RF), BIOS J2CN61WW, GA104 RTX 3070 Ti
>   [10de:24e0] (Fedora 44,
>   https://bugzilla.redhat.com/show_bug.cgi?id=3D2577519)
> - Legion 5 Pro 82RF, BIOS J2CN40WW, GA106 RTX 3060 [10de:2560] (Arch,
>   https://github.com/zen-kernel/zen-kernel/issues/427; also reproduced
>   on stock 7.3.4-arch)
> All have the GPU at 01:00.0 behind the Alder Lake CPU root port 00:01.0
> [8086:460d]. Reports of the same card in other vendors' laptops on 7.3
> don't show this.
> =


> Symptom (bad boot, before any GPU driver loads):
>   pci 0000:00:01.0: broken device, retraining non-functional downstream =
link at 2.5GT/s
>   pci 0000:00:01.0: removing 2.5GT/s downstream link speed restriction
>   pci 0000:01:00.0: [10de:25e0] type 00 class 0x030000 PCIe Legacy Endpo=
int
>   pci 0000:01:00.0: BAR 1 [mem 0x00000000-0x0fffffff 64bit pref]      <-=
 256 MiB
> Good boot (7.2.15, same sequence, same retrain messages):
>   pci 0000:01:00.0: BAR 1 [mem 0x00000000-0xffffffff 64bit pref]      <-=
 4 GiB
> On the 82RF the ReBAR capability still reports "current size: 8GB" while
> Linux sized BAR1 at 256M, and the upstream bridge window is still the
> full 8 GiB.
> =


> The driver then fails (NVRM kbusVerifyBar2 "returned garbage",
> RmInitAdapter failed 0x24:0x72), which looks like the GPU lost its
> firmware-time initialization. On 2 of 3 machines, failed boots were also
> followed by early memory corruption (Bad page map / Bad rss-counter /
> swap_put_entries_direct WARNING in udev-worker). That may be a
> consequence of the driver's error path rather than the PCI issue itself.
> =


> Results on the 82S0 (journal-verified):
> - 7.3.4 (arch and zen): 5 of 6 boots bad; the first-ever 7.3 boot was
>   good.
> - 7.2.15: 0 of 10+ bad. 6.18.63: 0 of 3 bad from a clean state.
> - After a bad 7.3 boot, a warm reboot into 6.18.63 is ALSO bad (256
>   MiB). Only a full power-off with AC unplugged clears it, after which
>   6.18/7.2 are fine again.
> - 7.3 also went bad on a warm reboot straight from a clean 6.18 or 7.2
>   boot, so it doesn't need prior bad state.
> - One 7.3 boot also lost the root NVMe (initramfs emergency shell).
> =


> What I checked, in case it saves someone time:
> - Kernel log up to 01:00.0 enumeration is identical between good 7.2.15
>   and bad 7.3.4 boots, apart from noise and the 00:1d.0 empty-slot
>   change from "PCI: Skip Target Speed quirk on clamped ports with no
>   link" (also in 6.18.63, which works). The platform _OSC masks are
>   identical.
> - The cmdline has pcie_aspm=3Doff pcie_port_pm=3Doff, so _OSC does not g=
rant
>   native PCIe control ("not requesting OS control; OS requires
>   [ExtendedConfig ASPM ClockPM MSI]"). AER/DPC/pciehp changes therefore
>   shouldn't apply. pcieport was already bound to 00:01.0 on 7.2.
> - I read the v7.2..v7.3 diffs of drivers/pci core, drivers/pci/pcie,
>   arch/x86/pci, drivers/acpi/{scan,bus,pci_root,power,ec}.c and
>   drivers/iommu/intel/dmar.c. I could not find anything that acts on
>   this device or port before 01:00.0's BARs are read on this platform.
>   WAKE# configuration is OF-only, the new x86 fixups are AMD-only, the
>   MPC IRBNCE quirk matches only old PCH root ports, and the EC change is
>   GPIO-IRQ only. I also checked the 7.3.1=E2=80=937.3.4 stable patches n=
ot
>   present in 6.18.55=E2=80=9363 and found nothing relevant to x86 PCI.
> - On every boot (7.2 and 7.3) the link to the GPU is down at handoff
>   (the failed-link quirk fires). The quirk does two back-to-back
>   target-speed changes within ~60 =C2=B5s, and 01:00.0's config space is=
 read
>   ~4 ms later. If the link drops during those retrains, the GPU sees a
>   reset after firmware set it up, which would match the 256 MiB default
>   BAR and lost init. However, that sequence and its timing look the same
>   on 7.2 and 7.3, so I can't explain why only 7.3 is affected.
> =


> Questions:
> - Is there anything in 7.3 that could make the endpoint behind an Intel
>   PEG root port go through a reset (link down / hot reset) during early
>   boot, not visible in dmesg?
> - Would booting 7.3 with the failed-link quirk bypassed, or with a delay
>   after it, be a useful experiment? I can test patches, a few boots at a
>   time, and can provide full dmesg and lspci -vvv for good and bad boots
>   on 7.2.15 / 7.3.x.
> =


> Thanks,
> Daniel Walker
-----------------------dc718447c734d406a607e95a0e83dc6e--

--------85dec6b0d2b40b912ba952e9bc01837209215164edb870b7c251ba4de3ce8091
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsSDgoJEIxG5w4adFS3RRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmd6Lbp3Oobfy+pWBNfkcRLvxDJpgv5JAVJbZjD0
WFNavhYhBKmw+ejqL4ahTyV+vYxG5w4adFS3AAD31wEAl586qrYAV4f69+i4
x4bdRNbURTW3lut4trQgPMnkUOwBAKn1+0Xky2+EBtYqR7xlEugnM/w07COc
zYwPk5kpH9EN
=ulsZ
-----END PGP SIGNATURE-----


--------85dec6b0d2b40b912ba952e9bc01837209215164edb870b7c251ba4de3ce8091--

