Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532619;
	b=ylybUMnLDkhRio3fd7rK4VfPuHB4if95RXdJsmEJKIh6fVxkYCemxQUyqvGsjGRJ42/9
	 MtimBW2/IwSxAkJKiHnPabFAGf+g+84/qfJ3IbSeXWA3WfC9/2owQtJt5jVDb8Ml6xADD
	 1sBC6M2az/rcCGewDRrII6KW/+iaqXofRfo+3Lsu/SjlHpZMIdsOXg9NEUoaJxGA1MYMb
	 oXlXIbCdNDaQJ59ap0aQr9kCBDT8u5Kb+eod9+TNZTejZtoR3pS3o4waDqKSuEAX3A60A
	 MGH2EQfO0C9d1FXbg6XeKq3GpLo/lsPQmzUTxEgp5b6jH2EMxkEAw2F14tD5AALriSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nU68VE7Dyu/iGovSaWwHVn5WE0WseHLjB2j3XIOyeYY=;
	b=UWRd2mwFxJntbXk+arAez/WMHFVpBxyX8izZwAj0zPbmm4Ga1sQV2I1o6al9QbMzUZ5j
	 piGwFXTWvtsX51K2D9YxCzNRSVMwY7BRQfeGhgMj+jyPtnzmehlvzExbccPI+8ZpEdKEk
	 UdnonUuETiMjatI8WG67RUO4hQuSGybffFD+S9uRyUQDnAvlLVbHdYXKc51bODT3YCDB5
	 N8oCcaEjp/KJWomfsIDjLsStF6X/CWcw/gRSp5tBDMUO1dvC1a8MBeKQv7dDQdwqosBZj
	 2Y9swdNTeOXJi+pTWivKtx5yzGnwEfa/mMviVZaE3yReFxP4erCT/ziNGCUiyza5D8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+PRMtUS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460E3606A31F;
	Tue, 29 Dec 2026 08:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+PRMtUS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910531F000D9;
	Tue, 29 Dec 2026 08:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532618;
	bh=nU68VE7Dyu/iGovSaWwHVn5WE0WseHLjB2j3XIOyeYY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g+PRMtUS6VR8HLLjwDJ3xLVuhyoN2niFTmLLBFCgKWy0/1Zc2mL/qbcuv/RWadGfn
	 xNKeeV7bDyB8MYfySbuWIYDox66a+/zdwImRanfmuWb/QikYSO6Gx4X0ms0YrcpNFU
	 I3zah+edyWFGuceaFQn20kaPJ96vWaqBgLdWzsoOHoWovtE5rolzkZvHH8DUYdE/9l
	 0tCLJ/bDvVwYjYFXX76ahTvys4+7y0jEhOU0H42un6zotmzpIa7i4RRbDiNS5jtJmy
	 VnX6FRmI/rFIEvtRtlrPOSLRTPVPfHIB8u6qeNjgMcxmD+hr7pUBFLNsP/HvxsvRzY
	 zGNB7fdm3YlrA==
Date: Tue, 29 Dec 2026 10:23:35 +0200
From: Mika Westerberg <westeri@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PCI <linux-pci@vger.kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Linux ACPI <linux-acpi@vger.kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v3 1/2] PCI: acpiphp: Add requisite locking to
 acpiphp_enable_slot()
Message-ID: <20261229082335.GC2848@qnap.lan>
References: <2437768.ElGaqSPkdT@rafael.j.wysocki>
 <1978286.tdWV9SEqCh@rafael.j.wysocki>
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
In-Reply-To: <1978286.tdWV9SEqCh@rafael.j.wysocki>

On Mon, Dec 28, 2026 at 04:13:06PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> Even though acpi_bus_scan() is required to be called under
> acpi_scan_lock, acpiphp_enable_slot() calls it without that
> lock by mistake.
> 
> Address that by making acpiphp_enable_slot() use a new function
> called acpi_scan_lock_acquire_sysfs(), defined by analogy with
> lock_device_hotplug_sysfs(), for acquiring acpi_scan_lock.
> 
> Using plain acpi_scan_lock_acquire() in acpiphp_enable_slot() might
> cause it to deadlock with acpiphp_unregister_hotplug_slot() that runs
> under acpi_scan_lock and acquires the kernfs lock of the "power" slot
> attribute in sysfs that is held when acpiphp_enable_slot() runs.
> 
> Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Mika Westerberg <westeri@kernel.org>

I actually have a similar problem in TB debugfs files so going to use
this same approach there :)
