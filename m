Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770797;
	b=3e6uSTQ0anO0S9fJihAZIu1CE370beE6PvBsRxhpsBA8RJrXN6tmF8OBYGoOxUhg6yGQ
	 8ZHAbbDqvihu2nDmtahwUwjH8Oy35Tn9JpsglYArkJovYDJ90vIGtKJ/VYNoJRBXFz/p0
	 iqLvA1YHsjk2sOnrY4La1ZKCqC2bP8JuhvvTZKmQjiKJnq/EN/Z1pkj+xzlpJiNrHiFNb
	 +8fv66mJ1MP3N6YHyg0X7S2BSk1n1pIUIobEcsmLEJO9FNqJu7Ur4JuKt/vdjQQD52++m
	 O7NqTr9C8+faei4DjPEl+qkD4d/CnilYZ4tfGl+Js4oCLqOfehaaN0W5L2dzz5x4YYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770797;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lK01NA0AJAziicfck4mTSwUby9MH0T4g/R3rvgva3yU=;
	b=kElTUY1oBgOJOWdIJUpEgts6AuT5eTwYbevBRqSleNGi/1v/OiEAAM1GX1MkgPPPF0JP
	 urbFRd7WDw1zi8jKN4VMnMcqOiE8Zu4/FZ8LkdVtoA4NmT/uY4GQs9BpEs+zgWOkcMHe0
	 EGYkdtFXWQBAHXzMsLIJLs6N+GpaDq8vTzOq2NlJpSClulOxrOMPNAJAKJ6ZGI/sW69gP
	 5FkrKJ0KFAanL4u2XSJ419lPDaoCtSD+ihr3ERXrosWoQRLu+cBgb0zn49j/MrzikmOcK
	 y6UKH5Pz/8B94UIxdv24JRDLaSMYVLzIyCzBYc3xbiLCdRAvSpkrlksj49WYJwBwwDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6Qw5fYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58F3606A31D;
	Tue,  8 Dec 2026 22:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6Qw5fYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 714FE1F0092B;
	Tue,  8 Dec 2026 22:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770797;
	bh=lK01NA0AJAziicfck4mTSwUby9MH0T4g/R3rvgva3yU=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=N6Qw5fYsdlOw0rM1edZStTEj8sLAWoKoqQ+qIvOxGxyMDWOXvSE5d6nxdB24mt94j
	 TaoGkVPvy09/v265oTLHLAXzXzzkvzu2A2qspxwuwJ6fyQIgG27OMivv1O2Pk6jBCv
	 j2caJwxWdqdfMHRfWQdI1OnX9e1ilEGWfFc/uBW/LdM0UiCqsVuJpgMRxGNkA67Dac
	 14bWktHq9T8jKB1nwPbnz3xAUx5mENoWA6I9zsaaLN//XfgyqGQUd9O4G9XZ+u5YNH
	 UWkSFAuiFkA0Xvc+sEeHe5HA4EwTeEdW+n/739z1Ecs5E8bLsHldFEcU3ADazggx1T
	 DcUh7CXavV5ng==
Date: Tue, 8 Dec 2026 16:59:56 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Matthew Wood <thepacketgeek@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, kbusch@kernel.org,
	Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org
Subject: Re: [PATCH v2 0/5] PCI/sysfs: Wait for config access lock in sysfs
 attributes
Message-ID: <20261208225956.GA1607586@bhelgaas>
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
In-Reply-To: <20261029192032.1325629-1-thepacketgeek@gmail.com>

On Thu, Oct 29, 2026 at 12:20:24PM -0700, Matthew Wood wrote:
> Many PCI sysfs attributes that read from config space are using kernel
> accessors that don't wait for pci_cfg_access_lock() holders before reading:
> 
> - serial_number
> - max_link_width
> - current_link_*
> - *_bus_number
> 
> If userspace attempts to read from these attributes while config space is not
> available (e.g. during a reset) there's no telling what values will be
> returned: All ones, zeros, or garbage.
> 
> Looking at attribute addition history it seems like this was an oversight
> instead of a specific decision so this series tries to resolve the attributes
> above to match the sysfs attributes that do use user accessors: config & vpd.
> 
> Patch 1 is a prerequisite for the rest of the series. The kernel
> accessors these attributes use today skip devices marked disconnected
> but the user accessors don't, so switching over alone would make the
> attributes start sending config reads to disconnected devices. Patch 1
> adds the same pci_dev_is_disconnected() check to the user read
> accessors.
> 
> Note: That check also affects their existing callers. On a disconnected
> device, VPD reads and writes, VFIO config reads, and VFIO writes to
> PCI_COMMAND now fail with -ENODEV, rather than returning ~0 data or,
> for VPD writes, timing out with a "firmware bug" warning.
> pciconfig_read() fails with -EIO, and the sysfs "config" file and
> /proc/bus/pci still return ~0 data.
> 
> Changes were successfully tested by continuously reading sysfs attributes
> while a reset was issued.
> 
> Changes in v2:
>   - Patch 5: check DSN read errors in serial_number_show() and return
>     -EIO instead of an all-ones serial number
>   - Collected Reviewed-by from Keith Busch on patches 2-4
> 
> v1: https://lore.kernel.org/linux-pci/20261025000836.58294-1-thepacketgeek@gmail.com/
> 
> Matthew Wood (5):
>   PCI: Add disconnected device checks to user config reads
>   PCI/sysfs: Use user config accessors for bus number attributes
>   PCI: Add pcie_capability_user_read_{word,dword}()
>   PCI/sysfs: Use user config accessors for link attributes
>   PCI/sysfs: Use user config accessors for serial_number
> 
>  drivers/pci/access.c    | 57 +++++++++++++++++++++++++++++++++++++++--
>  drivers/pci/pci-sysfs.c | 37 ++++++++++++++++++--------
>  drivers/pci/pci.h       |  2 ++
>  3 files changed, 83 insertions(+), 13 deletions(-)

Applied to pci/sysfs for v7.5, thank you!
