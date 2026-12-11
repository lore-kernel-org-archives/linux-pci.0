Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025614;
	b=3lKpa5HUaOagx58ODqgZupO2vLgfLhnRHDJs8rxDlJrnCFJlhQAAW0LBmxthlkrBWObv
	 hF4sZ2cyw9FaGcUJajv+TiuKEYKSXD0EpOgNfH3uj3YhOZLXX6gc6FyTtPbNyiXmyeegA
	 usoMndvuGq0O28og9SYitXZ+im7OvXrwRE9JeJ7TQAR3OHSZHWEVw5k2y+QY6HvCaYvnK
	 8sWxEQe1YjUFIKYOqsFn1Jq84nLx8wnmo6qqmlTUDhKGSQsKXzhtT7DFTY+qb6gi2LF/1
	 RfdwUoomme4tGx5oMDV5owF7YATk2BlzjEKFTQVxP02ri1/ap4HPuJTLxI+BwemEVlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3/YEdmWMP8d97B/yJxSLbMQUZ/7+/RFeBJxrEbN+++w=;
	b=hH7ErkMiyZGoNAXXpEUVrT9lQJjwqMiZbg4lkCHBDaWiU7v6+94e327x5IOxsK8W+x9c
	 vufHUWY9Ew79x97q8F0p7VW5I5SVBtdS5919XrgMrWyvIBWAC7sVj3t4F0+joOEa1HQC8
	 W9tLxTLFS9RTeSyrrI4Jb0yhNO3UhIfPIbx4A+wO1mnaFAXttMYBuq0E8dJQM2eo5kN60
	 BO6SYuITX/jYI/L7rJbBSlPX1Gi41j7itqkw8q9ou8tR3i0wMi0rIkSnHUh7WoXDwwz2C
	 EPymoBunQYJU1zdUHw274I+V9YZHr4fufzIrVvddFI/GnU9Anjrjptp1j6Y9B5Jc4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDWUm387;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB85E606A31D;
	Fri, 11 Dec 2026 21:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDWUm387
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F971F01562;
	Fri, 11 Dec 2026 21:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025613;
	bh=3/YEdmWMP8d97B/yJxSLbMQUZ/7+/RFeBJxrEbN+++w=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=QDWUm387Pxa6ZYRF4rN/LSzizeOMrkGyE0gg8bd+dT03V3UhZphRBd2hSwYDXbMJM
	 sDfcNP05KfU2aa9CEHa+F+y+6pgqRKqAialrrfoqpuLY1sf1gBqnWXgmnArHAKJN+4
	 gauMo1i9QhcedrWx/OFO1JRvwWKHslTn3WhnFmibkG77n77ZoFgSE0/YZZ/ZO7pJmc
	 fDS7YrkL8XcJYxxUHzzppVUqqCSbKC37QifVeDayjQHU1uPxbq4HWNffzFP4B9i6HH
	 VQ8jSqzM94agibSgWUrPGk4p/33g3itha3iCo7hbu9qzA+01dlAP4W3fSMx9rIsFGb
	 eKqNoPOg+H3XA==
Date: Fri, 11 Dec 2026 15:46:52 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Davide Antonica <davide.antonica@gmail.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Emmanuel Grumbach <emmanuel.grumbach@intel.com>,
	linux-wireless@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>
Subject: Re: Intel BE200 not enumerated behind AMD 400 series chipset when
 Extended Tags are enabled
Message-ID: <20261211214652.GA2058815@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHhTD-K3_DABnPULRH4dM_EvGRDdgTCpG1BHQeStkpHr3UQOFA@mail.gmail.com>

[+cc Mario, AMD Root Port/Intel BE200 issue]

