Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059841;
	b=qTSCUE800FJv0Z4YHC8vzR8t2jFJoEqPDE+QKccSHEH7FzmnXf2jVziTVXO1jo6A+AjK
	 02IACR+uOLHPKfJmqUmbe2z1HC5ikfzIysL6SNp9TUT8mLxx9GtFGezhheWTwHaPCg/+i
	 CLnWZX7zkzKOhGiZ3ZRrnejFHgcBm716wFWJVh4UcW/7eJF6EceYEiFKTu0GOFPAKvHZg
	 3qwABcSlEfJ61pTcFImg/3Y/05o8/Bq178xYSr92295DKVkuN16sJYjzDqocl5LW8SP2A
	 vgXpqmc31ljEqipfFi4oucqCqIOz+5FbNl82YBxAasPCVKinBmk3J9ShfieSL7SXZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=FoZUCQyH/8tNcLRGxG+imd3fATKw5QLh0VTlDaZ67yM=;
	b=dzoJ0FE2LF3/x04Ck6Z4n8oyZlMi2vvgwKS2kMDqDA+dbYrwbmpcXlYF5ru8463MyYky
	 aO/VNKkL9+jEDPHi5wAqWKfR6cVg/+UwVAJlVLLPVKoX4KxnKwzI4fmHlmtszToDyqsGo
	 wfry05hDS9Y4TD1p2Hv+x1wmhD40T+JrikhsWuARNc/UYqy+nIQZ6vZ0QfR6w/t56idOD
	 9JuiNkLeo9mu/ncVYZEL0eMii/Bz9ay9pPOu9XBrio9dH9P46MsVN2/2ab2ScnbOXvGpb
	 wguFDXzBtw6hRe2AieKuLF0IYW7dpc9wL6LqaO3Z4o+e2U7SUi15cIT9fl8KvI7QtKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd+ZIZDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB034606A31F;
	Wed, 23 Dec 2026 21:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jd+ZIZDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F861F000D9;
	Wed, 23 Dec 2026 21:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059840;
	bh=FoZUCQyH/8tNcLRGxG+imd3fATKw5QLh0VTlDaZ67yM=;
	h=Date:From:To:Cc:Subject;
	b=jd+ZIZDtqrVTkNmjpuBNRsLOBagKCei8R6UIC/FF0p23Qkm9jseoO/7ejAxgIVeJE
	 u30T6lgw1KDwXycTU/vbpyKZiyzuEQS4JpmCZ51dF1a1fc9gGkz62aUSXbOAfkV3ua
	 +OhWUAE9B+4X0mwgmOyRSNwDc3Djs9yHsLKrTlZiZiAXJbqB1GVP4uqLBnt4dBSRHg
	 iIwI1kXr0gZfwz1TcR4fga67Kg51mRpvULasb8ysZJD8uKUdDkziyin/6CW+PKMchJ
	 ARkitBjfrBPRllE4CfBJD9TvoABOrSGckdEeuHn4STVwmiew4UXtTyEco5G/3LFCHm
	 0xtW+GXS/wphw==
Date: Wed, 23 Dec 2026 15:03:58 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	David Matlack <dmatlack@google.com>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Arnd Bergmann <arnd@arndb.de>, Niklas Cassel <cassel@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [GIT PULL] PCI changes for v7.5
Message-ID: <20261223210358.GA4064065@bhelgaas>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git tags/pci-v7.5-changes

for you to fetch changes up to 071015ee3d5a98e7b89bbce76b6c5fc854d38f43:

  Merge branch 'pci/misc' (2026-12-22 13:19:08 -0600)


