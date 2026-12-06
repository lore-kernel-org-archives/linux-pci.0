Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594586;
	b=AvzjW5Ua2Jnsjz/C6nwut+dcRp4E1hb75chCNP7+euEVsiKjeQoXln8GA2vk8Vx3JwD6
	 VtMwldkZlxwNmp8DirLmFWDglwuArUBLOs1MCmj6PkPFBhFXp/feSVoLHs9h+VzocGvlf
	 9WACXw+k6phP8HNbcIpcdFwLB5Ew6JKntaE8XS4PGC8vuEK+kYwIONF8MTEUZoU8F9PwN
	 s9qv0gBzGnvwzDHha/P2QAPrsgPEN7IGWfrD16V/9RgMXxZi7GA8gb6PPmwJElou9L59v
	 dtbEyqFUDejiIDyv2dCfDVwxi+9jLI2lIe2nWOLqMMI9eQLz6eAMZ3a3uMU7b/IF/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594586;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hKPvKR+mKTGomzkfswVfuJmgEiWBoeHImQAHTLVjHEI=;
	b=WQLnCA55CI3uUOR/06yCeSyab8U7X/3IRwnPZS4p5Lzskf21cb3/OXovQ88nVgt4lvsZ
	 4ID6gIJTQcaaOGWMDkS6I4NCPXtY/1nmZOD1Sxy3s+iCWjQBtaUKf1mAUWGZKeW5SPSXm
	 QC7SY7IuEfjaCaHG3CT0ewiIhvoEdi4nOvHkjgfR1J+X/F7+D29gZXl0Z3k15mD3/xpQh
	 gtg3K/491cIpSGpbS9L/PUBFbN+QqHXTrtOBAk3r9/tG4fh7XkbOPCagbXft3ll6TiTbt
	 2qvCwT95ELC+iXwQagdj4f7gUYtYbvyF9sx13Sz9CCEOlnIbZ502EKD9UGjMOKuEnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuCJxCDL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E600606A31F;
	Sun,  6 Dec 2026 22:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuCJxCDL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B0361F0093B;
	Sun,  6 Dec 2026 22:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796594585;
	bh=hKPvKR+mKTGomzkfswVfuJmgEiWBoeHImQAHTLVjHEI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=fuCJxCDL2UPyybao5cjLuCYxDuBNM1MFM2UmKXYAGXqDUcSCngd99EpnjUkA6O5n7
	 ZQ/mW0s7VeifXzgTZa1M6lGP5lO2MAbDnEWCTGtk7I9hfbef3Xfy1/3fKA+WH9JljI
	 rn5JqcCVg+v8WpxUSUbSsztaNW4UC6MiSaSNVk2RHaGJyWA/Ooqlz5NRvq8UZC9Lxo
	 0dKqTp0OQbyCUFo7+bp23xSPCLOsLfnulWuQoTlyoEJZR/zh7YajKQemtGyNVnV85i
	 GuYOyv+7JlzSCtAptQuzYhWOHTZMOW5GstIz78pPT+rFl3feQMdQyypSrPF3MUVIBn
	 uDkfUvDIUD98Q==
Date: Sun, 6 Dec 2026 16:03:04 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kw@linux.com>,
	David Matlack <dmatlack@google.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/17] PCI: Serialize bridge window sizing and
 resource assignment
Message-ID: <20261206220304.GA1269481@bhelgaas>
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
In-Reply-To: <20261125230925.2441-1-ilpo.jarvinen@linux.intel.com>

