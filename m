Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795949577;
	b=ZneJEiJVoO9kA52/vBpqMH3Egdd4rK0GkJr7IxToH7SYdCYgi5PL9iZJ0zrZnPXrWK/X
	 FhkgTnWxEplrvwlLiltTbRzUeIQc/TGp+mZxd7MztA8mv8WwEwoWPJbIKFLXA8kg0ByWw
	 fgJnSPQo42hEr5Ye+f8wnFv6k2bUh6iMK/hyizGfIf+5KCk1My3NF2Qx6Isp88mbqhDkv
	 C7XoD3sUC5wrU4tIy+gU4iHniM6Ftu86cFGb2gvJMXBqFjAbqrTjOekFwBfbgWvEhiJ39
	 Q2AyhyRqni3f0uj2qMIqeUxrv8VUMGa9XkNGgc/x6/T9ttiXhftgm9/fpGu7IG0nG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZcbVfnO9fhXGL1SwWW6KBnjLtE4XOQZEKD1XMlrCB0Q=;
	b=y7OlMzCAYpuUFkiMQ+/7QmvRkpK/GRzyOkD+FLUMWG3m73uXqbGT05KZxhItHIiX38Jr
	 UPFTQ4wd8K/ZZ7FrktXR9Jkitd+YtHw61N6v5+csGQCX0NyvSa9KruZmPIM3MW0A7kvij
	 nTxdHG2qZUifoSs/zKz5gr8DkooiLR3XdClzBXXqEk3Xy1TYhD67MCRIEmSvEh2UIXP5k
	 6jlXVPEpTxm+f8J00O27j7vQvjh18mh5THuVhUhDIb3Pef8GSP4xABZdtIJy4XtWOPYIv
	 h2Ez4wl8QFWKXIufv8D9XBzzFw/tIwJ6Io/Sa3ZHWb4BTULg5tXNVGyfQKPAq/CnzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj8kT0Gx;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762FE606A323
	for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 10:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762FE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tj8kT0Gx
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123f02faeso101944286d6.1
        for <linux-pci@vger.kernel.org>; Sun, 29 Nov 2026 02:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949575; x=1796554375; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcbVfnO9fhXGL1SwWW6KBnjLtE4XOQZEKD1XMlrCB0Q=;
        b=tj8kT0GxdFB8SytRMhasxglfsBoEgM9wLgp5CULCm0nFpFQ3XCbchBHTokEOi7HJWN
         JzFmv8EmJ4UJfw+QbkCQ0IZQrVgO1CgNB5zukC3AZ3CxRXtAMNS98f8prmEJbID2Z88p
         Px4fFyYIP7DkAeB7NQHYuuJffxi8a61HklJEEx1vjfhYJq2haqZT2ubu7UtwQoYP9spT
         uUxYU6pcQUlKzpukO2zCC7fab06j4WC/ScpQWTd8Vl8ey33QJPYDhD2V+IEspPlbrZQo
         PtV+sUrSEgpoSw+AKlK0fySKXsSlRkznANoGGr0rDSac6Ibg6pkPXzyhoiqMj9oSZpik
         xaKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949575; x=1796554375;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZcbVfnO9fhXGL1SwWW6KBnjLtE4XOQZEKD1XMlrCB0Q=;
        b=zen2Zxx85oAUAbNy9jhsGWKCfEvVd0ts8+iOXnH0EkHI/DCNw8B7z+7f+3Xi72xSSn
         LtoB/bpzIzXa5hvWXxQNiDBwGNTZhDvdYf5v4/6GaNxxocBQgw/sQgXVjN7Fkdk1/u/t
         pXraH0aWYZaMFyEHz21x2HXJRyq6dr07p2GQ4t/XKSgrKoUT+lL2fZAmOMcB0szfsq3y
         4p9x+Kc/EVjDuA/UflOHXOt8hcABmnDKdH3HXTySBOWKHI6E1MBR2FYlakwx8hQQD3Y3
         qaO8ZHkLMhIIG0i4lGEOJNyHJOBeEvf8MJZED2j6tXGgFKhSCwpcVKkaMZJCbjZdvK5U
         feMw==
X-Gm-Message-State: APuU4Z83G4dedgIipKdSR0OjUsN7HT4aQd0Iw+8IxItxP07jNUqu5/jO
	lfL330vp7tG5aavfzCbCU6PQlmGOXqVFGam6KFYhdYbMBigmGJqFutBQdnc5AymLj0gtoA==
X-Gm-Gg: AZFdTZcy/F6bAL7EALznzmFGiVSFxBAu1Npyll0QEVrVQOTLz5nZ3rZYsOHHGnVlMib
	M56gAP65dmSuXb2C1gI9KIbanxz5VFXDPY4XnJ5xQp8dz59WF0jqPVZP1+CVS9vYi6Ff2dt6Bxl
	lc0OturUP1P1CU+opnOa5Z87Vj03zScyAwQSM7B/DNDcTDIWcBGwEni0vwcjiM/8ehNm4RXqHhe
	ebTK/uH7Vzb8IHaNJQJgKa7tMtStOtNfQSfUroHfGNtmweMo2TkQFaY6zSpcR/xiLF4q5FQ3qwl
	awhdOZYCb/XjC8y15iVSh8oz2wA5KR9ydNC6Bf0T4g1rvzGRl2bp133NJpuRv5I41a1W7lfLSTx
	zdldIuvAMRjBhDjoSDJavI9ZJKl3C6Qz+fu3nEQBjog4TWBDzedmmXvX+FalZAI039RnPTL2GZf
	y3pUa/O4cBKWY5eIR45mOwwdNVChBBTkFcFG1wJqZB6AUY9SQYyeyJrNteNeTVOSY5oJgWAytFu
	BQKUP7ECNkPIbYS+LxJmQNU9Se7S3wwH/f9lqwp+c04+l0FELyLKLXcsq6ezxLmwOjJADHDqEYl
	lq6WCQKbueBIBJ7ViALDDVJRR8FG4JC2i3UJAaCNPWD7ZOmjgANHjRj8VwFwdmqDoBWBYWwju3T
	JeBY+y5pQn5KDt29Ext+xqUwrLmJBX5IjYjUQBxGyIBnUGMh7yQ==