You should see a few conflicts:

  arch/arm/kernel/bios32.c
    upstream 316c5d0daac1 ("ARM: orion5x: fold plat-orion/pcie.c and hw_pci into pci.c")
             e6f3817ff3ca ("ARM: remove footbridge")
    vs PCI   06223e1167f7 ("PCI: Honor alignment overrides")
             cbb9cc4fee91 ("PCI: Add pci_bus_size_and_assign_resources()")

    N.B. 316c5d0daac1 moved pci_common_init_dev() to
    arch/arm/mach-orion5x/pci.c and renamed it to pci_common_init()

  drivers/pci/probe.c
    upstream 0320b7579974 ("PCI: liveupdate: Track incoming preserved PCI devices")
    vs PCI   a9bc2749955f ("PCI: Free device name when pci_setup_device() fails")

    N.B. I think the linux-next resolution of this conflict
    (https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/pci/probe.c?id=next-20261221#n2037)
    is incorrect and the "free_name:" error path of pci_setup_device()
    should be ordered as:

      pci_liveupdate_cleanup_device(dev);
      kfree_const(dev->dev.kobj.name);
      pci_release_of_node(dev);

  drivers/pci/controller/dwc/pcie-dw-rockchip.c
    upstream 8e6f678dfd09 ("PCI: dw-rockchip: Clear stale link down interrupt before unmasking it")
    vs PCI   8e00bdba9fa8 ("PCI: dw-rockchip: Add helper function for DLL interrupts")
             8fa466bde077 ("PCI: dw-rockchip: Add helper function for controller mode")
             049fafded746 ("PCI: dw-rockchip: Add helper function for enhanced LTSSM control mode")

  drivers/pci/controller/dwc/pcie-qcom.c
    upstream 4dd10fbbeb9c ("treewide: Convert devm_kmalloc() family to the devm_kmalloc_obj() family")
    vs PCI   9cd19641fadf ("PCI: qcom: Implement shutdown() callback")

My resolution of these conflicts is at
https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/tree/?h=v7.5-merge

----------------------------------------------------------------

Enumeration:

  - Lower the entire hierarchy's Max_Payload_Size to match a device's
    Max_Payload_Size Supported (including below switches and across
    multi-function devices) to prevent Malformed TLPs, and drop Meson's
    unsafe driver-specific MPS setup (Hans Zhang)

  - Configure Root Port Max_Payload_Size after scanning its hierarchy so it
    can be raised when supported, and limit Max_Read_Request_Size (updating
    saved state) when a newly added device cannot match an immutable
    upstream MPS (Niklas Cassel)

  - Move CardBus device setup and quirks behind CONFIG_CARDBUS to
    setup-cardbus.c, detect CardBus bridges by Header Type rather than
    Class Code to avoid misidentifying other devices (Ilpo Järvinen)

  - Avoid pointless config space reads to disconnected devices when
    searching for extended capabilities (Anthony Pighin)

Resource management:

  - Serialize bridge window sizing and resource assignment via
    pci_bus_size_and_assign_resources() and hold pci_bus_sem across entry
    points so concurrent device removals cannot race with assignment (Ilpo
    Järvinen)

  - Avoid 64-bit alignment truncation and zero-alignment undefined behavior
    (e.g., for disabled BARs larger than 4 GB on 32-bit kernels) by adding
    64-bit roundup/rounddown_pow_of_two_u64() helpers, using __ffs64(), and
    skipping disabled BARs during sizing and assignment (Ilpo Järvinen)

  - Fix bridge window shrinking and available-space distribution bugs:
    avoid a NULL dereference when shrinking a window without optional size,
    compute available-space start accurately to prevent gaps, and align
    window ends properly when shrinking after BAR removal (Ilpo Järvinen)

  - Restore the original range when reverting firmware-assigned addresses
    outside all bridge windows (Ilpo Järvinen)

  - Remove redundant resource assignment in sysfs, i915, and xe after
    pci_resize_resource(), which already performs the assignment (Ilpo
    Järvinen)

  - Honor 'pci=resource_alignment=' overrides without unwanted remainder
    movement (Ilpo Järvinen)

  - Reject negative alignment orders in 'pci=resource_alignment=', which
    otherwise lead to resource assignment failures (Shao Mingyin)

Error handling:

  - Enable baseline PCIe Device Control error reporting (Correctable,
    Non-Fatal, and Fatal) on all PCIe devices, since they all support it
    even without AER (Lukas Wunner)

  - Clear error status bits selectively so errors aren't cleared before
    being handled, and avoid leaving stale error status bits behind when
    error recovery fails (Lukas Wunner)

  - Avoid a NULL pointer dereference when searching for an Error Source
    below a bridge with no secondary bus number, and log clearly invalid
    Error Source IDs as 'invalid source' (Lukas Wunner)

  - Report sysfs AER ratelimiting intervals in milliseconds instead of
    jiffies, clamp negative burst values to zero, and hide the 'aer'
    directory on devices without AER (Yazen Ghannam)

  - Fix the 'aer_mask_override' kernel parameter so aer_inject can inject
    masked errors (Priyank Rathod)

  - Reinstate DPC support on AER-incapable ports (such as when
    'pcie_ports=dpc-native' is used) and guard against accessing a
    non-existent AER capability (Lukas Wunner)

  - Decouple DPC and EDR from requiring AER: build EDR whenever DPC is
    enabled on ACPI platforms, stop requiring AER to bind the DPC service,
    and bind DPC directly from host_bridge->native_dpc while still
    requesting DPC control only alongside AER (Kuppuswamy Sathyanarayanan)

Power management:

  - Work around a Catlow Lake erratum by resuming Root Ports on PME even
    when PME Status is clear (Kuppuswamy Sathyanarayanan)

  - Reject invalid PMCSR reads when checking PME status to avoid spurious
    PME events and runtime resumes (Xianhu Tan)

  - Avoid runtime D3 on AMD gfx v12 PCIe switch upstream ports, which
    cannot return to L0 fast enough when exiting L1 and can hang the system
    (Yifan Zhang)

Reset:

  - Support 'bus' reset of devices on a Hyper-V guest root bus via the host
    bridge .reset_root_port() interface (Hamza Mahfooz)

  - Avoid blocking bridge config accesses while waiting for the device lock
    during reset so user config accesses don't hang indefinitely in D state
    (Ionut Nechita)

  - Lock the upstream bridge only when a reset actually needs it so
    simultaneous resets of multiple VFs don't fail (Samiullah Khawaja)

Peer-to-peer DMA:

  - Enable P2PDMA in VMware and Hyper-V guests on Intel Xeon server CPUs
    (Skylake-SP through Diamond Rapids) by matching CPUs when passthrough
    guests have no host bridge device to match against the allowlist (Pavel
    Popov)

  - Derive P2PDMA routing from directional ACS controls at path divergence
    (Request Redirect, Completion Redirect, and Egress Control) and cache
    per-TLP-class routing answers so asymmetric fabrics do not needlessly
    force peer traffic through the host bridge (Leon Romanovsky)

  - Support TLP-class-specific routing: route Relaxed Ordering completions
    directly when allowed, consult ACS Direct Translated P2P so ATS clients
    can route directly even with Request Redirect or Egress Control set,
    and reject Translated requests blocked by ACS Translation Blocking
    (Leon Romanovsky)

  - Add pcim_p2pdma_set_ats_per_mapping() so ATS-enabled clients evaluate
    the ATS path and never receive direct bus addresses across Translation
    Blocking, honor non-root bridge ACS redirection quirks for devices
    lacking an ACS capability, and reject unreadable or all-ones ACS reads
    so unknown state cannot prove isolation (Leon Romanovsky)

  - Add debug-level ACS routing diagnostics, KUnit tests for routing
    decisions, fabricated topologies, and ACS isolation checks, and
    documentation of TLP-sensitive ACS routing rules and outcomes (Leon
    Romanovsky)

Sysfs:

  - Avoid user config space reads to disconnected devices and use user
    config accessors for bus numbers, link capabilities/status, and serial
    numbers so they don't race with device resets (Matthew Wood)

Endpoint framework:

  - Cancel the delayed NTB command handler synchronously during configfs
    unbind to prevent use-after-free of unmapped register space (Chengyu
    Liu)

  - Protect endpoint controller bind and unbind paths with locks so
    concurrent configfs binds cannot corrupt the endpoint function list
    (Ziheng Wei)

  - Prevent 32-bit overflow when allocating the NTB scratchpad BAR from
    configfs and guard NTB unbind against NULL dereferences and
    double-frees on partial or duplicate unbinds (Lee Jones)

  - Set .owner on cadence, designware, rcar, and rockchip pci_epc_ops so
    controller modules stay pinned while referenced (Ian Rogers)

Native host controller core:

  - Check all downstream devices for PME-from-D3cold support instead of
    aborting on the first device not in D3hot, so wakeup-capable endpoints
    aren't missed during shutdown (Krishna Chaitanya Chundru)

Apple PCIe controller driver:

  - Request PERST# GPIO as asserted initially to avoid extra deassertion
    that breaks Aquantia AQC113 10GbE link training (Janne Grunau)

Broadcom iProc PCIe controller driver:

  - Skip platform driver probing for BCMA-attached controllers to untangle
    platform vs. BCMA probe paths (Semih Baskan)

  - Rework the MSI handler so it yields to other handlers instead of
    hogging the CPU and causing RCU stalls (Eugen Hristev)

Cadence PCIe controller driver:

  - Disable Completion Timeout on Sophgo SG2042 so slow reads (>400 ms)
    from AMD Radeon RX 6400 cards don't time out (Han Gao)

Freescale i.MX6 PCIe controller driver:

  - Enable L1SS support when CLKREQ# is supported, and avoid kernel oopses
    on user-mode external aborts triggered by PCIe errors (Richard Zhu)

Freescale Layerscape PCIe controller driver:

  - Revert to DesignWare's default error response (returning ~0 data
    instead of asserting AXI SLVERR/DECERR) to avoid asynchronous SError
    kernel panics when non-posted requests fail (Jeff Barnes)

  - Run the Endpoint link-event handler in a threaded IRQ because it cannot
    safely execute in atomic context (Hans Zhang)

