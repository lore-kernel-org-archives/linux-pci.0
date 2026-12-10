Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869892;
	b=YgyuzJNIBiaTxHe8yoafg+5cAjmNorNvohwM8q4pR6guycArUL6KxNMLbYaE+vDiFFiJ
	 hJx6yGis4TRfW+CUaFyaGehAbjnONYKbUSRYxsGXCds2P1TmqBmkxb10tgqhqQQlq/guV
	 fSTTYbT5dER2729D6R1z90Iv0pTtAWpsqBbQWg1yoL99kUntBq6UEQEvTI2Iwln2wILaP
	 mrhd0nynms7mBTEYX9Kj55/HBuYnlil/cve6/uYtn4TbXClaYsLbipfWdMYQHhF4VQ6Na
	 fJ1fOBzy/I0TmbkrgMrY+GF1nsGud8lDpEsegp1c+INOF8c0xcohzZT293jTHyqrDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869892;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mvs+wiVXAhgvxmv4stKVZ/bI9b/6uSp3q3xK1EiB7w0=;
	b=gCbGGV28h5SBRlKSWkpXjMB2JUh+xrboxzDdn0pLORWyPGRVErAOqDg3J0ZaEN2OQJRQ
	 kMxI/kPwWK9eKQN4mATrWSuHeJyTKBazBUmoHiatIFYzHmjpkUxTCdiaOoVBYFfm9lz6u
	 8Cefz3w9gILlGwWbRmie2jdMDK5W3Zr7NbDOG9HoQMClCYkTwzYW66SeYrh/g7XySbcdm
	 sYOn5OI/857PiEJlmbEpvYY4IMBmsi+lw1LFrDx4+qaPG74PlJos1G0CvVyoIZR8TxaGk
	 VkSOPbovWbQGQolvyjy9tr+thtzW4hYpWd/z6eZqzYgnZlfFspfc3aRbWynBy3S/5Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pldwXDsg;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E31F606A31A
	for <linux-pci@vger.kernel.org>; Thu, 10 Dec 2026 02:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E31F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pldwXDsg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=mvs+wiVXAhgvxmv4stKVZ/bI9b/6uSp3q3xK1EiB7w0=;
	b=pldwXDsgSFthkaU1gOAUvl0pEuFWcMPRnn05c2gWreiI220yRipxk/FC6GCKYB
	N2Jwr1wxjKJ+uKJd4lK/rF1TvQ3PYgeXFPXnsxFoKTUG9YvHuxReBMSysgznAbBl
	FWIHJFHzdIO4qHNCtWpns0bnxyC85ydRxuVbN6GwCdcow=
Message-ID: <40c2b193-ad93-4a45-952b-7fca8e2cd3c1@163.com>
Date: Thu, 10 Dec 2026 10:31:16 +0800
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] PCI: meson: Remove dangerous MPS configuration
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org
References: <20261210021300.1804221-1-18255117159@163.com>
 <20261210021300.1804221-2-18255117159@163.com>
 <sashiko-outbox-259987@kernel.org>
Content-Language: en-US
From: Hans Zhang <18255117159@163.com>
In-Reply-To: <sashiko-outbox-259987@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PygvCgA3mIX4DhprbWzeKw--.20530S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGryfXFWkJw17CFyUXry5urg_yoW5Gryrpa
	y3Xw1kJFs3WF15JF4kC3yrWFy5tr95Ar4Sqw43KryUZF4Yk345JrZI9F4fGry8WrZ7ta42
	qFWkCw17XrnYvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pKYLyiUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BkjxmsaDvmh9gAA3B

Hi,

This is a false positive.  The Root Port MPS increase referenced by the
commit message is provided by the prerequisite commit:

07558df913a0 ("PCI: Configure Root Port MPS after scanning its hierarchy")

That commit (already in pci/mps) adds pcie_bus_configure_default_mps()
and calls it from pcie_bus_configure_settings() for PCIE_BUS_DEFAULT.
pcie_bus_configure_default_mps() walks the hierarchy with
pcie_find_smpss() to find the largest MPS supported by all devices, then
pcie_set_hierarchy_mps() raises the Root Port and every device below it
to that value.  So removing meson_set_max_payload() does not leave the
Root Port at its 128-byte reset default.

pcie_bus_configure_set() returning early for PCIE_BUS_DEFAULT is
irrelevant: with the above commit, PCIE_BUS_DEFAULT is handled by
pcie_bus_configure_default_mps() before pcie_bus_configure_set() is ever
reached.

Thanks,
Hans

On 12/10/26 10:21, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] PCI: meson: MPS drops to 128B by default; commit message
>    contradicts PCI core
> --
> 
> commit 6c42a73e99382944de2c35cc8b598b7dbea39070
> Author: Hans Zhang <18255117159@163.com>
> 
> PCI: meson: Remove dangerous MPS configuration
> 
> This commit removes meson_set_max_payload() and its related macros from
> the Amlogic Meson PCIe host controller driver, stopping
> meson_pcie_host_init() from programming the Root Port Max_Payload_Size
> to 256 bytes.
> 
>> The PCI core now increases the Root Port MPS as long as it remains
>> less than or equal to the MPSS of all downstream devices, so the
>> dangerous meson optimization is no longer necessary.
> 
> [Severity: Medium]
> Does the PCI core actually increase the Root Port MPS under the default
> pcie_bus_config (PCIE_BUS_DEFAULT)?
> 
> In drivers/pci/pci.c, pcie_bus_config still defaults to PCIE_BUS_DEFAULT.
> In that mode, pci_configure_mps() skips the Root Port itself and only
> lowers a Root Port MPS when a child has a smaller MPSS, while
> pcie_bus_configure_set() returns early without changing MPS.
> 
> Without a prerequisite PCI core change or a boot parameter such as
> pci=pcie_bus_safe or pci=pcie_bus_perf, removing meson_set_max_payload()
> from meson_pcie_host_init() leaves the Root Port at its 128-byte reset
> default.
> 
> On default boots with downstream devices supporting MPSS >= 256, this
> drops MPS from 256 to 128 bytes and doubles TLP overhead on the 1-lane
> link.
> 