X-Received: by 2002:a05:6214:861f:b0:91e:9664:6e93 with SMTP id 6a1803df08f44-92134a95f76mr556331246d6.25.1795949575245;
        Sun, 29 Nov 2026 02:52:55 -0800 (PST)
Received: from zeppelin-x.local (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921787f6847sm125022086d6.30.2026.11.29.02.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:52:54 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: linux-pci@vger.kernel.org, iommu@lists.linux.dev
Subject: [BUG?] PCI: dwc: iMSI-RX target address appears unreserved in endpoint IOMMU IOVA domains
Date: Sun, 29 Nov 2026 05:52:53 -0500
Message-ID: <179594957382.39737.12984183923146564234@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi all,

During a source audit of DesignWare PCIe host MSI handling on Linux
v7.3.6 (drivers/pci/controller/dwc/pcie-designware-host.c and
drivers/iommu/dma-iommu.c), we found a potential IOVA/MSI address
collision when a DWC host uses its integrated MSI receiver (iMSI-RX)
with downstream PCI endpoints behind a translating IOMMU.

No hardware collision has been observed yet (our test platform currently
boots at EL1 without an external PCIe IOMMU), so this is a source-audit
report seeking confirmation and guidance on the right fix.

Summary of the issue:

When pp->use_imsi_rx is true (no msi-map, msi-parent, or custom
ops->msi_init), dw_pcie_msi_host_init() chooses a PCI-visible MSI target
address pp->msi_data and programs it into PCIE_MSI_ADDR_LO/HI:

  1. 32-bit cfg0_base branch (pcie-designware-host.c:370-373):
     pp->msi_data = pp->cfg0_base (from platform reg "config", not from
     host-bridge ranges).
  2. Above-4-GiB cfg0_base branch (pcie-designware-host.c:375-390):
     dmam_alloc_coherent(dev, sizeof(u64), &pp->msi_data, GFP_KERNEL),
     trying a 32-bit coherent mask first.

Per the DesignWare PCIe databook note in dw_pcie_msi_host_init()
(r6.21a s3.10.2.3), any incoming PCIe Memory Write TLP targeting
MSI_CTRL_ADDR is terminated internally by the iMSI-RX module and never
reaches the AXI bus / IOMMU.

When a downstream PCI endpoint attaches to a translating IOMMU domain
(IOMMU_DOMAIN_DMA / IOMMU_DOMAIN_DMA_FQ), iommu_dma_init_domain() calls
iova_reserve_iommu_regions() (drivers/iommu/dma-iommu.c:553-583):

  - iova_reserve_pci_windows() reserves only host-bridge IORESOURCE_MEM
    windows (from ranges) and gaps outside bridge->dma_ranges. Neither
    pp->cfg0_base nor a dmam_alloc_coherent() address lies in
    bridge->windows.
  - Neither pcie-designware-host.c, arm_smmu_get_resv_regions(), nor
    viommu_get_resv_regions() registers an IOMMU_RESV_RESERVED region
    for pp->msi_data.
  - Under iommu_dma_alloc_iova(), PCI devices with pci_32bit_workaround
    allocate top-down from 0xffff_ffff first, even with a 64-bit DMA
    mask.

On a concrete layout we examined (Snapdragon X Elite USB4 tunnelled PCIe
root pcie@1c28000 with "config" at 0x4_0010_0000 and ranges at
[0x4000_0000, 0x4fff_ffff] and [0x4_1000_0000, 0x4_ffff_ffff]),
dmam_alloc_coherent() on the controller platform device (no iommus
property of its own, no dma-ranges) allocates a 32-bit RAM address in
[0x8080_0000, 0xffff_ffff] -- squarely inside the unreserved
[0x5000_0000, 0xffff_ffff] top-down 32-bit IOVA pool handed to
downstream endpoints. Any endpoint DMA write to that IOVA risks being
swallowed by iMSI-RX as a spurious MSI instead of reaching the SMMU.

Candidate fix direction:

Record the active PCI-visible MSI target (pp->msi_data) on struct
pci_host_bridge when pp->use_imsi_rx is enabled in
dw_pcie_msi_host_init(), and expose a PAGE_SIZE-aligned
IOMMU_RESV_RESERVED region for it in iommu_dma_get_resv_regions()
(drivers/iommu/dma-iommu.c:462). That would cover cold discovery,
hot-add, rebind, both 32-bit cfg0_base and coherent-allocation paths,
and all IOMMU drivers using iommu_dma_get_resv_regions() (arm-smmu-v3,
virtio-iommu, etc.), while surfacing the reservation in
/sys/kernel/iommu_groups/*/reserved_regions.

Full audit notes:
https://github.com/fidecastro/surface-laptop-7-15in-facts/blob/main/upstream-reports/linux-pci-dwc-imsi-rx-iova.md

Does this look like a real gap in DWC iMSI-RX + dma-iommu, and would a
patch along the pci_host_bridge + iommu_dma_get_resv_regions() lines be
the right direction?

Best regards,
Felipe Infante de Castro

Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