Intel VMD host bridge driver:

  - Add support for the second root bus exposed under VMD starting with
    Intel Arrow Lake (Szymon Durawa)

MediaTek PCIe Gen3 controller driver:

  - Invert link-speed comparison to honor DT 'max-link-speed' (Yanghan Ye)

Mobiveil PCIe controller driver:

  - Allow probing without DT MSI description so INTx-only devices still
    work (Vishal Satle)

NVIDIA Tegra194 PCIe controller driver:

  - Fix probe, remove, reset, clock, and Endpoint suspend/IRQ reliability
    issues: propagate refclk-select GPIO and core-reset errors, prevent
    system suspend racing with Endpoint PERST#, avoid spurious BPMP PLL-off
    calls, clean up on remove even when the link is down, enable the core
    monitor clock only after link setup to avoid false faults, and reject
    invalid MSI IRQ 0 (Manikanta Maddireddy)

  - Program 16 GT/s and L1SS only when advertised by the controller, and
    disable Tegra234 Endpoint L1.2 advertising even without CONFIG_PCIEASPM
    because exiting L1.2 can drop the link (Manikanta Maddireddy)

Qualcomm PCIe controller driver:

  - Add support for the Nord PCIe controller, including clock-gating and
    DRS interrupt workarounds (Krishna Chaitanya Chundru, Shawn Guo)

  - Add QCS8300 DT support, set initial interconnect bandwidth before
    enabling clocks so clocks don't stay stuck off, and skip an unnecessary
    ASPM walk on resume before devices have resumed (Krishna Chaitanya
    Chundru)

  - Implement .shutdown() to mask chained MSIs and bring down the link
    cleanly so in-flight endpoint traffic doesn't trigger SMMU faults or
    NoC protocol errors when power is cut (Manivannan Sadhasivam)

  - Implement .freeze_noirq() to force the link into L2 and power down
    during hibernation so resume doesn't reset on uninitialized DBI reads
    (Birk Skyum)

Renesas RZ/G3S PCIe controller driver:

  - Fix probe, suspend, and IRQ reliability bugs: track suspend state to
    keep resource refcounts balanced, enable clocks before deasserting
    reset per hardware spec, rely on genpd callbacks instead of runtime PM
    in noirq paths, initialize the IRQ domain before registering handlers,
    and avoid RMW clears on RW1C registers (Claudiu Beznea)

Rockchip PCIe controller driver:

  - Enable asynchronous probing so link training on an empty slot doesn't
    stall other drivers such as UHS-I/SD 1.8 V tuning (Igor Velkov)

Rockchip DesignWare PCIe controller driver:

  - Add system suspend/resume and PME_Turn_Off support (Sebastian Reichel)

  - Enable INTx affinity support (Shawn Lin)

  - Document 'vpcie3v3-supply' DT property for endpoints (Rob Herring)

SpacemiT K1 PCIe controller driver:

  - Ignore PERST# input in RC mode so asserting PERST# to reset an endpoint
    doesn't also reset the Root Complex (Encrow Thorne)

  - Request link speed changes after link-up because the earlier DWC core
    attempt does not take effect on K1 (Frédéric Mahé)

STMicroelectronics STM32MP25 PCIe controller driver:

  - Reserve an ATU window for PME_Turn_Off and skip polling L23 Ready since
    STM32 cannot read LTSSM state after PME_Turn_Off (Christian Bruel)

Synopsys DesignWare PCIe controller driver:

  - Skip outbound MEM iATU programming for identity mappings (which need no
    translation), removing the UltraRISC-specific bypass flag (Xincheng Ji)

  - Skip programming empty CFG1 iATU windows on two-bus ECAM ranges so
    dw_pcie_host_init() doesn't fail with -EINVAL (Felipe Infante de
    Castro)

  - Allow glue drivers to force L2 entry on shutdown/reboot even with
    downstream devices in D0 (Krishna Chaitanya Chundru)

  - Skip dw_pcie_suspend_noirq() when already suspended to avoid DBI
    accesses and SErrors after a failed resume (Manivannan Sadhasivam)

  - Fail system suspend if a glue driver's PME_Turn_Off handshake fails
    (Shawn Lin)

TI J721E PCIe driver:

  - Propagate syscon lookup errors instead of dereferencing an error
    pointer as a regmap and oopsing (Anton Protopopov)

MicroSemi Switchtec management driver:

  - Add Gen6 switch Device IDs to the DMA engine driver and NTB DMA alias
    quirk (Logan Gunthorpe)

Miscellaneous:

  - Track PTM enable count accurately so failures don't leave PTM stuck
    enabled or disabled (Li Yifan)

  - Serialize VGA arbiter per-file resource counters and target updates to
    prevent counter underflows and RCU stalls on close (Zhao Gongyi)

  - Add Realtek 8126 to the VPD denylist because its VPD contains invalid
    data (Hans Zhang)
----------------------------------------------------------------
Abhishek Kumar (1):
      PCI/pwrctrl: tc9563: Enable 8 GT/s equalization fine-tuning

Alex Elder (4):
      PCI: of: Avoid allocations in of_pci_prop_compatible()
      PCI: of: Drop the reg_num argument to of_pci_set_address()
      PCI: of: Don't zero flags in of_pci_get_addr_flags()
      PCI: of: Warn on invalid 'pci' or 'pciex' usage

Anthony Pighin (1):
      PCI: Don't read config space of disconnected devices in ext cap search

Anton Protopopov (1):
      PCI: j721e: Check the error of the ACSPCIE syscon lookup

