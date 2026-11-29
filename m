Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795968572;
	b=J4yP9lVTDALiidVt+KcEQvsDDkiDHMPa7RbZM8nbFafJt3wkEBlM0QrQmFlDGFHZcAG1
	 msNk8KC41rKP4pNzwfB2yrwQq7dU3yeMOi1p0x1hzIEB0pno4v8opAZJ6/eyyzcwZHZfp
	 e9ssmf/r0J79T4IpewofwYRELmq7h2RzV4DbgOAtE+lKoYoUTzL294TIv37uRpoDTQvcZ
	 XRn6yLRQgYyd9xlIKdJu6OfujQodIMv9AQ1OqUADSUm5eZvJzjx+BemVUn+MbXLdSknc3
	 aFWy0CuEYwpXSPJttpPmt7agOxsiydggKTUPQORI+bb1a88JOJs5i5zv9Ah1OCNx4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968572;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rQ3EmzSkGhLvmIcSafwlmOPEmEsZSr7frQbOzaXtDUg=;
	b=xob9oh4w1NYFrzfBotiA+qJBRA7/fgU/Ynpzc9Tkn+7wfF+EoqfkPMaYjzM6ul3crpg9
	 aw94Jo4hxzFSx1gAag+/G2iFBrdCQ7vfYbJ74c6JP9u6So5XkhmGERx6G7WD/sf9NikF7
	 pcQO25QdfXHipzrO/k8g+UcjuTNuLq3quloXEFGbdt7MglieM2nCm9hbzYlalJ57qYCWF
	 nF9N8w+LPa4iaOuFW2dKQpCWTanaeaUDPJMBOSXAARKZUY3WL00xcLF27Qoym7SuXb8oE
	 HzDXwgicR2bq4QdRDwcV60nf49nIr3B6vg5gUW49MKDSG4wVl2IfX6HLyJxC0JGGhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1E7606A31C;
	Sun, 29 Nov 2026 16:09:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95EA1F000C1;
	Sun, 29 Nov 2026 16:09:26 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E5=9B=9E=E8=A6=86=3A_=5BPATCH=5D_PCI=3A_aspeed=3A_Dro?=
 =?utf-8?q?p_PROBE=5FPREFER=5FASYNCHRONOUS_to_fix_enumeration_race?=
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Jacky Chou <jacky_chou@aspeedtech.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-aspeed@lists.ozlabs.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <SEYPR06MB513455ADB80786FF8E4AD6A89D452@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261109-aspeed-pcie-sync-probe-v1-1-71cc9e718623@aspeedtech.com>
 <179539502571.13869.8848645925220262755.b4-reply@b4>
 <SEYPR06MB513455ADB80786FF8E4AD6A89D452@SEYPR06MB5134.apcprd06.prod.outlook.com>
