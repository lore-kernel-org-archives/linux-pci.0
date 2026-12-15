Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374682;
	b=z64QXXNkh2dlPMJOpdl3kJCoLdAbXjGc6W1350/mXaLW13PBKuEXYcuYls5HekLBxMCq
	 4CmpezyVVKvC/iGhcgRWOxVCgHgF6Y67Ho6cr0ChupunIJn6iN49tpuR+mzAq03j0Jfy9
	 HE3f+VsOTLqcuZzNHL+Jsk1wC6yHkXmrxPk3CM7iC1tgFuGvHvooGub2IIJomtWjrvUNx
	 W/fgPw2LeRuoFqCVnanjCT16mHbCZx0Jit08jWf1u7EqHOUe6VB1UqZcBhFrrTjfmgZXt
	 WxKgblbZ3xhoXgOfAaE68dlCIhG/lT6wkUAgKcgLsS5cNw7rx/Q2MS/mJ2AhrCXFcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374682;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hQvs4KcMT5ahs6+YfqGpUzTv816rcdp5NkAYmuFgGH4=;
	b=0GFXEX/lOF8aOyoOdMaCjrKnQde0K+BUaepS/s3kat/t5Rgmr64p9ce5gE0OZB5Hw9Sw
	 4sRVnhehdlRJhXtkIJrEy8FDYM9mMTpeBiscjMEcax7zTOflV9V3I2K+dqTQQ+COpErAf
	 wOTG7v2PvYug/7uUrsxiGEoiSglRTDzuIqtO4hNkPwMfotxFuHdWbddOriHinzN5OWACq
	 ulgW2aoFaalLeFDWKfU4dYUcDxO82iNfSashp7a9xKPaGuvBgz8S65+JMUpNxwDKOgujE
	 XZOl9V2oBEQjTIpATpcl+lqHFawC1G+CqSzXKxvJ4Jap8HB7+160tyOPho1aHJuMfZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9rvrUGd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAEB606A31D;
	Tue, 15 Dec 2026 22:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9rvrUGd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD4C1F00936;
	Tue, 15 Dec 2026 22:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374681;
	bh=hQvs4KcMT5ahs6+YfqGpUzTv816rcdp5NkAYmuFgGH4=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=R9rvrUGdSGPRVOMNtknYXhgMGW2E24tg6nAjcflKeqeH/t3mrV6owT4Yqv6DnTziT
	 nkc3RkmagNSDNEkpPk+OKzcEi8jy5hKIBlIvZZkm2BVPl9w+zIVX+YMaK5pQvrNG7c
	 F8UT5+JCDNbEQFvQhpo+rl2eKYoZCEdOGppk0z6zjuzsLaWJjKUukwGb87WqIQM6n7
	 POBWi9jByGJ7/yqQCoCzuRQL8EJb3o1R5tSAClbUmz9icN5zca5PpFzCGKVJQnrbtp
	 2A/2Js3teqyxn3uu6XhVslRLPzlrxBFdf4w7jyMShOxZ7IeR24BBUeZIlcqyuHtpGE
	 qJay9j/X9gAMA==
Date: Tue, 15 Dec 2026 16:44:40 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux ACPI <linux-acpi@vger.kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>,
	Maximilian Luz <luzmaximilian@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Benjamin Tissoires <bentiss@kernel.org>,
	x86 Platform Driver <platform-driver-x86@vger.kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Linux PCI <linux-pci@vger.kernel.org>,
	Mika Westerberg <westeri@kernel.org>
Subject: Re: [PATCH v1 2/2] PCI: acpiphp/ACPI: scan: Add requisite locking to
 acpiphp_enable_slot()
Message-ID: <20261215224440.GA2620561@bhelgaas>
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
In-Reply-To: <9719582.CDJkKcVGEf@rafael.j.wysocki>

On Tue, Dec 15, 2026 at 03:14:22PM +0100, Rafael J. Wysocki wrote:
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> 
> Even though acpi_bus_scan() is required to be called under
> acpi_scan_lock, acpiphp_enable_slot() calls it without that
> lock by mistake.
> 
> Add the requisite locking to acpiphp_enable_slot().  To avoid similar
> mistakes in the future, also add lockdep assertions regarding
> acpi_scan_lock to both acpi_bus_scan() and acpi_bus_trim().
> 
> Fixes: 3757b94802fb ("ACPI / hotplug: Fix concurrency issues and memory leaks")
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> ---
>  drivers/acpi/scan.c                |    4 ++++
>  drivers/pci/hotplug/acpiphp_glue.c |   15 ++++++++++++---
>  2 files changed, 16 insertions(+), 3 deletions(-)
> 
> --- a/drivers/acpi/scan.c
> +++ b/drivers/acpi/scan.c
> @@ -2797,6 +2797,8 @@ int acpi_bus_scan(acpi_handle handle)
>  {
>  	struct acpi_device *device = NULL;
>  
> +	lockdep_assert_held(&acpi_scan_lock);

I'd be happy to apply this patch only via the PCI tree, as long as
adding the lockdep assertions wouldn't break surface3-wmi if this
patch gets to mainline before the surface3-wmi patch does.  Let me
know what you prefer.

If you want to take both via ACPI, that's fine too.  Previous
acpiphp_glue.c commits have used subject lines like this:

  PCI: acpiphp: Add requisite locking to acpiphp_enable_slot()

Acked-by: Bjorn Helgaas <bhelgaas@google.com>

>  	/* Pass 1: Avoid enumerating devices with missing dependencies. */
>  
>  	if (ACPI_SUCCESS(acpi_bus_check_add(handle, true, &device)))
> @@ -2837,6 +2839,8 @@ void acpi_bus_trim(struct acpi_device *a
>  {
>  	uintptr_t flags = 0;
>  
> +	lockdep_assert_held(&acpi_scan_lock);
> +
>  	acpi_scan_check_and_detach(adev, (void *)flags);
>  }
>  EXPORT_SYMBOL_GPL(acpi_bus_trim);
> --- a/drivers/pci/hotplug/acpiphp_glue.c
> +++ b/drivers/pci/hotplug/acpiphp_glue.c
> @@ -982,19 +982,28 @@ void acpiphp_remove_slots(struct pci_bus
>   */
>  int acpiphp_enable_slot(struct acpiphp_slot *slot)
>  {
> +	int ret = 0;
> +
> +	/*
> +	 * Ensure proper synchronization with ACPI device enumeration and
> +	 * system suspend-resume.
> +	 */
> +	acpi_scan_lock_acquire();
>  	pci_lock_rescan_remove();
>  
>  	if (slot->flags & SLOT_IS_GOING_AWAY) {
> -		pci_unlock_rescan_remove();
> -		return -ENODEV;
> +		ret = -ENODEV;
> +		goto unlock;
>  	}
>  
>  	/* configure all functions */
>  	if (!(slot->flags & SLOT_ENABLED))
>  		enable_slot(slot, false);
>  
> +unlock:
>  	pci_unlock_rescan_remove();
> -	return 0;
> +	acpi_scan_lock_release();
> +	return ret;
>  }
>  
>  /**
> 
> 
> 