Birk Skyum (1):
      PCI: qcom: Power the controller down when hibernating

Bjorn Helgaas (48):
      PCI: Rename whitelist -> allowlist, blacklist -> denylist
      PCI/ASPM: Rename pcie_aspm_sanity_check() to pcie_allow_aspm()
      Merge branch 'pci/aer'
      Merge branch 'pci/aspm'
      Merge branch 'pci/cardbus'
      Merge branch 'pci/enumeration'
      Merge branch 'pci/hotplug'
      Merge branch 'pci/of'
      Merge branch 'pci/p2pdma'
      Merge branch 'pci/pm'
      Merge branch 'pci/ptm'
      Merge branch 'pci/pwrctrl'
      Merge branch 'pci/reset'
      Merge branch 'pci/resource'
      Merge branch 'pci/sysfs'
      Merge branch 'pci/vga'
      Merge branch 'pci/virtualization'
      Merge branch 'pci/switchtec'
      Merge branch 'pci/endpoint'
      Merge branch 'pci/controller/altera'
      Merge branch 'pci/controller/apple'
      Merge branch 'pci/controller/aspeed'
      Merge branch 'pci/controller/cadence'
      Merge branch 'pci/controller/dwc'
      Merge branch 'pci/controller/dwc-fu740'
      Merge branch 'pci/controller/dwc-histb'
      Merge branch 'pci/controller/dwc-imx6'
      Merge branch 'pci/controller/dwc-keembay'
      Merge branch 'pci/controller/dwc-keystone'
      Merge branch 'pci/controller/dwc-layerscape'
      Merge branch 'pci/controller/dwc-qcom'
      Merge branch 'pci/controller/dwc-rcar-gen4'
      Merge branch 'pci/controller/dwc-rockchip'
      Merge branch 'pci/controller/dwc-spacemit'
      Merge branch 'pci/controller/dwc-stm32'
      Merge branch 'pci/controller/hv'
      Merge branch 'pci/controller/iproc'
      Merge branch 'pci/controller/mediatek'
      Merge branch 'pci/controller/mediatek-gen3'
      Merge branch 'pci/controller/microchip'
      Merge branch 'pci/controller/mobiveil'
      Merge branch 'pci/controller/mt7621'
      Merge branch 'pci/controller/rockchip'
      Merge branch 'pci/controller/rcar-host'
      Merge branch 'pci/controller/rzg3s-host'
      Merge branch 'pci/controller/vmd'
      Merge branch 'pci/controller/misc'
      Merge branch 'pci/misc'

Chengyu Liu (1):
      PCI: endpoint: pci-epf-ntb: Cancel cmd_handler synchronously on cleanup

Christian Bruel (2):
      PCI: stm32: Add ATU reservation for PME_Turn_Off
      PCI: stm32: Skip polling L23 Ready after PME_Turn_Off broadcast

Claudiu Beznea (6):
      PCI: rzg3s-host: Track the controller suspend state
      PCI: rzg3s-host: Follow hardware manual clock/reset initialization order
      PCI: rzg3s-host: Fix runtime PM handling in the NOIRQ suspend/resume phase
      PCI: rzg3s-host: Create the INTx IRQ domain before setting the chained handlers
      PCI: rzg3s-host: Initialize the IRQ domains after the IRQs are masked
      PCI: rzg3s-host: Drop read-modify-write approach for the R/W1C registers

Diederik de Haas (1):
      PCI: dw-rockchip: Remove redundant dev_err()

Encrow Thorne (1):
      PCI: spacemit: Ignore PERST# input in RC mode on K1

Eugen Hristev (1):
      PCI: iproc-msi: Rework the MSI handler to not hog the CPU

Felipe Infante de Castro (1):
      PCI: dwc: Skip the empty CFG1 window for a two-bus ECAM range

Felix Gu (1):
      PCI/pwrctrl: generic: Fix leak on clock error path

Frank Li (4):
      PCI: endpoint: Replace chan->device->dev with dmaengine_get_provider_device()
      PCI: epf-mhi: Use dmaengine_desc_set_callback()
      PCI: endpoint: pci-epf-test: Use dmaengine_desc_set_callback()
      PCI: endpoint: pci-epf-test: Use dmaengine_has_cap() instead of dma_has_cap()

Frédéric Mahé (1):
      PCI: spacemit-k1: Request the link speed change once the link is up

Fuad Tabba (2):
      PCI: rcar-gen4: Fix device_node leak in rcar_gen4_pcie_host_msi_addr()
      PCI: iproc: Use __free(device_node) in iproc_pcie_msi_enable()

Gokulkrishna Sekar (1):
      PCI: Correct PCIe port type field encoding

Guangshuo Li (2):
      PCI: keembay: Fix potential stale MSI handler on probe failure
      PCI: rockchip-dw: Fix potential stale INTx handler on probe failure

Hamza Mahfooz (2):
      PCI: Use reset_root_port() for bus reset of devices on a root bus
      PCI: hv: Add vPCI device reset support

Han Gao (2):
      PCI: cadence: Add flag to disable the Completion Timeout on Root Ports
      PCI: sg2042: Disable the Completion Timeout on Sophgo SG2042 Root Ports

Hans Zhang (27):
      PCI: dwc: Add pcie_cap field and caching helper
      PCI: dwc: Use cached PCIe capability offset in core
      PCI: dwc: imx6: Use cached PCIe capability offset
      PCI: dwc: layerscape-ep: Use cached PCIe capability offset
      PCI: dwc: meson: Use cached PCIe capability offset
      PCI: dwc: rockchip: Use cached PCIe capability offset
      PCI: dwc: eswin: Use cached PCIe capability offset
      PCI: dwc: fu740: Use cached PCIe capability offset
      PCI: dwc: intel-gw: Use cached PCIe capability offset
      PCI: dwc: qcom-ep: Use cached PCIe capability offset
      PCI: dwc: qcom: Use cached PCIe capability offset
      PCI: dwc: sophgo: Use cached PCIe capability offset
      PCI: dwc: spacemit-k1: Use cached PCIe capability offset
      PCI: dwc: spear13xx: Use cached PCIe capability offset
      PCI: dwc: tegra194: Use cached PCIe capability offset
      PCI: dwc: ultrarisc: Use cached PCIe capability offset
      PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
      PCI: Match the hierarchy's MPS to a device's MPSS as necessary
      PCI/VPD: Add Realtek 8126 to VPD denylist
      PCI: Use pcie_get_link_speed() in pci.c
      PCI: layerscape-ep: Use threaded IRQ for PME event handler
      PCI: Convert remaining core pcie_link_speed[] users
      PCI: tegra264: Use pcie_get_link_speed()
      PCI: mediatek: Use pcie_get_link_speed()
      PCI: Make pcie_link_speed[] private to probe.c
      PCI: meson: Remove dangerous MPS configuration
      PCI: meson: Rename meson_size_to_payload() to meson_size_to_mrrs()