Date: Sun, 29 Nov 2026 21:39:22 +0530
Message-Id: <179596856291.2288.11802318260827917932.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6646;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=I6ZC9jypf4y/NSzJew8thfQ8O4iJYuPQ4kDxau3zJXo=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDE41cEwApynWobCRUZ/60B6HpbJRH6fYz4vJ2
 NW1+fvqdFqJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCawxONQAKCRBVnxHm/pHO
 9dwLCACOOsodCIkBfUSxAuKo4QcSwlrqyUtlCA/HNOE5vfi1apHFnT08EpuOBKjnBsM5Ae0DnNw
 h/dKSUUyEDtvWGrVoYL6IdHK4HjYmYpLgo0RrhaUCAokt3Gf8KjyM1RqIRCFYCBPlgqlAHlN8RZ
 +merR5Gxpvg014ZhVZ+oGYT6KuFoHUVryVKJMAdD6ocWWw5VRosW337gtEi0np8N8Val8Q+mw9d
 zS6vZ1KPKpSXlSYkxh/BlilpPF6IPQiDfqrOymC/tJaWwJhO7W71jjJP4ioW5e3zUVyD/FNQgmw
 0RIRl1ZoyPYqj8aBdVi/5WHieh2R/J4WQ/FalyxUP8KPuW5v
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-23 05:21 +0000, Jacky Chou wrote:
> Hi Mani,
> 
> Thank you for your reply.
> 
> > > The ASPEED PCIe RC driver opts in to asynchronous probing via
> > > PROBE_PREFER_ASYNCHRONOUS. This allows the driver core to probe it on
> > > a kthread in parallel with other drivers instead of waiting for it to
> > > finish during the synchronous probe pass.
> > >
> > > On boards where a PCIe endpoint driver is bound early (e.g. built into
> > > the kernel or probed from an initcall that runs before late_
> > > initcall), this races against the RC driver: the EP driver can start
> > > probing before the RC driver has finished enumerating the bus, so the
> > > EP device is not yet present and the EP driver fails to bind.
> > >
> > > Remove PROBE_PREFER_ASYNCHRONOUS so the RC driver probes
> > synchronously
> > > again, guaranteeing that bus enumeration completes before any
> > > downstream EP driver's probe() runs.
> > >
> > 
> > I don't understand the problem here. EP drivers will get enumerated only
> > during bus scan, which depends on the RC driver's pci_host_probe() call.
> > 
> > Are you saying that the PCI devices are created before RC driver probe and
> > gettting enumerated? Not sure how that can happen.
> > 
> 
> We found there is a NIC from Realtek (10ec:8168) could reproduce this.
> The following log is from dmesg when booting on our system.
> 
> ```
> [    2.127140] aspeed-pcie 120f0000.pcie: PCI host bridge to bus
> ** replaying previous printk message **
> [    2.127140] aspeed-pcie 120f0000.pcie: PCI host bridge to bus 0001:00
> [    2.127158] pci_bus 0001:00: root bus resource [bus 00-ff]
> [    2.127168] pci_bus 0001:00: root bus resource [mem 0x80000000-0x9fffffff]
> [    2.127259] pci 0001:00:00.0: [1a03:1150] type 01 class 0x060400 PCIe Root Port
> [    2.127281] pci 0001:00:00.0: PCI bridge to [bus 00]
> [    2.127291] pci 0001:00:00.0:   bridge window [io  0x0000-0x0fff]
> [    2.127299] pci 0001:00:00.0:   bridge window [mem 0x00000000-0x000fffff]
> [    2.127311] pci 0001:00:00.0:   bridge window [mem 0x00000000-0x000fffff 64bit pref]
> [    2.127324] pci 0001:00:00.0: enabling Extended Tags
> [    2.130479] pci 0001:00:00.0: bridge configuration invalid ([bus 00-00]), reconfiguring
> [    2.130629] pci 0001:01:00.0: [10ec:8168] type 00 class 0x020000 PCIe Endpoint
> [    2.130780] pci 0001:01:00.0: BAR 0 [io  0x0000-0x00ff]
> [    2.130796] pci 0001:01:00.0: BAR 2 [mem 0x00000000-0x00000fff 64bit]
> [    2.130808] pci 0001:01:00.0: BAR 4 [mem 0x00000000-0x00003fff 64bit pref]
> [    2.130966] pci 0001:01:00.0: supports D1 D2
> [    2.130972] pci 0001:01:00.0: PME# supported from D0 D1 D2 D3hot D3cold
> [    2.131287] pci_bus 0001:01: busn_res: [bus 01-ff] end is updated to 01
> [    2.131324] pci 0001:00:00.0: bridge window [mem 0x80000000-0x800fffff]: assigned
> [    2.131335] pci 0001:00:00.0: bridge window [mem 0x80100000-0x801fffff 64bit pref]: assigned
> [    2.131344] pci 0001:00:00.0: bridge window [io  size 0x1000]: can't assign; no space
> [    2.131351] pci 0001:00:00.0: bridge window [io  size 0x1000]: failed to assign
> [    2.131368] pci 0001:00:00.0: bridge window [io  size 0x1000]: can't assign; no space
> [    2.131375] pci 0001:00:00.0: bridge window [io  size 0x1000]: failed to assign
> [    2.131385] pci 0001:01:00.0: BAR 4 [mem 0x80100000-0x80103fff 64bit pref]: assigned
> [    2.131411] pci 0001:01:00.0: BAR 2 [mem 0x80000000-0x80000fff 64bit]: assigned
> [    2.131434] pci 0001:01:00.0: BAR 0 [io  size 0x0100]: can't assign; no space
> [    2.131440] pci 0001:01:00.0: BAR 0 [io  size 0x0100]: failed to assign
> [    2.131455] pci 0001:01:00.0: BAR 0 [io  size 0x0100]: can't assign; no space
> [    2.131462] pci 0001:01:00.0: BAR 0 [io  size 0x0100]: failed to assign
> [    2.131476] pci 0001:00:00.0: PCI bridge to [bus 01]
> [    2.131485] pci 0001:00:00.0:   bridge window [mem 0x80000000-0x800fffff]
> [    2.131494] pci 0001:00:00.0:   bridge window [mem 0x80100000-0x801fffff 64bit pref]
> [    2.131504] pci_bus 0001:00: Some PCI device resources are unassigned, try booting with pci=realloc
> [    2.131510] pci_bus 0001:00: resource 4 [mem 0x80000000-0x9fffffff]
> [    2.131517] pci_bus 0001:01: resource 0 [io  size 0x1000]
> [    2.131524] pci_bus 0001:01: resource 1 [mem 0x80000000-0x800fffff]
> [    2.131531] pci_bus 0001:01: resource 2 [mem 0x80100000-0x801fffff 64bit pref]
> [    2.131876] pcieport 0001:00:00.0: enabling device (0000 -> 0002)
> [    2.133870] pcieport 0001:00:00.0: PME: Signaling with IRQ 68
> [    2.134638] r8169 0001:01:00.0: enabling device (0000 -> 0002)
> [    2.135491] ------------[ cut here ]------------
> [    2.135497] WARNING: kernel/module/kmod.c:145 at __request_module+0x1bc/0x2c0, CPU#0: kworker/u16:1/41
> [    2.455514] Modules linked in:
> [    2.458928] CPU: 0 UID: 0 PID: 41 Comm: kworker/u16:1 Tainted: G        W       T   7.4.0-rc3+ #8 PREEMPT(full)
> [    2.470290] Tainted: [W]=WARN, [T]=RANDSTRUCT
> [    2.475147] Hardware name: AST2700 EVB (DT)
> [    2.479812] Workqueue: async async_run_entry_fn
> [    2.484874] pstate: 60000005 (nZCv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> [    2.492645] pc : __request_module+0x1bc/0x2c0
> [    2.497506] lr : __request_module+0x1b8/0x2c0
> [    2.502367] sp : ffff8000820bb370
> [    2.506061] x29: ffff8000820bb370 x28: ffff000006ed6000 x27: ffff000006ed5000
> [    2.514032] x26: ffff000006ed60b8 x25: ffff000005d5ea80 x24: 0000000000000000
> [    2.522004] x23: ffff000006ed5000 x22: ffff80008098fd6c x21: 0000000000000001
> [    2.529976] x20: 00000000001cc915 x19: ffff800081470d78 x18: 0000000000000002
> [    2.537948] x17: 0000000000000000 x16: 0000000000000001 x15: 0000000000000000
> [    2.545920] x14: 0000000000000000 x13: 0000000000000000 x12: 0000000000000001
> [    2.553891] x11: 0000000000000000 x10: 0000000000000001 x9 : 0000000000000000
> [    2.561861] x8 : ffff8000820bb428 x7 : 0000000000000000 x6 : 0000000000000000
> [    2.569831] x5 : 0000000000000000 x4 : 0000000000000000 x3 : 0000000000000030
> [    2.577802] x2 : 0000000000000008 x1 : ffff80008008ba74 x0 : 0000000000000001
> [    2.585774] Call trace:
> [    2.588499]  __request_module+0x1bc/0x2c0 (P)
> [    2.593363]  phy_request_driver_module+0x118/0x17c
> [    2.598713]  phy_device_create+0x238/0x264

Ah, the classic PHY/driver core issue with async probing. We were bitten by it
already [1], but no fix yet.

I'll apply this one.

- Mani

[1] https://lore.kernel.org/linux-pci/20260226101032.1042-1-linux.amoon@gmail.com/