On Thu, Nov 26, 2026 at 01:08:59AM +0200, Ilpo Järvinen wrote:
> Hi all,
> 
> Bridge window sizing and resource assignment can be started from
> multiple entrypoints: rescan and hotplug under pci_rescan_remove_lock,
> and BAR resize from sysfs or driver probe under device_lock() only. As
> the entrypoints hold pci_bus_sem at most for read, nothing prevents two
> sizing and assignment passes from running concurrently on the same
> bridge windows and BARs.
> 
> Multiple issues due to these races could be reproduced some on a real
> host and more in QEMU with a synthetic PCI host bridge (not part of
> this series) by looping BAR resize against a rescan through sysfs. The
> failures include spurious BAR resize failures, a WARN in
> pci_dev_res_restore(), a NULL pointer dereference in
> __release_resource(), and a bridge window programmed over RAM. None of
> them occurred with this series applied.
> 
> The series adds pci_bus_size_and_assign_resources() and
> pci_assign_unassigned_slot_resources() so that PCI core can hold the
> locks across both phases. It converts the callers (alpha nautilus
> retains an extra sizing call to avoid complex refactoring). The
> entrypoints are made to consistently hold pci_bus_sem for read and
> use guard(). A per host bridge pci_res_setup_lock is added to
> serialize the sizing and assignment passes. Last, the series converts
> the remaining pci_bus_assign_resources() users and removes it.
> 
> Drivers that call pci_assign_resource() or pci_release_resource()
> directly are not covered by this series.
> 
> I've another series coming up which will add struct pci_setup_data that
> is to be held across the entire sizing and assignment algorithm, which
> is another reason why those actions have to be kept together going
> forward. The goal of that upcoming series is to size also assigned
> bridge windows properly and we need a place to keep the alignment
> because STARTALIGN is lost when a resource gets assigned.
> 
> v3:
> - Move the new lock under pci_host_bridge
> - Make pci_find_host_bridge() input const bus
> - Reduce number of lockdep asserts as finding the lock is more costly now
> 
> v2:
> - Expand BAR Resize lock coverage to include the parent window acquire
>   (sashiko)
> - Add pci_assign_unassigned_slot_resources()
> - Refactor acpiphp, replaces sizing call in the loop with one
>   pci_assign_unassigned_slot_resources() after the loop to not hold
>   locks across scan
> - Keep pci_res_setup_lock local to setup-bus.c (drops setup-cardbus.c
>   assert that was of minor importance anyway)
> - Minor language tweaks to changelogs
> 
> 
> Ilpo Järvinen (17):
>   PCI: Add pci_bus_size_and_assign_resources()
>   alpha/PCI: Convert to pci_bus_size_and_assign_resources()
>   PCI: Use guard() for pci_bus_sem in
>     pci_do_resource_release_and_resize()
>   PCI: Add pci_assign_unassigned_slot_resources()
>   PCI: acpiphp: Use pci_assign_unassigned_slot_resources()
>   PCI: Hold pci_bus_sem across sizing and assignment entrypoints
>   PCI: Make pci_find_host_bridge() take a const bus
>   PCI: Serialize bridge window sizing and resource assignment
>   PCI: Make internal sizing and assignment functions static
>   EDAC/i82875p: Convert to pci_assign_unassigned_bus_resources()
>   platform/x86: asus-wmi: Convert to
>     pci_assign_unassigned_bus_resources()
>   platform/x86: eeepc-laptop: Convert to
>     pci_assign_unassigned_bus_resources()
>   parisc/PCI: Convert to pci_assign_unassigned_bus_resources()
>   PCI: octep_hp: Convert to pci_assign_unassigned_bus_resources()
>   PCI: ftpci100: Convert to pci_assign_unassigned_bus_resources()
>   PCI: hv: Convert to pci_assign_unassigned_bus_resources()
>   PCI: Remove pci_bus_assign_resources()
> 
>  arch/alpha/kernel/sys_nautilus.c      |   2 +-
>  arch/arm/kernel/bios32.c              |   5 +-
>  arch/m68k/coldfire/pci.c              |   3 +-
>  arch/mips/pci/pci-legacy.c            |   5 +-
>  arch/sh/drivers/pci/pci.c             |   3 +-
>  drivers/edac/i82875p_edac.c           |   2 +-
>  drivers/parisc/dino.c                 |   2 +-
>  drivers/parisc/lba_pci.c              |   7 +-
>  drivers/pci/controller/pci-ftpci100.c |   2 +-
>  drivers/pci/controller/pci-hyperv.c   |   2 +-
>  drivers/pci/host-bridge.c             |   8 +-
>  drivers/pci/hotplug/acpiphp_glue.c    |   8 +-
>  drivers/pci/hotplug/octep_hp.c        |   2 +-
>  drivers/pci/pci.h                     |   6 +-
>  drivers/pci/probe.c                   |   2 +
>  drivers/pci/setup-bus.c               | 108 ++++++++++++++++++++------
>  drivers/pcmcia/cardbus.c              |   3 +-
>  drivers/platform/x86/asus-wmi.c       |   2 +-
>  drivers/platform/x86/eeepc-laptop.c   |   2 +-
>  include/linux/pci.h                   |  16 +++-
>  20 files changed, 125 insertions(+), 65 deletions(-)

Applied (with the exception of "EDAC/i82875p: Convert to
pci_assign_unassigned_bus_resources()", which I dropped per Boris), to
pci/resource for v7.5, thank you!