Hongyan Xu (1):
      PCI: apple: Prevent module unloading without IRQ teardown

Ian Rogers (2):
      PCI: cadence: Set .owner = THIS_MODULE in cdns_pcie_epc_ops
      PCI: endpoint: Set .owner = THIS_MODULE in remaining pci_epc_ops

Igor Velkov (1):
      PCI: rockchip-host: Enable async probe by default

Ilpo Järvinen (41):
      PCI/sysfs: Remove resource assignment after BAR resize
      drm/xe: Remove driver side resource assignment after BAR resize
      drm/i915: Remove driver side resource assignment after BAR resize
      PCI: Fix NULL dereference when shrinking window without optional size
      PCI: Fix start of available space for the next bridge during distribution
      PCI: Honor window granularity during resource distribution
      PCI: Free device name when pci_setup_device() fails
      PCI: Use Header Type to detect CardBus bridges in pci_resource_alignment()
      PCI: Fix off-by-one in CardBus resource names
      PCI: Move pci_read_bases() wrapper with BUILD_BUG_ON() to pci.h
      mmc: sdricoh_cs: Depend on CARDBUS
      PCI: Add pci_bus_size_and_assign_resources()
      alpha/PCI: Convert to pci_bus_size_and_assign_resources()
      PCI: Use guard() for pci_bus_sem in pci_do_resource_release_and_resize()
      PCI: Add pci_assign_unassigned_slot_resources()
      PCI: acpiphp: Use pci_assign_unassigned_slot_resources()
      PCI: Hold pci_bus_sem across sizing and assignment entrypoints
      PCI: Make pci_find_host_bridge() take a const bus
      PCI: Serialize bridge window sizing and resource assignment
      PCI: Make internal sizing and assignment functions static
      EDAC/i82875p: Convert to pci_assign_unassigned_bus_resources()
      platform/x86: asus-wmi: Convert to pci_assign_unassigned_bus_resources()
      platform/x86: eeepc-laptop: Convert to pci_assign_unassigned_bus_resources()
      parisc/PCI: Convert to pci_assign_unassigned_bus_resources()
      PCI: octep_hp: Convert to pci_assign_unassigned_bus_resources()
      PCI: ftpci100: Convert to pci_assign_unassigned_bus_resources()
      PCI: hv: Convert to pci_assign_unassigned_bus_resources()
      resource: Mark free space assigned
      parisc/PCI: Clean up resource debug print & use dynamic debug
      PCI: Don't size or assign disabled BARs
      PCI: Use __ffs64() for resource_size_t typed align
      pcmcia: yenta_socket: Always select CARDBUS
      PCI: Move CardBus device setup to setup-cardbus.c
      PCI: Move CardBus legacy mode quirk to setup-cardbus.c
      PCI: Move Ricoh RL5C476 MMC quirk to setup-cardbus.c
      PCI: Move CardBus resource names to setup-cardbus.c
      PCI: Prevent zero align from reaching __ffs64()
      linux/log2.h: Add 64-bit roundup/down_pow_of_two_u64() variants
      PCI: Derive aligns[] array size in a define
      PCI: Honor alignment overrides
      PCI: Restore resource when firmware address is outside bridge windows

Ionut Nechita (1):
      PCI: Don't block bridge config access while waiting for the device lock

Jacky Chou (1):
      PCI: aspeed: Drop PROBE_PREFER_ASYNCHRONOUS to fix PHY module loading issue

Janne Grunau (1):
      PCI: apple: Avoid PERST# deassertion through gpiod initialization

Jayaraj Devaraj (2):
      PCI: fu740: Disable pcie_aux clock if reset deassert fails
      PCI: fu740: Check return value of clk_prepare_enable()

Jeff Barnes (1):
      Revert "PCI: layerscape: Change default error response behavior"

Jiawen Liu (1):
      PCI: microchip: handle clock cleanup registration failures

Joshua Machauer (1):
      PCI: Skip the CXL state update for a VF

Krishna Chaitanya Chundru (8):
      dt-bindings: PCI: qcom,pcie-sa8775p: Add Nord PCIe controller compatible
      PCI: qcom: Add Nord PCIe controller support
      PCI: qcom: Skip ASPM enablement walk on resume
      dt-bindings: PCI: qcom-ep: Add QCS8300 compatible
      PCI: qcom-ep: Set initial interconnect bandwidth before enabling clocks
      PCI: host-common: Fix early bus-walk exit in d3cold_possible()
      PCI: dwc: Force L2 link entry on shutdown/reboot without D3cold check
      PCI: dwc: Add dw_pcie_mask_msi() to mask chained MSI without freeing domain

Kuppuswamy Sathyanarayanan (5):
      PCI/EDR: Build EDR whenever DPC is enabled on ACPI
      PCI/portdrv: Don't require AER to bind DPC service
      PCI/ACPI: Request DPC control only together with AER control
      PCI/portdrv: Bind DPC service based on host_bridge->native_dpc
      PCI/PME: Resume Catlow Lake Root Ports on PME with PME Status clear

Lee Jones (7):
      PCI: hv: Pass hwirq to hv_pci_vec_irq_free() and unwind parent IRQ on error
      PCI: mediatek: Tear down port IRQs and domains on probe failure
      PCI: endpoint: pci-epf-vntb: Prevent integer overflow in scratchpad BAR allocation
      PCI: endpoint: pci-epf-ntb: Guard epf_ntb_unbind() against partial or duplicate unbinds
      PCI: apple: Remove MSI parent IRQ domain on probe failure or removal
      PCI: dwc: Synchronize in-flight MSI handlers after clearing chained handlers
      PCI: vmd: Free MSI-X IRQs before cleaning up SRCU in vmd_remove()