On Fri, Dec 11, 2026 at 10:56:37AM +0100, Davide Antonica wrote:
> Hi,
> 
> On an ASUS PRIME B450-PLUS, Linux never enumerates the Intel BE200 Wi-Fi
> function [8086:272b]. Its USB Bluetooth function works, and Wi-Fi works
> under Windows on the same machine.
> 
> Keeping Extended Tags disabled on the chipset path fixes it.
> 
> Hardware:
>   ASUS PRIME B450-PLUS, BIOS 4645 (01/05/2026), Ryzen 7 5700X3D
> 
> Topology:
>   00:01.3 [1022:1483] Root Port
>    02:00.2 [1022:43c6] 400 Series switch upstream port
>     03:01.0 [1022:43c7] switch downstream port, link up at 5GT/s x1
>      05:00.0 BE200 [8086:272b], missing
> 
> Firmware leaves Extended Tags disabled on these three bridges. Linux logs
> "enabling Extended Tags" for each of them before scanning bus 05. The
> config read of 05:00.0 then returns 0xffffffff, although 03:01.0 reports
> DLActive+.
> 
> I tested 7.2.7 plus a local header fixup on 1022:43c6/43c7. It clears the
> selected DevCtl bits on the switch ports and their Root Port before the
> child buses are scanned. Same kernel binary, one boot per setting, powered
> off in between:
> 
>   cleared bits                 DevCtl            05:00.0
>   none                         0x2910            not found (0xffffffff)
>   Relaxed Ordering, No Snoop   0x2910 -> 0x2100  not found (0xffffffff)
>   Extended Tags                0x2910 -> 0x2810  found, Wi-Fi works
>   all three                    0x2910 -> 0x2000  found, Wi-Fi works

Thank you very much for the problem report and the debugging!

> So this looks different from the NoSnoop/Relaxed Ordering issue addressed
> in "PCI: Disable NoSnoop and Relaxed ordering for Intel wireless BE200":
> https://lore.kernel.org/all/20260621065451.21650-1-emmanuel.grumbach@intel.com
> 
> A quirk keyed on 8086:272b cannot help here, because the device ID is never
> read. quirk_no_ext_tags() on the chipset switch (1022:43c6) might be an
> option, but it would disable Extended Tags for the whole host bridge,
> including the GPU, and I have not tested it. I also don't know whether the
> switch or the BE200 is at fault, or whether clearing the bit on the Root
> Port alone would be enough.

Extended Tag Field Enable on the Switch Ports isn't supposed to affect
forwarding of TLPs across the bridge.  It does affect Requesters, and
the Root Port is the only Requester in this picture, so maybe
disabling Extended Tags there would be enough?  

Maybe you could try the patch below?  If it doesn't work as-is, you
could try adding the switch port IDs.

> What would be the preferred way to handle this? I can test patches and
> provide full dmesg and lspci -vv output.
> 
> Disclosure: this was done with the help of Claude (Anthropic's AI assistant).
> It did the log analysis and wrote the local test fixup and this report. I ran
> the test boots on my own machine.
> 
> Thanks,
> Davide Antonica

diff --git a/arch/x86/pci/fixup.c b/arch/x86/pci/fixup.c
index 795d81c7a4de..a3d5b7d36df4 100644
--- a/arch/x86/pci/fixup.c
+++ b/arch/x86/pci/fixup.c
@@ -334,6 +334,13 @@ DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db7, pci_xeon_x2_bifurc_quirk);
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db8, pci_xeon_x2_bifurc_quirk);
 DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_INTEL, 0x0db9, pci_xeon_x2_bifurc_quirk);
 
+static void pci_amd_tag_quirk(struct pci_dev *pdev)
+{
+	pdev->devcap &= ~PCI_EXP_DEVCAP_EXT_TAG;
+	pci_info(pdev, "Disabling Extended Tags to work around erratum\n");
+}
+DECLARE_PCI_FIXUP_EARLY(PCI_VENDOR_ID_AMD, 0x1483, pci_amd_tag_quirk);
+
 /*
  * Fixup to mark boot BIOS video selected by BIOS before it changes
  *
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 9a178e0e5f7f..4d619ff55539 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2280,7 +2280,6 @@ static void pci_configure_mps(struct pci_dev *dev)
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 {
 	struct pci_host_bridge *host;
-	u32 cap;
 	u16 ctl;
 	int ret;
 
@@ -2288,11 +2287,7 @@ int pci_configure_extended_tags(struct pci_dev *dev, void *ign)
 	if (!pci_is_pcie(dev) || dev->is_virtfn)
 		return 0;
 
-	ret = pcie_capability_read_dword(dev, PCI_EXP_DEVCAP, &cap);
-	if (ret)
-		return 0;
-
-	if (!(cap & PCI_EXP_DEVCAP_EXT_TAG))
+	if (!(dev->devcap & PCI_EXP_DEVCAP_EXT_TAG))
 		return 0;
 
 	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl);