Leon Romanovsky (19):
      PCI/P2PDMA: Honor device-specific ACS redirection
      PCI/P2PDMA: Document the TLP attribute assumptions
      PCI/P2PDMA: Derive routing from directional ACS controls
      PCI: Reject unreadable ACS controls in isolation checks
      PCI/P2PDMA: Evaluate ACS controls at the path divergence
      PCI/P2PDMA: Document directional ACS routing
      PCI/P2PDMA: Collect the path's ACS controls before deciding
      PCI/P2PDMA: Answer routing per TLP class
      PCI/P2PDMA: Route Relaxed Ordering Completions directly
      PCI/P2PDMA: Reject Translated Requests blocked by Translation Blocking
      PCI/P2PDMA: Route Translated Requests under Direct Translated P2P
      PCI/P2PDMA: Log detailed ACS routing diagnostics
      PCI/P2PDMA: Add KUnit tests for the ACS routing decisions
      PCI/P2PDMA: Test the ACS P2P routing walk
      PCI: Add KUnit coverage for ACS isolation checks
      PCI/P2PDMA: Document TLP-class routing
      PCI/P2PDMA: Let a client declare that it selects ATS per mapping
      PCI/P2PDMA: Evaluate the ATS path for clients with ATS enabled
      PCI/P2PDMA: Test the routing of clients with ATS enabled

Li Yifan (1):
      PCI/PTM: Keep ptm_enable_cnt balanced when pci_enable_ptm() fails

Logan Gunthorpe (2):
      dmaengine: switchtec-dma: Add Gen6 secure device IDs
      PCI: switchtec: Add Gen6 switches to NTB DMA alias quirk

Lukas Wunner (8):
      PCI/AER: Avoid NULL pointer deref on search for Error Source
      PCI/AER: Check validity of Error Source ID register
      PCI/DPC: Avoid access to non-existent AER capability
      PCI/DPC: Reinstate support for AER-incapable ports
      PCI/ERR: Clear error status bits more selectively
      PCI/AER: Drop AER native check from handles_cxl_errors()
      PCI/AER: Move AER capability check out of pcie_aer_is_native()
      PCI/AER: Enable baseline capability error reporting

Manikanta Maddireddy (12):
      PCI: tegra194: Use FIELD_*() for register fields
      PCI: dwc: Consolidate RAS-DES event counter fields
      PCI: tegra194: Propagate REFCLK select GPIO errors
      PCI: tegra194: Check core reset deassertion
      PCI: tegra194: Fix Endpoint PERST# IRQ suspend race
      PCI: tegra194: Do not skip no-link Root Port remove cleanup
      PCI: tegra194: Check for 16 GT/s capability before programming
      PCI: tegra194: Check for L1SS capability before programming
      PCI: tegra194: Always disable Tegra234 Endpoint L1.2
      PCI: tegra194: Guard Endpoint PLL-off error path
      PCI: tegra194: Enable core monitor clock after link setup
      PCI: tegra194: Reject zero MSI interrupt number

Manivannan Sadhasivam (2):
      PCI: qcom: Implement shutdown() callback
      PCI: dwc: Skip suspend if the 'pci->suspended' flag is set

Marek Vasut (2):
      PCI: rcar-host: Validate IO/MEM resource count in DT ranges property
      PCI: rcar-host: Free MSI IRQs on error

Matthew Wood (5):
      PCI: Add disconnected device checks to user config reads
      PCI/sysfs: Use user config accessors for bus number attributes
      PCI: Add pcie_capability_user_read_{word,dword}()
      PCI/sysfs: Use user config accessors for link attributes
      PCI/sysfs: Use user config accessors for serial_number

Mengyuan Lou (1):
      PCI: Add ACS quirk for Wangxun FF6xxx NICs

Michael Kelley (1):
      PCI/ACPI: Remove Hyper-V special case in pcibios_root_bridge_prepare()

Mo Elbadry (1):
      PCI: aspeed: Use fsleep() instead of mdelay() in aspeed_host_reset()

Niklas Cassel (3):
      PCI: Configure Root Port MPS after scanning its hierarchy
      PCI: Limit MRRS of devices that can't match their upstream MPS
      PCI: Update saved MRRS in pcie_set_readrq()

Pavel Popov (3):
      asm-generic: Add <asm-generic/cpu_device_id.h>
      PCI/P2PDMA: Move CONFIG_X86 #ifdef out of cpu_supports_p2pdma()
      PCI/P2PDMA: Allow P2PDMA on Intel Xeon server CPUs

Peng Fan (1):
      PCI: altera-msi: Convert to subsys_platform_driver()

Priyank Rathod (2):
      PCI/AER: Make aer_mask_override effective for injected errors
      Documentation: PCI: Document aer_inject's aer_mask_override parameter

Radu Rendec (1):
      PCI: dwc: Fix extraneous '\n' in dev_info() message

Richard Zhu (2):
      PCI: imx6: Enable L1SS support when supports_clkreq is true
      PCI: imx6: Fix kernel oops on user-mode external aborts

Rob Herring (Arm) (2):
      dt-bindings: PCI: Convert HiSilicon STB PCI host to DT schema
      dt-bindings: PCI: rockchip-dw: Allow endpoint supply

Samiullah Khawaja (1):
      vfio/pci: Only lock the upstream bridge if the reset may need it

Sebastian Reichel (9):
      PCI: dw-rockchip: Fix LTSSM set functions
      PCI: dw-rockchip: Retain vpcie3v3 regulator handle
      PCI: dw-rockchip: Move devm_phy_get() out of rockchip_pcie_phy_init()
      PCI: dw-rockchip: Add helper function for enhanced LTSSM control mode
      PCI: dw-rockchip: Add helper function for controller mode
      PCI: dw-rockchip: Add helper function for DLL interrupts
      PCI: dw-rockchip: Add PME_Turn_Off support
      PCI: dw-rockchip: Set broken L1SS resume flag
      PCI: dw-rockchip: Add system PM support

Semih Baskan (1):
      PCI: iproc: Skip probing platform bus driver for BCMA-attached controllers

Shao Mingyin (1):
      PCI: Reject negative resource alignment order

Shawn Lin (2):
      PCI: dw-rockchip: Enable INTx affinity support
      PCI: dwc: Fail system suspend if driver PME_Turn_Off fails

Sreeraj S Kurup (2):
      PCI: mediatek: Fix integer truncation and handle oversized resources
      PCI: mt7621: Fix reset control leak on PHY initialization failure

Stefan Ghetu (1):
      PCI: imx6: Use dev_err_probe() when parsing Root Port nodes

Szymon Durawa (7):
      PCI: vmd: Add vmd_bus_enumeration() helper function
      PCI: vmd: Add vmd_configure_cfgbar() helper function
      PCI: vmd: Add vmd_configure_membar() and vmd_configure_membar1_membar2()
      PCI: vmd: Add vmd_create_bus()
      PCI: vmd: Replace hardcoded values with enum and defines
      PCI: vmd: Convert bus, busn_start and sysdata to an array
      PCI: vmd: Add support for second rootbus under VMD

Thomas Weißschuh (1):
      PCI: endpoint: Constify struct configfs_attribute pointers

Tian Xuechen (1):
      PCI: hv: Fix potential MMIO leak on bridge window allocation failure

Vishal Satle (1):
      PCI: mobiveil: Drop unnecessary msi-parent check in ls_g4_pcie_probe()

Xianhu Tan (1):
      PCI/PME: Reject invalid PMCSR when checking PME status

Xincheng Ji (1):
      PCI: dwc: Skip MEM outbound iATU setup for identity mappings

Yanghan Ye (1):
      PCI: mediatek-gen3: Fix inverted max-link-speed comparison

Yazen Ghannam (4):
      MAINTAINERS: Add the AER sysfs ABI file to PCI SUBSYSTEM
      PCI/AER: Clamp negative ratelimit burst to zero
      PCI/AER: Report the ratelimit interval in milliseconds
      PCI/AER: Hide the 'aer' sysfs directory on devices without AER

Yifan Zhang (1):
      PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe switch upstream port

Yige Jiang (2):
      PCI: switchtec: Fix PCI device reference leak on probe failure
      PCI: mt7621: Release port reset controls on host registration failure

Yuho Choi (1):
      PCI: rcar: Release temporary device tree node reference

Yuri Zaporozhets (1):
      PCI: dwc: Don't warn when the 32-bit MSI address allocation fails

Yury Murashka (1):
      PCI/ERR: Avoid stale error status bits on recovery failure

Zhao Feng (2):
      PCI: j721e: Fix OF node reference leaks in syscon phandle parsing
      PCI: keystone: Fix OF node leaks in syscon phandle parsing

Zhao Gongyi (1):
      PCI/VGA: Serialize per-file resource counters and target publication

Ziheng Wei (1):
      PCI: endpoint: Check epf->epc and epf->sec_epc under locks in pci_epc_add_epf()

xujiahao (1):
      PCI: octep: Size the interrupt name buffer for the full format range

 .../ABI/testing/sysfs-bus-pci-devices-aer          |   43 +-
 Documentation/PCI/pcieaer-howto.rst                |   32 +-
 Documentation/admin-guide/kernel-parameters.txt    |   11 +-
 .../bindings/pci/hisilicon,hi3798cv200-pcie.yaml   |  134 ++
 .../bindings/pci/hisilicon-histb-pcie.txt          |   69 -
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      |    4 +
 .../devicetree/bindings/pci/qcom,pcie-sa8775p.yaml |    1 +
 .../bindings/pci/rockchip-dw-pcie-ep.yaml          |    2 +
 .../bindings/pci/snps,dw-pcie-common.yaml          |   10 +-
 .../devicetree/bindings/pci/snps,dw-pcie.yaml      |    6 +-
 Documentation/driver-api/pci/p2pdma.rst            |  106 ++
 Documentation/virt/hyperv/vpci.rst                 |    2 +-
 MAINTAINERS                                        |    3 +-
 arch/alpha/kernel/pci.c                            |    3 +-
 arch/alpha/kernel/sys_nautilus.c                   |    2 +-
 arch/arm/kernel/bios32.c                           |   10 +-
 arch/m68k/coldfire/pci.c                           |    3 +-
 arch/m68k/kernel/pcibios.c                         |    4 +-
 arch/mips/pci/pci-generic.c                        |    5 +-
 arch/mips/pci/pci-legacy.c                         |   10 +-
 arch/parisc/kernel/pci.c                           |   20 +-
 arch/powerpc/kernel/pci-common.c                   |    5 +-
 arch/sh/drivers/pci/pci.c                          |    8 +-
 arch/x86/pci/fixup.c                               |   46 +
 arch/x86/pci/i386.c                                |    5 +-
 arch/xtensa/kernel/pci.c                           |    5 +-
 drivers/acpi/pci_root.c                            |   19 +-
 drivers/char/agp/intel-gtt.c                       |    5 +-
 drivers/dma/switchtec_dma.c                        |    4 +
 drivers/edac/i82875p_edac.c                        |    2 +-
 drivers/gpu/drm/i915/gt/intel_region_lmem.c        |    1 -
 drivers/gpu/drm/i915/i915_gmch.c                   |    5 +-
 drivers/gpu/drm/xe/xe_pci_rebar.c                  |    2 -
 drivers/mmc/host/Kconfig                           |    2 +-
 drivers/parisc/dino.c                              |    2 +-
 drivers/parisc/lba_pci.c                           |    7 +-
 drivers/pci/Kconfig                                |   15 +
 drivers/pci/Makefile                               |    1 +
 drivers/pci/access.c                               |   57 +-
 drivers/pci/bus.c                                  |    1 +
 drivers/pci/controller/cadence/pci-j721e.c         |   29 +-
 drivers/pci/controller/cadence/pcie-cadence-ep.c   |    1 +
 drivers/pci/controller/cadence/pcie-cadence-host.c |    8 +
 drivers/pci/controller/cadence/pcie-cadence.h      |    2 +
 drivers/pci/controller/cadence/pcie-sg2042.c       |    1 +
 drivers/pci/controller/dwc/pci-imx6.c              |   40 +-
 drivers/pci/controller/dwc/pci-keystone.c          |   12 +-
 drivers/pci/controller/dwc/pci-layerscape-ep.c     |   10 +-
 drivers/pci/controller/dwc/pci-layerscape.c        |   32 +-
 drivers/pci/controller/dwc/pci-meson.c             |   29 +-
 .../pci/controller/dwc/pcie-designware-debugfs.c   |   41 +-
 drivers/pci/controller/dwc/pcie-designware-ep.c    |    4 +-
 drivers/pci/controller/dwc/pcie-designware-host.c  |   69 +-
 drivers/pci/controller/dwc/pcie-designware.c       |   10 +-
 drivers/pci/controller/dwc/pcie-designware.h       |   53 +-
 drivers/pci/controller/dwc/pcie-dw-rockchip.c      |  308 ++++-
 drivers/pci/controller/dwc/pcie-eswin.c            |    8 +-
 drivers/pci/controller/dwc/pcie-fu740.c            |    9 +-
 drivers/pci/controller/dwc/pcie-intel-gw.c         |    2 +-
 drivers/pci/controller/dwc/pcie-keembay.c          |   28 +-
 drivers/pci/controller/dwc/pcie-nxp-s32g.c         |    2 +-
 drivers/pci/controller/dwc/pcie-qcom-ep.c          |   47 +-
 drivers/pci/controller/dwc/pcie-qcom.c             |  110 +-
 drivers/pci/controller/dwc/pcie-rcar-gen4.c        |    4 +-
 drivers/pci/controller/dwc/pcie-sophgo.c           |    5 +-
 drivers/pci/controller/dwc/pcie-spacemit-k1.c      |   58 +-
 drivers/pci/controller/dwc/pcie-spear13xx.c        |    2 +-
 drivers/pci/controller/dwc/pcie-stm32.c            |    5 +-
 drivers/pci/controller/dwc/pcie-tegra194.c         |  376 +++---
 drivers/pci/controller/dwc/pcie-ultrarisc.c        |   13 +-
 .../pci/controller/mobiveil/pcie-layerscape-gen4.c |    6 -
 drivers/pci/controller/pci-ftpci100.c              |    2 +-
 drivers/pci/controller/pci-host-common.c           |   13 +-
 drivers/pci/controller/pci-hyperv.c                |   80 +-
 drivers/pci/controller/pcie-altera-msi.c           |   13 +-
 drivers/pci/controller/pcie-apple.c                |   17 +-
 drivers/pci/controller/pcie-aspeed.c               |    4 +-
 drivers/pci/controller/pcie-iproc-msi.c            |   61 +-
 drivers/pci/controller/pcie-iproc-platform.c       |    3 +
 drivers/pci/controller/pcie-iproc.c                |   10 +-
 drivers/pci/controller/pcie-mediatek-gen3.c        |    2 +-
 drivers/pci/controller/pcie-mediatek.c             |   66 +-
 drivers/pci/controller/pcie-mt7621.c               |    7 +-
 drivers/pci/controller/pcie-rcar-ep.c              |    2 +
 drivers/pci/controller/pcie-rcar-host.c            |   28 +-
 drivers/pci/controller/pcie-rockchip-ep.c          |    2 +
 drivers/pci/controller/pcie-rockchip-host.c        |    1 +
 drivers/pci/controller/pcie-rzg3s-host.c           |  122 +-
 drivers/pci/controller/pcie-tegra264.c             |    6 +-
 drivers/pci/controller/plda/pcie-microchip-host.c  |    4 +-
 drivers/pci/controller/vmd.c                       |  749 +++++++++--
 drivers/pci/endpoint/functions/pci-epf-mhi.c       |   20 +-
 drivers/pci/endpoint/functions/pci-epf-ntb.c       |   20 +-
 drivers/pci/endpoint/functions/pci-epf-test.c      |   13 +-
 drivers/pci/endpoint/functions/pci-epf-vntb.c      |   12 +-
 drivers/pci/endpoint/pci-ep-cfs.c                  |    8 +-
 drivers/pci/endpoint/pci-epc-core.c                |   27 +-
 drivers/pci/host-bridge.c                          |    8 +-
 drivers/pci/hotplug/acpiphp_glue.c                 |    8 +-
 drivers/pci/hotplug/octep_hp.c                     |    4 +-
 drivers/pci/of.c                                   |   32 +
 drivers/pci/of_property.c                          |   43 +-
 drivers/pci/p2pdma.c                               | 1025 ++++++++++++--
 drivers/pci/pci-acpi.c                             |   12 +-
 drivers/pci/pci-pf-stub.c                          |   10 +-
 drivers/pci/pci-sysfs.c                            |   42 +-
 drivers/pci/pci.c                                  |  190 ++-
 drivers/pci/pci.h                                  |  110 +-
 drivers/pci/pci_acs_test.c                         | 1409 ++++++++++++++++++++
 drivers/pci/pcie/Kconfig                           |    8 +-
 drivers/pci/pcie/aer.c                             |  151 ++-
 drivers/pci/pcie/aer_cxl_rch.c                     |    3 +-
 drivers/pci/pcie/aer_inject.c                      |   74 +-
 drivers/pci/pcie/aspm.c                            |   22 +-
 drivers/pci/pcie/dpc.c                             |   56 +-
 drivers/pci/pcie/err.c                             |   14 +-
 drivers/pci/pcie/pme.c                             |   24 +-
 drivers/pci/pcie/portdrv.c                         |    7 +-
 drivers/pci/pcie/ptm.c                             |   15 +-
 drivers/pci/pcie/rcec.c                            |   14 +
 drivers/pci/probe.c                                |  268 +++-
 drivers/pci/pwrctrl/generic.c                      |    8 +-
 drivers/pci/pwrctrl/pci-pwrctrl-tc9563.c           |   23 +
 drivers/pci/quirks.c                               |  148 +-
 drivers/pci/setup-bus.c                            |  154 ++-
 drivers/pci/setup-cardbus.c                        |   99 ++
 drivers/pci/setup-res.c                            |   54 +-
 drivers/pci/switch/switchtec.c                     |    1 +
 drivers/pci/vgaarb.c                               |   47 +-
 drivers/pci/vpd.c                                  |   31 +-
 drivers/pcmcia/Kconfig                             |    2 +-
 drivers/pcmcia/cardbus.c                           |    3 +-
 drivers/platform/x86/asus-wmi.c                    |    2 +-
 drivers/platform/x86/eeepc-laptop.c                |    2 +-
 drivers/vfio/pci/vfio_pci_core.c                   |    3 +-
 include/asm-generic/Kbuild                         |    1 +
 include/asm-generic/cpu_device_id.h                |    5 +
 include/linux/log2.h                               |   52 +
 include/linux/pci-p2pdma.h                         |   12 +-
 include/linux/pci.h                                |   33 +-
 kernel/resource.c                                  |    3 +-
 141 files changed, 6066 insertions(+), 1454 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/pci/hisilicon,hi3798cv200-pcie.yaml
 delete mode 100644 Documentation/devicetree/bindings/pci/hisilicon-histb-pcie.txt
 create mode 100644 drivers/pci/pci_acs_test.c
 create mode 100644 include/asm-generic/cpu_device_id.h
